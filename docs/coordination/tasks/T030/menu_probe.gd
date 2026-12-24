extends Node
## T013 route contracts, extended for the current twenty-row/eleven-meta drawer.
var checks := 0
var failures := 0

func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error(message)

func settle() -> void:
	for i in range(6):
		await get_tree().process_frame

func _ready() -> void:
	run.call_deferred()

func run() -> void:
	SaveService.enabled = false
	var main = load("res://sense/Main.tscn").instantiate()
	add_child(main)
	await get_tree().process_frame
	main.startup_gate.hide()
	get_tree().paused = false
	SaveService.enabled = false
	await settle()
	var menu: GameMenu = main.mobile_hud.game_menu
	menu.open("system")
	await settle()
	check(menu._drawer.visible and not menu._page_panel.visible, "Hamburger drawer")
	check(menu._drawer.global_position == Vector2(456, 126), "Drawer origin")
	check(menu._drawer.get_child_count() == GameMenu.DRAWER_ROWS.size(), "Drawer rows")
	check(menu._dimmer.color.a == 0, "Undimmed drawer")
	check(GameMenu.TABS.size() == 7 and GameMenu.META_ROUTES.size() == 11, "Stable routes")
	for id in GameMenu.TABS + GameMenu.META_ROUTES:
		menu.open_tab(id)
		await settle()
		check(menu.current_tab == id and menu._page_panel.visible and not menu._drawer.visible, "Route " + id)
		if id in ["hero", "map"]:
			check(menu._page_panel.global_position.x + menu._page_panel.size.x <= 720, "Portrait frame " + id)
			check(menu._content.size.x <= menu._page_panel.size.x, "Portrait content " + id)
	menu._show_drawer()
	menu._drawer.get_child(7).pressed.emit()
	await settle()
	check(menu.current_tab == "quest", "Quest signal")
	menu.open_tab("invalid")
	check(menu.current_tab == "quest", "Reject invalid route")
	menu.close()
	check(not menu.visible, "Close contract")
	print("T030 MenuProbe: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
