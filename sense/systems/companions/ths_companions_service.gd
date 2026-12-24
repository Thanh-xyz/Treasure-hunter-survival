class_name ThsCompanionsService
extends RefCounted
## Read-only THS mount/pet catalogs shared by offline play, UI and LAN hosts.
## No equip, rolling, upgrade, acquisition or save mutation is performed.
const Content = preload("res://sense/globals/ths_content_database.gd")

static func _id(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and value >= 0 and value < 9223372036854775807 and float(value) == floor(float(value))

static func get_all_mounts() -> Array:
	return Content.get_all_mounts()

static func get_mount(card_id: Variant) -> Dictionary:
	return Content.get_mount(int(card_id)) if _id(card_id) else {}

static func get_mounts_by_rarity(rare_type: Variant) -> Array:
	return _rarity(get_all_mounts(), rare_type)

static func get_all_pets() -> Array:
	return Content.get_all_pets()

static func get_pet(card_id: Variant) -> Dictionary:
	return Content.get_pet(int(card_id)) if _id(card_id) else {}

static func get_pets_by_rarity(rare_type: Variant) -> Array:
	return _rarity(get_all_pets(), rare_type)

static func _rarity(rows: Array, rare_type: Variant) -> Array:
	var result: Array = []
	if not _id(rare_type):
		return result
	for row: Dictionary in rows:
		if row.rare_type == rare_type:
			result.append(row)
	return result

## Returns {stats: Array[Dictionary]}; null explicitly selects an empty slot.
## Any non-null invalid/unknown/wrong-kind ID fails the whole request as {}.
## Group by ALL three source enum fields, summing minValue/maxValue/value
## independently, in first-seen order (mount then pet). Ranges are not rolls:
## source value=0 stays zero; no midpoint/base stat or upgrade is inferred.
static func compute_companion_stats(mount_card_id: Variant, pet_card_id: Variant) -> Dictionary:
	var mount := get_mount(mount_card_id) if mount_card_id != null else {}
	var pet := get_pet(pet_card_id) if pet_card_id != null else {}
	if (mount_card_id != null and mount.is_empty()) or (pet_card_id != null and pet.is_empty()):
		return {}
	var stats: Array = []
	var indices: Dictionary = {}
	for row: Dictionary in [mount, pet]:
		for stat: Dictionary in row.get("stats", []):
			var key := "%s:%s:%s" % [stat.statType, stat.statDataType, stat.statValueType]
			if not indices.has(key):
				indices[key] = stats.size()
				stats.append(stat.duplicate(true))
			else:
				var total: Dictionary = stats[indices[key]]
				for field: String in ["minValue", "maxValue", "value"]:
					total[field] += stat[field]
	return {"stats": stats}

## Returns {mounts: summary, pets: summary}. Each summary has total,
## owned_count, missing_count, owned_ids, missing_ids, fraction and complete.
## Unknown nonnegative IDs ignored; duplicates counted once. Malformed input
## fails closed as {}. Lists retain source order; caller ownership is untouched.
static func collection_progress(owned_card_ids: Variant) -> Dictionary:
	if not owned_card_ids is Array:
		return {}
	var owned: Dictionary = {}
	for card_id: Variant in owned_card_ids:
		if not _id(card_id):
			return {}
		owned[int(card_id)] = true
	return {"mounts": _progress(get_all_mounts(), owned), "pets": _progress(get_all_pets(), owned)}

static func _progress(rows: Array, owned: Dictionary) -> Dictionary:
	var owned_ids: Array = []
	var missing_ids: Array = []
	for row: Dictionary in rows:
		var card_id := int(row.id)
		if owned.has(card_id):
			owned_ids.append(card_id)
		else:
			missing_ids.append(card_id)
	return {"total": rows.size(), "owned_count": owned_ids.size(),
		"missing_count": missing_ids.size(), "owned_ids": owned_ids, "missing_ids": missing_ids,
		"fraction": float(owned_ids.size()) / rows.size() if not rows.is_empty() else 0.0,
		"complete": not rows.is_empty() and missing_ids.is_empty()}
