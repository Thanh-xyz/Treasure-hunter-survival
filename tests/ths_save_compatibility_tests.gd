extends Node
## T031: non-interference, NOT a new persistence contract for transient THS data.
## Run with isolated XDG_DATA_HOME/XDG_CONFIG_HOME; never use a real profile.
## Every declared public API is swept (including new APIs on future runs). Typed
## empty/boundary arguments cover rejection/no-op paths; explicit fixtures below
## also exercise successful lookups, reducers, authority plans and audio events.
const Content = preload("res://sense/globals/ths_content_database.gd")
const Viking = preload("res://sense/systems/viking/ths_viking_service.gd")
const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Events = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Catalog = preload("res://sense/systems/collections/ths_collections_artifacts_service.gd")
const Combat = preload("res://sense/systems/combat/ths_combat_drop_service.gd")
const Companions = preload("res://sense/systems/companions/ths_companions_service.gd")
const Economy = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const Authority = preload("res://sense/systems/lan/ths_lan_meta_authority.gd")
const Audio = preload("res://sense/globals/audio_service.gd")
const World = preload("res://sense/systems/world/ths_world_progression_service.gd")
const Crafting = preload("res://sense/systems/crafting/ths_crafting_upgrade_service.gd")
const Status = preload("res://sense/systems/combat/ths_status_combat_rules_service.gd")
const Appearance = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const GearProgression = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const Progression = preload("res://sense/systems/progression/ths_leaderboards_progression_service.gd")
const MetaRuntime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const SpriteCatalog = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const Encounter = preload("res://sense/systems/combat/ths_encounter_drop_bridge.gd")
const GearTransaction = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
const GuardDig = preload("res://sense/systems/combat/ths_guard_dig_action_service.gd")
const Envelope = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")
const SessionBridge = preload("res://sense/systems/lan/ths_lan_host_session_bridge.gd")
const AppearanceBridge = preload("res://sense/systems/player/ths_player_appearance_bridge.gd")
const StatsBridge = preload("res://sense/systems/player/ths_player_stats_bridge.gd")
const AudioBridge = preload("res://sense/systems/audio/ths_audio_event_bridge.gd")
const Lan = preload("res://sense/network/lan_session.gd")
const ZoneBridge = preload("res://sense/systems/world/ths_overworld_zone_bridge.gd")
const VikingBridge = preload("res://sense/systems/viking/ths_viking_shop_bridge.gd")
const WarBridge = preload("res://sense/systems/final_war/ths_final_war_presentation_bridge.gd")
const CollectionsBridge = preload("res://sense/systems/collections/ths_collections_artifacts_bridge.gd")
const SAVE_PATH := "user://saves/ths_compatibility_t031.json"
const SAVE_KEYS := ["hp", "inventory", "lost_and_found", "migration_log", "pending_claim", "profile", "quests", "saved_at", "version"]
var failures := 0
var assertions := 0
var api_count := 0
var round_trips := 0
var player: StubPlayer
var baseline: Dictionary

class StubPlayer:
	extends Node
	var inventory := InventoryData.new()
	var stats: CharacterStats
	func get_inventory() -> InventoryData:
		return inventory

func _ready() -> void:
	# Set before any reset/signal: all explicit writes use this test-only filename.
	SaveService.enabled = false
	SaveService.set_process(false)
	SaveService.SAVE_PATH = SAVE_PATH
	SaveService.delete_save()
	player = StubPlayer.new()
	player.add_to_group("player")
	add_child(player)
	check(SaveService.SAVE_VERSION == 8, "SAVE_VERSION == 8")
	check(LanSession.PROTOCOL_VERSION == 8, "PROTOCOL_VERSION == 8")
	check(_t081_poison_arrays(), "T081 typed/untyped poison helper regression")
	var audio := get_node_or_null("/root/ThsAudioService") as Audio
	check(audio != null, "real ThsAudioService autoload active")
	if audio == null:
		_finish()
		return
	SaveService.enabled = true
	_seed()
	baseline = _canonical(SaveService.build_snapshot())
	check(not baseline.inventory.equipment.weapon.is_empty(), "nonempty socketed equipment fixture")
	check(not baseline.profile.pets.is_empty() and not baseline.profile.mounts.is_empty(), "nonempty pet/mount fixtures")
	check(not baseline.quests.is_empty() and not baseline.inventory.slots.is_empty(), "nonempty quest/bag fixtures")
	_round_trip("baseline")
	for script: Script in [Content, Viking, Clan, War, Arena, Events, Catalog, Combat, Companions, Economy, Authority]:
		check(_sweep(script, script) == true, "API sweep reached end: " + script.resource_path)
	check(_sweep(Audio, audio) == true, "audio sweep reached end")
	check(_success_paths(audio) == true, "success-path group reached end")
	check(_expanded_services() == true, "T042 four-service group reached end")
	check(_t049_services() == true, "T049 four-service save-compatibility group reached end")
	check(_t054_schedule() == true, "T054 schedule JSON/save compatibility group reached end")
	check(_t060_bridges() == true, "T060 encounter/gear/facade compatibility group reached end")
	check(_t068_sweeps() == true, "T068 fast transient service sweeps reached end")
	check(_t074_sweeps() == true, "T074 appearance/LanSession fast sweeps reached end")
	check(_t078_sweeps() == true, "T078 stats/audio fast sweeps reached end")
	check(_t087_sweeps() == true, "T087 zone/Viking fast sweeps reached end")
	check(_t090_sweeps() == true, "T090 Final War fast sweep reached end")
	check(_t093_sweeps() == true, "T093 Collections/host-local fast sweep reached end")
	check(_corruption(audio) == true, "corruption group reached end")
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "v8 constants unchanged after all calls")
	_finish()

func _seed() -> void:
	# Existing migration fixture supplies real equipment IDs/sockets, bag and quest
	# progress. Normalize ONCE before the v8 baseline, not after each probe.
	_write(SAVE_PATH, FileAccess.get_file_as_string("res://tests/fixtures/saves/v6_stones_and_heroes.json"))
	check(SaveService.load_game(), "seed existing fixture")
	GameState.mounts = {"dust_pony": {"skin": 0, "skins": [0]}}
	GameState.active_mount = "dust_pony"
	check(SaveService.save_game(), "seed v8 save")
	check(SaveService.load_game(), "normalize v8 companion defaults")
	check(SaveService.save_game(), "seed canonical v8 save")

func _canonical(data: Dictionary) -> Dictionary:
	# saved_at is the sole intentional volatile field. No payload keys are removed.
	var copy: Dictionary = JSON.parse_string(JSON.stringify(data))
	copy.erase("saved_at")
	return copy

func _json(value: Variant) -> String:
	# JSON numbers load as floats. Compare serialized semantics, not int-vs-float
	# formatting differences between an in-memory snapshot and parsed disk JSON.
	return JSON.stringify(JSON.parse_string(JSON.stringify(value)), "", true)

