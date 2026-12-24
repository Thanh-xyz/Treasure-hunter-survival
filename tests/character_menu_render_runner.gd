extends Node

func _ready() -> void:
	SaveService.enabled = false
	var main_scene = load("res://sense/Main.tscn").instantiate()
	add_child(main_scene)
	await get_tree().process_frame

	if main_scene.startup_gate != null:
		main_scene._on_mode_selected("local")

	for i in range(15):
		await get_tree().process_frame

	var player = GameState.get_player()
	var inv: InventoryData = GameState.get_inventory()

	# Equip authentic equipment set to showcase slots, stats, and paperdoll
	if inv != null:
		var helm := ItemDatabase.get_item_copy("ironbark_helm")
		if helm:
			helm.enhancement_level = 5
			inv._set_equipped("helmet", helm)
			inv.equipment_changed.emit("helmet")

		var armor := ItemDatabase.get_item_copy("ironbark_plate")
		if armor:
			armor.enhancement_level = 7
			inv._set_equipped("armor", armor)
			inv.equipment_changed.emit("armor")

		var boots := ItemDatabase.get_item_copy("ironbark_greaves")
		if boots:
			boots.enhancement_level = 4
			inv._set_equipped("boots", boots)
			inv.equipment_changed.emit("boots")

		var weapon := ItemDatabase.get_item_copy("ashwood_blade")
		if weapon:
			weapon.enhancement_level = 9
			inv._set_equipped("weapon", weapon)
			inv.equipment_changed.emit("weapon")

		var back := ItemDatabase.get_item_copy("ironbark_pack")
		if back:
			back.enhancement_level = 3
			inv._set_equipped("back", back)
			inv.equipment_changed.emit("back")

		if player and player.get("stats"):
			player.stats.apply_equipment_bonuses(inv)

	# Set authentic active title
	GameState.set_active_title(1) # Dragon Warrior
	if player and player.has_method("set_character_title"):
		player.set_character_title(1)

	# Open the Character tab in GameMenu
	var hud = main_scene.get_node_or_null("MobileHUD")
	if hud and hud.game_menu:
		hud.game_menu.open("hero")

	# Wait for SubViewport, animations, and UI to render
	for i in range(25):
		await get_tree().process_frame

	var img = get_viewport().get_texture().get_image()
	img.save_png("docs/reports/recreated-character-details.png")
	img.save_png("/home/thanh/.gemini/antigravity/brain/e0cbc9af-5166-46a1-88c6-2fd6d0e6d605/recreated-character-details.png")
	print("Saved screenshot to docs/reports/recreated-character-details.png: ", img.get_size())
	get_tree().quit(0)
