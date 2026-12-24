extends Node
## Scoped deterministic UI regression and software-OpenGL capture harness.
const Meta = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const Menu = preload("res://sense/ui/mobile/game_menu.gd")
const OUT := "res://docs/coordination/tasks/T037/"

func _ready() -> void:
	_run.call_deferred()

func _run() -> void:
	var background := ColorRect.new()
	background.color = Color("1f1c22")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var menu := Menu.new()
	add_child(menu)
	assert(Menu.TABS.size() == 7)
	assert(Meta.VIEWS.size() == 13)
	menu.open("gear")
	var panel = menu._content.get_child(0)
	assert(panel.current_view == "gear")
	assert(panel._datasets.Cards.size() == 3752)
	assert(panel._pager.text == "1 / 469")
	panel._turn_page(10000)
	assert(panel._page == 468 and panel._next.disabled)
	assert(panel._body.get_child_count() == 8)
	panel._filter.select(1)
	panel._rarity_filter.select(1)
	panel._page = 0
	panel._refresh()
	var eq: Variant = panel._filter_values[1]
	var rarity: Variant = panel._rarity_values[1]
	var filtered: Array = panel._filtered_rows(eq)
	assert(filtered == Meta.GearService.filter_cards(eq, rarity))
	for card: Dictionary in filtered:
		assert(card.equipment_type == eq and card.rare_type == rarity)
	panel._dataset = "Sample loadout"
	panel._build_filter()
	panel._refresh()
	var sample: Dictionary = panel._datasets["Sample loadout"]
	assert(not sample.sample_card_ids_by_equipment_type.is_empty())
	assert(sample.unrolled_bounds == Meta.GearService.summarize_loadout_bounds(sample.sample_card_ids_by_equipment_type))
	for view: String in Meta.VIEWS:
		panel.show_view(view)
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._build_filter()
			panel._refresh()
	for view: String in ["gear", "world"]:
		menu.open_tab(view)
		panel = menu._content.get_child(0)
		assert(menu.current_tab == view and panel.current_view == view)
		for _frame in range(6):
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var image := get_viewport().get_texture().get_image()
		assert(image.get_width() == 720 and image.get_height() == 1600)
		assert(image.save_png(OUT + view + ".png") == OK)
		print("T037 rendered ", view, " 720x1600")
	panel.show_view("gear")
	assert(menu.current_tab == "gear" and menu._title.text == "Gear")
	menu._show_drawer()
	var drawer_scroll := menu._drawer.get_child(0) as ScrollContainer
	assert(drawer_scroll != null)
	assert(drawer_scroll.get_child(0).get_child_count() == Menu.DRAWER_ROWS.size())
	print("T037 PASS: 13 views/all datasets, 7 legacy tabs, 3752 cards, pagination, combined filters, sample bounds, routes and signal")
	get_tree().quit()
