extends Node
## Read-only HUD construction/geometry smoke test; run with isolated user://.

var failures := 0


func _ready() -> void:
	_run.call_deferred()


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)


func _run() -> void:
	get_tree().root.size = Vector2i(720, 1600)
	var hud := MobileHUD.new()
	add_child(hud)
	await get_tree().process_frame
	await get_tree().process_frame
	_check(hud._fold_button.position == Vector2(540, 18), "fold button origin")
	_check(hud._fold_button.size == Vector2(72, 72), "fold button 72px hit target")
	_check(hud._name_label.get_parent().get_parent().global_position == Vector2(8, 154), "stat stack origin")
	_check(hud._name_label.get_parent().get_parent().size == Vector2(180, 51), "stat row 180x51")
	_check(hud._world_time_label.get_parent().get_parent().global_position == Vector2(532, 154), "resource stack origin")
	_check(not hud._hp_bar.visible and hud._hp_label.visible, "HP remains text-only with backing binding")
	_check(hud._hotbar_fill.position == Vector2(4, 1404), "tray origin")
	_check(hud._hotbar_fill.size == Vector2(712, 110), "tray extent")
	_check(hud._hotbar_slots.size() == 8, "eight hotbar actions preserved")
	for i in range(hud._hotbar_slots.size()):
		var slot: ActionButton = hud._hotbar_slots[i]
		_check(slot.position == Vector2(28 + 84 * i, 1420) and slot.size == Vector2(76, 76), "hotbar slot %d geometry" % i)
	_check(hud._gear_slots["helmet"].position == Vector2(12, 958), "left equipment rail preserved")
	_check(hud.attack_btn.position == Vector2(618, 958), "right equipment rail preserved")
	hud._on_hp_changed(226, 406)
	_check(hud._hp_label.text == "226/406" and hud._hp_bar.value == 226, "live health signal contract")
	hud._on_gold_changed(321)
	_check(hud._world_gold_label.text == "321", "gold signal contract")
	hud.open_menu("system")
	await get_tree().process_frame
	_check(hud.game_menu.visible and not hud._hotbar_frame.visible, "menu occludes tray chrome")
	hud.queue_free()
	await get_tree().process_frame
	print("T010 geometry probe: %d failures" % failures)
	get_tree().quit(1 if failures else 0)
