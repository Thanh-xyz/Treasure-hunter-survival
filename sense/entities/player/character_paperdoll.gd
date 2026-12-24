class_name CharacterPaperdoll
extends Node2D
## Modular Cut-out 2D Character Rig for Cinderwild/Emberfield.
## Assembles base body parts and modular equipment from Treasure Hunter (licensed assets)
## and delivers 60 FPS interpolated animations via AnimationPlayer.

signal animation_finished(anim_name: String)

@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var skeleton: Node2D = $Skeleton
@onready var torso: Sprite2D = $Skeleton/Torso
@onready var cloth: Sprite2D = $Skeleton/Torso/Cloth
@onready var head: Sprite2D = $Skeleton/Torso/Head
@onready var eyes: Sprite2D = $Skeleton/Torso/Head/Eyes
@onready var hair: Sprite2D = $Skeleton/Torso/Head/Hair
@onready var helmet: Sprite2D = $Skeleton/Torso/Head/Helmet
@onready var arm_l: Sprite2D = $Skeleton/Torso/ArmL
@onready var arm_r: Sprite2D = $Skeleton/Torso/ArmR
@onready var weapon: Sprite2D = $Skeleton/Torso/ArmR/Weapon
@onready var foot_l: Sprite2D = $Skeleton/FootL
@onready var foot_r: Sprite2D = $Skeleton/FootR
@onready var cape: Sprite2D = $Skeleton/Torso/Cape
var drop_shadow: Node2D = null
var shadow_sprite: Sprite2D = null
var aura: Sprite2D = null

var current_animation: String = "idle_down"
var speed_scale: float = 1.0:
	set(val):
		speed_scale = val
		if anim_player:
			anim_player.speed_scale = val

var facing_direction: String = "down"
var keep_hair_with_helmet: bool = true
var skin_color: Color = Color.WHITE
var _bare_skin_material: ShaderMaterial

# Default textures
const BODY_FRONT_TEX = "res://assets/treasure_hunter/character/base/body_white.png"
const BODY_BACK_TEX = "res://assets/treasure_hunter/character/base/body_back_white.png"
const FOOT_L_WHITE = "res://assets/treasure_hunter/character/base/foot_l_white.png"
const FOOT_R_WHITE = "res://assets/treasure_hunter/character/base/foot_r_white.png"
const DEFAULT_AURA_TEX = "res://assets/treasure_hunter/vfx/auras_buffs/aura_6061.png"
const DEFAULT_SHADOW_TEX = "res://assets/treasure_hunter/animations/general/shadow_867.png"
const DEFAULT_HAIR_TEX = "res://assets/treasure_hunter/character/hair/hair_0.png"


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	# Remove the baked outlines on individual body pieces so overlapping joints
	# read as one body. Equipment keeps its original texture and outline.
	var skin_shader := Shader.new()
	skin_shader.code = "shader_type canvas_item; varying vec4 tint; void vertex() { tint = COLOR; } void fragment() { vec4 c = texture(TEXTURE, UV); if (max(c.r, max(c.g, c.b)) < 0.4) { c.rgb = vec3(1.0); } COLOR = c * tint; }"
	_bare_skin_material = ShaderMaterial.new()
	_bare_skin_material.shader = skin_shader
	for part in [torso, arm_l, arm_r]:
		part.material = _bare_skin_material
	_setup_shadow()
	_setup_aura()
	# An unequipped rig is the white base body; equipment is opt-in.
	set_cloth("")
	set_helmet("")
	set_hair("")
	set_weapon("")
	set_boots("")
	# Hair sheets include a white face guide; expose the separate face/eye layers.
	var hair_shader := Shader.new()
	hair_shader.code = "shader_type canvas_item; void fragment() { vec4 c = texture(TEXTURE, UV); if (min(c.r, min(c.g, c.b)) > 0.85) { c.a = 0.0; } COLOR *= c; }"
	var hair_material := ShaderMaterial.new()
	hair_material.shader = hair_shader
	hair.material = hair_material
	_setup_default_animations()
	if anim_player:
		anim_player.animation_finished.connect(_on_anim_finished)
	set_skin_modulate(Color.WHITE)
	play("idle_down")


