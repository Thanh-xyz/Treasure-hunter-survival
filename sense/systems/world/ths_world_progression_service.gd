class_name ThsWorldProgressionService
extends RefCounted
## Read-only rules shared by offline callers and LAN hosts. No scene, RNG,
## inventory, save or network state is accessed. Coordinates are TILE coordinates.
## Legacy dig/loot tables remain provisional; wiki blocks remain approximate.
const WORLD_PATH := "res://data/world/overworld.json"
const DIG_PATH := "res://data/world/dig_tiles.json"
const LOOT_PATH := "res://data/world/loot_tables.json"
const OBJECTS_PATH := "res://data/world/ths_objects.json"
const ZONE_RULE_SOURCE := "res://assets/assets-ths/code-analysis/configs/Dialog.json#10"

static func _read(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	return parsed.duplicate(true) if parsed is Dictionary else {}

static func get_overworld() -> Dictionary:
	return _read(WORLD_PATH)

static func get_dig_tiles() -> Dictionary:
	return _read(DIG_PATH)

static func get_loot_tables() -> Dictionary:
	return _read(LOOT_PATH)

static func get_objects() -> Dictionary:
	return _read(OBJECTS_PATH)

static func get_dig_tile(tile_id: Variant) -> Dictionary:
	if not tile_id is String:
		return {}
	return get_dig_tiles().get("tiles", {}).get(tile_id, {}).duplicate(true)

static func get_loot_table(table_id: Variant) -> Array:
	if not table_id is String:
		return []
	return get_loot_tables().get("tables", {}).get(table_id, []).duplicate(true)

static func get_square_block(block_index: Variant) -> Dictionary:
	if not _integer(block_index) or block_index < 0:
		return {}
	for row: Dictionary in get_objects().get("square_blocks", []):
		if row.get("block_index") == block_index:
			return row.duplicate(true)
	return {}

## Canonical ring IDs in centre-to-edge order, not legacy combat zone IDs.
static func list_zones() -> Array:
	var world := get_overworld()
	if not world.has("village_half"):
		return []
	var result: Array = ["village"]
	for row: Array in world.get("rings", []):
		result.append(row[0])
	return result

static func _integer(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) == floor(float(value))

## Same inclusive village/outer bounds and sinusoidal border wobble as WorldLayout.
## Reject fractional tiles, booleans, strings, nonfinite and out-of-world values.
## The outer Snow edge is clamped, even when wobble exceeds the last ring extent.
static func zone_at(x: Variant, y: Variant) -> String:
	if not _integer(x) or not _integer(y):
		return ""
	var world := get_overworld()
	var rings: Array = world.get("rings", [])
	if rings.is_empty() or not world.has("village_half"):
		return ""
	var distance := maxf(absf(float(x)), absf(float(y)))
	if distance > float(rings.back()[1]):
		return ""
	if distance <= float(world.village_half):
		return "village"
	var offset := float(world.get("border_wobble", 0.0)) * (
		0.45 * sin(float(x) * 0.13 + 0.7)
		+ 0.35 * sin(float(y) * 0.11 + 1.9)
		+ 0.2 * sin((float(x) + float(y)) * 0.05 + 0.3))
	for row: Array in rings:
		if distance + offset <= float(row[1]):
			return row[0]
	return rings.back()[0]

## Exact canonical or legacy ID only; unknown values never default to a safe zone.
static func _canonical(zone: Variant) -> String:
	if not zone is String:
		return ""
	if zone == "town" or zone == "village":
		return "village"
	for row: Array in get_overworld().get("rings", []):
		if zone == row[0] or zone == row[2]:
			return row[0]
	return ""

## A false flag is NOT admission/safety authorization: validate zone_at != "".
static func is_danger_zone(zone: Variant) -> bool:
	return _canonical(zone) in ["ash", "snow"]

static func is_danger_at(x: Variant, y: Variant) -> bool:
	return is_danger_zone(zone_at(x, y))

## Dialog 10 verifies category gold drop rates and item count (ingredients included).
## Category mapping follows existing player.gd: town=safe, greenwood=neutral,
## cinderwaste/frostvale=danger. Does NOT infer item eligibility, rounding,
## killer ownership, respawn timing or a 25% item-drop roll from older designs.
static func get_death_penalty(zone: Variant) -> Dictionary:
	var canonical := _canonical(zone)
	if canonical.is_empty():
		return {}
	var category := "danger"
	var gold_rate := 0.30
	var count := 1
	if canonical == "village":
		category = "safe"
		gold_rate = 0.10
		count = 0
	elif canonical == "meadow":
		category = "neutral"
		gold_rate = 0.20
		count = 0
	return {"zone_id": canonical, "category": category,
		"danger_zone": category == "danger", "pk_enabled": category != "safe",
		"gold_drop_rate": gold_rate, "item_drop_count": count,
		"includes_ingredients": count == 1, "cause": "any",
		"item_eligibility": "unspecified_in_dialog_10", "source": ZONE_RULE_SOURCE}
