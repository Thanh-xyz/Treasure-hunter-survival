extends Node
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
var failures := 0
var assertions := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func reject(runtime: RefCounted, command: Dictionary, label: String) -> void:
	var before: Dictionary = runtime.export_snapshot()
	var result: Dictionary = runtime.dispatch_command(command)
	check(not result.ok and result.reason is String and result.revision == before.revision, label)
	check(runtime.export_snapshot() == before, label + " atomic")

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer: child.stop()
	_lifecycle()
	_commands()
	_arena()
	_arena_session()
	_gear_guard()
	_additive_snapshots()
	_dig()
	_queries()
	print("ThsMetaRuntimeController: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _lifecycle() -> void:
	var runtime := Runtime.new()
	check(runtime.export_snapshot() == Runtime.create_default_state(), "default offline")
	check(Runtime.create_default_state("bad").role == "client", "unknown role fails closed")
	var snapshot := runtime.export_snapshot()
	snapshot.layers.body = 999
	check(runtime.export_snapshot().layers.body == null, "snapshot detached")
	var summary := runtime.get_state_summary()
	summary.layers.body = 999
	check(runtime.get_state_summary().layers.body == null, "summary detached")
	for bad in [{}, {"revision": 0}, {"x": Vector2.ZERO}]:
		check(not runtime.import_snapshot(bad).ok, "malformed rejected")
	check(runtime.export_snapshot() == Runtime.create_default_state(), "imports atomic")
	for field in Runtime.create_default_state():
		var bad := Runtime.create_default_state()
		bad[field] = []
		check(not runtime.import_snapshot(bad).ok, "bad field " + field)
	var json: Variant = JSON.parse_string(JSON.stringify(runtime.export_snapshot()))
	check(runtime.import_snapshot(json).ok, "default JSON import")
	check(runtime.export_snapshot() == Runtime.create_default_state(), "default JSON fidelity")
	for role in ["offline", "host", "client"]:
		var state := Runtime.create_default_state(role)
		check(runtime.import_snapshot(state).ok, "role import " + role)
		state.role = "tampered"
		check(runtime.export_snapshot().role == role, "import detached")
		var command := {"type": "equip_companions", "mount_id": Content.get_all_mounts()[0].id, "pet_id": null}
		if role == "client": reject(runtime, command, "client forbidden")
		else: check(runtime.dispatch_command(command).ok, "trusted role " + role)
		if role == "client":
			for kind in ["equip_appearance", "record_quest_progress", "record_arena_result", "set_clan_selection", "set_vip_tier"]:
				reject(runtime, {"type": kind}, "client rejects " + kind)

func _commands() -> void:
	var runtime := Runtime.new()
	var body: Variant = Runtime.Appearance.get_skins_by_section("body")[0].id
	var commands := [
		{"type": "equip_appearance", "slots": {"body": body}},
		{"type": "equip_companions", "mount_id": Content.get_all_mounts()[0].id, "pet_id": Content.get_all_pets()[0].id},
		{"type": "set_clan_selection", "selection": {"entity_name": Runtime.Clan.get_entities()[0].name, "role": "Leader"}}]
	# Choose an actual fixed non-stat objective; no guessed quest requirements.
	for quest: Dictionary in Runtime.Progression.get_all_quests():
		var evaluation := Runtime.Progression.evaluate_quest_progress(quest.id, {"count": 0, "level_index": 0})
		if evaluation.ready is bool:
			commands.append({"type": "record_quest_progress", "quest_id": quest.id,
				"progress": {"count": evaluation.target_count, "level_index": 0}})
			break
	check(commands.size() == 4, "resolved quest fixture")
	var expected := 0
	for command: Dictionary in commands:
		var input := command.duplicate(true)
		check(runtime.dispatch_command(command).ok, "happy " + command.type)
		expected += 1
		check(runtime.export_snapshot().revision == expected, "revision monotonic")
		check(command == input, "command immutable")
		check(runtime.dispatch_command(command).reason == "unchanged", "noop " + command.type)
		check(runtime.export_snapshot().revision == expected, "noop revision stable")
		var mirror := Runtime.new()
		check(mirror.import_snapshot(JSON.parse_string(JSON.stringify(runtime.export_snapshot()))).ok, "populated JSON import")
		check(mirror.export_snapshot() == runtime.export_snapshot(), "populated JSON fidelity")
		command.clear()
		check(runtime.export_snapshot() == mirror.export_snapshot(), "command detached")
	check(runtime.get_state_summary().quest_progress_counts.ready == 1, "quest readiness")
	check(runtime.export_snapshot().companions.stats == Runtime._numbers(Runtime.Companions.compute_companion_stats(
		runtime.export_snapshot().companions.mount_id, runtime.export_snapshot().companions.pet_id).stats), "published combined stats")
	check(runtime.dispatch_command({"type": "set_vip_tier", "tier": null}).reason == "unchanged", "VIP unknown reset noop")
	for command in [{"type": "equip_appearance", "slots": {}},
		{"type": "equip_companions", "mount_id": null, "pet_id": null},
		{"type": "set_clan_selection", "selection": {}}]:
		var revision: int = runtime.export_snapshot().revision
		check(runtime.dispatch_command(command).ok and runtime.export_snapshot().revision == revision + 1, "clear selection " + command.type)
	for command in [
		{}, {"type": "unknown"}, {"type": "equip_appearance", "slots": []},
		{"type": "equip_appearance", "slots": {"body": -1}},
		{"type": "equip_appearance", "slots": {"helmet": 1}},
		{"type": "equip_appearance", "slots": {"wrong": null}},
		{"type": "equip_appearance", "slots": {"body": {"id": 1}}},
		{"type": "equip_companions", "mount_id": -1, "pet_id": null},
		{"type": "equip_companions", "mount_id": null},
		{"type": "record_quest_progress", "quest_id": -1, "progress": {"count": 1}},
		{"type": "record_quest_progress", "quest_id": 1, "progress": {"count": -1}},
		{"type": "record_quest_progress", "progress": []},
		{"type": "record_arena_result", "result": []},
		{"type": "set_clan_selection", "selection": {"entity_name": "unknown", "role": "Leader"}},
		{"type": "set_clan_selection", "selection": {"entity_name": "unknown", "role": "Elder"}},
		{"type": "set_vip_tier", "tier": 1}, {"type": "set_vip_tier"},
		{"type": "set_vip_tier", "tier": null, "grant": 99},
		{"type": "equip_companions", "mount_id": NAN, "pet_id": null}]:
		reject(runtime, command, "invalid " + str(command.get("type")))
	var before := runtime.export_snapshot()
	for key in ["layers", "companions", "quests", "vip", "clan"]:
		var bad := before.duplicate(true)
		bad[key]["corrupt"] = true
		check(not runtime.import_snapshot(bad).ok and runtime.export_snapshot() == before, "derived corruption " + key)
	var capped := before.duplicate(true)
	capped.revision = Runtime.Authority.MAX_REVISION
	check(runtime.import_snapshot(capped).ok, "revision boundary import")
	reject(runtime, {"type": "set_clan_selection", "selection": {}}, "revision exhausted")

func _battle() -> Dictionary:
	var p := {"player_points": 10, "arena_coin": 0, "season_matches": 0,
		"diamonds": 0, "power": 150, "alive": true, "in_zone": true,
		"achievement_eligible": false, "achievement_claimed": false}
	return {"season_id": "test-season", "phase_id": "phase_1", "revision": 0,
		"players": {"a": p.duplicate(true), "b": p.duplicate(true)}, "clans": {}, "tickets": {},
		"matches": {"m": {"match_id": "m", "season_id": "test-season", "phase_id": "phase_1", "mode": "pvp",
		"sides": [{"id": "a", "participants": ["a"]}, {"id": "b", "participants": ["b"]}]}},
		"registration_receipts": {}, "settlement_receipts": {}, "phase_reward_receipts": {}}

func _arena() -> void:
	for role in ["offline", "host", "client"]:
		var runtime := Runtime.new()
		var snapshot := Runtime.create_default_state(role)
		snapshot.authority.arena = _battle()
		check(runtime.import_snapshot(JSON.parse_string(JSON.stringify(snapshot))).ok, "arena JSON seed")
		var command := {"type": "record_arena_result", "actor_id": "a", "request_id": "r1",
			"result": {"match_id": "m", "mode": "pvp", "winner_id": "a"}, "policy": {"coin_points_basis": "pre_result"}}
		if role == "client":
			reject(runtime, command, "client cannot settle")
			continue
		var invalid := command.duplicate(true)
		invalid.policy = {}
		reject(runtime, invalid, "unpublished basis needs host policy")
		invalid = command.duplicate(true)
		invalid.result.winner_id = "intruder"
		reject(runtime, invalid, "invalid arena winner")
		invalid = command.duplicate(true)
		invalid.actor_id = ""
		reject(runtime, invalid, "authority actor guard")
		check(runtime.dispatch_command(command).ok, "settle " + role)
		var after := runtime.export_snapshot()
		if after.revision != 1: continue
		check(after.revision == 1 and after.authority.revision == 1, "settlement revisions")
		check(after.authority.arena.players.a.player_points == 12 and after.authority.arena.players.b.player_points == 8, "published scoring")
		check(after.authority.arena.players.a.arena_coin == 2 and after.authority.arena.players.b.arena_coin == 1, "published coins")
		check(runtime.dispatch_command(command).reason == "unchanged" and runtime.export_snapshot() == after, "settlement replay")
		var mirror := Runtime.new()
		check(mirror.import_snapshot(JSON.parse_string(JSON.stringify(after))).ok, "receipts JSON roundtrip")
		check(mirror.dispatch_command(command).reason == "unchanged", "restored replay")
		var invalid_snapshot := after.duplicate(true)
		invalid_snapshot.authority.arena.settlement_receipts.values()[0].result = []
		check(not runtime.import_snapshot(invalid_snapshot).ok and runtime.export_snapshot() == after, "malformed receipt rejected atomically")
		command.result.winner_id = "b"
		reject(runtime, command, "receipt conflict")

func _session_result(runtime: RefCounted, outcome: String, request_id: String) -> Dictionary:
	var summary: Dictionary = runtime.get_state_summary().arena
	var battle: Dictionary = summary.matches[summary.match_id]
	return {"type": "record_arena_result", "actor_id": summary.actor_id, "request_id": request_id,
		"result": {"match_id": summary.match_id, "mode": battle.mode,
			"winner_id": "" if outcome == "draw" else (summary.actor_id if outcome == "win" else battle.sides[1].id)},
		"policy": {"coin_points_basis": "pre_result"}}

func _arena_envelope(runtime: RefCounted) -> void:
	var codec = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")
	var before: Dictionary = runtime.export_snapshot()
	check(Runtime.Authority._json(before), "arena session all string keys")
	var packed: Dictionary = codec.pack_snapshot_envelope(before, int(before.revision))
	check(packed.ok, "arena session envelope pack")
	if not packed.ok: return
	var unpacked: Dictionary = codec.unpack_snapshot_envelope(packed.wire_json)
	check(unpacked.ok, "arena session envelope unpack")
	if not unpacked.ok: return
	var mirror := Runtime.new()
	check(mirror.import_snapshot(unpacked.snapshot).ok, "arena session envelope import")
	check(mirror.export_snapshot() == before, "arena session envelope facts identical")
	check(mirror.get_state_summary() == runtime.get_state_summary(), "arena session envelope summary identical")
	check(mirror.import_snapshot(JSON.parse_string(JSON.stringify(before))).ok, "arena session ordinary JSON import")
	check(mirror.export_snapshot() == before, "arena session ordinary JSON facts identical")

func _arena_session() -> void:
	for role in ["offline", "host", "client"]:
		var runtime := Runtime.new()
		check(runtime.import_snapshot(Runtime.create_default_state(role)).ok, "arena session role")
		var empty: Dictionary = runtime.get_state_summary().arena
		check(empty.actor_id == "" and empty.score == 0 and not empty.match_active, "arena empty UI defaults")
		if role == "client":
			reject(runtime, {"type": "start_arena_match"}, "client cannot start arena")
			continue
		for bad in [{"actor_id": ""}, {"actor_id": 1}, {"actor_id": "x".repeat(129)},
			{"mode": "invalid"}, {"mode": null}, {"division": 0}, {"division": 3},
			{"division": 1.0}, {"division": true}, {"division": "1"}, {"extra": true}]:
			bad["type"] = "start_arena_match"
			reject(runtime, bad, "arena invalid start")
		var expected_score := 10
		var wins := 0
		var losses := 0
		var draws := 0
		var prior_ids := []
		var replay_commands := []
		for outcome: String in ["win", "loss", "draw"]:
			var revision: int = runtime.export_snapshot().revision
			var start := {"type": "start_arena_match"}
			var result: Dictionary = runtime.dispatch_command(start)
			check(result.ok and result.revision == revision + 1, "arena start revision once")
			check(start == {"type": "start_arena_match"}, "arena start input unchanged")
			var summary: Dictionary = runtime.get_state_summary().arena
			check(summary.actor_id == "local_player" and summary.match_active, "arena default actor active")
			check(summary.score == expected_score and summary.wins == wins and summary.losses == losses and summary.draws == draws, "arena start preserves cumulative scoreboard")
			check(summary.match_id not in prior_ids, "arena fresh deterministic match identity")
			prior_ids.append(summary.match_id)
			check(runtime.export_snapshot().authority.revision == revision + 1, "arena start authority revision")
			reject(runtime, start, "arena already active atomic")
			_arena_envelope(runtime)
			var command := _session_result(runtime, outcome, "session_" + outcome)
			check(runtime.dispatch_command(command).revision == revision + 2, "arena session settle revision once")
			match outcome:
				"win":
					wins += 1
					expected_score += 2
				"loss":
					losses += 1
					expected_score -= 2
				"draw": draws += 1
			summary = runtime.get_state_summary().arena
			check(not summary.match_active and summary.score == expected_score, "arena settled score inactive")
			check(summary.wins == wins and summary.losses == losses and summary.draws == draws, "arena settled cumulative counts")
			var before: Dictionary = runtime.export_snapshot()
			replay_commands.append(command)
			for replay: Dictionary in replay_commands:
				check(runtime.dispatch_command(replay).reason == "unchanged" and runtime.export_snapshot() == before, "arena old and current settlement replay idempotent")
			summary.players.clear()
			summary["wins"] = 999
			check(runtime.export_snapshot() == before and runtime.get_state_summary().arena.wins == wins, "arena summary detached deeply")
			_arena_envelope(runtime)
	# Clan has the published zero floor; PvP's published floor is 1, not 0.
	var clan := Runtime.new()
	for outcome: String in ["loss", "win", "loss", "loss"]:
		check(clan.dispatch_command({"type": "start_arena_match", "actor_id": "chief", "mode": "clan", "division": 2}).ok, "clan session starts")
		check(clan.dispatch_command(_session_result(clan, outcome, str(clan.export_snapshot().revision))).ok, "clan session settles")
		check(clan.get_state_summary().arena.score >= 0, "clan score never negative")
	check(clan.get_state_summary().arena.score == 0 and clan.get_state_summary().arena.losses == 3, "clan score floor exactly zero")
	_arena_envelope(clan)
	var pvp_floor := Runtime.new()
	for index in range(5):
		check(pvp_floor.dispatch_command({"type": "start_arena_match"}).ok, "pvp floor start")
		check(pvp_floor.dispatch_command(_session_result(pvp_floor, "loss", "floor_%d" % index)).ok, "pvp floor loss")
	check(pvp_floor.get_state_summary().arena.score == 1 and pvp_floor.get_state_summary().arena.losses == 5, "pvp published elimination floor one")
	reject(pvp_floor, {"type": "start_arena_match"}, "eliminated pvp actor cannot silently reset points")
	_arena_envelope(pvp_floor)
	# Import pre-session cumulative facts, then start without rewriting that actor.
	var seeded := Runtime.new()
	var seed_state := Runtime.create_default_state()
	seed_state.authority.arena = _battle()
	check(seeded.import_snapshot(seed_state).ok, "pre-session arena import")
	var old_actor: Dictionary = seeded.export_snapshot().authority.arena.players.a
	check(seeded.dispatch_command({"type": "start_arena_match", "actor_id": "a"}).ok, "existing actor starts")
	check(seeded.export_snapshot().authority.arena.players.a == old_actor, "existing cumulative actor facts preserved")
	check(seeded.dispatch_command(_session_result(seeded, "win", "existing_win")).ok, "existing actor win")
	check(seeded.dispatch_command({"type": "start_arena_match", "actor_id": "new_actor"}).ok, "second actor starts")
	check(seeded.get_state_summary().arena.wins == 0, "second actor counters independent")
	check(seeded.dispatch_command(_session_result(seeded, "draw", "second_draw")).ok, "second actor draw")
	check(seeded.dispatch_command({"type": "start_arena_match", "actor_id": "a"}).ok, "original actor restarts")
	check(seeded.get_state_summary().arena.score == 12 and seeded.get_state_summary().arena.wins == 1 and seeded.get_state_summary().arena.draws == 0, "original actor cumulative scoreboard preserved across switch")
	_arena_envelope(seeded)
	var division_two := Runtime.new()
	check(division_two.dispatch_command({"type": "start_arena_match", "actor_id": "other", "division": 2}).ok, "division two session starts")
	check(division_two.get_state_summary().arena.score == 20, "division two published minimum")
	check(division_two.dispatch_command(_session_result(division_two, "draw", "d2")).ok, "division two settles")
	_arena_envelope(division_two)
	var capped := division_two.export_snapshot()
	capped.authority.revision = Runtime.Authority.MAX_REVISION
	check(division_two.import_snapshot(capped).ok, "arena authority cap fixture")
	reject(division_two, {"type": "start_arena_match"}, "arena authority exhausted atomic")
	var deterministic_a := Runtime.new()
	var deterministic_b := Runtime.new()
	check(deterministic_a.dispatch_command({"type": "start_arena_match"}) == deterministic_b.dispatch_command({"type": "start_arena_match"}), "arena deterministic reply")
	check(deterministic_a.export_snapshot() == deterministic_b.export_snapshot(), "arena deterministic state")

func _gear_guard() -> void:
	# Rolled values are synthetic arithmetic fixtures, not balance claims.
	var card := {"id": 1, "rolled_stats": {"0": 20.5, "1": 8}, "metadata": {"tags": ["a"]}}
	var replacement := {"card_id": 2, "rolled_stats": {"0": 30.75, "5": -2}}
	for role in ["offline", "host", "client"]:
		var runtime := Runtime.new()
		check(runtime.import_snapshot(Runtime.create_default_state(role)).ok, "gear guard role seed")
		var commands := [{"type": "equip_gear_card", "card": card},
			{"type": "unequip_gear_slot", "slot": "hair"},
			{"type": "activate_guard"}, {"type": "tick_guard", "delta_sec": 1.0}]
		if role == "client":
			for command in commands: reject(runtime, command, "client new command " + command.type)
			continue
		var result := runtime.dispatch_command(commands[0])
		check(result.ok and result.revision == 1 and result.returned_card == null, "equip result")
		check(result.stat_deltas == {"stats": {"0": 20.5, "1": 8}, "stat_types": [0, 1]}, "equip JSON delta")
		check(runtime.export_snapshot().gear_loadout == {"hair": card}, "equip canonical slot")
		check(runtime.export_snapshot().gear_stats == result.stat_deltas, "equip stats")
		result.stat_deltas.stats.clear()
		check(not runtime.export_snapshot().gear_stats.stats.is_empty(), "delta detached")
		var before := runtime.export_snapshot()
		result = runtime.dispatch_command(commands[0])
		check(result.ok and result.reason == "unchanged" and result.returned_card == card, "same card noop result")
		check(runtime.export_snapshot() == before, "same card revision stable")
		result = runtime.dispatch_command({"type": "equip_gear_card", "card": replacement})
		check(result.ok and result.revision == 2 and result.returned_card == card, "replace returns instance")
		check(result.stat_deltas == {"stats": {"0": 10.25, "1": -8, "5": -2}, "stat_types": [0, 1, 5]}, "replace exact delta")
		result.returned_card.metadata.tags.clear()
		check(card.metadata.tags == ["a"], "returned card detached from input")
		for command in [{"type": "equip_gear_card", "card": {}},
			{"type": "equip_gear_card", "card": {"id": -1}},
			{"type": "equip_gear_card", "card": {"id": 1, "equipment_type": 999}},
			{"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": "bad"}}},
			{"type": "equip_gear_card", "card": []}, {"type": "equip_gear_card"},
			{"type": "equip_gear_card", "card": card, "grant": 1},
			{"type": "unequip_gear_slot", "slot": "unknown"},
			{"type": "unequip_gear_slot", "slot": "helmet"},
			{"type": "unequip_gear_slot", "slot": 1}, {"type": "unequip_gear_slot"}]:
			reject(runtime, command, "gear rejects invalid")
		result = runtime.dispatch_command(commands[1])
		check(result.ok and result.revision == 3 and result.returned_card == replacement, "unequip returns instance")
		check(result.stat_deltas == {"stats": {"0": -30.75, "5": 2}, "stat_types": [0, 5]}, "unequip delta")
		check(runtime.export_snapshot().gear_loadout == {} and runtime.export_snapshot().gear_stats.stats == {}, "unequip clears stats")
		reject(runtime, commands[1], "repeated unequip atomic")
		for command in [{"type": "activate_guard", "duration_sec": 0},
			{"type": "activate_guard", "cooldown_sec": -1},
			{"type": "activate_guard", "cooldown_sec": "12"},
			{"type": "activate_guard", "duration_sec": null},
			{"type": "activate_guard", "duration_sec": INF},
			{"type": "activate_guard", "extra": true},
			{"type": "tick_guard"}, {"type": "tick_guard", "delta_sec": -1},
			{"type": "tick_guard", "delta_sec": true}, {"type": "tick_guard", "delta_sec": NAN}]:
			reject(runtime, command, "guard rejects invalid")
		before = runtime.export_snapshot()
		check(runtime.dispatch_command(commands[3]).reason == "unchanged" and runtime.export_snapshot() == before, "idle tick noop")
		check(runtime.dispatch_command(commands[2]).ok, "activate defaults")
		var expected := Runtime.Guard.activate_guard(Runtime.Guard.create_guard_state())
		expected.erase("ok")
		check(runtime.export_snapshot().guard == Runtime._numbers(expected), "guard service defaults")
		reject(runtime, commands[2], "active guard rejects")
		before = runtime.export_snapshot()
		check(runtime.dispatch_command({"type": "tick_guard", "delta_sec": 0}).reason == "unchanged" and runtime.export_snapshot() == before, "zero tick noop")
		check(runtime.dispatch_command(commands[3]).revision == before.revision + 1, "tick increments once")
		check(runtime.export_snapshot().guard.formatted_timer == "00:00:04", "guard countdown format")
		check(runtime.dispatch_command({"type": "tick_guard", "delta_sec": 4}).ok, "expire guard")
		check(not runtime.export_snapshot().guard.active and runtime.export_snapshot().guard.cooldown_sec == 7, "cooldown concurrent")
		reject(runtime, commands[2], "cooldown rejects activation")
		check(runtime.dispatch_command({"type": "tick_guard", "delta_sec": 100}).ok, "overshoot clamps")
		before = runtime.export_snapshot()
		check(runtime.dispatch_command(commands[3]).reason == "unchanged" and runtime.export_snapshot() == before, "expired tick noop")
		check(runtime.dispatch_command({"type": "activate_guard", "duration_sec": 2.5, "cooldown_sec": 0}).ok, "custom timing")
		check(runtime.export_snapshot().guard.remaining_sec == 2.5 and runtime.export_snapshot().guard.formatted_timer == "00:00:03", "fractional countdown")
		check(runtime.dispatch_command(commands[0]).ok, "re-equip for roundtrip")
		var mirror := Runtime.new()
		check(mirror.import_snapshot(JSON.parse_string(JSON.stringify(runtime.export_snapshot()))).ok, "gear guard JSON import")
		check(mirror.export_snapshot() == runtime.export_snapshot(), "gear guard JSON fidelity")
		for field in ["gear_loadout", "gear_stats", "guard"]:
			var summary := runtime.get_state_summary()
			check(summary[field] == runtime.export_snapshot()[field], "summary field " + field)
			summary[field].clear()
			var snapshot := runtime.export_snapshot()
			snapshot[field].clear()
			check(runtime.export_snapshot() == mirror.export_snapshot(), "detached field " + field)

