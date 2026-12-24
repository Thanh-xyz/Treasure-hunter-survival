extends Node
const Menu = preload("res://sense/ui/mobile/game_menu.gd")
const OUT := "res://docs/coordination/tasks/T047/"
var checks := 0
func check(ok: bool, context: String) -> void:
	checks += 1
	if not ok:
		push_error(context)
		get_tree().quit(1)
		assert(ok, context)
func _ready() -> void:
	run.call_deferred()
func shot(label: String) -> void:
	for i in range(8):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(OUT + label + ".png")
func run() -> void:
	var bg := ColorRect.new()
	bg.color = Color("192128")
	bg.size = Vector2(720, 1600)
	add_child(bg)
	var menu := Menu.new()
	add_child(menu)
	var prefix := "before" if "--before" in OS.get_cmdline_user_args() else "after"
	for view: String in ["gear", "world", "arena", "crafting"]:
		menu.open(view)
		await shot(prefix + "_" + view)
	menu.open()
	await shot(prefix + "_drawer")
	if prefix == "before":
		get_tree().quit()
		return
	check(Menu.TABS.size() == 7, "legacy tab count")
	for tab: String in Menu.TABS:
		menu.open_tab(tab)
		check(menu.current_tab == tab and menu._content.get_child_count() > 0, "legacy " + tab)
	menu.open("gear")
	var panel = menu._content.get_child(0)
	check(panel.VIEWS.size() == 15, "view count")
	for view: String in panel.VIEWS:
		panel.show_view(view)
		check(menu.current_tab == view, "signal " + view)
		for key: String in panel._datasets:
			var selector := panel.find_child("DatasetSelector", true, false) as OptionButton
			var n: int = panel._datasets.keys().find(key)
			selector.select(n)
			selector.item_selected.emit(n)
			check(panel._body.get_child_count() > 0, view + "/" + key)
			for filter: OptionButton in [panel._filter, panel._rarity_filter]:
				if filter.visible:
					for i in range(filter.item_count):
						filter.select(i)
						filter.item_selected.emit(i)
						check(panel._page == 0, "filter resets page")
					filter.select(0)
					filter.item_selected.emit(0)
			panel._turn_page(100000)
			check(panel._next.disabled, "last page")
			panel._turn_page(-100000)
			check(panel._previous.disabled, "first page")
	print("T047 scoped checks: %d PASS" % checks)
	get_tree().quit()
