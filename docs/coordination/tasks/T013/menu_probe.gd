extends Node
## Task-local render/route probe; no real user saves or live account mutations.
var failures := 0
var checks := 0

func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error(message)

func settle() -> void:
	for i in range(6):
		await get_tree().process_frame

func capture(file: String) -> void:
	await settle()
	check(get_viewport().get_texture().get_image().save_png("res://docs/reports/visual-diffs/" + file) == OK, file)

func _ready() -> void:
	SaveService.enabled = false
	var main = load("res://sense/Main.tscn").instantiate()
	add_child(main)
	await get_tree().process_frame
	if main.startup_gate != null:
		main.startup_gate.hide()
	get_tree().paused = false
	SaveService.enabled = false
	await settle()
	var hud = main.mobile_hud
	var menu: GameMenu = hud.game_menu
	menu.open("system")
	await settle()
	check(menu._drawer.visible and not menu._page_panel.visible, "Hamburger opens only drawer")
	check(menu._drawer.global_position.is_equal_approx(Vector2(456, 126)), "Drawer origin")
	check(menu._drawer.size == Vector2(252, 1044), "Drawer extent")
	check(menu._drawer.get_child_count() == 16, "Sixteen reference rows")
	check(menu._dimmer.color.a == 0, "Undimmed drawer backdrop")
	check(menu._drawer.get_child(0).disabled, "Unsupported shop disabled")
	check(not menu._drawer.get_child(7).disabled, "Quest enabled")
	check(not menu._drawer.get_child(11).disabled, "Settings enabled")
	await capture("T013_render_drawer.png")
	menu._drawer.get_child(11).pressed.emit()
	await settle()
	check(menu.current_tab == "system" and menu._page_panel.visible, "Settings route")
	for id in GameMenu.TABS:
		menu.open_tab(id)
		await settle()
		check(menu.current_tab == id and menu._page_panel.visible and not menu._drawer.visible, "Route " + id)
	menu.open_tab("hero")
	await capture("T013_render_character.png")
	menu.open_tab("map")
	await capture("T013_render_map.png")
	menu._show_drawer()
	menu._drawer.get_child(7).pressed.emit()
	await settle()
	check(menu.current_tab == "quest", "Drawer quest signal")
	menu.open_tab("invalid")
	check(menu.current_tab == "quest", "Unknown route ignored")
	menu.close()
	check(not menu.visible, "Close contract")
	print("T013 MenuProbe: %d checks, %d failures" % [checks, failures])
	get_tree().quit(1 if failures else 0)