func _setup_shadow() -> void:
	if has_node("Shadow"):
		drop_shadow = get_node("Shadow") as Node2D
		if drop_shadow.has_node("ShadowSprite"):
			shadow_sprite = drop_shadow.get_node("ShadowSprite") as Sprite2D
	else:
		drop_shadow = Node2D.new()
		drop_shadow.name = "Shadow"
		shadow_sprite = Sprite2D.new()
		shadow_sprite.name = "ShadowSprite"
		if ResourceLoader.exists(DEFAULT_SHADOW_TEX):
			shadow_sprite.texture = load(DEFAULT_SHADOW_TEX)
		shadow_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		shadow_sprite.scale = Vector2(0.5, 0.18)
		shadow_sprite.z_index = -50
		shadow_sprite.modulate = Color(0.0, 0.0, 0.0, 0.56)
		drop_shadow.add_child(shadow_sprite)
		add_child(drop_shadow)
		move_child(drop_shadow, 0)


func _setup_aura() -> void:
	if skeleton == null:
		return
	if skeleton.has_node("Aura"):
		aura = skeleton.get_node("Aura") as Sprite2D
	else:
		aura = Sprite2D.new()
		aura.name = "Aura"
		if ResourceLoader.exists(DEFAULT_AURA_TEX):
			aura.texture = load(DEFAULT_AURA_TEX)
		aura.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		aura.position = Vector2(0, 10)
		aura.scale = Vector2(0.18, 0.10)
		aura.z_index = -3
		aura.modulate = Color(1.0, 0.85, 0.3, 0.75)
		skeleton.add_child(aura)
		skeleton.move_child(aura, 0)


func _process(delta: float) -> void:
	if aura != null and aura.visible:
		aura.rotation += delta * 1.5


func _on_anim_finished(anim_name: String) -> void:
	animation_finished.emit(anim_name)


func reset_pose() -> void:
	if anim_player:
		anim_player.stop()
	if skeleton:
		skeleton.position = Vector2.ZERO
		skeleton.rotation_degrees = 0.0
		skeleton.scale = Vector2(0.8, 0.8)
	if drop_shadow:
		drop_shadow.position = Vector2.ZERO
		drop_shadow.scale = Vector2.ONE
	if torso:
		torso.position = Vector2(0.0, -9.0)
		torso.rotation_degrees = 1.65
	if head:
		head.position = Vector2(-0.51, -10.03)
		head.rotation_degrees = 0.0
	if eyes:
		eyes.scale = Vector2(0.8, 0.8)
		eyes.visible = facing_direction != "up"
	if arm_l:
		arm_l.position = Vector2(6.0, 0.0)
		arm_l.rotation_degrees = 0.0
	if arm_r:
		arm_r.position = Vector2(-6.0, 0.0)
		arm_r.rotation_degrees = 0.0
	if foot_l:
		foot_l.position = Vector2(4.0, -4.0)
		foot_l.rotation_degrees = 0.0
	if foot_r:
		foot_r.position = Vector2(-4.0, -4.0)
		foot_r.rotation_degrees = 0.0
	if cape:
		cape.position = Vector2(1.0, -3.26)
		cape.rotation_degrees = -5.04


func _setup_default_animations() -> void:
	if anim_player == null:
		return
	var lib: AnimationLibrary = null
	if anim_player.has_animation_library(""):
		lib = anim_player.get_animation_library("")
	else:
		lib = AnimationLibrary.new()
		anim_player.add_animation_library("", lib)

	var idle_clip := _build_idle_down()
	lib.add_animation("idle_down", idle_clip)
	lib.add_animation("idle_side", idle_clip)
	lib.add_animation("idle_up", idle_clip)

	var walk_clip := _build_walk_down()
	lib.add_animation("walk_down", walk_clip)
	lib.add_animation("walk_side", walk_clip)
	lib.add_animation("walk_up", walk_clip)

	var attack_clip := _build_attack()
	lib.add_animation("attack_down", attack_clip)
	lib.add_animation("attack_side", attack_clip)
	lib.add_animation("attack_up", attack_clip)
	lib.add_animation("dig", attack_clip)

	var death_clip := _build_death()
	lib.add_animation("death", death_clip)


