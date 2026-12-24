class_name MovementDustVFX
extends Node2D
## Authentic Treasure Hunter running/moving dust puff VFX (6-frame sequence).
## Spawns behind the character's feet while moving, animating and self-freeing.

const DUST_FRAMES: Array[String] = [
	"res://assets/treasure_hunter/animations/run/jump_01_1124.png",
	"res://assets/treasure_hunter/animations/run/jump_02_764.png",
	"res://assets/treasure_hunter/animations/run/jump_03_5848.png",
	"res://assets/treasure_hunter/animations/run/jump_04_976.png",
	"res://assets/treasure_hunter/animations/run/jump_05_989.png",
	"res://assets/treasure_hunter/animations/run/jump_06_6232.png"
]

var _sprite: Sprite2D
var _textures: Array[Texture2D] = []
var _current_frame: int = 0
var _timer: float = 0.0
const FRAME_DURATION: float = 0.045  # ~22 FPS, total 0.27s


static func spawn(parent: Node, foot_pos: Vector2) -> Node2D:
	if parent == null:
		return null
	var script: GDScript = load("res://sense/combat/movement_dust_vfx.gd")
	var dust: Node2D = script.new()
	dust.z_index = 0
	parent.add_child(dust)
	dust.global_position = foot_pos + Vector2(randf_range(-3, 3), 4)
	return dust


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	for path in DUST_FRAMES:
		if ResourceLoader.exists(path):
			_textures.append(load(path))

	_sprite = Sprite2D.new()
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.scale = Vector2(0.55, 0.55)
	_sprite.modulate = Color(1.0, 1.0, 1.0, 0.7)
	if not _textures.is_empty():
		_sprite.texture = _textures[0]
	add_child(_sprite)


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
