extends Node
## Isolated real Main scene render and executable HUD regression checks.

var failures := 0


func _ready() -> void:
	_run.call_deferred()


func _check(ok: bool, description: String) -> void:
	print("PASS: " if ok else "FAIL: ", description)
	if not ok:
		failures += 1


func _run() -> void:
	SaveService.enabled = false
	seed(45)
	get_tree().root.size = Vector2i(720, 1600)
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	for i in range(5):
		await get_tree().process_frame
	main.startup_gate._choose_local()
	for i in range(30):
		await get_tree().process_frame
	var hud: MobileHUD = main.mobile_hud
	_check(hud.player != null, "real player bound")
	_check(hud._name_label.get_parent().get_parent().get_parent().get_child_count() == 9, "nine stat rows")
	_check(hud._world_time_label.get_parent().get_parent().get_parent().get_child_count() == 7, "seven resource/event rows")
	_check(hud._hotbar_fill.position.y + hud._hotbar_fill.size.y == 1600, "tray flush with viewport bottom")
	_check(hud._hotbar_slots.size() == 8, "all eight input/save hotbar bindings preserved")
	_check(not main.hud.get_node("StatusIconsContainer").visible, "legacy colored squares hidden")
	hud._on_hp_changed(226, 406)
	_check(hud._hp_label.text == "226/406", "HP signal binding")
	hud._on_gold_changed(321)
	_check(hud._world_gold_label.text == "321", "gold signal binding")
	hud._on_world_boss_timer(GameState.current_zone, 3661)
	_check(hud._boss_timer_label.text == "01:01:01", "boss countdown formatted in framed row")
	hud._on_world_boss_timer(GameState.current_zone, INF)
	_check(hud._boss_timer_label.text == "--:--:--", "unavailable timer never fabricated")
	_check(hud._stat_number(0) == "0", "zero stat fallback")
	hud._on_hp_changed(hud.player.stats.current_health, hud.player.stats.max_health)
	hud._on_gold_changed(hud.player.get_inventory().gold)
	# Freeze the simulation and clock only after binding the real Main/player.
	main.process_mode = Node.PROCESS_MODE_DISABLED
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	hud._world_time_label.text = "[S1-B1] 09:39:46"
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	_check(image.get_size() == Vector2i(720, 1600), "720x1600 rendered viewport")
	_check(image.save_png("res://docs/coordination/tasks/T045/render_hud.png") == OK, "real Main HUD render saved")
	hud.process_mode = Node.PROCESS_MODE_ALWAYS
	hud.open_menu("system")
	hud.game_menu.open_tab("system")
	await get_tree().process_frame
	await get_tree().process_frame
	_check(hud.game_menu.visible and hud.game_menu.current_tab == "system", "settings opens correct GameMenu page")
	_check(not hud._hotbar_frame.visible, "overlay hides tray")
	hud.open_menu("events")
	_check(hud.game_menu.current_tab == "events", "gift shortcut opens existing events view")
	hud.open_menu("hero")
	_check(hud.game_menu.current_tab == "hero", "protection shortcut opens character view")
	print("T045 HUD checks: %d failures" % failures)
	get_tree().quit(1 if failures else 0)
