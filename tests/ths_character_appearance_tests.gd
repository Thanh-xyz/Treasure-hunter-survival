extends Node

const Service = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const Database = preload("res://sense/globals/ths_content_database.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0


func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)


func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 contracts")
	test_catalogs()
	test_layers()
	print("Character appearance: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)


func test_catalogs() -> void:
	var config: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(Service.APPEARANCE_PATH))
	check(Service.get_appearance_config() == config, "exact legacy appearance config")
	var copy := Service.get_appearance_config()
	copy.outfits.tank.common = "mutated"
	check(Service.get_appearance_config() == config, "nested config isolation")
	var total_skins := 0
	var total_cosmetics := 0
	for catalog: String in ["skins", "cosmetics"]:
		var is_skin := catalog == "skins"
		var path: String = Database.SKINS_PATH if is_skin else Database.COSMETICS_PATH
		var raw: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(path))
		var sections: Array = ["body", "eyes", "face_hair", "hair"] if is_skin else ["avatar_frames", "emojis"]
		for section: String in sections:
			var rows: Array = Service.get_skins_by_section(section) if is_skin else Service.get_cosmetics_by_section(section)
			check(rows == raw[section], "exact section/order " + section)
			if is_skin:
				total_skins += rows.size()
			else:
				total_cosmetics += rows.size()
			for row: Dictionary in rows:
				var found: Dictionary = Service.get_skin(section, row.id) if is_skin else Service.get_cosmetic(section, row.id)
				check(found == row, "exact record including raw nulls/flags")
				found.languageItem[0].Name = "mutation"
				found.clanStoreRequireData.minLevelRequire = -1
				var again: Dictionary = Service.get_skin(section, row.id) if is_skin else Service.get_cosmetic(section, row.id)
				check(again == row, "nested record isolation")
			rows[0].languageItem.clear()
			rows.clear()
			var again_rows: Array = Service.get_skins_by_section(section) if is_skin else Service.get_cosmetics_by_section(section)
			check(again_rows == raw[section], "nested section isolation")
	check(total_skins == 636 and total_cosmetics == 81, "catalog totals 636/81")
	for bad: Variant in [null, true, 1, 1.5, [], {}, "", "BODY", "missing", " body "]:
		check(Service.get_skins_by_section(bad).is_empty(), "invalid skin section")
		check(Service.get_cosmetics_by_section(bad).is_empty(), "invalid cosmetic section")
		check(Service.get_skin(bad, 31).is_empty(), "invalid skin lookup section")
		check(Service.get_cosmetic(bad, 1192).is_empty(), "invalid cosmetic lookup section")
	for bad: Variant in [null, true, "31", [], {}, -1, 31.5, NAN, INF, -INF, 1e30, 999999]:
		check(Service.get_skin("body", bad).is_empty(), "invalid/missing skin ID")
		check(Service.get_cosmetic("avatar_frames", bad).is_empty(), "invalid/missing cosmetic ID")
	check(Service.get_skin("body", 31.0) == Service.get_skin("body", 31), "integral JSON IDs")
	check(Service.get_skin("hair", 31).is_empty(), "section scoped IDs")
	check(Service.get_cosmetics_by_section("hair").is_empty(), "no cross-catalog section")


func test_layers() -> void:
	var bare := Service.resolve_paperdoll_layers({})
	check(bare.default_body and bare.default_eyes and bare.body_visible and bare.eyes_visible, "default bare body/eyes")
	check(not bare.hair_visible and not bare.helmet_visible and not bare.boots_visible and bare.bare_feet_visible, "bald barefoot starter")
	for has_hair: bool in [false, true]:
		for has_helmet: bool in [false, true]:
			for has_boots: bool in [false, true]:
				for allow: bool in [false, true]:
					var slots: Dictionary = {}
					if has_hair:
						slots.hair = {"id": "hair_visual", "nested": {"colors": [1, 2]}}
					if has_helmet:
						slots.helmet = {"id": "helm_visual", "allow_hair": allow}
					if has_boots:
						slots.boots = "boots_visual"
					var before := slots.duplicate(true)
					var result := Service.resolve_paperdoll_layers(slots)
					check(result.hair_visible == (has_hair and (not has_helmet or allow)), "hair truth table")
					check(result.boots_visible == has_boots and result.bare_feet_visible == not has_boots, "feet truth table")
					check(result.helmet_visible == has_helmet, "helmet truth table")
					check(slots == before and result == Service.resolve_paperdoll_layers(slots), "pure deterministic resolution")
					if has_hair:
						result.hair.nested.colors.clear()
						check(slots == before, "resolver nested copy isolation")
					slots.erase("helmet")
					slots.erase("boots")
					var removed := Service.resolve_paperdoll_layers(slots)
					check(removed.hair_visible == has_hair and removed.bare_feet_visible, "removal restores hair only when equipped and bare feet")
	for bad: Variant in [null, false, true, "", "  ", -1, 0.5, NAN, INF, [], {}, {"allow_hair": true}, {"id": []}]:
		check(Service.resolve_paperdoll_layers({"hair": bad, "boots": bad, "helmet": bad, "body": bad, "eyes": bad}) == bare, "malformed slots fail closed")
	for bad: Variant in [1, "true", [], {}, null]:
		check(not Service.resolve_paperdoll_layers({"hair": 31, "helmet": {"id": "helm", "allow_hair": bad}}).hair_visible, "strict boolean allow_hair")
	check(Service.resolve_paperdoll_layers({"allow_hair": true, "helmet": "helm", "hair": "hair"}).hair_visible == false, "top-level permission ignored")
	var custom := Service.resolve_paperdoll_layers({"body": 31, "eyes": {"id": 32}, "face_hair": "beard", "unknown": "ignored"})
	check(not custom.default_body and not custom.default_eyes and custom.face_hair_visible, "custom body eyes facial hair")
	check(Service.resolve_paperdoll_layers({"unknown": "ignored"}) == bare, "unknown keys ignored")