func _verify(data: Dictionary, label: String) -> void:
	var keys := data.keys()
	keys.sort()
	check(keys == SAVE_KEYS, label + ": exact serialized top-level keys")
	check(data.get("version") == 8, label + ": serialized version 8")
	check(data.get("saved_at") is float or data.get("saved_at") is int, label + ": timestamp retained")
	check(_json(_canonical(data)) == _json(baseline), label + ": full payload structurally identical")
	for key in ["inventory", "quests", "profile", "pending_claim", "lost_and_found", "migration_log"]:
		check(_json(data.get(key)) == _json(baseline.get(key)), label + ": canonical bytes " + key)
	# Explicit equipment + companion assertions make these critical subtrees visible.
	check(_json(data.get("inventory", {}).get("equipment")) == _json(baseline.inventory.equipment), label + ": equipment/sockets unchanged")
	for key in ["pets", "mounts", "active_pet", "active_mount"]:
		check(_json(data.get("profile", {}).get(key)) == _json(baseline.profile.get(key)), label + ": companion " + key)

func _round_trip(label: String) -> void:
	_verify(SaveService.build_snapshot(), label + " live before save")
	var previous := FileAccess.get_file_as_string(SAVE_PATH)
	check(SaveService.save_game(), label + ": save")
	check(FileAccess.get_file_as_string(SAVE_PATH + ".bak") == previous, label + ": exact previous-good backup rotation")
	check(not FileAccess.file_exists(SAVE_PATH + ".tmp"), label + ": atomic write leaves no temporary file")
	var raw := FileAccess.get_file_as_string(SAVE_PATH)
	var parsed: Variant = JSON.parse_string(raw)
	check(parsed is Dictionary, label + ": saved JSON parses")
	if not parsed is Dictionary:
		return
	_verify(parsed, label + " on disk")
	# Clear live state to prevent a no-op load from passing the comparison.
	GameState.reset_profile()
	QuestService.reset()
	SaveService.discard_pending_claim()
	player.inventory = InventoryData.new()
	check(_json(_canonical(SaveService.build_snapshot())) != _json(baseline), label + ": reset sentinel differs")
	check(SaveService.load_game(), label + ": full load")
	_verify(SaveService.build_snapshot(), label + " after load")
	check(FileAccess.get_file_as_string(SAVE_PATH) == raw, label + ": load leaves disk byte-for-byte intact")
	round_trips += 1

func _probe(target: Object, method: StringName, args: Array, label: String) -> Variant:
	_round_trip(label + " before API")
	var raw := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	var result: Variant = target.callv(method, args)
	check(FileAccess.get_file_as_string(SAVE_PATH) == raw, label + ": API leaves primary bytes intact")
	check(FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, label + ": API leaves backup bytes intact")
	_round_trip(label + " after API")
	return result

func _sweep(script: Script, target: Object) -> bool:
	var count := 0
	for method: Dictionary in script.get_script_method_list():
		var method_name := str(method.name)
		if method_name.begins_with("_"):
			continue
		var args: Array = []
		var required: int = method.args.size() - method.default_args.size()
		for index in required:
			var type: int = method.args[index].type
			match type:
				TYPE_NIL: args.append(null)
				TYPE_BOOL: args.append(false)
				TYPE_INT: args.append(0)
				TYPE_FLOAT: args.append(0.0)
				TYPE_STRING: args.append("")
				TYPE_STRING_NAME: args.append(&"")
				TYPE_ARRAY: args.append([])
				TYPE_DICTIONARY: args.append({})
				TYPE_OBJECT: args.append(GameEvent)
				_:
					check(false, "add explicit fixture for " + method_name)
					return false
		_probe(target, method_name, args, script.resource_path.get_file() + "/" + method_name)
		count += 1
		api_count += 1
	check(count > 0, "public API discovery: " + script.resource_path)
	print("API coverage: %s = %d public methods" % [script.resource_path.get_file(), count])
	return true

## T049 additions: detached service values and transient runtime JSON portability;
## these services do not add fields to SaveService's v8 schema.
func _t049_services() -> bool:
	for script: Script in [GearProgression, Progression, MetaRuntime, SpriteCatalog]:
		var count := 0
		for method: Dictionary in script.get_script_method_list():
			if str(method.name).begins_with("_") or (int(method.flags) & METHOD_FLAG_STATIC) == 0:
				continue
			count += 1
		check(count > 0, "T049 public service API discovered: " + script.resource_path)
		print("API coverage: %s = %d public methods" % [script.resource_path.get_file(), count])
	var cards: Array = GearProgression.get_all_cards()
	check(not cards.is_empty(), "gear cards available")
	if cards.is_empty(): return false
	var card: Dictionary = {}
	for candidate: Dictionary in cards:
		if not GearProgression.get_card_stat_bounds(candidate.id).is_empty():
			card = candidate
			break
	check(not card.is_empty(), "gear card with source stat bounds available")
	if card.is_empty(): return false
	check(GearProgression.get_card(card.id) == card, "gear card lookup equals catalog row")
	check(not GearProgression.get_card_stat_bounds(card.id).is_empty(), "gear stat bounds available")
	var gear_copy := GearProgression.get_all_cards()
	var gear_before := gear_copy.duplicate(true)
	_poison(gear_copy)
	check(GearProgression.get_all_cards() == gear_before, "gear catalog deep-copy isolation")
	_json_fidelity(card, JSON.parse_string(JSON.stringify(card)), "gear card JSON")
	check(_json(card) == _json(JSON.parse_string(JSON.stringify(card))), "gear JSON round-trip")
	var boards := Progression.get_leaderboard_items()
	var titles := Progression.get_all_titles()
	var quests := Progression.get_all_quests()
	check(not boards.is_empty() and not titles.is_empty() and not quests.is_empty(), "progression catalogs present")
	var entries := Progression.rank_entries([{"id": "b", "score": 2}, {"id": "a", "score": 4}])
	check(entries.size() == 2 and entries[0].rank == 1 and entries[0].id == "a", "leaderboard rank entries")
	var quest: Dictionary = quests[0]
	var quest_eval := Progression.evaluate_quest_progress(quest.id, {})
	check(quest_eval.has("ready") and quest_eval.has("requirement"), "quest progress evaluation returns explicit status")
	var progression_data := {"leaderboards": boards, "titles": titles, "quests": quests, "rank_entries": entries, "quest": quest_eval}
	var progression_copy := progression_data.duplicate(true)
	_poison(progression_data)
	check(Progression.get_leaderboard_items() == progression_copy.leaderboards, "leaderboard deep-copy isolation")
	var mutable_boards := Progression.get_leaderboard_items()
	var mutable_titles := Progression.get_all_titles()
	var mutable_quests := Progression.get_all_quests()
	var expected_boards := mutable_boards.duplicate(true)
	var expected_titles := mutable_titles.duplicate(true)
	var expected_quests := mutable_quests.duplicate(true)
	_poison(mutable_boards)
	_poison(mutable_titles)
	_poison(mutable_quests)
	check(Progression.get_leaderboard_items() == expected_boards, "leaderboard catalog deep-copy isolation")
	check(Progression.get_all_titles() == expected_titles, "title catalog deep-copy isolation")
	check(Progression.get_all_quests() == expected_quests, "quest catalog deep-copy isolation")
	var parsed_progression: Variant = JSON.parse_string(JSON.stringify(progression_copy))
	check(parsed_progression is Dictionary and _json(parsed_progression) == _json(progression_copy), "progression catalogs JSON round-trip")
	var runtime := MetaRuntime.new()
	var initial: Dictionary = runtime.export_snapshot()
	var parsed: Variant = JSON.parse_string(JSON.stringify(initial))
	check(parsed is Dictionary and runtime.import_snapshot(parsed).ok, "runtime snapshot JSON imports")
	check(runtime.export_snapshot() == initial, "runtime exact initial state/revision fidelity")
	var client := MetaRuntime.new()
	check(client.import_snapshot({"role": "client"}).ok == false, "invalid snapshot rejected")
	var client_state := client.export_snapshot()
	client_state.role = "client"
	check(client.import_snapshot(client_state).ok, "client snapshot imports")
	var client_before := client.export_snapshot()
	var rejected := client.dispatch_command({"type": "set_vip_tier", "tier": null})
	check(not rejected.ok and client.export_snapshot() == client_before, "client fail-closed state and revision invariant")
	var rarity := SpriteCatalog.get_rarity_style(2)
	check(rarity.has("border_hex") and rarity.has("bg_hex") and not rarity.name.is_empty(), "sprite rarity style")
	var presentation := SpriteCatalog.get_card_presentation(card)
	check(not presentation.display_name.is_empty() and not presentation.equipment_label.is_empty(), "card presentation is non-empty")
	check(FileAccess.file_exists(presentation.icon_path) or ResourceLoader.exists(presentation.icon_path), "card presentation icon verified")
	check(SpriteCatalog.verify_all_icon_paths().missing.is_empty(), "all indexed sprite paths verified")
	var sprite_copy := presentation.duplicate(true)
	_poison(presentation)
	check(SpriteCatalog.get_card_presentation(card) == sprite_copy, "sprite presentation deep-copy isolation")
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "T049 leaves v8 contracts intact")
	_round_trip("T049 transient services leave v8 save unchanged")
	return true

