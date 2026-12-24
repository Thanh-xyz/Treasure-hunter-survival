class_name HitImpactVFX
extends Node2D
## Authentic Treasure Hunter melee impact spark / hit flash VFX.
## Spawns at the point of impact when a hit is resolved, flashes and self-frees.

const IMPACT_TEX: String = "res://assets/treasure_hunter/vfx/melee/scratch_175.png"

var _sprite: Sprite2D


static func spawn(tree: SceneTree, target_pos: Vector2, color_tint: Color = Color(1.0, 0.95, 0.45, 0.95)) -> Node2D:
	if tree == null:
		return null
	var root := Combat.world_root(tree)
	if root == null:
		return null

	var script: GDScript = load("res://sense/combat/hit_impact_vfx.gd")
	var vfx: Node2D = script.new()
	vfx.z_index = 25
	root.add_child(vfx)
	vfx.global_position = target_pos + Vector2(randf_range(-4, 4), randf_range(-4, 4))
	if vfx.has_method("setup"):
		vfx.setup(color_tint)
	return vfx


func setup(color_tint: Color) -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite = Sprite2D.new()
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if ResourceLoader.exists(IMPACT_TEX):
		_sprite.texture = load(IMPACT_TEX)
	_sprite.modulate = color_tint
	_sprite.rotation = randf_range(-PI, PI)
	_sprite.scale = Vector2(0.18, 0.18)
	add_child(_sprite)

	var tw := create_tween()
	tw.set_parallel(true)
	tw.tween_property(_sprite, "scale", Vector2(0.36, 0.36), 0.14).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tw.tween_property(_sprite, "modulate:a", 0.0, 0.14).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(queue_free)
