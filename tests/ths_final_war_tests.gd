extends Node

const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	_test_rules()
	_test_phases()
	_test_guards()
	_test_capture()
	print("ThsFinalWarTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _test_rules() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/final_war/ths_final_war.json"))
	var rules := War.get_rules()
	for key: String in source:
		_check(rules[key] == source[key], "exact JSON " + key)
	_check(rules["entry_requirements"]["npc"] == "Obnit" and rules["entry_requirements"]["ticket_item"] == "Rex Fang", "entry")
	_check(rules["mechanics"]["max_buildings_allowed"] == 20, "cap")
	_check(rules["mechanics"]["defender_clan_diamond_budget"] == 200000, "budget")
	_check(rules["mechanics"]["defender_starting_village_main_level"] == 15, "main level")
	for key: String in rules["unpublished"]:
		_check(rules["unpublished"][key] == (War.UNKNOWN if key == "status" else null), "unknown " + key)
	_check(rules["reward_eligibility"] == {"final_war_server_only": true, "every_ranked_clan_member": true}, "wiki eligibility")
	for rank in range(-1, 15):
		var expected: Array = source["rewards"]["top_1"] if rank == 1 else (source["rewards"]["top_2_12"] if rank >= 2 and rank <= 12 else [])
		_check(War.get_rewards(rank) == expected, "exact rewards rank %d" % rank)
	_check(War.get_rewards(1).size() == 7 and War.get_rewards(2).size() == 6, "reward counts")
	var wiki := FileAccess.get_file_as_string("res://docs/wiki_cache/final-war.md")
	for rank: int in [1, 2]:
		for id: String in War.get_rewards(rank):
			_check(wiki.contains(id), "wiki reward " + id)
	rules["mechanics"]["max_buildings_allowed"] = 0
	var rewards := War.get_rewards(1)
	rewards.clear()
	_check(War.get_rewards(1).size() == 7 and War.can_add_buildings(19), "deep return isolation")
	_check(Content.get_final_war_data() == source, "content unchanged")

func _test_phases() -> void:
	# Every minute, including 16:59/17:00, 18:59/19:00, 21:59/22:00, 23:59.
	for minute in range(24 * 60):
		var expected := "inactive"
		if minute >= 17 * 60:
			expected = "Preparation"
		if minute >= 19 * 60:
			expected = "Siege"
		if minute >= 22 * 60:
			expected = "Rewards"
		_check(War.resolve_phase(minute / 60, minute % 60) == expected, "minute %d" % minute)
	for pair: Array in [[-1, 0], [24, 0], [17, -1], [17, 60]]:
		_check(War.resolve_phase(pair[0], pair[1]) == "invalid", "invalid UTC")

func _test_guards() -> void:
	_check(War.can_enter("Obnit", "Rex Fang", true), "ticket eligibility")
	_check(not War.can_enter("Obnit", "Rex Fang", false), "missing ticket")
	_check(not War.can_enter("Other", "Rex Fang", true) and not War.can_enter("Obnit", "Fang", true), "wrong entry")
	for row: Array in [[0, 1, true], [19, 1, true], [20, 0, true], [20, 1, false], [19, 2, false], [-1, 1, false], [0, -1, false], [21, 0, false], [0, 9223372036854775807, false]]:
		_check(War.can_add_buildings(row[0], row[1]) == row[2], "building guard")
	for row: Array in [[0, 200000, true], [199999, 1, true], [200000, 0, true], [200000, 1, false], [0, 200001, false], [-1, 1, false], [0, -1, false], [200001, 0, false], [1, 9223372036854775807, false]]:
		_check(War.can_spend_defender_budget(row[0], row[1], true) == row[2], "budget boundary")
	_check(not War.can_spend_defender_budget(0, 0, false), "attacker no defender budget")
	for rank in range(-1, 15):
		_check(War.can_receive_rewards(rank, true, true) == (rank >= 1 and rank <= 12), "rank eligibility")
		_check(not War.can_receive_rewards(rank, false, true) and not War.can_receive_rewards(rank, true, false), "member/server guards")
	_check(War.can_rebuild_defense("Preparation", true, true), "preparation rebuild")
	_check(War.can_rebuild_defense("Siege", false, true), "undestroyed defense")
	_check(not War.can_rebuild_defense("Siege", true, true), "destroyed siege defense")
	for elapsed: float in [0.0, 59.999, 60.0, 61.0, INF, NAN, -2.0]:
		_check(War.can_rebuild_defense("Siege", true, true, elapsed) == (is_finite(elapsed) and elapsed >= 0 and elapsed < 60), "capture protection")
	for phase: String in ["inactive", "Rewards", "invalid"]:
		_check(not War.can_rebuild_defense(phase, false, true, 0), "no rebuilding outside battle")
	_check(not War.can_rebuild_defense("Preparation", false, false), "attacker rebuild denied")

func _test_capture() -> void:
	var eliminated: Array = ["Old"]
	var result := War.capture_fortress("A", "B", eliminated, "Siege")
	_check(result == {"ok": true, "defender": "B", "eliminated": ["Old", "A"], "main_building_hp_recovery_pct": 100, "rebuild_protection_seconds": 60}, "capture exact effects")
	_check(eliminated == ["Old"], "capture input isolation")
	_check(War.capture_fortress("A", "B", eliminated, "Siege") == result, "deterministic capture")
	_check(not War.capture_fortress("B", "A", result["eliminated"], "Siege")["ok"], "eliminated cannot recapture")
	_check(War.capture_fortress("B", "C", result["eliminated"], "Siege")["eliminated"] == ["Old", "A", "B"], "repeat capture")
	for row: Array in [["A", "A", "Siege"], ["", "B", "Siege"], ["A", "", "Siege"], ["A", "B", "Preparation"], ["A", "B", "Rewards"], ["Old", "B", "Siege"], ["A", "Old", "Siege"]]:
		_check(not War.capture_fortress(row[0], row[1], eliminated, row[2])["ok"], "capture guard")
	_check(War.final_rank("B", "B") == 1 and War.final_rank("A", "B") == 2, "owner champion others second")
	_check(War.final_rank("", "B") == null and War.final_rank("B", "") == null, "unknown rank")

func _check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error("FAIL: " + label)
