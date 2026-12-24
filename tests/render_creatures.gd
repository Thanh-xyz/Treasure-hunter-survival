extends Node
## Owner request 2026-11-09 renders: Tiny Creatures (CC0) art replacing the pet / mount
## placeholders — a line-up of every new creature plus a rider on each new mount.

const PATH := "/tmp/emberfield-creatures-%s.png"
const PETS := ["brown_bunny", "shadow_bunny", "snow_bunny", "moss_turtle"]
const MOUNTS := ["shell_tortoise", "gale_stag", "frost_wolf", "iron_rhino", "storm_eagle", "dust_pony", "ember_lion", "tusk_boar", "crystal_drake", "phantom_fox"]


func _ready() -> void:
	_capture.call_deferred()


func _capture() -> void:
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	for _i in range(5):
		await get_tree().process_frame
	main.startup_gate._choose_local()
	await get_tree().create_timer(0.8).timeout
	var player = GameState.get_player()
	player.global_position = WorldLayout.tile_center(Vector2i(0, 1))
	for m in get_tree().get_nodes_in_group("monster"):
		m.queue_free()
	# Pets standing in a row next to the player (world space, so they share its pixel scale).
	var x := -105.0
	for species: String in PETS:
		var pet: Node2D = preload("res://sense/entities/pets/pet_follower.gd").new()
		pet.setup(CompanionCatalog.pet_key(species, "common"), null)
		player.get_parent().add_child(pet)
		pet.global_position = player.global_position + Vector2(x, -70)
		x += 70.0
	for id: String in MOUNTS:
		GameState.mounts[id] = GameState._new_mount_record()  # render only: skip the unlock price
		GameState.select_mount(id)
		GameState.set_mounted(true)
		player.last_dir = Vector2.LEFT if id == "gale_stag" else Vector2.RIGHT
		await get_tree().create_timer(0.4).timeout
		_save(PATH % id)
		GameState.set_mounted(false)
	get_tree().quit()


func _save(path: String) -> void:
	var err := get_viewport().get_texture().get_image().save_png(path)
	print("[RENDER] Saved %s (%s)" % [path, error_string(err)])