func _t054_schedule() -> bool:
	var timers := Schedule.resolve_hud_event_timers(1798000000)
	var parsed: Variant = JSON.parse_string(JSON.stringify(timers))
	check(parsed is Dictionary and _json(parsed) == _json(timers), "T054 schedule JSON round-trip")
	var detached := timers.duplicate(true)
	_poison(timers)
	check(_json(Schedule.resolve_hud_event_timers(1798000000)) == _json(detached), "T054 schedule detached output")
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "T054 schedule leaves v8 invariant")
	_round_trip("T054 world schedule remains transient v8")
	return true

## T060 is additive: transient outputs must never extend the persisted v8 schema.
func _t060_bridges() -> bool:
	_detached_probe(Encounter, "resolve_encounter_context", ["snow", "Red Trex", 0.3])
	var drops: Dictionary = _detached_probe(Encounter, "resolve_encounter_drops", ["White Wolf", 77])
	check(drops.grants.is_empty() and drops.candidates[0].probability == null, "T060 candidates never become persisted grants")
	var death: Dictionary = _detached_probe(Encounter, "resolve_player_death_outcome", ["ash", 1, 3])
	check(death.gold_dropped == null and death.selected_item_slots == null, "T060 unpublished settlement survives JSON")
	# Synthetic rolls test arithmetic/serialization, not new balance values.
	var loadout := {"hair": {"id": 1, "rolled_stats": {"0": 10}, "metadata": {"tags": ["old"]}}}
	var card := {"id": 2, "rolled_stats": {"0": 15, "1": 2}, "metadata": {"tags": ["new"]}}
	var inputs := _json([loadout, card])
	var transaction: Dictionary = _probe(GearTransaction, "equip_card", [loadout, card], "T060 gear transaction")
	check(transaction.ok, "T060 gear transaction accepted")
	var encoded := _json(transaction)
	var parsed: Dictionary = JSON.parse_string(JSON.stringify(transaction))
	check(_json(parsed) == encoded, "T060 gear result JSON round-trip including numeric stat keys")
	check(_json(GearTransaction.compute_loadout_stats(parsed.loadout)) == _json(transaction.stats_after), "T060 JSON loadout retains stat semantics")
	_poison(transaction)
	check(_json([loadout, card]) == inputs, "T060 gear nested output isolated from inputs")
	check(_json(GearTransaction.equip_card(loadout, card)) == encoded, "T060 gear fresh result isolated")
	_round_trip("T060 gear remains transient")
	GameState.reset_meta_runtime_controller("offline")
	var command := {"type": "equip_appearance", "slots": {"hair": Appearance.get_skins_by_section("hair")[0].id}}
	var command_before := _json(command)
	var primary := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	var reply := GameState.dispatch_meta_command(command)
	check(reply.ok and reply.revision == 1, "T060 facade dispatch advances transient revision")
	_json_fidelity(reply, JSON.parse_string(JSON.stringify(reply)), "T060 facade reply JSON")
	var summary := GameState.get_meta_runtime_summary()
	_json_fidelity(summary, JSON.parse_string(JSON.stringify(summary)), "T060 facade summary JSON")
	var expected := _json(summary)
	_poison(reply)
	_poison(summary)
	check(_json(GameState.get_meta_runtime_summary()) == expected, "T060 facade reply/summary deeply detached")
	check(_json(command) == command_before, "T060 facade output mutation preserves command")
	_poison(command)
	check(_json(GameState.get_meta_runtime_summary()) == expected, "T060 facade retains no caller command aliases")
	check(FileAccess.get_file_as_string(SAVE_PATH) == primary and FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, "T060 facade leaves primary and backup byte-identical")
	_verify(SaveService.build_snapshot(), "T060 facade live v8 invariance")
	_round_trip("T060 facade command save/load")
	check(GameState.get_meta_runtime_summary().revision == 0, "T060 v8 load resets rather than persists transient revision")
	return true

