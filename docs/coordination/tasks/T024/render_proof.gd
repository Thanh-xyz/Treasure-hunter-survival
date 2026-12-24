extends Node
## Deterministic UI proof and read-only browser smoke checks.

func _ready() -> void:
	var menu := GameMenu.new()
	add_child(menu)
	menu.open("companions")
	await get_tree().process_frame
	var panel := menu.find_children("*", "ThsMetaPanel", true, false)[0] as ThsMetaPanel
	assert(GameMenu.TABS.size() == 7)
	assert(ThsMetaPanel.VIEWS.size() == 9)
	assert(panel._datasets.Mounts.size() == 84)
	assert(panel._datasets.Pets.size() == 124)
	for kind: String in ["Mounts", "Pets"]:
		panel._dataset = kind
		panel._build_filter()
		var total := 0
		for i in range(1, panel._filter_values.size()):
			total += panel._filtered_rows(panel._filter_values[i]).size()
		assert(total == panel._datasets[kind].size())
		panel._page = 999
		panel._refresh()
		assert(panel._next.disabled)
	panel.show_view("companions")
	await _capture("companions")
	menu.open_tab("bestiary")
	await get_tree().process_frame
	panel = menu.find_children("*", "ThsMetaPanel", true, false)[0] as ThsMetaPanel
	var expected := {"Mobs": 15, "Major Bosses": 15, "Boss Cards": 51, "Square Blocks": 9, "Ingredients": 30}
	for kind: String in expected:
		assert(panel._datasets[kind].size() == expected[kind])
		panel._dataset = kind
		panel._build_filter()
		panel._page = 999
		panel._refresh()
		assert(panel._next.disabled)
	panel.show_view("bestiary")
	var zone_total := 0
	for i in range(1, panel._filter_values.size()):
		zone_total += panel._filtered_rows(panel._filter_values[i]).size()
	assert(zone_total == 15)
	await _capture("bestiary")
	for view: String in ThsMetaPanel.VIEWS:
		panel.show_view(view)
		assert(not panel._datasets.is_empty())
	print("T024 smoke PASS: 9 routes, 7 legacy tabs, catalog totals, rarity/zone partitions, last pages")
	get_tree().quit()


func _capture(view: String) -> void:
	for frame in range(6):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var path := "res://docs/coordination/tasks/T024/%s.png" % view
	assert(get_viewport().get_texture().get_image().save_png(path) == OK)
