class_name ThsCharacterAppearanceService
extends RefCounted
## Read-only catalogs and stateless visual rules, shared by offline and LAN callers.
## No ownership checks, texture loading, save writes or equipment mutation.

const Database = preload("res://sense/globals/ths_content_database.gd")
const APPEARANCE_PATH := "res://data/player/appearance.json"


static func get_appearance_config() -> Dictionary:
	var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(APPEARANCE_PATH))
	return raw.duplicate(true) if raw is Dictionary else {}


static func get_skins_by_section(section: Variant) -> Array:
	if not _skin_section(section):
		return []
	return Database.get_skins(section)


static func get_skin(section: Variant, card_id: Variant) -> Dictionary:
	if not _skin_section(section) or not _valid_id(card_id):
		return {}
	return Database.get_skin(section, int(card_id))


static func get_cosmetics_by_section(section: Variant) -> Array:
	if not _cosmetic_section(section):
		return []
	return Database.get_cosmetics(section)


static func get_cosmetic(section: Variant, card_id: Variant) -> Dictionary:
	if not _cosmetic_section(section) or not _valid_id(card_id):
		return {}
	return Database.get_cosmetic(section, int(card_id))


## Slots: body, eyes, face_hair, hair, helmet, boots. Unknown keys are ignored.
## A slot is a nonblank String visual ID, nonnegative integral numeric card ID,
## or a Dictionary with such an `id`. Null/empty/malformed slots mean unequipped.
## Helmet descriptor `allow_hair` must be boolean true; no truthy coercion.
## Output slot values are detached copies (null means default/unequipped).
## Default body/eyes are semantic flags, NOT invented catalog/asset IDs.
static func resolve_paperdoll_layers(equipped_slots: Dictionary) -> Dictionary:
	var layers: Dictionary = {}
	for slot: String in ["body", "eyes", "face_hair", "hair", "helmet", "boots"]:
		layers[slot] = _slot_copy(equipped_slots.get(slot))
	var has_hair: bool = layers.hair != null
	var has_helmet: bool = layers.helmet != null
	var has_boots: bool = layers.boots != null
	var allow_hair := false
	if layers.helmet is Dictionary:
		var flag: Variant = layers.helmet.get("allow_hair", false)
		allow_hair = flag is bool and flag == true
	layers["default_body"] = layers.body == null
	layers["default_eyes"] = layers.eyes == null
	layers["body_visible"] = true
	layers["eyes_visible"] = true
	layers["face_hair_visible"] = layers.face_hair != null
	layers["hair_visible"] = has_hair and (not has_helmet or allow_hair)
	layers["helmet_visible"] = has_helmet
	layers["boots_visible"] = has_boots
	layers["bare_feet_visible"] = not has_boots
	return layers


static func _skin_section(section: Variant) -> bool:
	return section is String and section in ["body", "eyes", "face_hair", "hair"]


static func _cosmetic_section(section: Variant) -> bool:
	return section is String and section in ["avatar_frames", "emojis"]


static func _valid_id(value: Variant) -> bool:
	# Bound before int conversion; reject overflow, fractions, NaN and booleans.
	if value is int:
		return value >= 0
	return value is float and is_finite(value) and value >= 0.0 \
		and value < 9223372036854775808.0 and value == floor(value)


static func _visual_id(value: Variant) -> bool:
	return (value is String and not value.strip_edges().is_empty()) or _valid_id(value)


static func _slot_copy(value: Variant) -> Variant:
	if value is Dictionary:
		return value.duplicate(true) if _visual_id(value.get("id")) else null
	return value if _visual_id(value) else null