## Authentic THS 60 FPS breathing idle animation (0.5000s, loop)
func _build_idle_down() -> Animation:
	var a := Animation.new()
	a.length = 0.5
	a.loop_mode = Animation.LOOP_LINEAR
	_add_track_val(a, "Shadow:scale", [0.0000, 0.2500, 0.5000], [Vector2(1.0, 1.0), Vector2(1.074, 1.074), Vector2(1.0, 1.0)])
	_add_track_val(a, "Skeleton/FootL:position", [0.0000, 0.5000], [Vector2(4.0, -4.016), Vector2(4.0, -4.016)])
	_add_track_val(a, "Skeleton/FootR:position", [0.0000, 0.5000], [Vector2(-4.0, -4.016), Vector2(-4.0, -4.016)])
	_add_track_val(a, "Skeleton/Torso:position", [0.0000, 0.2500, 0.5000], [Vector2(0.0, -9.0), Vector2(0.0, -9.376), Vector2(0.0, -9.0)])
	_add_track_val(a, "Skeleton/Torso:rotation_degrees", [0.0000, 0.2500, 0.5000], [1.65, 1.7, 1.65])
	_add_track_val(a, "Skeleton/Torso/Head:position", [0.0000, 0.2500, 0.5000], [Vector2(-0.508, -10.028), Vector2(-0.704, -10.016), Vector2(-0.508, -10.028)])
	_add_track_val(a, "Skeleton/Torso/Head:rotation_degrees", [0.0000, 0.2500, 0.5000], [-0.0, -3.05, -0.0])
	_add_track_val(a, "Skeleton/Torso/ArmL:position", [0.0000, 0.2500, 0.5000], [Vector2(5.988, -0.0), Vector2(6.752, 0.064), Vector2(5.988, -0.0)])
	_add_track_val(a, "Skeleton/Torso/ArmR:position", [0.0000, 0.2500, 0.5000], [Vector2(-5.988, -0.0), Vector2(-7.008, 0.704), Vector2(-5.988, -0.0)])
	_add_track_val(a, "Skeleton/Torso/Cape:position", [0.0000, 0.2500, 0.5000], [Vector2(0.992, -3.264), Vector2(-0.352, -2.752), Vector2(0.992, -3.264)])
	_add_track_val(a, "Skeleton/Torso/Cape:rotation_degrees", [0.0000, 0.5000], [-5.04, -5.04])
	return a


