extends Node
## Owner request 2026-11-09 renders: the continuous overworld — village centre, the Meadow/Ash
## and Ash/Snow borders, and deep Snow.

const SHOTS := [
	["village", Vector2i(0, 1)],
	["village_edge", Vector2i(13, 4)],
	["meadow_ash", Vector2i(100, 6)],
	["ash_snow", Vector2i(200, 10)],
	["snow", Vector2i(260, -40)],
]


func _ready() -> void:
	_capture.call_deferred()


func _capture() -> void:
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	for _i in range(5):
		await get_tree().process_frame
	main.startup_gate._choose_local()
	await get_tree().create_timer(1.0).timeout
	var player := GameState.get_player() as Node2D
	for shot: Array in SHOTS:
		player.global_position = WorldLayout.tile_center(shot[1])
		for m in get_tree().get_nodes_in_group("monster"):
			m.set_physics_process(false)
		await get_tree().create_timer(0.8).timeout
		var path := "/tmp/emberfield-overworld-%s.png" % shot[0]
		var err := get_viewport().get_texture().get_image().save_png(path)
		print("[RENDER] Saved %s (%s) region=%s" % [path, error_string(err), WorldLayout.region_at_position(player.global_position)])
	get_tree().quit()
