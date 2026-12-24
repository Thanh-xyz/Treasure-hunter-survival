extends Node

const Service = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	_test_daily()
	_test_events()
	_test_vip()
	print("ThsEventsVipTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _test_daily() -> void:
	var source: Array = _json("res://data/events/ths_daily_activities.json")
	var all := Service.get_all_daily_activities()
	_check(all.size() == 21, "all 21 daily activities")
	# Independent explicit wiki thresholds, in source order. Zero = calendar/range.
	var starts := [3, 2, 7, 10, 4, 8, 9, 10, 27, 0, 0, 0, 0, 31, 2, 5, 7, 9, 11, 12, 12]
	for i in range(source.size()):
		var original: Dictionary = source[i]
		var row := Service.get_daily_activity("  " + str(original["name"]).to_upper() + "  ")
		_check(row == all[i], "daily source order and case-insensitive lookup")
		for key: String in original:
			_check(row[key] == original[key], "preserve wiki " + key)
		_check(row["day_start_display"] == (starts[i] if starts[i] > 0 else null), "exact display start")
		_check(row["day_start_index"] == (starts[i] - 1 if starts[i] > 0 else null), "exact config index")
		for day in range(1, 401):
			var expected: Variant = day >= starts[i] if starts[i] > 0 else null
			if original["name"] == "Event x2 Shard":
				expected = day in [16, 17, 21, 22]
			_check(Service.is_daily_activity_active_on_day(original["name"], day) == expected, "daily eligibility %s day %d" % [original["name"], day])
		_check(Service.is_daily_activity_active_on_day(original["name"], 0) == false, "day zero rejected")
		_check(Service.is_daily_activity_active_on_day(original["name"], -1) == false, "negative day rejected")
		row["utc_asia"].clear()
		_check(Service.get_daily_activity(original["name"])["utc_asia"] == original["utc_asia"], "daily nested isolation")
	_check(Service.get_daily_activity("missing").is_empty(), "unknown daily lookup")
	_check(Service.is_daily_activity_active_on_day("missing", 1) == false, "unknown daily inactive")
	_check(Service.get_daily_activities_active_on_day(0).is_empty(), "invalid day empty")
	for weekday in range(7):
		_check(Service.is_daily_activity_active_on_day("Event x2 Gold", 1000, weekday) == (weekday == 6), "Saturday UTC")
		_check(Service.is_daily_activity_active_on_day("Event x2 Ingredient", 1000, weekday) == (weekday == 0), "Sunday UTC")
	for last: bool in [false, true]:
		_check(Service.is_daily_activity_active_on_day("Chaos Event", 42, -1, last) == last, "month end caller context")
	_check(Service.is_daily_activity_active_on_day("Chaos Event", 31) == null, "not inferred month length")
	_check(Service.is_daily_activity_active_on_day("Chaos Event", 31, -1, 1) == false, "invalid calendar type")
	for weekday: int in [-2, 7]:
		_check(Service.get_daily_activities_active_on_day(1000, weekday).is_empty(), "invalid weekday")
	for day: int in [1, 2, 16, 17, 18, 21, 22, 23, 31, 400, 9223372036854775807]:
		var expected: Array = []
		for row: Dictionary in all:
			if Service.is_daily_activity_active_on_day(row["name"], day, 6, true) == true:
				expected.append(row)
		_check(Service.get_daily_activities_active_on_day(day, 6, true) == expected, "deterministic active filter")
	for day in range(1, 401):
		_check(Service.day_display_to_index(day) == day - 1, "display conversion")
		_check(Service.day_index_to_display(day - 1) == day, "index conversion")
	_check(Service.day_display_to_index(0) == null and Service.day_display_to_index(-1) == null, "invalid display")
	_check(Service.day_index_to_display(-1) == null and Service.day_index_to_display(9223372036854775807) == null, "invalid/overflow index")
	_check(Service.day_display_to_index(9223372036854775807) == 9223372036854775806, "int64 conversion")
	all[0]["utc_eu_us"].clear()
	_check(Content.get_all_daily_activities() == source, "daily database unmodified")

func _test_events() -> void:
	for kind: String in ["game", "season"]:
		var source: Array = _json("res://data/events/ths_%s_events.json" % kind)
		var all: Array = Service.get_all_game_events() if kind == "game" else Service.get_all_season_events()
		_check(all.size() == (98 if kind == "game" else 8), "exact event count " + kind)
		_check(all == source, "exact full nested source equality " + kind)
		var group_key := "gameEventId" if kind == "game" else "seasonEventType"
		for row: Dictionary in source:
			var found: Dictionary = Service.get_game_event(int(row["id"])) if kind == "game" else Service.get_season_event(int(row["id"]))
			_check(found == row, "exact lookup " + kind)
			for fields: Dictionary in [{}, {group_key: row[group_key]}, {"isAvailable": true}, {group_key: row[group_key], "isAvailable": row["isAvailable"]}, {"languageItem": row["languageItem"]}, {"missing": null}, {"id": -1}]:
				var expected: Array = []
				for candidate: Dictionary in source:
					var matches := true
					for key: Variant in fields:
						if not candidate.has(key) or candidate[key] != fields[key]:
							matches = false
					if matches:
						expected.append(candidate)
				var result: Array = Service.filter_game_events(fields) if kind == "game" else Service.filter_season_events(fields)
				_check(result == expected, "exact stable AND filter " + kind)
				if not result.is_empty():
					result[0]["languageItem"][0]["Name"] = "mutated filter"
				_check(fields.get("languageItem", row["languageItem"]) == row["languageItem"], "filter input isolation")
			found["languageItem"][0]["Name"] = "mutated lookup"
			_check((Service.get_game_event(int(row["id"])) if kind == "game" else Service.get_season_event(int(row["id"]))) == row, "lookup deep isolation")
		for id: int in [-1, 999999]:
			_check((Service.get_game_event(id) if kind == "game" else Service.get_season_event(id)).is_empty(), "missing event")
		all[0]["languageItem"].clear()
		if kind == "season":
			all[0]["itemRewardIds"].clear()
		_check((Content.get_all_game_events() if kind == "game" else Content.get_all_season_events()) == source, "events database unchanged")

func _test_vip() -> void:
	var source: Dictionary = _json("res://data/vip/ths_vip.json")
	_check(Service.get_vip_data() == source, "VIP exact source")
	var rules := Service.get_vip_rules()
	_check(rules == source["rules"], "exact VIP rules")
	_check(rules["points_reset_on_season_end"] == false, "VIP points persist")
	_check(rules["pool_refresh_frequency_seasons"] == 3, "three-season refresh")
	_check(rules["rarity_rule"] == "All skin, mount & pet is Legendary", "Legendary skins mounts pets")
	var categories := Service.get_vip_reward_categories()
	_check(categories == source["reward_categories"], "exact categories")
	_check(categories[0]["frequency"] == "once_per_season" and categories[1]["frequency"] == "daily", "published claim cadences")
	var tiers := Service.get_daily_vip_tier_rewards()
	_check(tiers["amounts"] == null and tiers["status"] == "unpublished_on_wiki", "no fabricated tier amounts")
	for key: String in source["tier_reward_quantities"]:
		_check(tiers[key] == source["tier_reward_quantities"][key], "preserve unpublished note")
	for cycle in range(400):
		for offset in range(1, 4):
			_check(Service.get_pool_cycle_index(cycle * 3 + offset) == cycle, "rotation boundary")
	_check(Service.get_pool_cycle_index(0) == null and Service.get_pool_cycle_index(-1) == null, "invalid season")
	_check(Service.get_pool_cycle_index(9223372036854775807) == 3074457345618258602, "integer exact rotation")
	var data := Service.get_vip_data()
	data["seasons_documented"].clear()
	data["rules"]["points_reset_on_season_end"] = true
	rules.clear()
	categories[0]["frequency"] = "mutated"
	tiers["status"] = "mutated"
	_check(Service.get_vip_data() == source and Content.get_vip_data() == source, "VIP deep-copy isolation")
	var wiki := FileAccess.get_file_as_string("res://docs/wiki_cache/vip.md")
	for text: String in ["All skin, mount & pet is Legendary", "Receive once season", "Claim every day", "Every 3 seasons", "VIP points will NOT reset"]:
		_check(wiki.contains(text), "wiki rule evidence")

func _json(path: String) -> Variant:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error("FAIL: " + label)
