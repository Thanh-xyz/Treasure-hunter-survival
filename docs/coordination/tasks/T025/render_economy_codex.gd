extends Control
## Reproducible UI route/filter/paging checks and software-GL screenshots.
const OUT := "res://docs/coordination/tasks/T025/"
const EconomyService = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
var checks := 0


func verify(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		push_error("FAIL: " + message)
		get_tree().quit(1)
		assert(ok, message)


func settle() -> void:
	for i in range(5):
		await get_tree().process_frame


func capture(file: String) -> void:
	await settle()
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	verify(image.get_size() == Vector2i(720, 1600), "portrait image size")
	verify(image.save_png(OUT + file) == OK, "save screenshot " + file)


func select_dataset(panel: ThsMetaPanel, index: int) -> void:
	var selector := panel.find_child("DatasetSelector", true, false) as OptionButton
	selector.select(index)
	selector.item_selected.emit(index)


func _ready() -> void:
	get_window().size = Vector2i(720, 1600)
	get_viewport().content_scale_size = Vector2i(720, 1600)
	SaveService.enabled = false
	theme = UiTheme.get_theme()
	var bg := ColorRect.new()
	bg.color = Color("111720")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var menu := GameMenu.new()
	add_child(menu)
	await settle()
	verify(GameMenu.TABS == ["hero", "pet", "mount", "quest", "map", "village", "system"], "seven legacy tabs")
	verify(ThsMetaPanel.VIEWS.size() == 11, "nine original plus two new views")
	for route: String in ThsMetaPanel.VIEWS:
		menu.open(route)
		await settle()
		verify(menu.current_tab == route, "route " + route)
		var panel := menu._content.get_child(0) as ThsMetaPanel
		verify(panel != null and panel.current_view == route, "panel route " + route)
	menu.open("economy")
	await settle()
	var panel := menu._content.get_child(0) as ThsMetaPanel
	verify(panel._datasets.Items.size() == 121, "121 Items")
	verify(panel._datasets.Currencies.size() == 57, "57 Currencies")
	verify(panel._datasets.Boxes.size() == 835, "835 Boxes")
	verify(panel._summary.text.contains("TeamBattle Kill Point") and panel._summary.text.contains("Announcement"), "both Currency 22 names surfaced")
	await capture("economy.png")
	for dataset in range(3):
		select_dataset(panel, dataset)
		var count: int = panel._datasets[panel._dataset].size()
		var pages := ceili(float(count) / panel.PAGE_SIZE)
		for page in range(pages):
			panel._page = page
			panel._refresh()
			verify(panel._body.get_child_count() == mini(panel.PAGE_SIZE, count - page * panel.PAGE_SIZE), "economy page coverage")
		panel._turn_page(999)
		verify(panel._next.disabled and panel._page == pages - 1, "last page clamp")
		panel._turn_page(-999)
		verify(panel._previous.disabled and panel._page == 0, "first page clamp")
	select_dataset(panel, 1)
	panel._page = 2
	panel._refresh()
	await capture("currencies.png")
	select_dataset(panel, 2)
	for i in range(panel._datasets.Boxes.size()):
		if int(panel._datasets.Boxes[i].id) == 38:
			panel._page = i / panel.PAGE_SIZE
			break
	panel._refresh()
	verify(panel._summary.text.contains("rare_type 0") and panel._summary.text.contains("rare_type 1"), "Box 38 discriminator summaries")
	await capture("boxes.png")
	panel.show_view("codex")
	await settle()
	verify(menu.current_tab == "codex" and menu._title.text == "Codex", "view_changed signal updates menu")
	verify(panel._datasets.Quests.size() == 567 and panel._datasets.Titles.size() == 149, "567 Quests / 149 Titles")
	await capture("codex.png")
	for page in range(71):
		panel._page = page
		panel._refresh()
		verify(panel._body.get_child_count() == mini(panel.PAGE_SIZE, 567 - page * panel.PAGE_SIZE), "quest page coverage")
	var summary := EconomyService.get_quest_summary()
	for i in range(1, panel._filter_values.size()):
		panel._filter.select(i)
		panel._filter.item_selected.emit(i)
		var value: Dictionary = panel._filter_values[i]
		var count: int = summary[value.group][value.id].count
		verify(panel._filtered_rows(value).size() == count, "quest filter exact summary count")
		verify(panel._page == 0, "filter resets pagination")
		verify(panel._filter.get_item_text(i).contains("(%d)" % count), "filter count caption")
	select_dataset(panel, 1)
	verify(not panel._filter.visible, "no stale quest filter in Titles")
	verify(panel._body.get_child_count() == 8, "title first page")
	await capture("titles.png")
	for page in range(19):
		panel._page = page
		panel._refresh()
		verify(panel._body.get_child_count() == mini(panel.PAGE_SIZE, 149 - page * panel.PAGE_SIZE), "title page coverage")
	panel._turn_page(999)
	verify(panel._body.get_child_count() == 5 and panel._next.disabled, "title final page")
	menu._show_drawer()
	await settle()
	for route: String in ["economy", "codex"]:
		var index := -1
		for i in range(GameMenu.DRAWER_ROWS.size()):
			if GameMenu.DRAWER_ROWS[i][1] == route:
				index = i
		verify(index >= 0, "drawer entry " + route)
		var button := menu._drawer.get_node("DrawerRow%d" % index) as Button
		verify(not button.disabled and button.get_global_rect().end.y <= 1600, "reachable drawer row " + route)
		button.pressed.emit()
		verify(menu.current_tab == route and not menu._drawer_visible, "drawer navigates " + route)
	print("T025 UI checks: %d passed, 0 failed" % checks)
	get_tree().quit(0)
