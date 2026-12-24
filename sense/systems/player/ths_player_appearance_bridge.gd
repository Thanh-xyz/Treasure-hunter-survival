class_name ThsPlayerAppearanceBridge
extends RefCounted
## Pure presentation plan; no textures loaded, nodes touched, or state persisted.
const Appearance = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const Catalog = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const SLOTS := ["body", "eyes", "face_hair", "hair", "helmet", "boots"]


## visibility uses the resolver's *_visible keys, including bare_feet_visible.
## Empty body/eyes paths mean retain semantic defaults, NOT hide the base rig.
## source_status: unequipped, verified, fallback (question icon), or missing.
## Verified describes file existence, not rig dimensions/animation compatibility.
static func build_render_plan(equipped_slots: Dictionary) -> Dictionary:
	var layers := Appearance.resolve_paperdoll_layers(equipped_slots)
	var paths: Dictionary = {}
	var visibility: Dictionary = {}
	var status := "unequipped"
	for slot: String in SLOTS:
		visibility[slot + "_visible"] = layers[slot + "_visible"]
		paths[slot] = ""
		if not visibility[slot + "_visible"] or layers[slot] == null:
			continue
		var value: Variant = layers[slot]
		var identifier: Variant = value.get("id") if value is Dictionary else value
		var category := "equipment" if slot in ["helmet", "boots"] else "skin"
		var path := Catalog.resolve_icon_path(category, identifier)
		if not _verified(path):
			status = "missing"
			continue
		paths[slot] = path
		if status != "missing":
			if path == Catalog.FALLBACK:
				status = "fallback"
			elif status == "unequipped":
				status = "verified"
	visibility["bare_feet_visible"] = layers.bare_feet_visible
	return {"layers": layers, "texture_paths": paths, "visibility": visibility, "source_status": status}


## active_loadout wins when it explicitly contains a slot (even null).
## gear_loadout supplies absent helmet/boots only; unrelated gear is ignored.
## Accept gear's card_id alias without modifying the caller's descriptor.
static func build_render_plan_from_runtime_summary(summary: Dictionary) -> Dictionary:
	var active: Variant = summary.get("active_loadout", {})
	var slots: Dictionary = active.duplicate(true) if active is Dictionary else {}
	var gear: Variant = summary.get("gear_loadout", {})
	if gear is Dictionary:
		for slot: String in ["helmet", "boots"]:
			if slots.has(slot) or not gear.has(slot):
				continue
			var value: Variant = gear[slot]
			if value is Dictionary:
				value = value.duplicate(true)
				if not value.has("id") and value.has("card_id"):
					value["id"] = value.card_id
			slots[slot] = value
	return build_render_plan(slots)


## Counts non-empty entries (not unique paths). Invalid non-string entries are
## reported too; malformed texture_paths containers fail closed.
static func verify_plan_textures(plan: Dictionary) -> Dictionary:
	var missing: Array[String] = []
	var checked := 0
	var paths: Variant = plan.get("texture_paths", {})
	if not paths is Dictionary:
		missing.append("texture_paths")
		return {"ok": false, "checked": checked, "missing": missing}
	for value: Variant in paths.values():
		if value is String and value.is_empty():
			continue
		checked += 1
		if not value is String or not _verified(value):
			missing.append(str(value))
	missing.sort()
	return {"ok": missing.is_empty(), "checked": checked, "missing": missing}


static func _verified(path: String) -> bool:
	return path.begins_with("res://") and path.ends_with(".png") \
		and (FileAccess.file_exists(path) or ResourceLoader.exists(path))