func _success_paths(audio: Audio) -> bool:
	# Success-path source values come from existing catalogs, not invented balance.
	for spec: Array in [[Content, "get_item", Content.get_all_items()[0].id],
		[Combat, "get_mob", Combat.get_all_mobs()[0].name],
		[Companions, "get_mount", Companions.get_all_mounts()[0].id],
		[Economy, "get_item", Economy.get_all_items()[0].id],
		[Catalog, "get_collection", Catalog.get_all_collections()[0].id],
		[Events, "get_game_event", Events.get_all_game_events()[0].id],
		[Viking, "get_raid_structure", Viking.get_rules().viking_levels[0]]]:
		var found: Variant = _probe(spec[0], spec[1], [spec[2]], "successful " + spec[1])
		check(found is Dictionary and not found.is_empty(), "successful lookup " + spec[1])
	var recovered: Dictionary = _probe(Clan, "recover_royalty", [Clan.new_royalty_state(), 1.0], "Clan success")
	check(recovered.ok, "Clan reducer succeeds")
	var capture: Dictionary = _probe(War, "capture_fortress", ["qa-old", "qa-new", [], "Siege"], "War success")
	check(capture.ok, "War capture succeeds")
	var rules := Content.get_arena_rules()
	rules.event_schedules = Content.get_arena_event_schedules()
	var division: Dictionary = _probe(Arena, "division", [10, 150, rules], "Arena valid rules")
	check(division.ok, "Arena division succeeds")
	var intent := {"operation": "clan_create", "request_id": "t031-create", "expected_revision": 0}
	var host := {"is_host": true, "actor_id": "qa", "clan": {"day": int(Clan.get_rules().unlock_day),
		"diamonds": int(Clan.get_rules().creation_cost_diamonds), "has_clan": false}}
	var plan: Dictionary = _probe(Authority, "dispatch_intent", [Authority.new_state(), intent, host], "authority success")
	check(plan.ok and plan.code == "planned", "authority returns successful transient plan without live debit")
	var replay: Dictionary = _probe(Authority, "dispatch_intent", [plan.value.next_state, intent, host], "authority replay")
	check(replay.ok and replay.code == "replay", "authority replay remains transient")
	for event_id: StringName in Audio.EVENT_SOUNDS:
		var record: Dictionary = _probe(audio, "dispatch_event", [event_id], "audio " + str(event_id))
		check(record.get("event_id") == event_id, "real autoload dispatch " + str(event_id))
	audio.connect_game_events(GameEvent)
	audio.clear_dispatch_history()
	GameEvent.chest_opened.emit(1, Vector2.ZERO)
	check(audio.get_dispatch_history().size() == 1, "autoload bound to actual GameEvent")
	_round_trip("GameEvent audio dispatch")
	return true

func _corruption(audio: Audio) -> bool:
	# Three independent rejection classes, with and without a good v8 backup.
	var good := FileAccess.get_file_as_string(SAVE_PATH)
	var future: Dictionary = JSON.parse_string(good)
	future.version = 9
	var bad_type: Dictionary = JSON.parse_string(good)
	bad_type.inventory.gold = "invalid"
	for corrupt: String in ["{\"version\":8,", _json(future), _json(bad_type)]:
		SaveService.delete_save()
		_write(SAVE_PATH, corrupt)
		var before := _json(SaveService.build_snapshot())
		audio.dispatch_event(&"button_click")
		check(not SaveService.load_game(), "invalid save rejected without backup")
		# Ignore only the wall-clock field when comparing rejection side effects.
		check(_canonical(JSON.parse_string(before)) == _canonical(SaveService.build_snapshot()), "rejection leaves all live payloads intact")
		check(FileAccess.get_file_as_string(SAVE_PATH) == corrupt, "rejection leaves invalid bytes intact")
		_write(SAVE_PATH + ".bak", good)
		GameState.reset_profile()
		QuestService.reset()
		player.inventory = InventoryData.new()
		audio.dispatch_event(&"chest_opened")
		check(SaveService.load_game(), "invalid primary recovers valid .bak with autoload active")
		_verify(SaveService.build_snapshot(), "backup recovery")
		check(FileAccess.get_file_as_string(SAVE_PATH + ".bak") == good, "backup recovery leaves backup byte-identical")
		check(SaveService.save_game(), "save repairs corrupt primary")
		check(FileAccess.get_file_as_string(SAVE_PATH + ".bak") == good, "repair never overwrites last good backup")
		_round_trip("repaired primary")
	return true

## T042 additions deliberately leave the T031 groups/helpers unchanged.
func _expanded_services() -> bool:
	for script: Script in [World, Crafting, Status, Appearance]:
		var count := 0
		for method: Dictionary in script.get_script_method_list():
			if str(method.name).begins_with("_"):
				continue
			check((int(method.flags) & METHOD_FLAG_STATIC) != 0, "T042 public API is static: " + str(method.name))
			var args: Array = []
			for index in method.args.size() - method.default_args.size():
				match int(method.args[index].type):
					TYPE_NIL: args.append(null)
					TYPE_STRING: args.append("")
					TYPE_FLOAT: args.append(0.0)
					TYPE_DICTIONARY: args.append({})
					_:
						check(false, "T042 add fixture for new API: " + str(method.name))
						return false
			_detached_probe(script, method.name, args)
			api_count += 1
			count += 1
		check(count > 0, "T042 public discovery: " + script.resource_path)
		print("API coverage: %s = %d public methods" % [script.resource_path.get_file(), count])
	# Successful source-derived records supplement the reflective rejection sweep.
	var tiles: Dictionary = World.get_dig_tiles().tiles
	_detached_probe(World, "get_dig_tile", [tiles.keys()[0]])
	var tables: Dictionary = World.get_loot_tables().tables
	_detached_probe(World, "get_loot_table", [tables.keys()[0]])
	_detached_probe(World, "get_square_block", [World.get_objects().square_blocks[0].block_index])
	for zone: String in World.list_zones():
		_detached_probe(World, "get_death_penalty", [zone])
	_detached_probe(World, "zone_at", [0, 0])
	_detached_probe(World, "is_danger_at", [0, 0])
	_detached_probe(World, "is_danger_zone", [World.list_zones().back()])
	_detached_probe(Crafting, "get_equipment_template", [Crafting.get_all_equipment_templates()[0].id])
	var gem: Dictionary = Crafting.get_all_gems()[0]
	_detached_probe(Crafting, "get_gem", [gem.id])
	var gem_config: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(Crafting.GEMS_PATH))
	_detached_probe(Crafting, "can_fuse_gems", [gem.id, gem_config.fuse_cost])
	var balance := Crafting.get_equipment_balance()
	var cost: Dictionary = _detached_probe(Crafting, "preview_upgrade_cost", [balance.level.min, balance.rarity_multiplier.keys()[0]])
	check(not cost.is_empty() and cost.has("cost") and cost.cost == null and cost.resolved == false, "unpublished upgrade cost stays null, not zero")
	_detached_probe(Crafting, "preview_upgrade_multiplier", [balance.level.min])
	var null_tiers := 0
	for ingredient: Dictionary in Crafting.get_all_ingredients():
		if ingredient.get("tier") == null:
			var found: Dictionary = _detached_probe(Crafting, "get_ingredient", [ingredient.card_id])
			check(found.has("tier") and found.tier == null, "unpublished ingredient tier survives")
			null_tiers += 1
			break
	check(null_tiers > 0, "source contains unpublished tier fixture")
	_detached_probe(Crafting, "get_ingredients_by_tier", [1])
	_detached_probe(Crafting, "get_ingredient", [Crafting.get_all_ingredients()[0].card_id])
	_detached_probe(Status, "get_status", [Status.get_status_ids()[0]])
	var bosses: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(Status.LEGACY_BOSSES_PATH))
	var boss_id: String = bosses.bosses.keys()[0]
	_detached_probe(Status, "get_boss_definition", [boss_id])
	for phase: Dictionary in bosses.bosses[boss_id].phases:
		_detached_probe(Status, "resolve_boss_phase", [boss_id, float(phase.hp)])
	var ths: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(Status.THS_BOSSES_PATH))
	_detached_probe(Status, "get_boss_definition", [ths.major_bosses[0].id])
	_detached_probe(Status, "resolve_boss_phase", [ths.major_bosses[0].id, 1.0])
	_detached_probe(Status, "get_zone_spawn_rule", [World.list_zones()[0]])
	for section: String in ["body", "eyes", "face_hair", "hair"]:
		var skins: Array = _detached_probe(Appearance, "get_skins_by_section", [section])
		check(not skins.is_empty(), "source skin section " + section)
		if not skins.is_empty():
			_detached_probe(Appearance, "get_skin", [section, skins[0].id])
	for section: String in ["avatar_frames", "emojis"]:
		var cosmetics: Array = _detached_probe(Appearance, "get_cosmetics_by_section", [section])
		check(not cosmetics.is_empty(), "source cosmetic section " + section)
		if not cosmetics.is_empty():
			_detached_probe(Appearance, "get_cosmetic", [section, cosmetics[0].id])
	# Visual IDs are arbitrary descriptors, not invented gameplay stats/assets.
	var skin_id: Variant = Appearance.get_skins_by_section("hair")[0].id
	var slots := {"hair": {"id": skin_id, "descriptor": {"tints": [1, null, 0.5]}},
		"helmet": {"id": "qa-visual", "allow_hair": true}, "boots": skin_id}
	var layers: Dictionary = _detached_probe(Appearance, "resolve_paperdoll_layers", [slots])
	check(layers.hair_visible and layers.helmet_visible and layers.boots_visible, "paperdoll equipped descriptors exercised")
	check(layers.body == null and layers.eyes == null and layers.default_body and layers.default_eyes, "paperdoll null defaults retained")
	slots.helmet.allow_hair = false
	_detached_probe(Appearance, "resolve_paperdoll_layers", [slots])
	# Also reverse the alias direction: later caller-input mutation cannot alter output.
	var captured := Appearance.resolve_paperdoll_layers(slots)
	var captured_json := _json(captured)
	_poison(slots)
	check(_json(captured) == captured_json, "paperdoll output detached from later input mutation")
	_round_trip("T042 all 16 services exercised; migrated legacy profile lossless")
	return true

