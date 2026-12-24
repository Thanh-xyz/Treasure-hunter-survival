class_name ThsCraftingUpgradeService
extends RefCounted
## Read-only previews shared by offline and host. No spending, grants or saves.
## Equipment/gems use legacy provisional data, NOT synchronized THS ingredients.

const BALANCE_PATH := "res://data/equipment/balance.json"
const TEMPLATES_PATH := "res://data/equipment/templates.json"
const GEMS_PATH := "res://data/gems/gems.json"

static func _dictionary(path: String) -> Dictionary:
	var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	return raw.duplicate(true) if raw is Dictionary else {}

static func get_equipment_balance() -> Dictionary:
	return _dictionary(BALANCE_PATH)

static func get_all_equipment_templates() -> Array:
	return _dictionary(TEMPLATES_PATH).get("templates", []).duplicate(true)

static func get_equipment_template(template_id: Variant) -> Dictionary:
	if not template_id is String:
		return {}
	for row: Dictionary in get_all_equipment_templates():
		if row.id == template_id:
			return row.duplicate(true)
	return {}

## Canonical GemCatalog ID: <type>_<tier>. Raw type fields plus
## id/type/tier/tier_definition/value; value = base_value * tier multiplier.
static func get_gem(gem_id: Variant) -> Dictionary:
	if not gem_id is String:
		return {}
	var data := _dictionary(GEMS_PATH)
	for type_id: String in data.get("types", {}):
		for tier: Dictionary in data.get("tiers", []):
			if gem_id == "%s_%d" % [type_id, int(tier.tier)]:
				var result: Dictionary = data.types[type_id].duplicate(true)
				result.merge({"id": gem_id, "type": type_id, "tier": int(tier.tier),
					"tier_definition": tier.duplicate(true),
					"value": float(result.base_value) * float(tier.multiplier)})
				return result
	return {}

## Sorted type IDs, then source tier order.
static func get_all_gems() -> Array:
	var data := _dictionary(GEMS_PATH)
	var types: Array = data.get("types", {}).keys()
	types.sort()
	var result: Array = []
	for type_id: String in types:
		for tier: Dictionary in data.get("tiers", []):
			result.append(get_gem("%s_%d" % [type_id, int(tier.tier)]))
	return result

## One fusion of same-ID stones, not a batch/currency or inventory check.
static func can_fuse_gems(gem_id: Variant, count: Variant) -> bool:
	if not _integer(count) or count < 0:
		return false
	var gem := get_gem(gem_id)
	var cost: Variant = _dictionary(GEMS_PATH).get("fuse_cost")
	if gem.is_empty() or not _integer(cost) or cost <= 0 or count < cost:
		return false
	return not get_gem("%s_%d" % [gem.type, int(gem.tier) + 1]).is_empty()

## Empty = invalid/max level. balance.json has NO enhancement cost rule.
## Null is NOT zero. Require resolved before offering any upgrade transaction.
static func preview_upgrade_cost(current_level: Variant, rarity: Variant) -> Dictionary:
	var balance := get_equipment_balance()
	if not _valid_level(current_level, balance) or not rarity is String:
		return {}
	if not balance.get("rarity_multiplier", {}).has(rarity) or current_level >= balance.level.max:
		return {}
	return {"resolved": false, "reason": "missing_upgrade_cost_config", "cost": null,
		"current_level": int(current_level), "next_level": int(current_level) + 1,
		"rarity": rarity, "source": BALANCE_PATH}

## Total budget growth relative to min level, NOT uniform per-stat scaling
## (individual growth shares differ). 0.0 = invalid; never clamps levels.
static func preview_upgrade_multiplier(level: Variant) -> float:
	var balance := get_equipment_balance()
	if not _valid_level(level, balance):
		return 0.0
	var growth: Variant = balance.level.get("growth_per_level")
	if not (growth is float or growth is int) or not is_finite(float(growth)) or growth < 0:
		return 0.0
	return 1.0 + float(growth) * (float(level) - float(balance.level.min))

static func _integer(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) == floor(float(value)) and abs(float(value)) < 9.0e15

static func _valid_level(level: Variant, balance: Dictionary) -> bool:
	var limits: Dictionary = balance.get("level", {})
	return _integer(level) and limits.has("min") and limits.has("max") and level >= limits.min and level <= limits.max

## Raw synchronized records retain null tiers/config_only/unresolved flags.
static func get_all_ingredients() -> Array:
	return ThsContentDatabase.get_all_ingredients().duplicate(true)

static func get_ingredient(card_id: Variant) -> Dictionary:
	if not _integer(card_id) or card_id < 0:
		return {}
	return ThsContentDatabase.get_ingredient(int(card_id)).duplicate(true)

## Null-tier entries stay unclassified; available through all/card-ID lookup.
static func get_ingredients_by_tier(tier: Variant) -> Array:
	var result: Array = []
	if not _integer(tier) or tier < 1:
		return result
	for row: Dictionary in get_all_ingredients():
		if row.get("tier") == tier:
			result.append(row)
	return result
