extends Node
## Renders existing inventory navigation and verifies its native input path.

const INVENTORY := preload("res://sense/ui/inventory/inventory_panel.tscn")
const BACK := preload("res://assets/treasure_hunter/ui/reference/button_back.png")
const OUTPUT := "/tmp/th-art-continue-20261128/navigation"
var _failed := false


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	var phase := OS.get_environment("THS_ART_PHASE")
	if phase.is_empty():
		phase = "after"
	_check(DirAccess.make_dir_recursive_absolute(OUTPUT) == OK, "Cannot create render folder")
	var panel := INVENTORY.instantiate() as InventoryPanel
	add_child(panel)
	var data := InventoryData.new()
	data.gold = 1000
	panel.setup(data)
	panel.open_inventory()
	await _settle()
	var navigation: Button
	for child in panel.get_children():
		if child is Button:
			navigation = child
	_check(navigation != null, "Missing root navigation button")
	if navigation == null:
		get_tree().quit(1)
		return
	var rect := navigation.get_global_rect()
	var slots := {}
	for key in panel.equipment_slots:
		var slot_rect: Rect2 = panel.equipment_slots[key].get_global_rect()
		slots[key] = [slot_rect.position.x, slot_rect.position.y, slot_rect.size.x, slot_rect.size.y]
	if phase == "after":
		_check(rect == Rect2(38, 44, 64, 64), "Back control left captured bounds")
		_check(navigation.text.is_empty(), "Generic X still overlays source artwork")
		for state in ["normal", "hover", "pressed", "hover_pressed"]:
			var style := navigation.get_theme_stylebox(state) as StyleBoxTexture
			_check(style != null and style.texture == BACK, "Navigation did not use the existing Back asset")
	var image := get_viewport().get_texture().get_image()
	_check(image.save_png(OUTPUT.path_join(phase + ".png")) == OK, "Could not save navigation render")
	var state := {"closed": 0}
	panel.inventory_closed.connect(func(): state["closed"] += 1)
	var motion := InputEventMouseMotion.new()
	motion.position = rect.get_center()
	get_viewport().push_input(motion, true)
	await get_tree().process_frame
	for pressed in [true, false]:
		var click := InputEventMouseButton.new()
		click.button_index = MOUSE_BUTTON_LEFT
		click.pressed = pressed
		click.position = rect.get_center()
		get_viewport().push_input(click, true)
		await get_tree().process_frame
	await _settle()
	_check(not panel.visible and state["closed"] == 1, "Native navigation click did not close once")
	panel.open_inventory()
	await _settle()
	var cancel := InputEventAction.new()
	cancel.action = "ui_cancel"
	cancel.pressed = true
	get_viewport().push_input(cancel, true)
	await _settle()
	_check(not panel.visible and state["closed"] == 2, "ESC close behavior changed")
	panel.open_inventory()
	await _settle()
	_check(panel.visible and data.gold == 1000 and panel.equipment_slots.size() == 7, "Reopening changed inventory authority")
	var receipt := FileAccess.open(OUTPUT.path_join(phase + ".json"), FileAccess.WRITE)
	_check(receipt != null, "Cannot write navigation receipt")
	if receipt:
		receipt.store_string(JSON.stringify({"passed": not _failed, "button": [rect.position.x, rect.position.y, rect.size.x, rect.size.y], "slots": slots, "close_count": state["closed"]}, "\t") + "\n")
	print("[INVENTORY NAV] ", "ALL PASSED" if not _failed else "FAILED", "; phase=", phase)
	get_tree().quit(1 if _failed else 0)


func _settle() -> void:
	for _frame in range(3):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failed = true
		push_error("[INVENTORY NAV] " + message)