func _detached_probe(script: Script, method: StringName, args: Array) -> Variant:
	var label := "T042 " + script.resource_path.get_file() + "/" + str(method)
	var args_before := _json(args)
	var result: Variant = _probe(script, method, args, label)
	check(SaveService.SAVE_VERSION == 8, label + ": SAVE_VERSION invariant")
	check(LanSession.PROTOCOL_VERSION == 8, label + ": PROTOCOL_VERSION invariant")
	var parser := JSON.new()
	check(parser.parse(JSON.stringify(result)) == OK, label + ": returned JSON parses")
	_json_fidelity(result, parser.data, label)
	var expected := _json(result)
	var primary := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	_poison(result)
	check(_json(args) == args_before, label + ": output mutation leaves input intact")
	var fresh: Variant = script.callv(method, args)
	check(_json(fresh) == expected, label + ": fresh call detached from mutated result")
	check(FileAccess.get_file_as_string(SAVE_PATH) == primary, label + ": mutation/repeat leaves primary bytes intact")
	check(FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, label + ": mutation/repeat leaves backup bytes intact")
	_verify(SaveService.build_snapshot(), label + ": live profile after output mutation")
	_round_trip(label + " after output mutation")
	return fresh

func _json_fidelity(original: Variant, parsed: Variant, label: String) -> void:
	# Serialize only at the root, never at each child (T062 regression).
	check(_json(original) == _json(parsed), label + ": canonical JSON stability")
	_json_nodes(original, parsed, label)

func _json_nodes(original: Variant, parsed: Variant, label: String) -> void:
	# JSON intentionally normalizes int to float. Assert every numeric value, not
	# GDScript type identity; null, booleans and collection shapes remain exact.
	if original is Dictionary:
		check(parsed is Dictionary, label + ": dictionary shape")
		if not parsed is Dictionary:
			return
		check(original.size() == parsed.size(), label + ": all dictionary keys retained")
		for key: Variant in original:
			check((key is String or key is StringName) and parsed.has(str(key)), label + ": JSON string key retained")
			_json_nodes(original[key], parsed.get(key), label)
	elif original is Array:
		check(parsed is Array, label + ": array shape")
		if not parsed is Array:
			return
		check(original.size() == parsed.size(), label + ": array length")
		for index in mini(original.size(), parsed.size()):
			_json_nodes(original[index], parsed[index], label)
	elif original is int or original is float:
		check((parsed is int or parsed is float) and original == parsed, label + ": numeric value fidelity")
	else:
		check(typeof(original) == typeof(parsed) and original == parsed, label + ": scalar/null type and value fidelity")

## Each API is called once here: one root JSON comparison, linear alias mutation,
## byte checks per call; disk save/load once after the complete transient sweep.
func _t068_probe(target: Object, method: StringName, args: Array) -> Variant:
	var label := "T068 " + str(method)
	var inputs := _json(args)
	var primary := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	var result: Variant = target.callv(method, args)
	var value: Variant = result.get_summary() if result is RefCounted else result
	_json_fidelity(value, JSON.parse_string(JSON.stringify(value)), label)
	# Keep a detached copy for chained transitions, then poison the actual return.
	var detached: Variant = value.duplicate(true) if value is Dictionary or value is Array else value
	_poison(value)
	check(_json(args) == inputs, label + ": nested output mutation leaves inputs intact")
	if result is RefCounted:
		check(result.get_summary() == detached, label + ": summary detached from bridge")
	check(FileAccess.get_file_as_string(SAVE_PATH) == primary and FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, label + ": primary/backup unchanged")
	_verify(SaveService.build_snapshot(), label + ": live v8 invariant")
	api_count += 1
	return result if result is RefCounted else detached

func _t068_sweeps() -> bool:
	var guard: Dictionary = _t068_probe(GuardDig, "create_guard_state", [])
	guard["metadata"] = {"tags": [null, 0.5, true]}
	var active: Dictionary = _t068_probe(GuardDig, "activate_guard", [guard])
	check(active.ok and active.active and active.policy_source == GuardDig.POLICY, "T068 guard explicit provisional policy")
	_t068_probe(GuardDig, "tick_guard", [active, 1.0])
	var dig: Dictionary = _t068_probe(GuardDig, "create_dig_state", [])
	var started: Dictionary = _t068_probe(GuardDig, "start_dig", [dig, "greenwood"])
	var completed: Dictionary = _t068_probe(GuardDig, "tick_dig", [started, started.duration_sec, 68])
	check(completed.ok and completed.completed and completed.dig_metadata.grants.is_empty(), "T068 completed dig grants nothing")
	_t068_probe(GuardDig, "interrupt_dig", [started])
	_t068_probe(GuardDig, "start_dig", [dig, "unknown"])
	var host = _t068_probe(SessionBridge, "create_host", [])
	var client = _t068_probe(SessionBridge, "create_client", [2])
	_t068_probe(host, "get_summary", [])
	var initial: Dictionary = _t068_probe(host, "build_snapshot_broadcast", [])
	_t068_probe(client, "receive_host_snapshot_wire", [initial.wire_json])
	var command := {"type": "activate_guard"}
	var packed: Dictionary = _t068_probe(Envelope, "pack_intent_envelope", [command, 0, 2])
	_t068_probe(Envelope, "unpack_intent_envelope", [packed.wire_json, 2])
	var snapshot: Dictionary = _t068_probe(Envelope, "pack_snapshot_envelope", [MetaRuntime.create_default_state("host"), 0])
	_t068_probe(Envelope, "unpack_snapshot_envelope", [snapshot.wire_json])
	var intent: Dictionary = _t068_probe(client, "build_intent_wire", [command])
	var reply: Dictionary = _t068_probe(host, "receive_client_intent_wire", [2, intent.wire_json])
	check(reply.ok and reply.revision == 1, "T068 host commits transient command")
	_t068_probe(client, "receive_host_snapshot_wire", [reply.broadcast.wire_json])
	check(host.get_summary().meta_summary == client.get_summary().meta_summary, "T068 host/client facts converge")
	var replay: Dictionary = _t068_probe(host, "receive_client_intent_wire", [2, intent.wire_json])
	check(not replay.ok and replay.reason == "stale_seq", "T068 replay rejected without persistence")
	_round_trip("T068 all three services remain transient v8")
	return true