## Authentic THS 60 FPS walk/run stride (0.3333s, loop)
func _build_walk_down() -> Animation:
	var a := Animation.new()
	a.length = 0.3333
	a.loop_mode = Animation.LOOP_LINEAR
	_add_track_val(a, "Shadow:scale", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [Vector2(1.0, 1.0), Vector2(0.696, 0.696), Vector2(1.0, 1.0), Vector2(0.696, 0.696), Vector2(1.0, 1.0)])
	_add_track_val(a, "Skeleton:position", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [Vector2(0.0, -0.0), Vector2(0.0, -1.12), Vector2(0.0, -0.0), Vector2(0.0, -1.12), Vector2(0.0, -0.0)])
	_add_track_val(a, "Skeleton:rotation_degrees", [0.0000, 0.3333], [-7.76, -7.76])
	_add_track_val(a, "Skeleton/FootL:position", [0.0000, 0.1667, 0.2500, 0.3333], [Vector2(-1.28, -2.368), Vector2(3.008, -2.464), Vector2(-2.176, -4.64), Vector2(-1.28, -2.368)])
	_add_track_val(a, "Skeleton/FootL:rotation_degrees", [0.0000, 0.1667, 0.3333], [60.45, -50.4, 60.45])
	_add_track_val(a, "Skeleton/FootR:position", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [Vector2(2.816, -2.336), Vector2(-3.36, -3.872), Vector2(-3.104, -2.272), Vector2(-3.36, -3.872), Vector2(2.816, -2.336)])
	_add_track_val(a, "Skeleton/FootR:rotation_degrees", [0.0000, 0.1667, 0.3333], [-58.79, 67.47, -58.79])
	_add_track_val(a, "Skeleton/Torso:position", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [Vector2(-0.0, -8.416), Vector2(-0.032, -9.6), Vector2(-0.032, -9.472), Vector2(-0.032, -9.6), Vector2(-0.0, -8.416)])
	_add_track_val(a, "Skeleton/Torso:rotation_degrees", [0.0000, 0.3333], [2.95, 2.95])
	_add_track_val(a, "Skeleton/Torso/Head:position", [0.0000, 0.3333], [Vector2(-1.536, -10.24), Vector2(-1.536, -10.24)])
	_add_track_val(a, "Skeleton/Torso/Head:rotation_degrees", [0.0000, 0.3333], [2.21, 2.21])
	_add_track_val(a, "Skeleton/Torso/ArmL:position", [0.0000, 0.1667, 0.3333], [Vector2(7.36, 1.312), Vector2(2.208, -0.288), Vector2(7.36, 1.312)])
	_add_track_val(a, "Skeleton/Torso/ArmL:rotation_degrees", [0.0000, 0.1667, 0.3333], [-45.78, 73.73, -45.78])
	_add_track_val(a, "Skeleton/Torso/ArmR:position", [0.0000, 0.1667, 0.3333], [Vector2(-6.912, 1.92), Vector2(2.88, 0.096), Vector2(-6.912, 1.92)])
	_add_track_val(a, "Skeleton/Torso/ArmR:rotation_degrees", [0.0000, 0.1667, 0.3333], [36.98, -17.66, 36.98])
	_add_track_val(a, "Skeleton/Torso/Cape:position", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [Vector2(1.536, -3.52), Vector2(-0.448, -2.624), Vector2(0.832, -2.56), Vector2(-0.448, -2.624), Vector2(1.536, -3.52)])
	_add_track_val(a, "Skeleton/Torso/Cape:rotation_degrees", [0.0000, 0.0833, 0.1667, 0.2500, 0.3333], [-33.94, -7.62, -16.38, -7.62, -33.94])
	return a