func _additive_snapshots() -> void:
	var runtime := Runtime.new()
	for role in ["offline", "host", "client"]:
		var old := Runtime.create_default_state(role)
		for field in ["gear_loadout", "gear_stats", "guard"]: old.erase(field)
		old.revision = 42
		check(runtime.import_snapshot(JSON.parse_string(JSON.stringify(old))).ok, "legacy snapshot import")
		var expected := Runtime.create_default_state(role)
		expected.revision = 42
		check(runtime.export_snapshot() == expected, "legacy safe additive defaults")
	var before := runtime.export_snapshot()
	for field in ["gear_loadout", "gear_stats", "guard"]:
		var bad := before.duplicate(true)
		bad[field]["corrupt"] = true
		check(not runtime.import_snapshot(bad).ok and runtime.export_snapshot() == before, "new snapshot corruption atomic " + field)
	for patch in [{"active": true}, {"remaining_sec": 1}, {"cooldown_sec": -1},
		{"formatted_timer": "wrong"}, {"policy_source": "wrong"}]:
		var bad := before.duplicate(true)
		bad.guard.merge(patch, true)
		check(not runtime.import_snapshot(bad).ok and runtime.export_snapshot() == before, "guard invariant import")

func _dig_roundtrip(runtime: RefCounted) -> void:
	var before: Dictionary = runtime.export_snapshot()
	var mirror := Runtime.new()
	check(mirror.import_snapshot(JSON.parse_string(JSON.stringify(before))).ok, "dig JSON import")
	check(mirror.export_snapshot() == before, "dig JSON fidelity")
	var summary: Dictionary = runtime.get_state_summary()
	check(summary.dig == before.dig, "dig summary")
	summary.dig.clear()
	var detached: Dictionary = runtime.export_snapshot()
	detached.dig.clear()
	check(runtime.export_snapshot() == before, "dig detached")

