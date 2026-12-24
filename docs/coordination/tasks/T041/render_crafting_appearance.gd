extends Node
const Meta = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const Menu = preload("res://sense/ui/mobile/game_menu.gd")
const OUT := "res://docs/coordination/tasks/T041/"
var checks := 0

func check(ok: bool, context: String) -> void:
	checks += 1
	if not ok:
		push_error("T041 FAIL: " + context)
		get_tree().quit(1)
		assert(ok, context)

func _ready() -> void:
	_run.call_deferred()

func dataset(panel: Control, key: String) -> void:
	var selector := panel.find_child("DatasetSelector", true, false) as OptionButton
	var index: int = panel._datasets.keys().find(key)
	selector.select(index)
	selector.item_selected.emit(index)

func _run() -> void:
	var background := ColorRect.new()
	background.color = Color("1f1c22")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var menu := Menu.new()
	add_child(menu)
	check(Menu.TABS.size() == 7, "7 legacy tabs")
	check(Meta.VIEWS.size() == 15, "15 meta views")
	for tab: String in Menu.TABS:
		menu.open_tab(tab)
		check(menu.current_tab == tab and menu._content.get_child_count() > 0, "legacy " + tab)
	menu.open("crafting")
	var panel = menu._content.get_child(0)
	for view: String in Meta.VIEWS:
		panel.show_view(view)
		check(menu.current_tab == view and panel.current_view == view, "signal route " + view)
		for key: String in panel._datasets.keys():
			dataset(panel, key)
			check(panel._body.get_child_count() > 0, view + "/" + key)
			if panel._filter.visible:
				for index in range(panel._filter.item_count):
					panel._filter.select(index)
					panel._filter.item_selected.emit(index)
					check(panel._page == 0, "filter resets page")
					if view in ["crafting", "appearance"]:
						var selected: Variant = panel._filter_values[index]
						var matches: Array = panel._filtered_rows(selected)
						var expected_rows: Array = []
						for row: Dictionary in panel._datasets[key]:
							if selected == null or row.get(panel._catalog_filter_field()) == (null if selected is Dictionary else selected):
								expected_rows.append(row)
						check(matches == expected_rows, "exact filter subset " + key)
				panel._filter.select(0)
				panel._filter.item_selected.emit(0)
			panel._turn_page(100000)
			check(panel._next.disabled, "last page " + key)
			var count: int = panel._datasets[key].size()
			check(panel._page == maxi(0, ceili(float(count) / Meta.PAGE_SIZE) - 1), "exact last page " + key)
			panel._turn_page(-100000)
			check(panel._previous.disabled, "first page " + key)
	panel.show_view("crafting")
	var recipe := panel.find_child("RecipeSelector", true, false) as OptionButton
	var amount := panel.find_child("PreviewAmount", true, false) as SpinBox
	check(recipe.item_count == Meta.CraftingService.get_all_equipment_templates().size(), "template selector")
	recipe.select(1)
	recipe.item_selected.emit(1)
	amount.value = 2
	var output := panel.find_child("CraftingPreviewOutput", true, false) as Label
	check(output.text.contains("1.12") and output.text.contains(Meta.UNKNOWN), "level growth and unknown cost")
	amount.value = 10
	check(output.text.contains("max level"), "max level unavailable upgrade")
	dataset(panel, "Gem fusion (provisional)")
	recipe = panel.find_child("RecipeSelector", true, false)
	amount = panel.find_child("PreviewAmount", true, false)
	output = panel.find_child("CraftingPreviewOutput", true, false)
	amount.value = 5
	check(output.text.contains("stones: false"), "insufficient same-ID count")
	amount.value = 6
	check(output.text.contains("stones: true"), "eligible fusion preview")
	recipe.select(3)
	recipe.item_selected.emit(3)
	check(output.text.contains("max tier") and output.text.contains("stones: false"), "max gem tier")
	panel.show_view("appearance")
	var skins := 0
	var cosmetics := 0
	for key: String in panel._datasets:
		dataset(panel, key)
		if key in ["body", "eyes", "face_hair", "hair"]:
			skins += panel._datasets[key].size()
		else:
			cosmetics += panel._datasets[key].size()
	check(skins == 636 and cosmetics == 81, "636 skins / 81 cosmetics")
	dataset(panel, "hair")
	# Exhaustive 32 combinations of hair/bald, helmet, allow_hair, boots, facial hair.
	for bits in range(32):
		var keys := ["hair", "helmet", "allow_hair", "boots", "face_hair"]
		for i in range(keys.size()):
			var toggle := panel.find_child("Preview_" + keys[i], true, false) as CheckButton
			toggle.button_pressed = (bits & (1 << i)) != 0
		var preview: VBoxContainer = panel._preview
		var slots: Dictionary = preview.get_meta("equipped_slots")
		var expected := Meta.AppearanceService.resolve_paperdoll_layers(slots)
		for key: String in ["body_visible", "eyes_visible", "face_hair_visible", "hair_visible", "helmet_visible", "boots_visible", "bare_feet_visible"]:
			var indicator := panel.find_child(key, true, false) as CheckBox
			check(indicator.button_pressed == expected[key], "layer UI " + key)
		check(expected.hair_visible == ((bits & 1) != 0 and ((bits & 2) == 0 or (bits & 4) != 0)), "bald / helmet / allow_hair")
		check(expected.bare_feet_visible == ((bits & 8) == 0), "bare feet rule")
	for view: String in ["crafting", "appearance"]:
		menu.open_tab(view)
		panel = menu._content.get_child(0)
		if view == "appearance":
			dataset(panel, "hair")
		for _frame in range(8):
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var image := get_viewport().get_texture().get_image()
		check(image.get_size() == Vector2i(720, 1600), "portrait viewport")
		check(image.save_png(OUT + view + ".png") == OK, "save screenshot")
		print("T041 rendered ", view, " 720x1600")
	menu._show_drawer()
	check(menu._drawer.get_child(0).get_child(0).get_child_count() == Menu.DRAWER_ROWS.size(), "drawer routes")
	print("T041 PASS: ", checks, " checks; 15 views/all datasets/filters/pagination; 7 legacy tabs; crafting selectors; 636 skins/81 cosmetics; 32 layer combinations")
	get_tree().quit()
