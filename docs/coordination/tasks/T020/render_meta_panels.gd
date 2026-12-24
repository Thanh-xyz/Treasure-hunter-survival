extends Node
## Deterministic integration proof: real drawer routes and all service datasets.

func _ready() -> void:
	get_window().size = Vector2i(720, 1600)
	get_tree().root.content_scale_size = Vector2i(720, 1600)
	var menu := GameMenu.new()
	add_child(menu)
	await get_tree().process_frame
	assert(GameMenu.TABS.size() == 7)
	for route: String in ThsMetaPanel.VIEWS:
		menu.open(route)
		await get_tree().process_frame
		await get_tree().process_frame
		var panel: ThsMetaPanel = menu._content.get_child(0)
		assert(panel.current_view == route)
		assert(panel._datasets.size() > 0)
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._refresh()
			panel._turn_page(100000)
			assert(panel._next.disabled)
			panel._turn_page(-100000)
			assert(panel._previous.disabled)
		panel.show_view(route)
		await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var image := get_viewport().get_texture().get_image()
		assert(image.get_size() == Vector2i(720, 1600))
		assert(image.save_png("res://docs/reports/visual-diffs/T020_%s.png" % route) == OK)
	assert(ThsMetaPanel._describe({"missing": null}).contains("unpublished_on_wiki"))
	menu.open("system")
	assert(menu._drawer_visible)
	for index in [1, 5, 6, 8]:
		var button: Button = menu._drawer.get_child(index)
		assert(not button.disabled)
		button.pressed.emit()
		assert(menu.current_tab == GameMenu.DRAWER_ROWS[index][1])
		menu._show_drawer()
	menu.open_tab("system")
	assert(not menu._drawer_visible)
	for route: String in GameMenu.TABS:
		menu.open_tab(route)
		assert(menu.current_tab == route)
	print("T020: 7 meta routes, all dataset pagination boundaries, 4 drawer buttons, 7 legacy routes, null labels PASS")
	get_tree().quit()
