class_name ThsCombatDropService
extends RefCounted
## Read-only source records shared by offline play, UI and LAN hosts.
## No global caches, RNG consumption, combat-stat inference or reward grants.
const MOBS_PATH := "res://data/monsters/ths_mobs.json"
const BOSSES_PATH := "res://data/bosses/ths_bosses.json"
const OBJECTS_PATH := "res://data/world/ths_objects.json"
const INGREDIENTS_PATH := "res://data/ingredients/ths_ingredients.json"

static func _rows(path: String, section: String = "") -> Array:
	var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not section.is_empty():
		raw = raw.get(section, []) if raw is Dictionary else []
	return raw.duplicate(true) if raw is Array else []

static func _key(value: String) -> String:
	return value.strip_edges().to_lower().replace(" ", "")

static func _named(rows: Array, query: String, fields: Array) -> Dictionary:
	var key := _key(query)
	if key.is_empty():
		return {}
	for row: Dictionary in rows:
		for field: String in fields:
			if row.get(field) is String and _key(row[field]) == key:
				return row.duplicate(true)
	return {}

static func _by_id(rows: Array, field: String, value: Variant) -> Dictionary:
	if not (value is int or value is float) or not is_finite(float(value)) or value < 0 or float(value) != floor(float(value)):
		return {}
	for row: Dictionary in rows:
		if row.get(field) == value:
			return row.duplicate(true)
	return {}

static func get_all_mobs() -> Array:
	return _rows(MOBS_PATH)

static func get_mob(name_or_alias: String) -> Dictionary:
	return _named(get_all_mobs(), name_or_alias, ["name", "wiki_name", "alias"])

static func get_mob_by_card_id(card_id: Variant) -> Dictionary:
	return _by_id(get_all_mobs(), "card_id", card_id)

## Exact zone filter (case/space insensitive); Camp Fire is a separate zone.
static func get_mobs_by_zone(zone: String) -> Array:
	var result: Array = []
	for row: Dictionary in get_all_mobs():
		if _key(str(row.get("zone", ""))) == _key(zone):
			result.append(row)
	return result

static func get_all_major_bosses() -> Array:
	return _rows(BOSSES_PATH, "major_bosses")

static func get_major_boss(name_or_alias: String) -> Dictionary:
	return _named(get_all_major_bosses(), name_or_alias, ["name", "wiki_name", "alias"])

static func get_major_boss_by_card_id(card_id: Variant) -> Dictionary:
	return _by_id(get_all_major_bosses(), "card_id", card_id)

static func get_all_boss_cards() -> Array:
	return _rows(BOSSES_PATH, "all_boss_cards")

static func get_boss_card_by_card_id(card_id: Variant) -> Dictionary:
	return _by_id(get_all_boss_cards(), "id", card_id)

## Resolve wiki aliases through major records without merging different schemas.
static func get_boss_card(name_or_alias: String) -> Dictionary:
	var direct := _named(get_all_boss_cards(), name_or_alias, ["name", "wiki_name", "alias"])
	if not direct.is_empty():
		return direct
	var major := get_major_boss(name_or_alias)
	return get_boss_card_by_card_id(major.card_id) if not major.is_empty() else {}

static func get_all_square_blocks() -> Array:
	return _rows(OBJECTS_PATH, "square_blocks")

static func get_square_block(block_index: Variant) -> Dictionary:
	return _by_id(get_all_square_blocks(), "block_index", block_index)

## Source has no names. "Square Block N" is a UI lookup label, N is the
## zero-based source block_index (0..8), not an invented authentic name.
static func get_square_block_by_name(name_or_alias: String) -> Dictionary:
	var direct := _named(get_all_square_blocks(), name_or_alias, ["name", "wiki_name", "alias"])
	if not direct.is_empty():
		return direct
	for row: Dictionary in get_all_square_blocks():
		if _key(name_or_alias) == _key("Square Block %d" % int(row.block_index)):
			return row
	return {}

## Caller supplies a seeded uniform sample in [0,1). Success is sample < p.
## Invalid samples/indices fail closed. Only rolls drop occurrence; booty text
## does not specify item weights, quantities or a concrete reward to grant.
static func roll_square_block_drop(block_index: Variant, rng_value: float) -> bool:
	if not is_finite(rng_value) or rng_value < 0.0 or rng_value >= 1.0:
		return false
	var block := get_square_block(block_index)
	return not block.is_empty() and rng_value < float(block.drop_rate_prob)

static func get_all_ingredients() -> Array:
	return _rows(INGREDIENTS_PATH)

static func get_ingredient_by_card_id(card_id: Variant) -> Dictionary:
	return _by_id(get_all_ingredients(), "card_id", card_id)

static func get_ingredient_by_code_name(code_name: String) -> Dictionary:
	return _named(get_all_ingredients(), code_name, ["code_name"])

## Match only published tiers. Null-tier config_only records stay unclassified;
## tier 5 also exists in source and is intentionally not discarded or remapped.
static func get_ingredients_by_tier(tier: Variant) -> Array:
	var result: Array = []
	if not (tier is int or tier is float) or not is_finite(float(tier)) or tier < 1 or float(tier) != floor(float(tier)):
		return result
	for row: Dictionary in get_all_ingredients():
		if row.get("tier") == tier:
			result.append(row)
	return result
