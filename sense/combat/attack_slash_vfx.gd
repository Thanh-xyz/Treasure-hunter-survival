class_name AttackSlashVFX
extends Node2D
## Authentic Treasure Hunter melee attack slash swipe VFX (5-frame sequence).
## Spawns in front of the attacker, sweeps across the swing arc, and self-frees.

const SLASH_FRAMES: Array[String] = [
	"res://assets/treasure_hunter/vfx/melee/slash1_0_7968.png",
	"res://assets/treasure_hunter/vfx/melee/slash1_1_3997.png",
	"res://assets/treasure_hunter/vfx/melee/slash1_2_6777.png",
	"res://assets/treasure_hunter/vfx/melee/slash1_3_7123.png",
	"res://assets/treasure_hunter/vfx/melee/slash1_4_4608.png"
]

var _sprite: Sprite2D
var _textures: Array[Texture2D] = []
var _current_frame: int = 0
var _timer: float = 0.0
const FRAME_DURATION: float = 0.038  # ~26 FPS, total 0.19s


static func spawn(parent: Node, origin: Vector2, direction: Vector2, color_tint: Color = Color.WHITE) -> Node2D:
	if parent == null:
		return null
	var script: GDScript = load("res://sense/combat/attack_slash_vfx.gd")
	var vfx: Node2D = script.new()
	vfx.z_index = 20
	parent.add_child(vfx)

	var dir := direction.normalized() if direction != Vector2.ZERO else Vector2.DOWN
	# Position slightly in front of character
	vfx.global_position = origin + dir * 18.0
	if vfx.has_method("setup_direction"):
		vfx.setup_direction(dir, color_tint)
	return vfx


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	for path in SLASH_FRAMES:
		if ResourceLoader.exists(path):
			_textures.append(load(path))

	_sprite = Sprite2D.new()
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if not _textures.is_empty():
		_sprite.texture = _textures[0]
	add_child(_sprite)


func setup_direction(dir: Vector2, color_tint: Color) -> void:
	if _sprite:
		_sprite.modulate = color_tint
	else:
		modulate = color_tint

	if absf(dir.x) > absf(dir.y):
		if dir.x < 0:
			# Facing left: mirror horizontally
			scale = Vector2(-1.3, 1.3)
			rotation = 0.0
		else:
			# Facing right
			scale = Vector2(1.3, 1.3)
			rotation = 0.0
	else:
		if dir.y < 0:
			# Facing up
			scale = Vector2(1.3, 1.3)
			rotation = -PI * 0.5
		else:
			# Facing down
			scale = Vector2(1.3, 1.3)
			rotation = PI * 0.5


func _process(delta: float) -> void:
	_timer += delta
	if _timer >= FRAME_DURATION:
		_timer -= FRAME_DURATION
		_current_frame += 1
		if _current_frame < _textures.size():
			if _sprite and _textures[_current_frame] != null:
				_sprite.texture = _textures[_current_frame]
		else:
			queue_free()
