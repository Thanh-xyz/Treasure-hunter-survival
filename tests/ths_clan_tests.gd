extends Node

const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	_test_content()
	_test_royalty()
	_test_other_rules()
	print("ThsClanTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _test_content() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/clan/ths_clan.json"))
	var wiki := FileAccess.get_file_as_string("res://docs/wiki_cache/clan.md")
	var rules := Clan.get_rules()
	for key: String in source:
		if key != "protection_shield":
			_check(source[key] == rules[key], "exact JSON rule " + key)
	for key: String in source["protection_shield"]:
		_check(source["protection_shield"][key] == rules["protection_shield"][key], "shield " + key)
	_check(rules["protection_shield"]["cost_amount"] == null, "unknown shield price")
	_check(Clan.get_entities().size() == 24, "24 entities")
	var counts := {"buildings": 17, "traps": 5, "siege_units": 2}
	for section: String in counts:
		var rows := Clan.get_entities(section)
		_check(rows.size() == counts[section], "count " + section)
		for i in range(rows.size()):
			var row: Dictionary = rows[i]
			for key: String in source[section][i]:
				_check(row[key] == source[section][i][key], "exact entity " + key)
			_check(wiki.contains(row["name"]), "wiki name")
			_check(Clan.get_entity(row["name"]) == row, "entity lookup")
			for key: String in ["hp", "damage", "range", "cooldowns", "crafting_cost", "upgrade_cost"]:
				_check(row.has(key) and row[key] == null, "unpublished " + key)
			_check(row["stats_status"] == Clan.UNKNOWN and row["cost_status"] == Clan.UNKNOWN, "unknown flags")
		_check(Content.get_clan_entities(section) == source[section], "database unchanged")
	_check(Clan.get_entities("invalid").is_empty() and Clan.get_entity("invalid").is_empty(), "unknown entities")
	_check(Clan.get_entity(" balloon ")["name"] == "Balloon", "normalized lookup")
	var traps: Array = []
	for row: Dictionary in Clan.get_entities("traps"):
		traps.append(row["name"])
	_check(traps == ["Fire Trap", "Freeze Trap", "Poison Trap", "Wind Trap", "Bomb Trap"], "exact traps")
	rules["final_hit_allowed_roles"].clear()
	var entities := Clan.get_entities()
	entities[0]["name"] = "mutated"
	_check(Clan.can_land_final_hit("Leader") and Clan.get_entities()[0]["name"] == "Main Building", "deep return isolation")

func _test_royalty() -> void:
	_check(not Clan.can_create_clan(6, 100) and not Clan.can_create_clan(7, 9), "creation guards")
	_check(Clan.can_create_clan(7, 10) and Clan.can_create_clan(8, 11), "creation boundary")
	for role: String in ["Leader", "Co-leader", "Member", "Elder", "", "leader"]:
		var allowed := role in ["Leader", "Co-leader"]
		_check(Clan.can_land_final_hit(role) == allowed, "role " + role)
		_check(Clan.can_occupy_village(5000, role) == allowed, "occupation role")
		_check(not Clan.can_occupy_village(4999, role), "score guard")
		_check(not Clan.can_occupy_village(5000, role, true), "viking guard")
	var state := Clan.new_royalty_state()
	_check(state == {"royalty": 20.0, "captured": false}, "initial royalty")
	var original := state.duplicate(true)
	for expected: int in [15, 10, 5]:
		var hit := Clan.hit_main_building(state, 0, "Member")
		_check(hit["ok"] and hit["state"]["royalty"] == expected and not hit["state"]["captured"], "ordinary hit")
		state = hit["state"]
	for role: String in ["Member", "Leader", "Co-leader"]:
		var denied := Clan.hit_main_building(state, 4999 if role != "Member" else 5000, role)
		_check(not denied["ok"] and denied["state"] == state, "final hit denied unchanged")
	for role: String in ["Leader", "Co-leader"]:
		var final := Clan.hit_main_building(state, 5000, role)
		_check(final["ok"] and final["state"] == {"royalty": 0.0, "captured": true}, "fourth hit captures")
		_check(not Clan.hit_main_building(final["state"], 5000, role)["ok"], "no repeated capture")
		_check(Clan.recover_royalty(final["state"], 100)["state"] == final["state"], "captured terminal")
	_check(original == Clan.new_royalty_state() and state["royalty"] == 5, "input not mutated")
	_check(Clan.recover_royalty(state, 1)["state"]["royalty"] == 6, "hour recovery")
	_check(Clan.recover_royalty(state, 0.5)["state"]["royalty"] == 5.5, "fraction preserved")
	_check(Clan.recover_royalty(state, 100)["state"]["royalty"] == 20, "recovery cap")
	_check(Clan.recover_royalty(state, 0)["state"] == state, "zero time")
	var split: Dictionary = Clan.recover_royalty(Clan.recover_royalty(state, 0.5)["state"], 0.5)["state"]
	_check(split == Clan.recover_royalty(state, 1)["state"], "recovery partition deterministic")
	for hours: float in [-1.0, INF, NAN]:
		_check(not Clan.recover_royalty(state, hours)["ok"], "invalid time")
	for bad: Dictionary in [{}, {"royalty": -1, "captured": false}, {"royalty": 21, "captured": false}, {"royalty": NAN, "captured": false}, {"royalty": "5", "captured": false}, {"royalty": 0, "captured": false}]:
		_check(not Clan.hit_main_building(bad, 5000, "Leader")["ok"], "bad state hit")
		_check(not Clan.recover_royalty(bad, 1)["ok"], "bad state recovery")
	_check(not Clan.hit_main_building(state, 5000, "Leader", true)["ok"], "viking never captured")
	_check(not Clan.hit_main_building(state, 5000, "Leader", false, true)["ok"], "attacker shield")
	_check(not Clan.hit_main_building(state, 5000, "Leader", false, false, true)["ok"], "defender shield")
	_check(Clan.hit_main_building(state, 5000, "Leader") == Clan.hit_main_building(state, 5000, "Leader"), "repeat deterministic")