## T074: root-only JSON checks, O(N) in each complete returned payload. Never
## serialize children or perform a disk save/load per API; old groups unchanged.
func _t074_probe(target: Object, method: StringName, args: Array) -> Variant:
	var inputs := _json(args)
	var primary := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	var result: Variant = target.callv(method, args)
	var value: Variant = result.get_summary() if result is RefCounted else result
	var parsed: Variant = JSON.parse_string(JSON.stringify(value))
	check(_json(value) == _json(parsed), "T074 root JSON round-trip: " + str(method))
	var detached: Variant = value.duplicate(true) if value is Dictionary or value is Array else value
	_t074_poison(value)
	check(_json(args) == inputs, "T074 output detached from inputs: " + str(method))
	if result is RefCounted:
		check(result.get_summary() == detached, "T074 returned summary detached")
	check(FileAccess.get_file_as_string(SAVE_PATH) == primary and FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, "T074 primary/backup bytes invariant: " + str(method))
	api_count += 1
	return result if result is RefCounted else detached

func _t074_poison(value: Variant) -> void:
	# Preserve typed-array element contracts (e.g. verification missing: Array[String]).
	if value is Dictionary:
		for child: Variant in value.values():
			_t074_poison(child)
		value.clear()
		value["t074_mutated"] = true
	elif value is Array:
		for child: Variant in value:
			_t074_poison(child)
		value.clear()

