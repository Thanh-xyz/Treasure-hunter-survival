class_name ThsCollectionsArtifactsService
extends RefCounted
## Read-only catalog/progress helpers shared by UI, offline play and LAN hosts.
## Ownership means membership in the caller's explicit unlocked card-ID set only.
## No acquisition, crafting, equip, reward or unlock formula is inferred.
const Content = preload("res://sense/globals/ths_content_database.gd")
const SKIN_SECTIONS := ["body", "eyes", "face_hair", "hair"]
const COSMETIC_SECTIONS := ["avatar_frames", "emojis"]

static func _id(value: Variant) -> bool:
	# Accept integral JSON numbers, but never strings, booleans or truncation.
	return (value is int or value is float) and is_finite(float(value)) and value >= 0 and value < 9223372036854775807 and float(value) == floor(float(value))

static func get_artifact(card_id: Variant) -> Dictionary:
	return Content.get_artifact(int(card_id)) if _id(card_id) else {}

static func get_all_artifacts() -> Array:
	return Content.get_all_artifacts()

static func get_artifacts_by_category(category: String) -> Array:
	var result: Array = []
	for row: Dictionary in get_all_artifacts():
		if row.get("category") == category:
			result.append(row)
	return result

static func get_collection(card_id: Variant) -> Dictionary:
	return Content.get_collection(int(card_id)) if _id(card_id) else {}

static func get_all_collections() -> Array:
	return Content.get_all_collections()

static func get_collections_by_equipment_type(equipment_type: Variant) -> Array:
	return Content.get_collections_by_equipment_type(int(equipment_type)) if _id(equipment_type) else []

static func get_skins(section: String) -> Array:
	return Content.get_skins(section) if section in SKIN_SECTIONS else []

static func get_skin(section: String, card_id: Variant) -> Dictionary:
	return Content.get_skin(section, int(card_id)) if section in SKIN_SECTIONS and _id(card_id) else {}

static func get_cosmetics(section: String) -> Array:
	return Content.get_cosmetics(section) if section in COSMETIC_SECTIONS else []

static func get_cosmetic(section: String, card_id: Variant) -> Dictionary:
	return Content.get_cosmetic(section, int(card_id)) if section in COSMETIC_SECTIONS and _id(card_id) else {}

static func get_all_leaderboards() -> Array:
	return Content.get_all_leaderboards()

static func get_leaderboard(leaderboard_id: Variant) -> Dictionary:
	return Content.get_leaderboard(int(leaderboard_id)) if _id(leaderboard_id) else {}

static func get_leaderboards_by_type(leaderboard_type: Variant) -> Array:
	return Content.get_leaderboards_by_type(int(leaderboard_type)) if _id(leaderboard_type) else []

## null selects the entire collection catalog; any other value is an exact
## equipmentType filter. Unavailable records remain in the denominator.
## Unknown nonnegative owned IDs are ignored; duplicates count once. Malformed
## input fails closed as {} (not a misleading zero-progress successful result).
## Empty filters have fraction=0 and complete=false, never vacuous completion.
## ID lists follow source order, independent of the order of owned_card_ids.
static func collection_summary(owned_card_ids: Variant, equipment_type: Variant = null) -> Dictionary:
	if not owned_card_ids is Array or (equipment_type != null and not _id(equipment_type)):
		return {}
	var owned: Dictionary = {}
	for card_id: Variant in owned_card_ids:
		if not _id(card_id):
			return {}
		owned[int(card_id)] = true
	var rows: Array = get_all_collections() if equipment_type == null else get_collections_by_equipment_type(equipment_type)
	var unlocked: Array = []
	var missing: Array = []
	for row: Dictionary in rows:
		var card_id := int(row.id)
		if owned.has(card_id):
			unlocked.append(card_id)
		else:
			missing.append(card_id)
	return {"total": rows.size(), "unlocked_count": unlocked.size(),
		"missing_count": missing.size(), "unlocked_ids": unlocked, "missing_ids": missing,
		"fraction": float(unlocked.size()) / rows.size() if not rows.is_empty() else 0.0,
		"complete": not rows.is_empty() and missing.is_empty()}
