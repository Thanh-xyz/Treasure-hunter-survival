extends Node
const Bridge = preload("res://sense/systems/player/ths_player_appearance_bridge.gd")
const Appearance = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const Catalog = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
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
	var bare := Bridge.build_render_plan({})
	check(bare.layers == Appearance.resolve_paperdoll_layers({}), "delegate exact defaults")
	check(not bare.visibility.hair_visible and bare.visibility.bare_feet_visible, "bald barefoot starter")
	check(bare.visibility.body_visible and bare.visibility.eyes_visible, "default body and eyes retained")
	check(bare.source_status == "unequipped", "starter status")
	for path: String in bare.texture_paths.values():
		check(path == "", "unequipped paths empty")
	check(Bridge.verify_plan_textures(bare) == {"ok": true, "checked": 0, "missing": []}, "empty verification")
	for has_hair: bool in [false, true]:
		for has_helmet: bool in [false, true]:
			for has_boots: bool in [false, true]:
				for allow: bool in [false, true]:
					var slots := {}
					if has_hair: slots.hair = {"id": "hair_0", "nested": {"colors": [1, 2]}}
					if has_helmet: slots.helmet = {"id": "helmet_0", "allow_hair": allow}
					if has_boots: slots.boots = "boot_0"
					var before := slots.duplicate(true)
					var plan := Bridge.build_render_plan(slots)
					check(plan.layers == Appearance.resolve_paperdoll_layers(slots), "exact resolver layers")
					check(plan.visibility.hair_visible == (has_hair and (not has_helmet or allow)), "helmet hair matrix")
					check(plan.visibility.boots_visible == has_boots and plan.visibility.bare_feet_visible != has_boots, "boots exclusion")
					for slot: String in Bridge.SLOTS:
						check(plan.texture_paths[slot].is_empty() == (not plan.visibility[slot + "_visible"] or plan.layers[slot] == null), "visible equipped path only")
					var verified := Bridge.verify_plan_textures(plan)
					check(verified.ok and verified.missing.is_empty(), "all paths verified")
					check(plan == Bridge.build_render_plan(slots) and slots == before, "deterministic and read only")
					if has_hair:
						plan.layers.hair.nested.colors.clear()
						check(slots == before, "nested descriptor detached")
					plan.texture_paths.clear()
					plan.visibility.clear()
					check(Bridge.build_render_plan(slots).texture_paths.size() == 6, "outputs independent")
	for slot: String in ["body", "eyes", "face_hair", "hair"]:
		var row: Dictionary = Appearance.get_skins_by_section(slot)[0]
		var plan := Bridge.build_render_plan({slot: row.id})
		check(plan.texture_paths[slot] == Catalog.resolve_icon_path("skin", row.id), "catalog numeric ID " + slot)
		check(Bridge.verify_plan_textures(plan).ok, "skin texture exists")
	var known := Bridge.build_render_plan({"hair": "hair_0"})
	check(known.source_status == "verified" and known.texture_paths.hair.ends_with("/hair_0.png"), "known source path not placeholder")
	var unknown := Bridge.build_render_plan({"hair": "T070_missing_visual"})
	check(unknown.source_status == "fallback" and unknown.texture_paths.hair == Catalog.FALLBACK, "honest fallback")
	for bad: Variant in [null, true, "", [], {}, {"id": []}, -1, INF]:
		check(Bridge.build_render_plan({"hair": bad, "helmet": bad, "boots": bad}) == bare, "malformed slots safe")
	for bad: Variant in [1, "true", null, []]:
		check(not Bridge.build_render_plan({"hair": "hair_0", "helmet": {"id": "helmet_0", "allow_hair": bad}}).visibility.hair_visible, "strict allow_hair")
	_runtime()
	var invalid := Bridge.verify_plan_textures({"texture_paths": {"a": "res://T070_missing.png", "b": "user://invalid.png", "c": ""}})
	check(not invalid.ok and invalid.checked == 2 and invalid.missing.size() == 2, "missing paths reported")
	check(not Bridge.verify_plan_textures({"texture_paths": []}).ok, "malformed paths safe")
	check(not Bridge.verify_plan_textures({"texture_paths": {"a": 1}}).ok, "non-string path safe")
	print("ThsPlayerAppearanceBridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)


func _runtime() -> void:
	var runtime := Runtime.new()
	check(Bridge.build_render_plan_from_runtime_summary(runtime.get_state_summary()) == Bridge.build_render_plan({}), "real runtime defaults")
	var hair_id: Variant = Appearance.get_skins_by_section("hair")[0].id
	check(runtime.dispatch_command({"type": "equip_appearance", "slots": {"hair": hair_id}}).ok, "real runtime appearance command")
	var summary := runtime.get_state_summary()
	var before := runtime.export_snapshot()
	check(Bridge.build_render_plan_from_runtime_summary(summary) == Bridge.build_render_plan(summary.active_loadout), "real summary delegation")
	summary.gear_loadout = {"helmet": {"id": "helmet_0", "allow_hair": true}, "boots": {"card_id": "boot_0"}, "weapon": {"id": "ignored"}}
	var original := summary.duplicate(true)
	var plan := Bridge.build_render_plan_from_runtime_summary(summary)
	check(plan.visibility.helmet_visible and plan.visibility.hair_visible and plan.visibility.boots_visible, "optional gear descriptors")
	check(plan.layers.boots.id == "boot_0", "gear card_id alias")
	plan.layers.helmet.allow_hair = false
	check(summary == original and runtime.export_snapshot() == before, "summary and runtime untouched")
	summary.active_loadout.helmet = null
	summary.active_loadout.boots = null
	plan = Bridge.build_render_plan_from_runtime_summary(summary)
	check(not plan.visibility.helmet_visible and plan.visibility.bare_feet_visible, "explicit active slot overrides gear")
	for bad: Variant in [null, [], true, "bad"]:
		check(Bridge.build_render_plan_from_runtime_summary({"active_loadout": bad, "gear_loadout": bad}) == Bridge.build_render_plan({}), "malformed summary containers")
