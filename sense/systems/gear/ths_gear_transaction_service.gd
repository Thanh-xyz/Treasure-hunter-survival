class_name ThsGearTransactionService
extends RefCounted
## Pure transient API. Loadout: lowercase EquipmentType -> instance {id, rolled_stats?}.
## card_id is an alias for id. rolled_stats maps statType integers (or canonical
## decimal JSON strings) to finite numbers. Missing rolls contribute nothing.
## Summary/deltas: {stats: {integer statType: number}, stat_types: sorted keys}.
## Invalid summaries/comparisons return {}; {} cards mean empty in comparisons.
## No rolling, upgrades, power formula, ownership, persistence or network effects.
const Gear = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const Enums = preload("res://sense/globals/ths_enums.gd")

static func resolve_slot_for_card(card: Dictionary) -> String:
	if card.has("id") and card.has("card_id") and card.id != card.card_id:
		return ""
	var known := Gear.get_card(card.get("id", card.get("card_id", null)))
	if known.is_empty() or not Gear.validate_card_slot(known.id, known.equipment_type):
		return ""
	for key: String in ["equipment_type", "equipmentType"]:
		if card.has(key) and (not Gear._id(card[key]) or card[key] != known.equipment_type):
			return ""
	for name: String in Enums.EquipmentType:
		if Enums.EquipmentType[name] == known.equipment_type:
			return name.to_lower()
	return ""

static func _summary(values: Dictionary) -> Dictionary:
	var keys := values.keys()
	keys.sort()
	var ordered: Dictionary = {}
	for key: int in keys:
		ordered[key] = values[key]
	return {"stats": ordered, "stat_types": keys}

static func _card_stats(card: Dictionary) -> Dictionary:
	if resolve_slot_for_card(card).is_empty():
		return {}
	var rolls: Variant = card.get("rolled_stats", {})
	if not rolls is Dictionary:
		return {}
	var values: Dictionary = {}
	for key: Variant in rolls:
		var stat: int = -1
		if key is int and key >= 0:
			stat = key
		elif key is String and key.is_valid_int() and key.to_int() >= 0 and str(key.to_int()) == key:
			stat = key.to_int()
		var value: Variant = rolls[key]
		if stat < 0 or values.has(stat) or not (value is int or value is float) or not is_finite(float(value)):
			return {}
		values[stat] = value
	return _summary(values)

static func compute_loadout_stats(loadout: Dictionary) -> Dictionary:
	var slots := loadout.keys()
	for slot: Variant in slots:
		if not slot is String or not loadout[slot] is Dictionary or resolve_slot_for_card(loadout[slot]) != slot:
			return {}
	slots.sort()
	var totals: Dictionary = {}
	for slot: String in slots:
		var summary := _card_stats(loadout[slot])
		if summary.is_empty():
			return {}
		for stat: int in summary.stat_types:
			var total: Variant = _arithmetic(totals.get(stat, 0), summary.stats[stat])
			if total == null:
				return {}
			totals[stat] = total
	return _summary(totals)

## Preserve integer precision; reject overflow instead of wrapping or rounding.
## Mixed/float arithmetic retains ordinary IEEE-754 semantics, without rounding.
static func _arithmetic(a: Variant, b: Variant, subtract: bool = false) -> Variant:
	if a is int and b is int:
		const MAX_INT: int = 9223372036854775807
		const MIN_INT: int = -9223372036854775807 - 1
		if subtract:
			if (b > 0 and a < MIN_INT + b) or (b < 0 and a > MAX_INT + b):
				return null
			return a - b
		if (b > 0 and a > MAX_INT - b) or (b < 0 and a < MIN_INT - b):
			return null
		return a + b
	var value: float = float(a) - float(b) if subtract else float(a) + float(b)
	return value if is_finite(value) else null

static func _delta(before: Dictionary, after: Dictionary) -> Dictionary:
	var values: Dictionary = {}
	var keys: Array = before.stat_types.duplicate()
	for key: int in after.stat_types:
		if not keys.has(key):
			keys.append(key)
	for key: int in keys:
		var value: Variant = _arithmetic(after.stats.get(key, 0), before.stats.get(key, 0), true)
		if value == null:
			return {}
		values[key] = value
	return _summary(values)

static func compare_cards(current_card: Dictionary, candidate_card: Dictionary) -> Dictionary:
	var before := _summary({}) if current_card.is_empty() else _card_stats(current_card)
	var after := _summary({}) if candidate_card.is_empty() else _card_stats(candidate_card)
	if before.is_empty() or after.is_empty():
		return {}
	if not current_card.is_empty() and not candidate_card.is_empty() and resolve_slot_for_card(current_card) != resolve_slot_for_card(candidate_card):
		return {}
	return _delta(before, after)

static func _result(loadout: Dictionary, slot: String, equipping: bool) -> Dictionary:
	var before := compute_loadout_stats(loadout)
	var result := {"ok": false, "reason": "invalid_loadout" if before.is_empty() else "", "loadout": loadout.duplicate(true), "slot": slot, "returned_card": null, "stats_before": before, "stats_after": before.duplicate(true), "stat_deltas": _delta(before, before) if not before.is_empty() else {}}
	if equipping:
		result["equipped_card"] = {}
	return result

static func equip_card(loadout: Dictionary, card_instance: Dictionary) -> Dictionary:
	var slot := resolve_slot_for_card(card_instance)
	var result := _result(loadout, slot, true)
	if not result.reason.is_empty():
		return result
	if slot.is_empty() or _card_stats(card_instance).is_empty():
		result.reason = "invalid_card"
		return result
	var updated := loadout.duplicate(true)
	updated[slot] = card_instance.duplicate(true)
	return _finish(result, updated, loadout.get(slot), card_instance)

static func unequip_slot(loadout: Dictionary, slot: String) -> Dictionary:
	var result := _result(loadout, slot, false)
	if not result.reason.is_empty():
		return result
	if not loadout.has(slot):
		result.reason = "empty_or_unknown_slot"
		return result
	var updated := loadout.duplicate(true)
	updated.erase(slot)
	return _finish(result, updated, loadout[slot])

static func _finish(result: Dictionary, updated: Dictionary, returned: Variant, equipped: Dictionary = {}) -> Dictionary:
	var after := compute_loadout_stats(updated)
	var deltas := _delta(result.stats_before, after) if not after.is_empty() else {}
	if after.is_empty() or deltas.is_empty():
		result.reason = "invalid_stats"
		return result
	result.merge({"ok": true, "loadout": updated, "returned_card": returned.duplicate(true) if returned is Dictionary else null, "stats_after": after, "stat_deltas": deltas}, true)
	if result.has("equipped_card"):
		result.equipped_card = equipped.duplicate(true)
	return result