func _dig() -> void:
	for role in ["offline", "host", "client"]:
		var runtime := Runtime.new()
		check(runtime.import_snapshot(Runtime.create_default_state(role)).ok, "dig role")
		var legacy := runtime.export_snapshot()
		legacy.erase("dig")
		check(runtime.import_snapshot(legacy).ok and runtime.export_snapshot().dig == Runtime._numbers(Runtime.Guard.create_dig_state()), "pre-T063 snapshot")
		var commands := [{"type": "start_dig", "zone_id": "greenwood"},
			{"type": "tick_dig", "delta_sec": 1}, {"type": "interrupt_dig"}]
		if role == "client":
			for command in commands: reject(runtime, command, "client dig authority")
			continue
		for command in [{"type": "start_dig"}, {"type": "start_dig", "zone_id": 1},
			{"type": "start_dig", "zone_id": "missing"}, {"type": "start_dig", "zone_id": "ash", "duration_sec": 0},
			{"type": "start_dig", "zone_id": "ash", "duration_sec": -1},
			{"type": "start_dig", "zone_id": "ash", "duration_sec": "2"},
			{"type": "start_dig", "zone_id": "ash", "duration_sec": INF},
			{"type": "tick_dig"}, {"type": "tick_dig", "delta_sec": -1},
			{"type": "tick_dig", "delta_sec": true}, {"type": "tick_dig", "delta_sec": NAN},
			{"type": "tick_dig", "delta_sec": 1, "rng_seed": 1.5},
			{"type": "tick_dig", "delta_sec": 1, "rng_seed": true},
			{"type": "interrupt_dig", "reason": null}, {"type": "interrupt_dig", "extra": true}]:
			reject(runtime, command, "invalid dig")
		check(runtime.dispatch_command(commands[1]).reason == "unchanged", "idle dig tick")
		check(runtime.dispatch_command(commands[2]).reason == "unchanged", "idle interrupt")
		check(runtime.dispatch_command(commands[0]).revision == 1, "start dig once")
		var expected := Runtime.Guard.start_dig(Runtime.Guard.create_dig_state(), "greenwood")
		expected.erase("ok")
		check(runtime.export_snapshot().dig == Runtime._numbers(expected), "service default duration and zone alias")
		reject(runtime, commands[0], "already channeling")
		check(runtime.dispatch_command({"type": "tick_dig", "delta_sec": 0}).reason == "unchanged", "zero dig tick")
		check(runtime.dispatch_command(commands[1]).revision == 2, "partial dig tick")
		_dig_roundtrip(runtime)
		check(runtime.dispatch_command(commands[2]).revision == 3, "interrupt once")
		check(runtime.export_snapshot().dig.interrupt_reason == "damaged", "default interruption")
		_dig_roundtrip(runtime)
		check(runtime.dispatch_command(commands[2]).reason == "unchanged", "repeated interruption")
		check(runtime.dispatch_command({"type": "start_dig", "zone_id": "snow", "duration_sec": 0.5}).revision == 4, "restart custom duration")
		check(not runtime.export_snapshot().dig.has("interrupt_reason"), "restart clears interruption")
		check(runtime.dispatch_command({"type": "tick_dig", "delta_sec": 100, "rng_seed": 77}).revision == 5, "completion overshoot")
		var completed := runtime.export_snapshot()
		check(completed.dig.completed and not completed.dig.channeling and completed.dig.elapsed_sec == 0.5, "completed clamps")
		check(completed.dig.dig_metadata == Runtime._numbers(Runtime.Guard._dig_metadata("snow", 77)), "seeded metadata no grants")
		_dig_roundtrip(runtime)
		check(runtime.dispatch_command(commands[1]).reason == "unchanged" and runtime.dispatch_command(commands[2]).reason == "unchanged", "completed noops")
		for patch in [{"extra": true}, {"elapsed_sec": -1}, {"channeling": true}, {"zone_id": "missing"},
			{"dig_metadata": {}}, {"policy_source": "fabricated"}, {"completed": false}]:
			var bad := completed.duplicate(true)
			bad.dig.merge(patch, true)
			check(not runtime.import_snapshot(bad).ok and runtime.export_snapshot() == completed, "dig corruption atomic")
		check(runtime.dispatch_command({"type": "start_dig", "zone_id": "ash"}).ok, "restart completed")
		check(not runtime.export_snapshot().dig.has("dig_metadata"), "restart clears metadata")
		check(runtime.dispatch_command({"type": "interrupt_dig", "reason": "moved"}).ok and runtime.export_snapshot().dig.interrupt_reason == "moved", "custom interruption")
		_dig_roundtrip(runtime)