func _t074_sweeps() -> bool:
	var appearance_methods := []
	var bridge_script: Script = AppearanceBridge
	for method: Dictionary in bridge_script.get_script_method_list():
		if not str(method.name).begins_with("_"):
			appearance_methods.append(str(method.name))
	appearance_methods.sort()
	check(appearance_methods == ["build_render_plan", "build_render_plan_from_runtime_summary", "verify_plan_textures"], "T074 all appearance public APIs covered")
	GameState.reset_meta_runtime_controller("offline")
	var command := {"type": "equip_appearance", "slots": {"hair": Appearance.get_skins_by_section("hair")[0].id}}
	var dispatched: Dictionary = _t074_probe(GameState, "dispatch_meta_command", [command])
	check(dispatched.ok and dispatched.revision == 1, "T074 facade equip succeeds")
	var summary: Dictionary = _t074_probe(GameState, "get_meta_runtime_summary", [])
	var direct: Dictionary = _t074_probe(AppearanceBridge, "build_render_plan", [summary.active_loadout])
	var plan: Dictionary = _t074_probe(AppearanceBridge, "build_render_plan_from_runtime_summary", [summary])
	check(plan == direct and plan.visibility.hair_visible, "T074 facade summary renders equipped hair")
	var verified: Dictionary = _t074_probe(AppearanceBridge, "verify_plan_textures", [plan])
	check(verified.ok and verified.checked > 0 and verified.missing.is_empty(), "T074 equipped textures verified non-vacuously")
	var host := Lan.new()
	var client := Lan.new()
	check(_t074_probe(host, "get_meta_session_bridge", []) == null, "T074 bridge disabled by default")
	check(_t074_probe(client, "handle_meta_snapshot_wire", ["{}"]).reason == "meta_bridge_not_initialized", "T074 disabled snapshot fails closed")
	var hb: RefCounted = _t074_probe(host, "init_meta_bridge_for_role", ["host"])
	var cb: RefCounted = _t074_probe(client, "init_meta_bridge_for_role", ["client", 2])
	check(_t074_probe(host, "get_meta_session_bridge", []) == hb, "T074 facade owns bridge")
	var initial: Dictionary = hb.build_snapshot_broadcast()
	check(_t074_probe(client, "handle_meta_snapshot_wire", [initial.wire_json]).ok, "T074 initial snapshot imports")
	var wire: Dictionary = cb.build_intent_wire(command)
	var reply: Dictionary = _t074_probe(host, "handle_meta_intent_wire", [2, wire.wire_json])
	check(reply.ok and reply.revision == 1, "T074 LanSession commits appearance")
	if reply.ok and reply.get("broadcast", {}).has("wire_json"):
		check(_t074_probe(client, "handle_meta_snapshot_wire", [reply.broadcast.wire_json]).ok, "T074 two-node round-trip")
	var host_summary: Dictionary = _t074_probe(host, "get_meta_bridge_summary", [])
	var client_summary: Dictionary = _t074_probe(client, "get_meta_bridge_summary", [])
	check(host_summary.meta_summary == client_summary.meta_summary, "T074 two-node facts converge")
	check(_t074_probe(host, "handle_meta_intent_wire", [2, wire.wire_json]).reason == "stale_seq", "T074 intent replay rejected")
	check(host.get_meta_bridge_summary() == host_summary, "T074 replay leaves state intact")
	for node in [host, client]:
		check(node.mode == Lan.Mode.OFFLINE and node.accepted_peers.is_empty() and not node.is_active(), "T074 opt-in preserves legacy transport state")
		_t074_probe(node, "reset_meta_session_bridge", [])
		check(node.get_meta_session_bridge() == null and node.get_meta_bridge_summary().is_empty(), "T074 reset disables bridge")
		node.free()
	print("API coverage: ths_player_appearance_bridge.gd = 3/3; LanSession opt-in meta facade = 6/6 public methods")
	check(SaveService.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T074 save/protocol constants invariant")
	_verify(SaveService.build_snapshot(), "T074 complete transient sweep v8 invariant")
	_round_trip("T074 appearance and LanSession remain transient v8")
	check(GameState.get_meta_runtime_summary().revision == 0, "T074 v8 load resets transient appearance")
	return true

## T078: constant-count root serialization and linear mutation per payload.
## No recursive JSON comparisons or per-API disk save/load. Object dependencies
## are bound in the callable, not serialized as part of the JSON input fixture.
func _t078_probe(query: Callable, inputs: Array) -> Variant:
	var before := _json(inputs)
	var primary := FileAccess.get_file_as_string(SAVE_PATH)
	var backup := FileAccess.get_file_as_string(SAVE_PATH + ".bak")
	var result: Variant = query.call()
	var parsed: Variant = JSON.parse_string(JSON.stringify(result))
	check(_json(result) == _json(parsed), "T078 root JSON fidelity: " + str(query))
	var detached: Variant = result.duplicate(true)
	_t074_poison(result)
	check(_json(inputs) == before, "T078 nested output mutation preserves inputs")
	check(_json(query.call()) == _json(detached), "T078 fresh output isolated")
	check(FileAccess.get_file_as_string(SAVE_PATH) == primary and FileAccess.get_file_as_string(SAVE_PATH + ".bak") == backup, "T078 API primary/backup byte invariance")
	api_count += 1
	return detached

func _t078_sweeps() -> bool:
	for spec: Array in [[StatsBridge, ["compute_effective_stats", "format_hud_stat_rows"]],
		[AudioBridge, ["dispatch_sfx", "dispatch_sfx_for_event", "resolve_cue_for_chest_receipt", "resolve_cue_for_command"]]]:
		var names := []
		var script: Script = spec[0]
		for method: Dictionary in script.get_script_method_list():
			if not str(method.name).begins_with("_"):
				names.append(str(method.name))
		names.sort()
		check(names == spec[1], "T078 exact public API coverage: " + script.resource_path)
	# Synthetic arithmetic fixtures, not published balance or inferred rolls.
	var base := {"max_hp": 100, "hp": 60, "atk": 10, "speed": 2.5}
	var summary := {"gear_stats": {"stats": {"0": 20, "1": 3, "9": 1.5}},
		"companions": {"stats": [{"statType": 1, "statDataType": 0, "statValueType": 0, "value": 2}]},
		"guard": {"formatted_timer": "00:00:05"}}
	var bundle: Dictionary = _t078_probe(StatsBridge.compute_effective_stats.bind(base, summary), [base, summary])
	check(bundle.effective_stats.max_hp == 120 and bundle.effective_stats.hp == 60 and bundle.effective_stats.atk == 15 and bundle.effective_stats.speed == 4, "T078 signed stat contributions without healing/unit conversion")
	check(bundle.power_formula_status == "unpublished_on_wiki", "T078 power remains unpublished")
	var rows: Array = _t078_probe(StatsBridge.format_hud_stat_rows.bind(bundle), [bundle])
	check(rows.size() == 8 and rows[0].text == "60/120" and rows[7].value == "00:00:05", "T078 eight HUD rows retain HP/timer")
	var captured := _json([bundle, rows])
	_t074_poison(base)
	_t074_poison(summary)
	check(_json([bundle, rows]) == captured, "T078 later input mutation preserves stats/rows")
	var command := {"type": "activate_guard"}
	var reply := {"ok": true, "reason": "applied"}
	var cue: Dictionary = _t078_probe(AudioBridge.resolve_cue_for_command.bind(command, reply), [command, reply])
	check(cue.should_play and cue.cue_id == "upgrade", "T078 applied command cue")
	var receipt := {"applied": {"gold": 1, "items": []}, "unapplied": [{"diamonds": 99}]}
	var chest: Dictionary = _t078_probe(AudioBridge.resolve_cue_for_chest_receipt.bind(receipt), [receipt])
	check(chest.should_play and chest.cue_id == "chest_open", "T078 applied receipt cue")
	var audio := Audio.new()
	audio.playback_enabled = false
	var dispatched: Dictionary = _t078_probe(AudioBridge.dispatch_sfx.bind(audio, cue), [cue])
	check(dispatched.dispatched and dispatched.cue_id == "upgrade", "T078 logical direct dispatch")
	var event: Dictionary = _t078_probe(AudioBridge.dispatch_sfx_for_event.bind(audio, "chest_opened"), ["chest_opened"])
	check(event.dispatched and event.cue_id == "chest_open", "T078 established event alias dispatch")
	var history := audio.get_dispatch_history()
	check(history.size() == 4, "T078 original/repeat probes each logically dispatch once")
	for record: Dictionary in history:
		check(not record.played, "T078 logical dispatch without playback")
	var count := history.size()
	check(not AudioBridge.dispatch_sfx(audio, {"should_play": false}).dispatched, "T078 suppressed cue")
	check(not AudioBridge.dispatch_sfx_for_event(audio, "unknown").dispatched, "T078 unknown event")
	check(audio.get_dispatch_history().size() == count, "T078 silent paths do not dispatch")
	audio.free()
	check(SaveService.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T078 save/protocol constants invariant")
	_verify(SaveService.build_snapshot(), "T078 complete stats/audio sweep live v8 invariant")
	_round_trip("T078 stats/audio remain transient v8")
	print("API coverage: ths_player_stats_bridge.gd = 2/2; ths_audio_event_bridge.gd = 4/4 public methods")
	return true

## T087 reuses constant-count root JSON probes and typed-safe linear mutation.
## Only one disk save/load after the entire new group; older groups unchanged.
func _t087_sweeps() -> bool:
	for spec: Array in [[ZoneBridge, ["evaluate_zone_transition", "resolve_zone_at_tile"]],
		[VikingBridge, ["get_viking_overview", "get_viking_presentation_cards", "verify_viking_icons"]]]:
		var names := []
		var script: Script = spec[0]
		for method: Dictionary in script.get_script_method_list():
			if not str(method.name).begins_with("_"): names.append(str(method.name))
		names.sort()
		check(names == spec[1], "T087 exact public API coverage: " + script.resource_path)
	var world := World.get_overworld()
	var previous := "village"
	for ring: Array in world.rings:
		var x := int(ring[1])
		var zone: Dictionary = _t078_probe(ZoneBridge.resolve_zone_at_tile.bind(x, 0), [x, 0])
		var transition: Dictionary = _t078_probe(ZoneBridge.evaluate_zone_transition.bind(previous, x, 0), [previous, x, 0])
		check(zone.zone_id == ring[0] and transition.current_zone == zone, "T087 ring resolution/transition agree")
		previous = zone.zone_id
	_t078_probe(ZoneBridge.resolve_zone_at_tile.bind(0, 0), [0, 0])
	_t078_probe(ZoneBridge.evaluate_zone_transition.bind(previous, 0, 0), [previous, 0, 0])
	var overview: Dictionary = _t078_probe(VikingBridge.get_viking_overview, [])
	var cards: Array = _t078_probe(VikingBridge.get_viking_presentation_cards, [])
	var icons: Dictionary = _t078_probe(VikingBridge.verify_viking_icons, [])
	check(overview.levels == Viking.get_rules().viking_levels and overview.entity_count == Viking.get_entities().size(), "T087 Viking source counts/levels")
	check(overview.unlock_requirements == null and overview.summon_scroll_cost == null, "T087 unpublished Viking fields remain null")
	check(cards.size() == overview.entity_count + 1 and icons.ok and icons.total == cards.size() and icons.missing.is_empty(), "T087 all Viking icons verified non-vacuously")
	check(SaveService.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T087 v8 constants invariant")
	_verify(SaveService.build_snapshot(), "T087 complete bridge sweep live v8 invariant")
	_round_trip("T087 zone/Viking bridges remain transient v8")
	print("API coverage: ths_overworld_zone_bridge.gd = 2/2; ths_viking_shop_bridge.gd = 3/3 public methods")
	return true

## Fixed-count root JSON passes and typed-safe O(N) mutation reuse T078.
## A single round-trip closes the whole group, not each API or child node.
func _t090_sweeps() -> bool:
	var names := []
	var script: Script = WarBridge
	for method: Dictionary in script.get_script_method_list():
		if not str(method.name).begins_with("_"): names.append(str(method.name))
	names.sort()
	check(names == ["get_final_war_cards", "get_final_war_overview", "verify_final_war_icons"], "T090 exact Final War public API coverage")
	var rules := War.get_rules()
	var overview: Dictionary = _t078_probe(WarBridge.get_final_war_overview, [])
	var cards: Array = _t078_probe(WarBridge.get_final_war_cards, [])
	var icons: Dictionary = _t078_probe(WarBridge.verify_final_war_icons, [])
	check(overview.rules == rules and overview.provenance == rules.provenance, "T090 exact rules/provenance retained")
	check(overview.phase_count == rules.phases.size() and overview.bracket_count == rules.rewards.size() and overview.tier_count == rules.rewards.size(), "T090 source phase/reward counts")
	check(overview.event_calendar == null and overview.schedule_status == War.UNKNOWN and overview.points_status == War.UNKNOWN and overview.reward_formula_status == War.UNKNOWN, "T090 unpublished values remain null/unknown")
	check(cards.size() == 5 + rules.phases.size() + rules.rewards.size() and icons.ok and icons.total == cards.size() and icons.missing.is_empty(), "T090 non-vacuous card/icon coverage")
	check(SaveService.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T090 v8 contracts unchanged")
	_verify(SaveService.build_snapshot(), "T090 Final War sweep live v8 invariant")
	_round_trip("T090 Final War presentation remains transient v8")
	print("API coverage: ths_final_war_presentation_bridge.gd = 3/3 public methods")
	return true

## Constant-count root JSON passes, typed-safe O(N) mutation and one group load.
func _t093_sweeps() -> bool:
	var names := []
	var script: Script = CollectionsBridge
	for method: Dictionary in script.get_script_method_list():
		if not str(method.name).begins_with("_"): names.append(str(method.name))
	names.sort()
	check(names == ["get_artifact_cards", "get_collection_cards_page", "get_collections_overview", "verify_collection_icons"], "T093 exact Collections public API coverage 4/4")
	var overview: Dictionary = _t078_probe(CollectionsBridge.get_collections_overview, [])
	var page: Dictionary = _t078_probe(CollectionsBridge.get_collection_cards_page.bind(1, maxi(1, overview.collection_count)), [1, maxi(1, overview.collection_count)])
	var artifacts: Array = _t078_probe(CollectionsBridge.get_artifact_cards, [])
	var icons: Dictionary = _t078_probe(CollectionsBridge.verify_collection_icons, [])
	check(overview.collection_count == Catalog.get_all_collections().size() and overview.artifact_count == Catalog.get_all_artifacts().size(), "T093 exact catalog counts")
	check(page.items.size() == overview.collection_count and artifacts.size() == overview.artifact_count and overview.source_status == "config_only", "T093 complete source-tagged payloads")
	check(icons.ok and icons.checked > 0 and icons.missing.is_empty(), "T093 non-vacuous unique icon verification")
	var host := Lan.new()
	var client := Lan.new()
	host.init_meta_bridge_for_role("host")
	client.init_meta_bridge_for_role("client", 2)
	var reply: Dictionary = _t074_probe(host, "dispatch_host_meta_command", [{"type": "activate_guard"}])
	check(reply.ok and reply.revision == 1 and client.handle_meta_snapshot_wire(reply.broadcast.wire_json).ok, "T093 host-local transient replication")
	check(host.get_meta_bridge_summary().meta_summary == client.get_meta_bridge_summary().meta_summary, "T093 host-local facts converge without save fields")
	host.free()
	client.free()
	check(SaveService.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T093 v8 contracts invariant")
	_verify(SaveService.build_snapshot(), "T093 complete sweep live v8 invariant")
	_round_trip("T093 Collections and host-local facade remain transient v8")
	print("API coverage: ths_collections_artifacts_bridge.gd = 4/4; dispatch_host_meta_command = 1/1 public methods")
	return true

func _poison(value: Variant) -> void:
	# Mutate nested containers BEFORE clearing the root to expose shallow copies.
	if value is Dictionary:
		for child: Variant in value.values():
			_poison(child)
		value.clear()
		value["t042_mutated"] = [null, {"sentinel": true}]
	elif value is Array:
		for child: Variant in value:
			_poison(child)
		# Keep nested mutation AND structural replacement, without asking Godot to
		# insert a Dictionary into (for example) an Array[String]. Unknown typed
		# containers still get cleared; never fabricate a scripted Object instance.
		var poison: Variant = {"__poison__": true}
		var append_poison := true
		if value.is_typed():
			match value.get_typed_builtin():
				TYPE_STRING: poison = "__poison__"
				TYPE_STRING_NAME: poison = &"__poison__"
				TYPE_INT: poison = -999999
				TYPE_FLOAT: poison = -999999.0
				TYPE_BOOL: poison = true
				TYPE_DICTIONARY: poison = {"__poison__": true}
				TYPE_ARRAY: poison = ["__poison__"]
				TYPE_OBJECT: poison = null
				_: append_poison = false
		value.clear()
		if append_poison:
			value.append(poison)

func _t081_poison_arrays() -> bool:
	var strings: Array[String] = []
	var names: Array[StringName] = [&"original"]
	var integers: Array[int] = [1]
	var floats: Array[float] = []
	var booleans: Array[bool] = [false]
	var nested := {"children": ["original"]}
	var dictionaries: Array[Dictionary] = [nested]
	var arrays: Array[Array] = []
	var objects: Array[Node] = []
	var untyped := []
	var fixtures := [strings, names, integers, floats, booleans, dictionaries, arrays, objects, untyped]
	var expected := ["__poison__", &"__poison__", -999999, -999999.0, true,
		{"__poison__": true}, ["__poison__"], null, {"__poison__": true}]
	for index in fixtures.size():
		var array: Array = fixtures[index]
		var builtin := array.get_typed_builtin()
		_poison(array)
		check(array.size() == 1 and array[0] == expected[index], "T081 compatible poison appended: " + str(index))
		check(array.get_typed_builtin() == builtin, "T081 array type retained: " + str(index))
	check(nested.has("t042_mutated") and not nested.has("children"), "T081 nested alias mutated before clearing typed root")
	return true

func _write(path: String, text: String) -> void:
	var file := FileAccess.open(path, FileAccess.WRITE)
	check(file != null, "open test file " + path)
	if file != null:
		file.store_string(text)
		file.close()

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _finish() -> void:
	SaveService.delete_save()
	SaveService.enabled = false
	print("ThsSaveCompatibilityTests: %d public APIs, %d round-trips, %d assertions, %d failures" % [api_count, round_trips, assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)
