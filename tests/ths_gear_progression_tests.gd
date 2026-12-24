extends Node
const Service = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const Enums = preload("res://sense/globals/ths_enums.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	var source: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/cards/ths_cards.json"))
	var raw: Array = JSON.parse_string(FileAccess.get_file_as_string(Service.SOURCE_PATH))
	var bounds: Dictionary = {}
	for row: Dictionary in raw:
		bounds[int(row.id)] = row.stats
	check(source.size() == 3752 and Service.get_all_cards() == source, "3752 exact source rows in source order")
	check(Service.filter_cards() == source, "wildcards include every authentic equipment type")
	var types: Dictionary = {}
	var rarities: Dictionary = {}
	for row: Dictionary in source:
		check(Service.get_card(row.id) == row, "every ID exact lookup")
		check(Service.get_card_stat_bounds(row.id) == bounds[int(row.id)], "every six-field stat exact raw-source match")
		var expected: bool = row.can_equip and int(row.equipment_type) in Enums.EquipmentType.values()
		check(Service.validate_card_slot(row.id, row.equipment_type) == expected, "every card fail-closed slot validation")
		if expected:
			check(Service.summarize_loadout_bounds({int(row.equipment_type): row.id}) == {"stats": bounds[int(row.id)]}, "every equippable single-card loadout")
		types[int(row.equipment_type)] = true
		rarities[int(row.rare_type)] = true
	for eq_type: int in types:
		var by_type: Array = source.filter(func(row: Dictionary) -> bool: return row.equipment_type == eq_type)
		check(Service.get_cards_by_equipment_type(eq_type) == by_type, "equipment partition")
		for rarity: int in rarities:
			check(Service.filter_cards(eq_type, rarity) == by_type.filter(func(row: Dictionary) -> bool: return row.rare_type == rarity), "intersection exact")
	for rarity: int in rarities:
		check(Service.get_cards_by_rarity(rarity) == source.filter(func(row: Dictionary) -> bool: return row.rare_type == rarity), "rarity partition")
	_loadouts(bounds)
	_invalid()
	_isolation()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "save and protocol v8")
	print("ThsGearProgression: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _loadouts(bounds: Dictionary) -> void:
	check(Service.get_card_stat_bounds(1)[0] == {"statType": 0.0, "statDataType": 0.0, "statValueType": 0.0, "minValue": 20.0, "maxValue": 100.0, "value": 0.0}, "range is not a roll")
	check(Service.get_card_stat_bounds(31)[0].value == 100.0, "nonzero source value not lost by derived JSON")
	var loadout := {11: 38, 9: 43, 7: 31, 6: 28, 4: 22, 3: 19, 2: 16, 0: 1}
	var before := loadout.duplicate(true)
	var actual: Array = Service.summarize_loadout_bounds(loadout).stats
	var expected: Dictionary = {}
	var slots := loadout.keys()
	slots.sort()
	for slot: int in slots:
		for stat: Dictionary in bounds[int(loadout[slot])]:
			var key := [stat.statType, stat.statDataType, stat.statValueType]
			if not expected.has(key):
				expected[key] = [0.0, 0.0, 0.0]
			for i: int in range(3):
				expected[key][i] += stat[["minValue", "maxValue", "value"][i]]
	check(actual.size() == expected.size(), "aggregate source tuples only")
	for stat: Dictionary in actual:
		check([stat.minValue, stat.maxValue, stat.value] == expected[[stat.statType, stat.statDataType, stat.statValueType]], "exact independent sums including fractions and fixed values")
	var reversed: Dictionary = {}
	for slot: int in slots:
		reversed[slot] = loadout[slot]
	check(Service.summarize_loadout_bounds(reversed).stats == actual and loadout == before, "canonical ordering and immutable input")
	check(Service.summarize_loadout_bounds({}) == {"stats": []}, "empty loadout")
	check(Service.summarize_loadout_bounds({0: 0}) == {"stats": []}, "valid statless equipment")

func _invalid() -> void:
	for bad: Variant in [-1, -2, 1.5, "1", true, null, NAN, INF, -INF, {}, [], 1e30, 99999999]:
		check(Service.get_card(bad).is_empty() and Service.get_card_stat_bounds(bad).is_empty(), "invalid/unknown lookup")
		check(Service.get_cards_by_equipment_type(bad).is_empty() and Service.get_cards_by_rarity(bad).is_empty(), "invalid filter")
		if not (bad is int and bad == -1):
			check(Service.filter_cards(bad).is_empty() and Service.filter_cards(-1, bad).is_empty(), "invalid intersection")
		check(not Service.validate_card_slot(bad, 0) and not Service.validate_card_slot(1, bad), "invalid slot/id")
		check(Service.summarize_loadout_bounds({0: 1, 2: bad}).is_empty(), "one bad entry rejects whole loadout")
	check(not Service.validate_card_slot(32, 10), "non-equippable item")
	check(not Service.validate_card_slot(1, 2), "wrong slot")
	check(Service.summarize_loadout_bounds({"0": 1}).is_empty(), "string slot rejected")
	check(Service.get_card(1.0) == Service.get_card(1) and Service.validate_card_slot(1.0, 0.0), "integral JSON numbers accepted")

func _isolation() -> void:
	for query: Callable in [Service.get_all_cards, Service.filter_cards,
		func() -> Array: return Service.get_cards_by_equipment_type(0),
		func() -> Array: return Service.get_cards_by_rarity(0)]:
		var before: Array = query.call()
		var changed: Array = query.call()
		changed[1].stats.clear()
		changed[1].craft_output_tiers.clear()
		changed[0].id = -99
		changed.clear()
		check(query.call() == before, "nested list/filter isolation")
	var card := Service.get_card(1)
	card.stats[0].min_value = -999
	card.craft_output_tiers[0].cardIds.clear()
	check(Service.get_card(1).stats[0].min_value == 20.0 and not Service.get_card(1).craft_output_tiers[0].cardIds.is_empty(), "lookup nested isolation")
	var stats := Service.get_card_stat_bounds(1)
	stats[0].value = -999
	check(Service.get_card_stat_bounds(1)[0].value == 0.0, "bounds isolation")
	var summary := Service.summarize_loadout_bounds({0: 1})
	summary.stats[0].minValue = -999
	check(Service.summarize_loadout_bounds({0: 1}).stats[0].minValue == 20.0, "summary isolation")