func _queries() -> void:
	for role in ["offline", "host", "client"]:
		var runtime := Runtime.new()
		var state := Runtime.create_default_state(role)
		state.gear_loadout = {"hair": {"id": 1}}
		state.gear_stats = Runtime._numbers(Runtime._gear_summary(Runtime.Gear.compute_loadout_stats(state.gear_loadout)))
		check(runtime.import_snapshot(state).ok, "query gear context")
		var before := runtime.export_snapshot()
		for entity: Variant in ["White Wolf", 617, "missing", null, {}, "slime_king"]:
			var result := runtime.evaluate_encounter("snow", entity, 0.3, 77)
			check(result == {"context": Runtime.Encounter.resolve_encounter_context("snow", entity, 0.3),
				"drops": Runtime.Encounter.resolve_encounter_drops(entity, 77)}, "query bridge exact")
			check(runtime.evaluate_encounter("snow", entity, 0.3, 77) == result, "query seeded deterministic")
			result.context.clear()
			result.drops.clear()
		check(runtime.evaluate_encounter("meadow", "Turtle") == {"context": Runtime.Encounter.resolve_encounter_context("meadow", "Turtle"),
			"drops": Runtime.Encounter.resolve_encounter_drops("Turtle")}, "encounter defaults")
		check(runtime.evaluate_encounter("missing", "missing", NAN).context.source_status.zone == "unknown_zone", "unknown encounter preserved")
		for zone in ["village", "ash", "frostvale", "missing"]:
			for gold in [0, 1, 1000, -1]:
				var death := runtime.evaluate_death_penalty(zone, gold)
				check(death == Runtime.Encounter.resolve_player_death_outcome(zone, gold, 1), "death bridge equipped count")
				death.clear()
		seed(9901)
		var expected := randi()
		seed(9901)
		runtime.evaluate_encounter("snow", 617, 1.0, 77)
		check(randi() == expected, "query global RNG untouched")
		check(runtime.export_snapshot() == before, "queries read-only revision and state")