## Authentic THS 60 FPS attack/dig swing (0.5000s, one-shot)
func _build_attack() -> Animation:
	var a := Animation.new()
	a.length = 0.5
	a.loop_mode = Animation.LOOP_NONE
	_add_track_val(a, "Shadow:position", [0.0000, 0.2000, 0.3000, 0.5000], [Vector2(0.0, -0.0), Vector2(1.344, -0.064), Vector2(-1.024, -0.064), Vector2(0.0, -0.0)])
	_add_track_val(a, "Shadow:scale", [0.0000, 0.2000, 0.5000], [Vector2(1.0, 1.0), Vector2(1.275, 1.0), Vector2(1.0, 1.0)])
	_add_track_val(a, "Skeleton:position", [0.0000, 0.2000, 0.3000, 0.5000], [Vector2(0.0, -0.0), Vector2(0.064, -1.024), Vector2(0.047, -1.568), Vector2(0.0, -0.0)])
	_add_track_val(a, "Skeleton:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, 9.01, -31.82, -0.0])
	_add_track_val(a, "Skeleton/FootL:position", [0.0000, 0.5000], [Vector2(4.0, -4.016), Vector2(4.0, -4.016)])
	_add_track_val(a, "Skeleton/FootL:rotation_degrees", [0.0000, 0.3000, 0.5000], [-0.0, -48.39, -0.0])
	_add_track_val(a, "Skeleton/FootR:position", [0.0000, 0.3000, 0.5000], [Vector2(-4.0, -4.016), Vector2(-3.328, -3.68), Vector2(-4.0, -4.016)])
	_add_track_val(a, "Skeleton/FootR:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, 24.2, 49.56, -0.0])
	_add_track_val(a, "Skeleton/Torso:position", [0.0000, 0.3000, 0.5000], [Vector2(0.0, -9.0), Vector2(-1.184, -10.144), Vector2(-1.184, -10.144)])
	_add_track_val(a, "Skeleton/Torso:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, 6.15, -16.45, -0.0])
	_add_track_val(a, "Skeleton/Torso/Head:position", [0.0000, 0.2000, 0.3000, 0.5000], [Vector2(-0.508, -10.028), Vector2(0.64, -10.336), Vector2(-0.608, -9.024), Vector2(-0.508, -10.028)])
	_add_track_val(a, "Skeleton/Torso/Head:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, -12.14, 46.11, -0.0])
	_add_track_val(a, "Skeleton/Torso/ArmL:position", [0.0000, 0.2000, 0.3000, 0.5000], [Vector2(5.988, -0.0), Vector2(1.248, -0.928), Vector2(7.104, 2.848), Vector2(5.988, -0.0)])
	_add_track_val(a, "Skeleton/Torso/ArmL:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, 131.73, -22.8, -0.0])
	_add_track_val(a, "Skeleton/Torso/ArmR:position", [0.0000, 0.2000, 0.3000, 0.5000], [Vector2(-5.988, -0.0), Vector2(1.408, -1.088), Vector2(-7.392, -1.344), Vector2(-7.392, -1.344)])
	_add_track_val(a, "Skeleton/Torso/ArmR:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-0.0, 191.28, 15.21, -0.0])
	_add_track_val(a, "Skeleton/Torso/Cape:position", [0.0000, 0.3000, 0.5000], [Vector2(0.992, -3.264), Vector2(2.592, -4.32), Vector2(0.992, -3.264)])
	_add_track_val(a, "Skeleton/Torso/Cape:rotation_degrees", [0.0000, 0.2000, 0.3000, 0.5000], [-5.04, -18.92, -35.42, -5.04])
	return a


## Authentic THS 60 FPS death collapse (0.4167s, one-shot, holds prone pose)
func _build_death() -> Animation:
	var a := Animation.new()
	a.length = 0.4167
	a.loop_mode = Animation.LOOP_NONE
	_add_track_val(a, "Shadow:position", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [Vector2(0.0, -0.0), Vector2(0.0, -0.0), Vector2(2.912, -0.0), Vector2(2.912, -0.0), Vector2(2.912, -0.0), Vector2(2.912, -0.0)])
	_add_track_val(a, "Shadow:scale", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [Vector2(1.0, 1.0), Vector2(0.606, 0.606), Vector2(1.583, 1.044), Vector2(1.738, 0.946), Vector2(1.506, 0.946), Vector2(1.506, 0.946)])
	_add_track_val(a, "Skeleton:position", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [Vector2(0.0, -0.0), Vector2(-2.08, -5.664), Vector2(-4.864, -0.352), Vector2(-4.864, -0.352), Vector2(-4.416, -0.48), Vector2(-4.416, -0.48)])
	_add_track_val(a, "Skeleton:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.4167], [-0.0, 21.43, 43.39, 43.39])
	_add_track_val(a, "Skeleton/FootL:position", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [Vector2(3.986, -4.016), Vector2(3.52, -2.4), Vector2(0.064, -1.984), Vector2(-1.312, -3.488), Vector2(2.048, -0.288), Vector2(2.048, -0.288)])
	_add_track_val(a, "Skeleton/FootL:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [-0.41, 6.46, 74.41, 85.25, 4.37, 4.37])
	_add_track_val(a, "Skeleton/FootR:position", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [Vector2(-3.603, -4.016), Vector2(-3.36, -2.144), Vector2(-4.064, -4.384), Vector2(-4.192, -5.408), Vector2(0.256, -2.08), Vector2(0.256, -2.08)])
	_add_track_val(a, "Skeleton/FootR:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [0.37, 39.84, 77.77, 93.92, 18.68, 18.68])
	_add_track_val(a, "Skeleton/Torso:position", [0.0000, 0.2500, 0.4167], [Vector2(0.0, -9.0), Vector2(2.08, -8.928), Vector2(2.08, -8.928)])
	_add_track_val(a, "Skeleton/Torso:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.4167], [-0.0, -9.01, 29.42, 29.42])
	_add_track_val(a, "Skeleton/Torso/Head:position", [0.0000, 0.2500, 0.4167], [Vector2(-0.508, -10.028), Vector2(-0.256, -10.336), Vector2(-0.256, -10.336)])
	_add_track_val(a, "Skeleton/Torso/Head:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [-0.0, -11.04, 31.08, -2.58, -0.27, -0.27])
	_add_track_val(a, "Skeleton/Torso/Head/Eyes:scale", [0.0000, 0.0833, 0.1000, 0.4167], [Vector2(0.8, 0.8), Vector2(0.8, 0.8), Vector2(0.8, 0.25), Vector2(0.8, 0.25)])
	_add_track_val(a, "Skeleton/Torso/ArmL:position", [0.0000, 0.2833, 0.4167], [Vector2(5.988, -0.0), Vector2(6.624, -0.512), Vector2(6.624, -0.512)])
	_add_track_val(a, "Skeleton/Torso/ArmL:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [-0.0, 105.56, 149.48, 118.08, 14.91, 14.91])
	_add_track_val(a, "Skeleton/Torso/ArmR:position", [0.0000, 0.1667, 0.2500, 0.2833, 0.4167], [Vector2(-5.988, -0.0), Vector2(-8.32, 2.528), Vector2(-7.776, 0.608), Vector2(-7.04, 2.08), Vector2(-7.04, 2.08)])
	_add_track_val(a, "Skeleton/Torso/ArmR:rotation_degrees", [0.0000, 0.1667, 0.2500, 0.2833, 0.3167, 0.4167], [-0.0, 21.21, 90.67, 38.88, -98.88, -98.88])
	_add_track_val(a, "Skeleton/Torso/Cape:position", [0.0000, 0.2500, 0.4167], [Vector2(0.992, -3.264), Vector2(-1.056, -2.656), Vector2(-1.056, -2.656)])
	_add_track_val(a, "Skeleton/Torso/Cape:rotation_degrees", [0.0000, 0.2500, 0.2833, 0.3167, 0.4167], [-5.04, 39.06, 46.55, 3.39, 3.39])
	return a


func _add_track_val(a: Animation, path: String, times: Array, values: Array) -> void:
	var t := a.add_track(Animation.TYPE_VALUE)
	a.track_set_path(t, path)
	a.track_set_interpolation_type(t, Animation.INTERPOLATION_LINEAR)
	for i in range(times.size()):
		a.track_insert_key(t, float(times[i]), values[i])


## Play animation by name, supporting direction mapping and auto-mirroring.
func play(anim_name: String) -> void:
	current_animation = anim_name
	
	# Handle facing and mirroring
	if "left" in anim_name:
		facing_direction = "left"
		scale.x = absf(scale.x)
		_set_facing_up(false)
	elif "right" in anim_name:
		facing_direction = "right"
		scale.x = -absf(scale.x)
		_set_facing_up(false)
	elif "up" in anim_name:
		facing_direction = "up"
		_set_facing_up(true)
	elif "down" in anim_name:
		facing_direction = "down"
		_set_facing_up(false)

	# Normalize animation name for AnimationPlayer
	var target_anim := _normalize_anim_name(anim_name)
	if anim_player and anim_player.has_animation(target_anim):
		if anim_player.current_animation != target_anim:
			reset_pose()
			anim_player.play(target_anim)
		elif not anim_player.is_playing():
			anim_player.play(target_anim)
	elif anim_player and anim_player.has_animation("idle_down"):
		anim_player.play("idle_down")


func _normalize_anim_name(raw: String) -> String:
	if raw.begins_with("idle"):
		if "up" in raw:
			return "idle_up"
		elif "left" in raw or "right" in raw:
			return "idle_side"
		return "idle_down"
	elif raw.begins_with("move") or raw.begins_with("walk"):
		if "up" in raw:
			return "walk_up"
		elif "left" in raw or "right" in raw:
			return "walk_side"
		return "walk_down"
	elif raw.begins_with("attack"):
		if "up" in raw:
			return "attack_up"
		elif "left" in raw or "right" in raw:
			return "attack_side"
		return "attack_down"
	elif raw == "dig" or raw.begins_with("dig"):
		return "dig"
	elif raw == "death":
		return "death"
	return raw


func _set_facing_up(is_up: bool) -> void:
	if torso:
		var tex_path := BODY_BACK_TEX if is_up else BODY_FRONT_TEX
		if ResourceLoader.exists(tex_path):
			torso.texture = load(tex_path)
	if eyes:
		eyes.visible = not is_up
	if cape:
		cape.z_index = 2 if is_up else -2
	if arm_r:
		arm_r.z_index = -1 if is_up else 3


# --- Equipment Customization APIs ---

const PRESETS := {
	"cloth": {
		"starter_0": "res://assets/treasure_hunter/character/cloth/cloth_0.png",
		"tunic_1": "res://assets/treasure_hunter/character/cloth/cloth_1.png",
		"leather_4": "res://assets/treasure_hunter/character/cloth/cloth_4.png",
		"robe_8": "res://assets/treasure_hunter/character/cloth/cloth_8.png",
		"knight": "res://assets/treasure_hunter/character/cloth/cloth_knight.png",
		"healer": "res://assets/treasure_hunter/character/cloth/cloth_healer.png",
		"noel": "res://assets/treasure_hunter/character/cloth/cloth_noel.png",
	},
	"helmet": {
		"leather_cap": "res://assets/treasure_hunter/character/helmet/helmet_0.png",
		"iron_helm": "res://assets/treasure_hunter/character/helmet/helmet_1.png",
		"knight_helm": "res://assets/treasure_hunter/character/helmet/helmet_knight.png",
		"healer_circlet": "res://assets/treasure_hunter/character/helmet/helmet_healer.png",
		"lunar_crown": "res://assets/treasure_hunter/character/helmet/helmet_lunar.png",
	},
	"boots": {
		"starter": "res://assets/treasure_hunter/character/boots/boot_0.png",
		"iron": "res://assets/treasure_hunter/character/boots/boot_1.png",
		"knight": "res://assets/treasure_hunter/character/boots/boot_2.png",
		"healer": "res://assets/treasure_hunter/character/boots/boot_4.png",
	},
	"back": {
		"cape_red": "res://assets/treasure_hunter/character/back/back_0.png",
		"cape_blue": "res://assets/treasure_hunter/character/back/back_1.png",
		"cape_black": "res://assets/treasure_hunter/character/back/back_2.png",
		"wings_angel": "res://assets/treasure_hunter/character/back/back_10.png",
	},
	"hair": {
		"brown_short": "res://assets/treasure_hunter/character/hair/hair_0.png",
		"blonde_ponytail": "res://assets/treasure_hunter/character/hair/hair_1.png",
	},
	"weapon": {
		"sword_steel": "res://assets/treasure_hunter/items/weapons/card_28_weapons_0.png",
		"greatsword_gold": "res://assets/treasure_hunter/items/weapons/card_29_weapons_1.png",
		"staff_elemental": "res://assets/treasure_hunter/items/weapons/card_30_weapons_2.png",
		"clan_sword": "res://assets/treasure_hunter/items/weapons/clan_weapon_0.png",
		"clan_axe": "res://assets/treasure_hunter/items/weapons/clan_weapon_1.png",
		"clan_bow": "res://assets/treasure_hunter/items/weapons/clan_weapon_2.png",
		"clan_staff": "res://assets/treasure_hunter/items/weapons/clan_weapon_3.png",
		"halloween_blade": "res://assets/treasure_hunter/items/weapons/halloween_weapon_0.png",
		"noel_candy_blade": "res://assets/treasure_hunter/items/weapons/noel_weapon_0.png",
		"birthday_scepter": "res://assets/treasure_hunter/items/weapons/birthday_weapon_0.png",
	}
}


func equip_preset(slot: String, preset_name: String) -> void:
	if not PRESETS.has(slot) or not PRESETS[slot].has(preset_name):
		return
	var path: String = PRESETS[slot][preset_name]
	match slot:
		"cloth": set_cloth(path)
		"helmet": set_helmet(path)
		"boots": set_boots(path)
		"back": set_back(path)
		"hair": set_hair(path)
		"weapon": set_weapon(path)


func set_cloth(texture_path: String) -> void:
	if cloth and ResourceLoader.exists(texture_path) and texture_path != "":
		cloth.texture = load(texture_path)
		cloth.visible = true
	elif cloth:
		cloth.visible = false


func set_helmet(texture_path: String, allow_hair: bool = false) -> void:
	if helmet and ResourceLoader.exists(texture_path) and texture_path != "":
		helmet.texture = load(texture_path)
		helmet.visible = true
		if hair:
			hair.visible = allow_hair
	else:
		if helmet:
			helmet.visible = false
		if hair and hair.texture != null:
			hair.visible = true


func set_hair(texture_path: String) -> void:
	if hair and ResourceLoader.exists(texture_path) and texture_path != "":
		hair.texture = load(texture_path)
		hair.visible = true
	elif hair:
		hair.texture = null
		hair.visible = false


func set_boots(texture_path: String) -> void:
	if ResourceLoader.exists(texture_path) and texture_path != "":
		var tex := load(texture_path) as Texture2D
		if foot_l:
			foot_l.material = null
			foot_l.texture = tex
		if foot_r:
			foot_r.material = null
			foot_r.texture = tex
	else:
		if foot_l and ResourceLoader.exists(FOOT_L_WHITE):
			foot_l.material = _bare_skin_material
			foot_l.texture = load(FOOT_L_WHITE)
		if foot_r and ResourceLoader.exists(FOOT_R_WHITE):
			foot_r.material = _bare_skin_material
			foot_r.texture = load(FOOT_R_WHITE)


func set_back(texture_path: String) -> void:
	if cape and ResourceLoader.exists(texture_path) and texture_path != "":
		cape.texture = load(texture_path)
		cape.visible = true
	elif cape:
		cape.visible = false


func set_weapon(texture_path: String) -> void:
	if weapon and ResourceLoader.exists(texture_path) and texture_path != "":
		weapon.texture = load(texture_path)
		weapon.visible = true
	elif weapon:
		weapon.visible = false


func set_eyes(texture_path: String) -> void:
	if eyes and ResourceLoader.exists(texture_path) and texture_path != "":
		eyes.texture = load(texture_path)
		eyes.visible = true
	elif eyes:
		eyes.visible = false


func set_aura_color(color: Color) -> void:
	if aura:
		aura.modulate = Color(color.r, color.g, color.b, 0.8)
		aura.visible = (color.a > 0.0)


func set_aura_visible(is_visible: bool) -> void:
	if aura:
		aura.visible = is_visible


func set_skin_modulate(color: Color) -> void:
	skin_color = color
	if eyes:
		eyes.self_modulate = color
	if head:
		head.self_modulate = color
	if torso:
		torso.self_modulate = color
	if arm_l:
		arm_l.self_modulate = color
	if arm_r:
		arm_r.self_modulate = color
	if foot_l and (foot_l.texture == null or foot_l.texture.resource_path.ends_with("foot_l_white.png")):
		foot_l.modulate = color
	if foot_r and (foot_r.texture == null or foot_r.texture.resource_path.ends_with("foot_r_white.png")):
		foot_r.modulate = color


func set_shadow_visible(is_visible: bool) -> void:
	if drop_shadow:
		drop_shadow.visible = is_visible


func set_shadow_opacity(opacity: float) -> void:
	if shadow_sprite:
		shadow_sprite.modulate.a = clampf(opacity * 0.56, 0.0, 1.0)
	elif drop_shadow:
		drop_shadow.modulate.a = clampf(opacity, 0.0, 1.0)
