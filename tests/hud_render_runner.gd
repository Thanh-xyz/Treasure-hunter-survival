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
	var img = get_viewport().get_texture().get_image()
	img.save_png("docs/reports/recreated-character-hud.png")
	print("Saved screenshot to docs/reports/recreated-character-hud.png: ", img.get_size())
	get_tree().quit(0)
