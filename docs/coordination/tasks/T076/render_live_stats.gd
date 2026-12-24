extends Node
var failures := 0
var checks := 0
const OUT := "res://docs/coordination/tasks/T076/"
const Gear = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")

func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
	print("PASS: " if ok else "FAIL: ", message)

func settle() -> void:
	for i in range(6):
		await get_tree().process_frame

func capture(file: String) -> void:
	await settle()
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), file + " viewport 720x1600")
	check(image.save_png(OUT + file) == OK, file + " saved")

func _ready() -> void:
	SaveService.enabled = false
	get_window().size = Vector2i(720, 1600)
	var main = load("res://sense/Main.tscn").instantiate()
	add_child(main)
	await settle()
	main.startup_gate._choose_local()
	await settle()
	var hud = main.mobile_hud
	var menu = hud.game_menu
	var player = GameState.get_player()
	player.set_physics_process(false)
	# Clear session loadout through the same command surface as production.
	var slot := Gear.resolve_slot_for_card({"id": 1})
	GameState.dispatch_meta_command({"type": "unequip_gear_slot", "slot": slot})
	var base := GameMenu.session_base_stats(player)
	var power: String = hud._name_label.text
	var before := [hud._hp_label.text, hud._attack_label.text, hud._defense_label.text]
	menu.open("hero")
	await settle()
	check(menu.find_child("SessionStatBonus", true, false) == null, "no bonus row for empty session")
	var result := GameState.dispatch_meta_command({"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 100, "1": 25, "5": 40}}})
	check(result.get("ok", false), "equip_gear_card dispatched")
	await settle()
	check(hud._hp_label.text == "%s/%s" % [str(base.hp), str(base.max_hp + 100)], "HP capacity +100, no heal")
	check(hud._attack_label.text == str(base.atk + 25), "ATK +25 reactive")
	check(hud._defense_label.text == str(base.def + 40), "DEF +40 reactive")
	check(hud._name_label.text == power, "caller-owned Power unchanged")
	var bonus = menu.find_child("SessionStatBonus", true, false)
	check(bonus != null, "open Character Details reactively adds bonus row")
	if bonus != null:
		var text: String = bonus.get_node("Values").text
		check(text.contains("ATK: %s + (25) = %s" % [str(base.atk), str(base.atk + 25)]), "Character ATK equation")
		check(text.contains("DEF: %s + (40) = %s" % [str(base.def), str(base.def + 40)]), "Character DEF equation")
		check(text.contains("HP capacity: %s + (100) = %s" % [str(base.max_hp), str(base.max_hp + 100)]), "Character HP equation")
	await capture("character_boosted.png")
	menu.visible = false
	await capture("hud_boosted.png")
	menu.visible = true
	result = GameState.dispatch_meta_command({"type": "unequip_gear_slot", "slot": slot})
	check(result.get("ok", false), "unequip_gear_slot dispatched")
	await settle()
	check([hud._hp_label.text, hud._attack_label.text, hud._defense_label.text] == before, "unequip restores all three HUD base rows")
	check(menu.find_child("SessionStatBonus", true, false) == null, "open Character removes bonus after unequip")
	await capture("character_base.png")
	menu.visible = false
	await capture("hud_base.png")
	print("T076: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
