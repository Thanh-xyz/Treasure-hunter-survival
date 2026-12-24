extends Node

const OUT := "res://docs/coordination/tasks/T067/"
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
	check(not button.disabled, "click enabled " + button.name)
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
	seed(67)
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	await settle()
	main.startup_gate._choose_local()
	await settle()
	var hud: MobileHUD = main.mobile_hud
	main.process_mode = Node.PROCESS_MODE_DISABLED
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	hud._dig_button.process_mode = Node.PROCESS_MODE_ALWAYS
	GameState.reset_meta_runtime_controller()
	GameState.current_zone = "town"
	await click(hud._dig_button)
	check(GameState.get_meta_runtime_summary().dig.channeling, "dig click starts")
	check(GameState.get_meta_runtime_summary().dig.zone_id == "village", "unknown legacy town falls back")
	hud._process(1.0)
	check(hud._dig_progress.value == 1.0, "dig tick progress")
	check(hud._dig_button.disabled and hud._dig_progress.visible, "active bar and lock")
	await capture("hud_dig")
	for i in range(100):
		hud._process(0.016)
	var dig: Dictionary = GameState.get_meta_runtime_summary().dig
	check(dig.completed and not dig.channeling, "smooth ticks complete")
	check(dig.dig_metadata.grants.is_empty(), "no invented grants")
	check(not hud._dig_button.disabled and not hud._dig_progress.visible, "clean completion")
	check(labels(hud._toast_box).contains("no items granted"), "completion ticker")
	var rev: int = GameState.get_meta_runtime_summary().revision
	hud._process(10.0)
	check(GameState.get_meta_runtime_summary().revision == rev, "no idle dig ticks")
	await click(hud._dig_button)
	GameState.dispatch_meta_command({"type": "interrupt_dig", "reason": "test"})
	check(not hud._dig_progress.visible and not hud._dig_button.disabled, "external interruption")
	main.queue_free()
	await settle()
	var panel := ThsMetaPanel.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.custom_minimum_size = Vector2(680, 0)
	add_child(panel)
	for view in ["companions", "appearance"]:
		panel.show_view(view)
		await settle()
		var datasets: Array = ["Mounts", "Pets"] if view == "companions" else ["body", "eyes", "face_hair", "hair"]
		for dataset: String in datasets:
			panel._dataset = dataset
			(panel._root.get_node("DatasetSelector") as OptionButton).select(panel._datasets.keys().find(dataset))
			panel._build_filter()
			panel._refresh()
			await settle()
			var name := "CompanionEquipButton" if view == "companions" else "AppearanceEquipButton"
			await click(panel._body.get_child(0).find_child(name, true, false))
			check(labels(panel._body.get_child(0)).contains("Equipped"), dataset + " equipped badge")
			var summary: Dictionary = GameState.get_meta_runtime_summary()
			var id: Variant = panel._datasets[dataset][0].id
			check(summary.companions.get("mount_id" if dataset == "Mounts" else "pet_id") == id if view == "companions" else summary.active_loadout.get(dataset) == id, dataset + " actual session slot")
			check(labels(panel._preview).contains("Session Companions" if view == "companions" else "Session Appearance · 1 equipped"), "reactive header")
			if view == "appearance":
				check(summary.layers == panel.AppearanceService.resolve_paperdoll_layers(summary.active_loadout), "resolved live layers")
			if dataset in ["Mounts", "hair"]:
				await capture("companions_equipped" if view == "companions" else "appearance_equipped")
			var first: Node = panel._body.get_child(0)
			GameState.dispatch_meta_command({"type": "tick_dig", "delta_sec": 1})
			check(first == panel._body.get_child(0), "dig tick no catalog rebuild")
			await click(panel._body.get_child(0).find_child(name, true, false))
			check(not labels(panel._body.get_child(0)).contains("Equipped"), dataset + " unequipped")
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
	print("T067: %d assertions, %d cards across 15 views/all datasets, %d failures" % [assertions, cards, failures])
	get_tree().quit(1 if failures else 0)
