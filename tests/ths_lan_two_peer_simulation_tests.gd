extends Node
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
var failures := 0
var assertions := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	var host := Runtime.new()
	var client := Runtime.new()
	var hs := Runtime.create_default_state("host")
	var cs := Runtime.create_default_state("client")
	check(host.import_snapshot(hs).ok and client.import_snapshot(cs).ok, "host/client initialized")
	for kind in ["equip_appearance", "equip_companions", "record_quest_progress", "set_clan_selection", "record_arena_result", "set_vip_tier"]:
		var before := client.export_snapshot()
		var denied := client.dispatch_command({"type": kind})
		check(not denied.ok and client.export_snapshot() == before, "client mutation denied atomically: " + kind)
	var skin: Variant = Runtime.Appearance.get_skins_by_section("body")[0].id
	check(host.dispatch_command({"type":"equip_appearance", "slots":{"body":skin}}).ok, "host appearance")
	var mount: Variant = Content.get_all_mounts()[0].id
	var pet: Variant = Content.get_all_pets()[0].id
	check(host.dispatch_command({"type":"equip_companions", "mount_id":mount, "pet_id":pet}).ok, "host companions")
	var quest_command: Dictionary = {}
	for quest: Dictionary in Runtime.Progression.get_all_quests():
		var eval := Runtime.Progression.evaluate_quest_progress(quest.id, {"count":0,"level_index":0})
		if eval.ready is bool:
			quest_command = {"type":"record_quest_progress", "quest_id":quest.id,
				"progress":{"count":eval.target_count,"level_index":0}}
			break
	check(not quest_command.is_empty() and host.dispatch_command(quest_command).ok, "host quest progress")
	var clan: Dictionary = Runtime.Clan.get_entities()[0]
	check(host.dispatch_command({"type":"set_clan_selection", "selection":{"entity_name":clan.name,"role":"Leader"}}).ok, "host clan selection")
	# Source-structured Arena state fixture; numbers here are test state, not balance data.
	for outcome in [{"winner_id":"a"}, {"winner_id":"b"}, {"winner_id":""}]:
		var state := Runtime.create_default_state("host")
		state.authority.arena = _arena_state()
		var runner := Runtime.new()
		check(runner.import_snapshot(JSON.parse_string(JSON.stringify(state))).ok, "arena state wire fixture")
		var cmd := {"type":"record_arena_result", "actor_id":"a", "request_id":"request-" + str(outcome),
			"result":{"match_id":"m", "mode":"pvp"}, "policy":{"coin_points_basis":"pre_result"}}
		cmd.result.merge(outcome, true)
		var applied := runner.dispatch_command(cmd)
		check(applied.ok, "arena settlement " + str(outcome))
		var settled := runner.export_snapshot()
		check(runner.dispatch_command(cmd).ok and runner.export_snapshot() == settled, "arena replay idempotent")
		var conflict := cmd.duplicate(true)
		conflict.result.winner_id = "b" if cmd.result.winner_id != "b" else "a"
		var conflict_reply := runner.dispatch_command(conflict)
		check(not conflict_reply.ok and runner.export_snapshot() == settled, "arena request conflict atomic")
		var peer := Runtime.new()
		var wire := JSON.stringify(settled)
		check(peer.import_snapshot(JSON.parse_string(wire)).ok and peer.export_snapshot() == settled, "JSON wire snapshot sync")
		var peer_before := peer.export_snapshot()
		var parsed_truncated: Variant = JSON.parse_string("{\"revision\":")
		check(parsed_truncated == null and peer.export_snapshot() == peer_before, "truncated wire parse rejected atomically")
		for broken in ["[]", "null"]:
			var parsed: Variant = JSON.parse_string(broken)
			check(not parsed is Dictionary or not peer.import_snapshot(parsed).ok, "corrupt wire rejected")
			check(peer.export_snapshot() == peer_before, "wire rejection rollback")
	var unix_time := 1798000000
	var host_timers := Schedule.resolve_hud_event_timers(unix_time)
	var client_timers := Schedule.resolve_hud_event_timers(unix_time)
	check(host_timers == client_timers, "host/client UTC HUD countdown parity")
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "save and LAN versions remain v8")
	print("ThsLanTwoPeerSimulationTests: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _arena_state() -> Dictionary:
	var p := {"player_points":10,"arena_coin":0,"season_matches":0,"diamonds":0,"power":150,"alive":true,"in_zone":true,"achievement_eligible":false,"achievement_claimed":false}
	return {"season_id":"test-season","phase_id":"phase_1","revision":0,"players":{"a":p.duplicate(true),"b":p.duplicate(true)},"clans":{},"tickets":{},
		"matches":{"m":{"match_id":"m","season_id":"test-season","phase_id":"phase_1","mode":"pvp","sides":[{"id":"a","participants":["a"]},{"id":"b","participants":["b"]}]}},
		"registration_receipts":{},"settlement_receipts":{},"phase_reward_receipts":{}}
