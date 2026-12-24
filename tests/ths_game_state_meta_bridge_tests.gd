extends Node

const State = preload("res://sense/globals/game_state.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const ArenaFixtures = preload("res://tests/ths_meta_runtime_controller_tests.gd")
const PROFILE_KEYS := ["pets", "active_pet", "mounts", "active_mount", "active_title",
	"titles_unlocked", "ths_cards", "ths_equipped", "plots", "boss_kills", "boss_claims",
	"kills_total", "current_zone", "settings"]
var failures := 0
var assertions := 0
var emissions: Array[Dictionary] = []

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	SaveService.enabled = false
	SaveService.set_process(false)
	_lifecycle()
	GameState.meta_runtime_updated.connect(_on_meta_updated)
	_commands_and_save_invariance()
	_roles_and_resets()
	_audio_dispatch()
	GameState.meta_runtime_updated.disconnect(_on_meta_updated)
	print("ThsGameStateMetaBridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _on_meta_updated(summary: Dictionary) -> void:
	emissions.append(summary.duplicate(true))
	# A UI listener must not be able to mutate the controller through its signal.
	summary.layers.body = "listener mutation"

func _lifecycle() -> void:
	var state := State.new()
	check(state.get("_meta_runtime") == null, "construction is lazy")
	var controller := state.get_meta_runtime_controller()
	check(controller != null and controller == state.get_meta_runtime_controller(), "getter retains instance")
	check(state.get_meta_runtime_summary() == controller.get_state_summary(), "getter delegates summary")
	check(state.get_meta_runtime_summary().role == "offline", "lazy default offline")
	var detached := state.get_meta_runtime_summary()
	detached.layers.body = 999
	detached.companions.stats.append({"bad": 1})
	check(state.get_meta_runtime_summary().layers.body == null, "nested summary detached")
	check(state.get_meta_runtime_summary().companions.stats.is_empty(), "array summary detached")
	state.free()
	state = State.new()
	check(state.get_meta_runtime_summary().role == "offline" and state.get("_meta_runtime") != null, "summary lazily initializes controller")
	state.free()

func _snapshot_bytes() -> String:
	var snapshot := SaveService.build_snapshot()
	# saved_at is the only wall-clock field; compare the rest byte-for-byte.
	snapshot.saved_at = 0
	return JSON.stringify(snapshot, "  ")

func _commands_and_save_invariance() -> void:
	GameState.reset_profile()
	# Non-default persisted fields guard against the facade overwriting legacy data.
	GameState.kills_total = 17
	GameState.boss_kills = {"bridge_fixture": 2}
	GameState.boss_claims = ["bridge-claim"]
	GameState.titles_unlocked = [1]
	var before := GameState.to_dict().duplicate(true)
	var profile_bytes := JSON.stringify(before, "  ")
	var snapshot_bytes := _snapshot_bytes()
	check(SaveService.SAVE_VERSION == 8, "SAVE_VERSION remains 8")
	check(LanSession.PROTOCOL_VERSION == 8, "PROTOCOL_VERSION remains 8")
	check(before.keys() == PROFILE_KEYS, "exact pre-bridge v8 profile keys and order")
	var commands: Array[Dictionary] = [
		{"type": "equip_appearance", "slots": {"body": Runtime.Appearance.get_skins_by_section("body")[0].id}},
		{"type": "equip_companions", "mount_id": Content.get_all_mounts()[0].id, "pet_id": Content.get_all_pets()[0].id},
		{"type": "set_clan_selection", "selection": {"entity_name": Runtime.Clan.get_entities()[0].name, "role": "Leader"}}]
	for quest: Dictionary in Runtime.Progression.get_all_quests():
		var evaluation := Runtime.Progression.evaluate_quest_progress(quest.id, {"count": 0, "level_index": 0})
		if evaluation.ready is bool:
			commands.append({"type": "record_quest_progress", "quest_id": quest.id,
				"progress": {"count": evaluation.target_count, "level_index": 0}})
			break
	check(commands.size() == 4, "catalog-resolved quest fixture")
	var expected := emissions.size()
	for command: Dictionary in commands:
		var original := command.duplicate(true)
		var previous := int(GameState.get_meta_runtime_summary().revision)
		var result := GameState.dispatch_meta_command(command)
		expected += 1
		check(result.ok and result.revision == previous + 1, "mutation " + command.type)
		check(emissions.size() == expected, "one signal " + command.type)
		check(emissions.back() == GameState.get_meta_runtime_summary(), "signal is current detached summary")
		check(command == original, "input immutable " + command.type)
		check(GameState.dispatch_meta_command(command).reason == "unchanged", "noop " + command.type)
		check(emissions.size() == expected, "no noop signal " + command.type)
		check(JSON.stringify(GameState.to_dict(), "  ") == profile_bytes, "profile bytes invariant " + command.type)
		check(_snapshot_bytes() == snapshot_bytes, "save snapshot bytes invariant " + command.type)
	check(GameState.get_meta_runtime_summary().active_loadout == Runtime._numbers(commands[0].slots), "appearance applied")
	check(GameState.get_meta_runtime_summary().companions.mount_id == commands[1].mount_id, "companions applied")
	check(GameState.get_meta_runtime_summary().clan == commands[2].selection, "clan applied")
	check(GameState.get_meta_runtime_summary().quest_progress_counts.ready == 1, "quest readiness applied")
	_reject({"type": "equip_appearance", "slots": {"body": -1}}, "unknown appearance")
	_reject({"type": "unknown"}, "unknown command")
	_arena()
	check(GameState.to_dict() == before and _snapshot_bytes() == snapshot_bytes, "arena and failures preserve save bytes")
	# Load resets transient state and ignores injected runtime keys without serializing them.
	var incoming := before.duplicate(true)
	incoming["meta_runtime"] = {"revision": 999, "role": "host"}
	GameState.from_dict(incoming)
	check(GameState.get_meta_runtime_summary().revision == 0, "load discards transient revision")
	check(GameState.get_meta_runtime_summary().role == "offline", "load resets role")
	check(JSON.stringify(GameState.to_dict(), "  ") == profile_bytes, "load keeps exact legacy serialization")
	check(_snapshot_bytes() == snapshot_bytes, "load keeps save snapshot bytes")

func _reject(command: Dictionary, label: String) -> void:
	var before := GameState.get_meta_runtime_summary()
	var count := emissions.size()
	var result := GameState.dispatch_meta_command(command)
	check(not result.ok, "reject " + label)
	check(GameState.get_meta_runtime_summary() == before, "atomic " + label)
	check(emissions.size() == count, "silent " + label)

func _arena() -> void:
	# Arena requires trusted session facts; reuse the controller suite's valid battle.
	var fixture := ArenaFixtures.new()
	var controller := GameState.get_meta_runtime_controller()
	var seed: Dictionary = controller.export_snapshot()
	seed.authority.arena = fixture._battle()
	fixture.free()
	check(controller.import_snapshot(seed).ok, "seed trusted arena facts")
	var command := {"type": "record_arena_result", "actor_id": "a", "request_id": "bridge-r1",
		"result": {"match_id": "m", "mode": "pvp", "winner_id": "a"}, "policy": {"coin_points_basis": "pre_result"}}
	var count := emissions.size()
	var revision := int(GameState.get_meta_runtime_summary().revision)
	check(GameState.dispatch_meta_command(command).ok, "arena settlement forwarded")
	check(emissions.size() == count + 1 and emissions.back().revision == revision + 1, "arena emits on mutation")
	check(GameState.dispatch_meta_command(command).reason == "unchanged", "arena replay successful noop")
	check(emissions.size() == count + 1, "arena replay silent")

func _roles_and_resets() -> void:
	var old := GameState.get_meta_runtime_controller()
	var count := emissions.size()
	var bytes := JSON.stringify(GameState.to_dict(), "  ")
	GameState.reset_meta_runtime_controller("client")
	check(GameState.get_meta_runtime_controller() != old, "reset recreates instance")
	check(GameState.get_meta_runtime_summary().role == "client", "reset client role")
	for type in ["equip_appearance", "equip_companions", "record_quest_progress", "record_arena_result", "set_clan_selection"]:
		var result := GameState.dispatch_meta_command({"type": type})
		check(not result.ok and result.reason == "authority_required", "client fail-closed " + type)
		check(GameState.get_meta_runtime_summary().revision == 0, "client revision unchanged " + type)
	check(emissions.size() == count, "client rejection and reset silent")
	check(JSON.stringify(GameState.to_dict(), "  ") == bytes, "role reset preserves profile bytes")
	GameState.reset_meta_runtime_controller("invalid")
	check(GameState.get_meta_runtime_summary().role == "client", "unknown role fails closed")
	_reject({"type": "equip_appearance", "slots": {}}, "invalid role")
	GameState.reset_meta_runtime_controller("host")
	check(GameState.get_meta_runtime_summary().role == "host", "host role supported")
	check(GameState.dispatch_meta_command({"type": "equip_companions", "mount_id": Content.get_all_mounts()[0].id, "pet_id": null}).ok, "host mutation accepted")
	check(emissions.size() == count + 1, "host mutation emits once")
	old = GameState.get_meta_runtime_controller()
	GameState.reset_profile()
	check(GameState.get_meta_runtime_controller() != old, "full reset recreates facade")
	check(GameState.get_meta_runtime_summary().role == "offline" and GameState.get_meta_runtime_summary().revision == 0, "full reset restores offline defaults")
	check(emissions.size() == count + 1, "full reset does not emit command update")


func _audio_command(command: Dictionary, cue: String, reason: String = "applied") -> Dictionary:
	var audio := get_node("/root/ThsAudioService")
	var history: Array = audio.get_dispatch_history()
	var original := command.duplicate(true)
	var profile := JSON.stringify(GameState.to_dict(), "  ")
	var snapshot := _snapshot_bytes()
	var result := GameState.dispatch_meta_command(command)
	check(result.reason == reason, "audio command reason " + command.type + ": " + reason)
	var after: Array = audio.get_dispatch_history()
	check(after.size() == history.size() + (0 if cue.is_empty() else 1), "exact audio count " + command.type)
	if not cue.is_empty():
		check(str(after.back().sound_id) == cue, "mapped cue " + command.type + ": " + cue)
	check(command == original, "audio leaves input detached " + command.type)
	check(JSON.stringify(GameState.to_dict(), "  ") == profile, "audio profile bytes invariant " + command.type)
	check(_snapshot_bytes() == snapshot, "audio v8 snapshot bytes invariant " + command.type)
	return result


func _audio_dispatch() -> void:
	var audio := get_node("/root/ThsAudioService")
	var playback: bool = audio.playback_enabled
	audio.playback_enabled = false
	audio.clear_dispatch_history()
	GameState.reset_meta_runtime_controller()
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "audio retains v8 save and protocol")
	var card := {"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20.5}}}
	_audio_command(card, "upgrade")
	_audio_command(card, "", "unchanged")
	_audio_command({"type": "unequip_gear_slot", "slot": "hair"}, "upgrade")
	_audio_command({"type": "unequip_gear_slot", "slot": "hair"}, "", "empty_or_unknown_slot")
	_audio_command({"type": "equip_companions", "mount_id": Content.get_all_mounts()[0].id, "pet_id": null}, "upgrade")
	_audio_command({"type": "equip_appearance", "slots": {"body": Runtime.Appearance.get_skins_by_section("body")[0].id}}, "upgrade")
	var clan := {"type": "set_clan_selection", "selection": {"entity_name": Runtime.Clan.get_entities()[0].name, "role": "Leader"}}
	_audio_command(clan, "button_click")
	_audio_command(clan, "", "unchanged")
	_audio_command({"type": "activate_guard"}, "upgrade")
	var count: int = audio.get_dispatch_history().size()
	var failed := GameState.dispatch_meta_command({"type": "activate_guard"})
	check(not failed.ok and audio.get_dispatch_history().size() == count, "guard cooldown failure silent")
	_audio_command({"type": "start_dig", "zone_id": "snow", "duration_sec": 2.0}, "attack")
	_audio_command({"type": "tick_dig", "delta_sec": 0}, "", "unchanged")
	var progress := _audio_command({"type": "tick_dig", "delta_sec": 0.5}, "")
	check(not progress.has("dig") and GameState.get_meta_runtime_summary().dig.channeling, "partial dig context stays local")
	var completed := _audio_command({"type": "tick_dig", "delta_sec": 100, "rng_seed": 77}, "loot_pickup")
	check(not completed.has("dig") and GameState.get_meta_runtime_summary().dig.completed, "completion context not leaked into result")
	_audio_command({"type": "tick_dig", "delta_sec": 100}, "", "unchanged")
	_audio_command({"type": "interrupt_dig"}, "", "unchanged")
	_audio_command({"type": "start_dig", "zone_id": "greenwood"}, "attack")
	_audio_command({"type": "interrupt_dig"}, "button_click")
	_audio_command({"type": "interrupt_dig"}, "", "unchanged")
	count = audio.get_dispatch_history().size()
	GameState.reset_meta_runtime_controller()
	_arena()
	check(audio.get_dispatch_history().size() == count + 1, "arena applied once, replay audio silent")
	check(str(audio.get_dispatch_history().back().sound_id) == "loot_pickup", "arena mapped cue")
	for command in [{"type": "unknown"}, {"type": "equip_gear_card", "card": {}}, {"type": "start_dig", "zone_id": "missing"}]:
		count = audio.get_dispatch_history().size()
		_reject(command, "audio invalid " + command.type)
		check(audio.get_dispatch_history().size() == count, "failed command audio silent " + command.type)
	GameState.reset_meta_runtime_controller("client")
	for type in ["equip_gear_card", "unequip_gear_slot", "equip_companions", "equip_appearance", "activate_guard", "start_dig", "tick_dig", "interrupt_dig", "set_clan_selection", "record_arena_result"]:
		_audio_command({"type": type}, "", "authority_required")
	# The autoload is optional: exercise a real mutation while its path is absent.
	GameState.reset_meta_runtime_controller()
	count = audio.get_dispatch_history().size()
	audio.name = "T077AudioTemporarilyUnavailable"
	var snapshot := _snapshot_bytes()
	var missing := GameState.dispatch_meta_command(card)
	check(missing.ok and missing.reason == "applied", "absent audio service never blocks mutation")
	check(_snapshot_bytes() == snapshot, "absent service preserves snapshot bytes")
	audio.name = "ThsAudioService"
	check(audio.get_dispatch_history().size() == count, "absent service produces no dispatch")
	audio.playback_enabled = playback
	GameState.reset_meta_runtime_controller()
