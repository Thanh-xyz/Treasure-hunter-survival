class_name DeathTombstoneVFX
extends Node2D
## Authentic Treasure Hunter player death tombstone / memorial marker.
## Spawns at the location where the player dies, showing the stone grave marker.

const TOMBSTONE_TEX: String = "res://assets/treasure_hunter/animations/death/dead_5477.png"
const GHOST_SKULL_TEX: String = "res://assets/treasure_hunter/animations/general/reen_skull_1093.png"

var _stone: Sprite2D
var _ghost: Sprite2D


static func spawn(parent: Node, death_pos: Vector2) -> Node2D:
	if parent == null:
		return null
	var script: GDScript = load("res://sense/combat/death_tombstone_vfx.gd")
	var tomb: Node2D = script.new()
	tomb.z_index = 5
	parent.add_child(tomb)
	tomb.global_position = death_pos
	return tomb


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	# 1. Stone Grave Marker
	_stone = Sprite2D.new()
	_stone.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if ResourceLoader.exists(TOMBSTONE_TEX):
		_stone.texture = load(TOMBSTONE_TEX)
	_stone.scale = Vector2(0.35, 0.35)
	_stone.position = Vector2(0, -6)
	add_child(_stone)

	# 2. Ascending Ghost / Spirit Soul
	_ghost = Sprite2D.new()
	_ghost.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if ResourceLoader.exists(GHOST_SKULL_TEX):
		_ghost.texture = load(GHOST_SKULL_TEX)
	_ghost.scale = Vector2(0.6, 0.6)
	_ghost.position = Vector2(0, -18)
	_ghost.modulate = Color(0.8, 0.95, 1.0, 0.85)
	add_child(_ghost)

	var tw := create_tween()
	tw.set_parallel(true)
	tw.tween_property(_ghost, "position:y", -45.0, 1.6).set_ease(Tween.EASE_OUT)
	tw.tween_property(_ghost, "modulate:a", 0.0, 1.6).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(func() -> void:
		if is_instance_valid(_ghost):
			_ghost.queue_free()
	)
