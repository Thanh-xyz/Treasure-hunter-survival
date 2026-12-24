class_name ThsGearProgressionService
extends RefCounted
## Read-only catalog and unrolled bounds, shared by offline/UI/LAN callers.
const Content = preload("res://sense/globals/ths_content_database.gd")
const Cards = preload("res://sense/items/ths_card_database.gd")
const Enums = preload("res://sense/globals/ths_enums.gd")
const SOURCE_PATH := "res://assets/assets-ths/code-analysis/configs/Card.json"
static var _catalog: Array = []
static var _bounds: Dictionary = {}

static func _id(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and value >= 0 and value < 9223372036854775807 and float(value) == floor(float(value))

static func _ensure_catalog() -> void:
	if not _catalog.is_empty():
		return
	var rows: Variant = JSON.parse_string(FileAccess.get_file_as_string(Cards.CARDS_DATA_PATH))
	if rows is Array:
		for row: Dictionary in rows:
			_catalog.append(Content.get_card(int(row.id)))

## Full snake_case card schema, identical to ThsContentDatabase/ThsCardDatabase.
static func get_card(card_id: Variant) -> Dictionary:
	return Content.get_card(int(card_id)) if _id(card_id) else {}

static func get_all_cards() -> Array:
	_ensure_catalog()
	return _catalog.duplicate(true)

static func get_cards_by_equipment_type(eq_type: Variant) -> Array:
	return filter_cards(eq_type) if _id(eq_type) else []

static func get_cards_by_rarity(rare_type: Variant) -> Array:
	return filter_cards(-1, rare_type) if _id(rare_type) else []

## -1 alone is the wildcard. Catalog filters include non-equippable cards and
## authentic equipment types not yet named by ThsEnums. Source order retained.
static func filter_cards(eq_type: Variant = -1, rare_type: Variant = -1) -> Array:
	if not (_id(eq_type) or _wildcard(eq_type)) or not (_id(rare_type) or _wildcard(rare_type)):
		return []
	_ensure_catalog()
	var result: Array = []
	for row: Dictionary in _catalog:
		if (eq_type == -1 or row.equipment_type == eq_type) and (rare_type == -1 or row.rare_type == rare_type):
			result.append(row.duplicate(true))
	return result

static func _wildcard(value: Variant) -> bool:
	return (value is int or value is float) and value == -1

## Exact six-field camelCase source bounds, not rolled/rounded/upgraded stats.
## The derived cards JSON omits statDataType and value (sometimes NONZERO),
## so read those bounds from the authorized Card.json rather than infer them.
## Unknown/malformed ID -> []; known cards without stats also return [].
static func get_card_stat_bounds(card_id: Variant) -> Array:
	if get_card(card_id).is_empty():
		return []
	if _bounds.is_empty():
		var rows: Variant = JSON.parse_string(FileAccess.get_file_as_string(SOURCE_PATH))
		if rows is Array:
			for row: Dictionary in rows:
				_bounds[int(row.id)] = row.stats.duplicate(true)
	return (_bounds.get(int(card_id), []) as Array).duplicate(true)

## Fail closed: known enum, existing card, can_equip, exact equipment_type.
static func validate_card_slot(card_id: Variant, target_eq_type: Variant) -> bool:
	if not _id(target_eq_type) or not int(target_eq_type) in Enums.EquipmentType.values():
		return false
	var card := get_card(card_id)
	return not card.is_empty() and card.get("can_equip", false) == true and card.equipment_type == target_eq_type

## Input: numeric ThsEnums.EquipmentType -> card ID; omit empty slots.
## Any invalid entry rejects the WHOLE loadout as {}. Empty -> {stats: []}.
## Output: {stats: Array[six-field bound]}, grouped by ALL three stat enums;
## minValue/maxValue/value sum independently. Numeric slot order is canonical.
static func summarize_loadout_bounds(equipped_card_ids: Dictionary) -> Dictionary:
	var slots: Array = []
	for slot: Variant in equipped_card_ids:
		if not validate_card_slot(equipped_card_ids[slot], slot):
			return {}
		slots.append(slot)
	slots.sort()
	var stats: Array = []
	var indices: Dictionary = {}
	for slot: Variant in slots:
		for stat: Dictionary in get_card_stat_bounds(equipped_card_ids[slot]):
			var key := "%s:%s:%s" % [stat.statType, stat.statDataType, stat.statValueType]
			if not indices.has(key):
				indices[key] = stats.size()
				stats.append(stat.duplicate(true))
			else:
				var total: Dictionary = stats[indices[key]]
				for field: String in ["minValue", "maxValue", "value"]:
					total[field] += stat[field]
	return {"stats": stats}
