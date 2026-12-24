extends Node

const Viking = preload("res://sense/systems/viking/ths_viking_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/viking/ths_viking.json"))
	var wiki := FileAccess.get_file_as_string("res://docs/wiki_cache/viking.md")
	_check(Viking.get_entities("units").size() == 9, "nine authentic units")
	_check(Viking.get_entities("buildings").size() == 2, "two authentic buildings")
	_check(Viking.get_entities().size() == 11, "eleven total entities")
	_check(Viking.get_entities("unknown").is_empty(), "invalid section")
	for section: String in ["units", "buildings", "all_entities"]:
		var rows := Viking.get_entities(section)
		_check(rows.size() == source[section].size(), "source count " + section)
		for i in range(rows.size()):
			var entity: Dictionary = rows[i]
			for key: String in ["name", "full_name", "wiki_details"]:
				_check(entity[key] == source[section][i][key], "exact metadata " + key)
			_check(wiki.contains(entity["name"]), "wiki name " + entity["name"])
			_check(entity["stats_status"] == "unpublished_on_wiki", "honest stats status")
			for key: String in ["hp", "damage", "cooldowns", "unlock_requirements", "building_costs"]:
				_check(entity.has(key) and entity[key] == null, "no invented " + key)
			_check(Viking.get_entity(entity["name"]) == entity, "lookup name")
			_check(Viking.get_entity(entity["full_name"]) == entity, "lookup full name")
			_check(not entity["published_levels"].is_empty(), "published membership")
			for level: String in entity["published_levels"]:
				_check(Viking.validate_entity(entity["name"], level)["valid"], "valid membership")
				_check(entity["wiki_details"].contains(entity["details_by_level"][level]), "details not fabricated")
	_check(Viking.get_entity("  VIKING ARCHER ")["name"] == "Viking Archer", "normalized lookup")
	for name: String in ["", "Viking Grunt", "Viking Boss", "Storage"]:
		_check(Viking.get_entity(name).is_empty(), "reject fabricated/unknown name")
		_check(not Viking.validate_entity(name, "Common")["valid"], "invalid lookup validation")
	_check(not Viking.validate_entity("Viking Archer", "Legendary")["valid"], "invalid level")
	_check(not Viking.validate_entity("Viking Priest", "Common")["valid"], "priest epic only")
	_check(not Viking.validate_entity("Viking Knight", "Rare")["valid"], "knight epic only")
	_check(not Viking.validate_entity("Viking Leader Fury", "Common")["valid"], "fury epic only")
	_check(not Viking.validate_entity("Viking King", "Epic")["valid"], "normal king common/rare only")
	_check(Viking.get_raid_structure("unknown").is_empty(), "reject invalid raid level")
	for level: String in ["Common", "Rare", "Epic"]:
		var raid := Viking.get_raid_structure(level)
		_check(raid == Viking.get_raid_structure(level), "deterministic raid")
		_check(raid["units"].size() == (7 if level == "Epic" else 5), "published unit roster")
		_check(raid["buildings"].size() == 2, "published building roster")
		_check(raid["raid_sequence"] == null and raid["defense_layout"] == null, "no invented raid layout")
	var archer := Viking.get_entity("Viking Archer")
	_check(archer["details_by_level"] == {"Common": "3 Archers", "Rare": "4 Archers", "Epic": "4 Archers"}, "published archer counts")
	var storage := Viking.get_entity("Viking Storage")["details_by_level"] as Dictionary
	_check(storage["Common"] == "2 Storages Reward: 1 Epic Equipment", "storage common")
	_check(storage["Rare"] == "4 Storages Reward: 1 Epic Equipment", "storage rare")
	_check(storage["Epic"] == storage["Rare"], "storage epic")
	var main := Viking.get_entity("Viking Village Main")["details_by_level"] as Dictionary
	_check(main == {"Common": "Reward: 100 Diamond", "Rare": "Reward: 100 Diamond", "Epic": "Reward: 200 Diamond"}, "main rewards with combined rarity")
	var rules := Viking.get_rules()
	_check(rules["location"] == source["location"] and rules["scroll_source"] == source["scroll_source"], "source acquisition")
	_check(rules["provenance"] == source["provenance"], "provenance preserved")
	for key: String in ["unlock_requirements", "building_costs", "raid_sequence", "defense_layout", "summon_scroll_cost"]:
		_check(rules[key] == null, "unpublished rule " + key)
	# Mutating one return cannot corrupt later calls or the database.
	archer["hp"] = 999
	archer["published_levels"].clear()
	rules["viking_levels"].clear()
	var mutated := Viking.get_raid_structure("Epic")
	mutated["units"].clear()
	_check(Viking.get_entity("Viking Archer")["hp"] == null, "stat isolation")
	_check(Viking.get_entity("Viking Archer")["published_levels"].size() == 3, "nested isolation")
	_check(Viking.get_rules()["viking_levels"].size() == 3, "rules isolation")
	_check(Viking.get_raid_structure("Epic")["units"].size() == 7, "raid isolation")
	_check(Content.get_viking_entities("units") == source["units"], "database not mutated")
	print("ThsVikingTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)