func _test_other_rules() -> void:
	_check(Clan.can_activate_protection(10, true, "Co-leader"), "shield activation")
	_check(not Clan.can_activate_protection(9, true, "Leader") and not Clan.can_activate_protection(10, false, "Leader") and not Clan.can_activate_protection(10, true, "Member"), "shield guards")
	for pair: Array in [[0, "preparation"], [5.99, "preparation"], [6, "active"], [11.99, "active"], [12, "expired"], [-1, "invalid"], [INF, "invalid"]]:
		_check(Clan.protection_phase(pair[0]) == pair[1], "shield timing")
	_check(Clan.can_attack_buildings(false, false) and not Clan.can_attack_buildings(true, false) and not Clan.can_attack_buildings(false, true) and not Clan.can_attack_buildings(true, true), "bilateral shield")
	_check(Clan.village_plunder(1000)["defender_loss"] == 100 and Clan.village_plunder(1000)["attacker_gain"] == 50, "plunder percentages")
	_check(Clan.village_plunder(1)["attacker_gain"] == 0.05 and Clan.village_plunder(-1).is_empty(), "no invented rounding")
	_check(Clan.main_building_trophies(50, 30, true) == {"attacker_gain": 1, "defender_loss": 1}, "20 difference inclusive")
	_check(Clan.main_building_trophies(51, 30, true) == {"attacker_gain": 0, "defender_loss": 0}, "21 difference blocked")
	_check(Clan.main_building_trophies(0, 0, false) == {"attacker_gain": 0, "defender_loss": 0}, "no village no gain zero floor")
	_check(Clan.main_building_trophies(0, 5, false) == {"attacker_gain": 0, "defender_loss": 1}, "defender loss independent")
	_check(Clan.daily_trophy_loss(31, false) == 2 and Clan.daily_trophy_loss(30, false) == 0 and Clan.daily_trophy_loss(99, true) == 0, "daily loss thresholds")
	_check(Clan.self_destroy_trophies(121, "Leader")["trophies"] == 120 and Clan.self_destroy_trophies(119, "Leader")["trophies"] == 119 and not Clan.self_destroy_trophies(121, "Co-leader")["ok"], "self destruction cap and role")
	_check(Clan.daily_quest_trophies(true, true) == 1 and Clan.daily_quest_trophies(false, true) == 0 and Clan.daily_quest_trophies(true, false) == 0, "daily quest guard")
	var event_rows := {"Area_Clash": [10, 8, 6, 4, 2], "Clan_Arena": [10, 8, 6, 4, 2], "Clan_Merchandise": [5, 4, 3, 2, 1], "Clan_Raid": [20, 15, 10, 5, 1], "Undead_TRex": [5, 4, 3, 2, 1], "Viking_Rush": [5, 4, 3, 3, 1]}
	for event: String in event_rows:
		for rank in range(1, 22):
			var limit := 20 if event == "Undead_TRex" else 10
			_check(Clan.event_trophies(event, rank) == (event_rows[event][mini(rank - 1, 4)] if rank <= limit else 0), "event rank " + event)
	_check(Clan.event_trophies("unknown", 1) == 0 and Clan.event_trophies("Clan_Arena", 0) == 0, "invalid rank/event")
	_check(Clan.can_register_clan_arena("Leader", 10) and Clan.can_register_clan_arena("Co-leader", 10) and not Clan.can_register_clan_arena("Member", 10) and not Clan.can_register_clan_arena("Leader", 9), "arena registration")
	_check(Clan.can_repair_trap(true, 2, 6, 10), "last repair boundary")
	_check(not Clan.can_repair_trap(false, 0, 0, 10) and not Clan.can_repair_trap(true, 3, 0, 10) and not Clan.can_repair_trap(true, 0, 6.01, 10) and not Clan.can_repair_trap(true, 0, 0, 9) and not Clan.can_repair_trap(true, -1, 0, 10) and not Clan.can_repair_trap(true, 0, NAN, 10), "repair guards")
	_check(Clan.can_place_trap("center_land_gray") and Clan.can_place_trap("center_land_snow") and Clan.can_place_trap("own_clan_village") and not Clan.can_place_trap("enemy_village"), "placement")
	_check(Clan.siege_attack_permission("Archer Tower", "Balloon") == true and Clan.siege_attack_permission("Cannon Tower", "Balloon") == false and Clan.siege_attack_permission("Cannon Tower", "Catapult") == null, "balloon restriction unknown other stats")
	_check(Clan.get_rules()["viking_village_destroy_reward_diamonds"] == 100 and Clan.get_rules()["clan_trophies_granted_from_viking"] == 0, "viking reward exposed")
	_check(Clan.get_rules()["clan_trophy_rules"]["trophy_tower_built"] == 1, "tower trophy exposed")

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)
