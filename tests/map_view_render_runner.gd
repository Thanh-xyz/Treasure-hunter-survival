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

	# Open the Map tab in GameMenu
	var hud = main_scene.get_node_or_null("MobileHUD")
	if hud and hud.game_menu:
		hud.game_menu.open("map")

	# Wait for UI layout and rendering
	for i in range(25):
		await get_tree().process_frame

	var img = get_viewport().get_texture().get_image()
	img.save_png("docs/reports/recreated-world-map.png")
	print("Saved screenshot to docs/reports/recreated-world-map.png: ", img.get_size())
	get_tree().quit(0)
