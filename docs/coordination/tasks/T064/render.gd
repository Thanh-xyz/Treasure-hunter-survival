extends Node

const OUT := "res://docs/coordination/tasks/T064/"
var failures := 0
var assertions := 0
var cards := 0

func _ready() -> void:
	SaveService.enabled = false
	get_tree().root.size = Vector2i(720, 1600)
	run.call_deferred()

func check(ok: bool, message: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + message)

func settle() -> void:
	for i in range(8):
		await get_tree().process_frame

func click(button: Button) -> void:
	check(not button.disabled, "click target enabled: " + button.text)
	for pressed in [true, false]:
		var event := InputEventMouseButton.new()
		event.position = button.get_global_rect().get_center()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = pressed
		Input.parse_input_event(event)
		await get_tree().process_frame
	await settle()

func capture(file: String) -> void:
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), file + " dimensions")
	check(image.save_png(OUT + file + ".png") == OK, file + " saved")

func labels(node: Node) -> String:
	var text := ""
	for label: Label in node.find_children("", "Label", true, false):
		text += label.text + "\n"
	return text

func run() -> void:
	seed(64)
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	await settle()
	main.startup_gate._choose_local()
	await settle()
	var hud: MobileHUD = main.mobile_hud
	main.process_mode = Node.PROCESS_MODE_DISABLED
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	# Freeze simulation/time, but keep the real GUI hit target receiving input.
	hud._shield_button.process_mode = Node.PROCESS_MODE_ALWAYS
	GameState.reset_meta_runtime_controller()
	hud._refresh_guard()
	check(hud._protection_label.text == "00:00:00", "ninth row idle")
	var revision: int = GameState.get_meta_runtime_summary().revision
	await click(hud._shield_button)
	check(GameState.get_meta_runtime_summary().revision == revision + 1, "Shield click dispatch revision")
	check(hud._protection_label.text == "00:00:05", "ninth row active five seconds")
	check(hud._shield_button.disabled and hud._shield_button.modulate == Color("72e7ff"), "active cyan disabled")
	await capture("hud_guard_active")
	hud._process(1.0)
	check(hud._protection_label.text == "00:00:04", "process tick decrements timer")
	hud._process(4.0)
	check(hud._protection_label.text == "00:00:00", "active duration expires")
	check(hud._shield_button.disabled and hud._shield_button.modulate == Color("727985"), "cooldown dimmed")
	hud._process(60.0)
	check(not hud._shield_button.disabled and hud._shield_button.modulate == Color.WHITE, "ready restored")
	revision = GameState.get_meta_runtime_summary().revision
	hud._process(10.0)
	check(GameState.get_meta_runtime_summary().revision == revision, "idle no dispatch")
	main.queue_free()
	await settle()
	var backdrop := ColorRect.new()
	backdrop.color = Color("192128")
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(backdrop)
	var panel := ThsMetaPanel.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.custom_minimum_size = Vector2(680, 0)
	add_child(panel)
	panel.show_view("gear")
	await settle()
	revision = GameState.get_meta_runtime_summary().revision
	await click(panel._body.get_child(0).find_child("GearEquipButton", true, false))
	check(GameState.get_meta_runtime_summary().revision == revision + 1, "equip revision increment")
	check(labels(panel._preview).contains("Equipped: 1 slots"), "reactive session count")
	check(labels(panel._body.get_child(0)).contains("Equipped"), "equipped badge")
	check(panel._body.get_child(0).find_child("GearEquipButton", true, false).text == "Unequip", "unequip action")
	await capture("gear_equipped")
	revision = GameState.get_meta_runtime_summary().revision
	var first_card: Node = panel._body.get_child(0)
	GameState.dispatch_meta_command({"type": "activate_guard"})
	GameState.dispatch_meta_command({"type": "tick_guard", "delta_sec": 1})
	check(panel._body.get_child(0) == first_card, "guard signal does not rebuild gear")
	await click(panel._body.get_child(0).find_child("GearEquipButton", true, false))
	check(GameState.get_meta_runtime_summary().revision == revision + 3, "unequip revision increment")
	check(labels(panel._preview).contains("Equipped: 0 slots"), "reactive empty summary")
	check(not labels(panel._body.get_child(0)).contains("Equipped"), "badge removed")
	var first: Dictionary = panel._datasets.Cards[0]
	GameState.dispatch_meta_command({"type": "equip_gear_card", "card": {"id": first.id, "rolled_stats": {"0": 12}}})
	check(labels(panel._preview).contains("HP +12"), "external rolled stat uses clean catalog label")
	for view: String in ThsMetaPanel.VIEWS:
		panel.show_view(view)
		await settle()
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._build_filter()
			panel._refresh()
			await settle()
			for card: Control in panel._body.get_children():
				if card is PanelContainer:
					cards += 1
					check(card.size.x >= 480.0, "card width " + view + "/" + dataset)
	print("T064: %d assertions, %d cards across 15 views/all datasets, %d failures" % [assertions, cards, failures])
	get_tree().quit(1 if failures else 0)
