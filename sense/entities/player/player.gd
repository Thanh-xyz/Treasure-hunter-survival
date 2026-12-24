extends CharacterBody2D
## Player character controller với hệ thống state machine.
## Xử lý di chuyển, tấn công, nhận damage và animations.
##
## ╔══════════════════════════════════════════════════════════════════════════════╗
## ║                           STATE MACHINE DIAGRAM                              ║
## ╠══════════════════════════════════════════════════════════════════════════════╣
## ║                                                                              ║
## ║                         ┌─────────────────────────┐                          ║
## ║                         │        [DEATH]          │                          ║
## ║                         │   • HP = 0 → Game Over  │                          ║
## ║                         │   • Disable all input   │                          ║
## ║                         └─────────────────────────┘                          ║
## ║                                    ▲                                         ║
## ║                                    │ HP <= 0 (từ bất kỳ state)               ║
## ║    ┌───────────────────────────────┴───────────────────────────────┐         ║
## ║    │                                                               │         ║
## ║    │  ┌─────────────┐                      ┌─────────────┐         │         ║
## ║    │  │    IDLE     │ ◄──── no input ───── │    MOVE     │         │         ║
## ║    │  │             │ ───── has input ───► │             │         │         ║
## ║    │  │  • v = 0    │                      │  • v = dir  │         │         ║
## ║    │  │  • waiting  │                      │    * speed  │         │         ║
## ║    │  └──────┬──────┘                      └──────┬──────┘         │         ║
## ║    │         │                                    │                │         ║
## ║    │         │ attack_pressed                     │ attack_pressed │         ║
## ║    │         │                                    │                │         ║
## ║    │         ▼                                    ▼                │         ║
## ║    │  ┌─────────────────────────────────────────────────────────┐  │         ║
## ║    │  │                      ATTACK                             │  │         ║
## ║    │  │   • v = 0 (đứng yên khi đánh)                           │  │         ║
## ║    │  │   • Bật hitbox theo hướng last_dir                      │  │         ║
## ║    │  │   • Animation xong → tắt hitbox → về IDLE               │  │         ║
## ║    │  └─────────────────────────────────────────────────────────┘  │         ║
## ║    │                                                               │         ║
## ║    │  ┌─────────────────────────────────────────────────────────┐  │         ║
## ║    │  │                      SKILL                              │  │         ║
## ║    │  │   • v = 0 (đứng yên khi dùng skill)                     │  │         ║
## ║    │  │   • SkillExecutor spawns hitbox + VFX                   │  │         ║
## ║    │  │   • skill_effect_finished → về IDLE                     │  │         ║
## ║    │  └─────────────────────────────────────────────────────────┘  │         ║
## ║    │                                                               │         ║
## ║    └───────────────────────────────────────────────────────────────┘         ║
## ║                                                                              ║
## ╠══════════════════════════════════════════════════════════════════════════════╣
## ║                         COMPONENT INTERACTION                                ║
## ╠══════════════════════════════════════════════════════════════════════════════╣
## ║                                                                              ║
## ║  [Player Body]           [Hitbox]                [Hurtbox]                   ║
## ║  Layer 2: PLAYER         Layer 7: PLAYER_HITBOX   Layer 5: PLAYER_HURTBOX    ║
## ║  Mask: WORLD|NPC|        Mask: ENEMY_HURTBOX      Mask: ENEMY_HITBOX         ║
## ║        INTERACTABLE|           │                        │                    ║
## ║        PICKUP                  │                        │                    ║
## ║       │                        ▼                        ▼                    ║
## ║       │                  Gây damage cho          Nhận damage từ              ║
## ║       ▼                  Enemy khi attack       Enemy attack                 ║
## ║  Va chạm tường,                │                        │                    ║
## ║  NPC, shop, pickup             ▼                        ▼                    ║
## ║                        [Enemy Hurtbox]         [Enemy Hitbox]                ║
## ║                        → damage_received       → _on_hurtbox_damage_received ║
## ║                        → health -= X           → health -= 15                ║
## ║                                                → iframe 0.5s                 ║
## ║                                                                              ║
## ╚══════════════════════════════════════════════════════════════════════════════╝

# =============================================================================
# ENUMS & CONSTANTS
# =============================================================================

## Các trạng thái của nhân vật:
## - IDLE: Đứng yên, chờ input. Nếu có move input → MOVE, attack → ATTACK
## - MOVE: Di chuyển theo input với stats.move_speed. Attack có thể cancel
## - ATTACK: Đứng yên, chờ animation xong. Bật hitbox gây damage
## - SKILL: Đứng yên, sử dụng active skill (từ augment). SkillExecutor handles effect
## - DEATH: Chết, không xử lý input, chờ respawn
enum State { IDLE, MOVE, ATTACK, DEATH, SKILL, DIG }

const SURVIVAL_NAME_FONT := preload("res://assets/Font/Pixellari.ttf")
const AttackSlashVFX := preload("res://sense/combat/attack_slash_vfx.gd")
const HitImpactVFX := preload("res://sense/combat/hit_impact_vfx.gd")
const MovementDustVFX := preload("res://sense/combat/movement_dust_vfx.gd")
const DeathTombstoneVFX := preload("res://sense/combat/death_tombstone_vfx.gd")

# =============================================================================
# DEBUG VISUALIZATION
# =============================================================================
## Bật/tắt debug visualization trong Inspector
@export var debug_draw_enabled: bool = false

## Màu sắc tương ứng với từng state để dễ nhận biết
const STATE_COLORS := {
	State.IDLE: Color.CYAN,       # Xanh dương - đang chờ
	State.MOVE: Color.GREEN,      # Xanh lá - đang di chuyển
	State.ATTACK: Color.RED,      # Đỏ - đang tấn công
	State.DEATH: Color.BLACK,     # Đen - đã chết
	State.SKILL: Color.MAGENTA,   # Tím - đang dùng skill
	State.DIG: Color.ORANGE       # Cam - đang tự đào đất
}

const STATE_NAMES := {
	State.IDLE: "IDLE",
	State.MOVE: "MOVE",
	State.ATTACK: "ATTACK",
	State.DEATH: "DEATH",
	State.SKILL: "SKILL",
	State.DIG: "DIG"
}

## ┌─────────────────────────────────────────────────────────────────┐
## │              HITBOX OFFSET DIAGRAM (8 hướng)                    │
## │                                                                 │
## │                  left_up      up      right_up                  │
## │                   (-15,-15) (0,-15)   (15,-15)                  │
## │                        \      │      /                          │
## │                         \     │     /                           │
## │                          \    │    /                            │
## │             left ─────────[PLAYER]───────── right               │
## │           (-20,0)         /    │    \         (20,0)            │
## │                          /     │     \                          │
## │                         /      │      \                         │
## │                  left_down   down   right_down                  │
## │                   (-15,15)  (0,20)   (15,15)                    │
## │                                                                 │
## │  Hitbox sẽ được đặt ở vị trí offset tương ứng với hướng        │
## │  mà player đang quay mặt khi thực hiện attack                   │
## └─────────────────────────────────────────────────────────────────┘
const HITBOX_OFFSETS := {
	"up": Vector2(0, -15),         # Tấn công lên trên
	"down": Vector2(0, 20),        # Tấn công xuống dưới
	"left": Vector2(-20, 0),       # Tấn công sang trái
	"right": Vector2(20, 0),       # Tấn công sang phải
	"left_up": Vector2(-15, -15),  # Tấn công chéo trái-trên
	"left_down": Vector2(-15, 15), # Tấn công chéo trái-dưới
	"right_up": Vector2(15, -15),  # Tấn công chéo phải-trên
	"right_down": Vector2(15, 15)  # Tấn công chéo phải-dưới
}

# =============================================================================
# EXPORTS
# =============================================================================

## Resource chứa các chỉ số của nhân vật (HP, stamina, damage, speed...)
@export var stats: CharacterStats

# =============================================================================
# INVENTORY
# =============================================================================

## Player's inventory data
var inventory: InventoryData
## Inventory panel UI reference
var inventory_panel: Node = null

# =============================================================================
# NODE REFERENCES
# =============================================================================

## AnimatedSprite2D để hiển thị animations
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
## Hitbox - vùng gây damage khi tấn công
@onready var attack_hitbox: Area2D = $Hitbox
## Hurtbox - vùng nhận damage từ enemy
@onready var hurtbox: Area2D = $Hurtbox

# =============================================================================
# STATE VARIABLES
# =============================================================================

## Hướng di chuyển cuối cùng (dùng cho animation và hitbox)
var last_dir: Vector2 = Vector2.DOWN
## Trạng thái hiện tại của nhân vật
var current_state: State = State.IDLE
## Thời gian bất tử sau khi nhận damage (iframe)
var invincibility_timer: float = 0.0
## Thời gian bất tử tối đa (giây)
var invincibility_duration: float = 0.5
## Theo dõi trạng thái hitbox cho visualization
var hitbox_active: bool = false

# =============================================================================
# COMPONENT REFERENCES (created in _ready)
# =============================================================================

## BuffComponent — manages timed stat buffs
var buff_component: BuffComponent
## PassiveEffectProcessor — handles on-hit/on-damage passive effects
var passive_processor: PassiveEffectProcessor
## SkillComponent — manages equipment-bound active skills
var skill_component: SkillComponent
## SkillExecutor — spawns skill hitboxes/effects in the world
var skill_executor: SkillExecutor

# =============================================================================
# SURVIVAL RPG: mount / pet / auto-aim
# =============================================================================
const AUTO_AIM_RANGE := 70.0
const AUTO_FARM_SCAN_RANGE := 320.0
const AUTO_FARM_ATTACK_RANGE := 38.0
const SPRITE_BASE_POS := Vector2(0, 4)
const MOUNT_RAISE := 9.0
## Rider seat (owner request 2026-11-09: "sit on the mount"): the outfit's legs are cut at this
## local y (frame px, after the -6 offset) and the hip line is placed on the mount's saddle,
## which sits `saddle` (fraction of the mount frame from its top, mounts.json) down the mount.
const RIDER_HIP_Y := -2.0
const DEFAULT_SADDLE := 0.22
const RIDER_SEAT_SHADER := preload("res://sense/art/shaders/rider_seat.gdshader")
## Burn / poison / slow / freeze from monsters (plan phase D). The LAN host owns client statuses.
var statuses := StatusEffects.new()
## Outfit folder and held weapon from PlayerAppearance (gear changes the look).
var current_outfit: String = ""
var weapon_sprite: Sprite2D = null
## Modular paperdoll rig (Treasure Hunter cut-out animation, owner decision 2026-11-09).
var paperdoll: CharacterPaperdoll = null
@export var use_paperdoll: bool = true
var mount_sprite: AnimatedSprite2D = null
var _rider_base := SPRITE_BASE_POS  ## anim rest position: on foot or in the saddle
var _mount_faces_left := false   ## side-view mount art drawn facing left (flip logic inverts)
var _mount_bobs := false         ## one-frame mount art bobs while walking
var _mount_base_y := 0.0
var _mount_bob_t := 0.0
var _stomp_tween: Tween = null
var _stomp_ready_at: float = 0.0
const MOUNT_WORLD_SCALE := 2.0
var pet: PetFollower = null
var _respawn_invuln: float = 0.0
var _survival_name_label: Label = null
var _survival_title_label: Label = null
var _survival_hp_bar: ProgressBar = null
var auto_farm_enabled: bool = false   ## auto attack: seek and hit the nearest monster
var auto_dig_enabled: bool = false    ## auto dig: walk onto the nearest undug plot (owner request 2026-11-09)
const AUTO_DIG_SCAN_RANGE := 420.0
var _auto_farm_target: Node2D = null
var _dig_tween: Tween = null
var _dust_timer: float = 0.0

# =============================================================================
# LIFECYCLE METHODS
# =============================================================================

func _ready() -> void:
	# Player collision: Layer PLAYER, Mask: WORLD | NPC | INTERACTABLE | PICKUP
	# Note: Không mask ENEMY - damage xử lý qua Hitbox/Hurtbox, không qua body collision
	collision_layer = CollisionLayers.Layer.PLAYER
	collision_mask = (
		CollisionLayers.Layer.WORLD |
		CollisionLayers.Layer.NPC |
		CollisionLayers.Layer.INTERACTABLE |
		CollisionLayers.Layer.PICKUP
	)
	
	# Add to player group for easy reference
	add_to_group("player")
	_apply_source_style_frames()
	
	# Tạo stats mặc định nếu chưa có
	if stats == null:
		stats = CharacterStats.new()
	
	# Initialize inventory system
	_setup_inventory()
	
	# Kết nối signals từ stats
	stats.died.connect(_on_died)
	
	# Kết nối animation signal
	anim.animation_finished.connect(_on_animation_finished)
	
	# Setup Attack Hitbox - dùng HitboxComponent
	attack_hitbox.collision_layer = CollisionLayers.Layer.PLAYER_HITBOX
	attack_hitbox.collision_mask = CollisionLayers.Layer.ENEMY_HURTBOX
	attack_hitbox.damage = stats.attack_damage if stats else 10
	attack_hitbox.monitoring = false
	# print("[PLAYER] Hitbox - Layer: ", attack_hitbox.collision_layer, " Mask: ", attack_hitbox.collision_mask)
	
	# Setup Hurtbox - dùng HurtboxComponent, kết nối signal damage_received
	hurtbox.collision_layer = CollisionLayers.Layer.PLAYER_HURTBOX
	hurtbox.collision_mask = CollisionLayers.Layer.ENEMY_HITBOX
	hurtbox.damage_received.connect(_on_hurtbox_damage_received)
	# print("[PLAYER] Hurtbox - Layer: ", hurtbox.collision_layer, " Mask: ", hurtbox.collision_mask)
	
	# === CREATE & WIRE NEW COMPONENTS ===
	_setup_components()
	_setup_survival()


func _apply_source_style_frames() -> void:
	anim.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	anim.position = SPRITE_BASE_POS
	anim.scale = Vector2(2, 2)        # 16 px CC0 Ninja Adventure outfit, integer scale
	anim.offset = Vector2(0, -6)      # feet on the shadow
	weapon_sprite = Sprite2D.new()
	weapon_sprite.name = "WeaponInHand"
	weapon_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	anim.add_child(weapon_sprite)
	_setup_paperdoll()
	apply_appearance()
	if not (paperdoll and paperdoll.visible):
		anim.play("idle_down")


func _setup_paperdoll() -> void:
	if not use_paperdoll:
		return
	var scene := load("res://sense/entities/player/character_paperdoll.tscn") as PackedScene
	if scene == null:
		return
	paperdoll = scene.instantiate() as CharacterPaperdoll
	paperdoll.name = "CharacterPaperdoll"
	paperdoll.position = SPRITE_BASE_POS
	paperdoll.scale = Vector2(1.5, 1.5)
	add_child(paperdoll)
	paperdoll.animation_finished.connect(func(_name: String = ""): _on_animation_finished())
	anim.visible = false
	if weapon_sprite:
		weapon_sprite.visible = false


func _apply_paperdoll_appearance(armor_item: ItemData, weapon_item: ItemData) -> void:
	if paperdoll == null:
		return
	var helm_item: ItemData = inventory.get_equipped("helmet") if inventory else null
	var boots_item: ItemData = inventory.get_equipped("boots") if inventory else null
	var back_item: ItemData = inventory.get_equipped("back") if inventory else null

	# 1. Armor / Cloth
	var cloth_path := ""
	if armor_item != null:
		match armor_item.equipment_line:
			"tank":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_8.png"
			"damage":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_4.png"
			"balanced":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_1.png"
			_:
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_0.png"
	paperdoll.set_cloth(cloth_path)

	# 2. Helmet & Hair
	var helmet_path := ""
	if helm_item != null:
		match helm_item.equipment_line:
			"tank":
				helmet_path = "res://assets/treasure_hunter/character/helmet/helmet_knight.png"
			"damage":
				helmet_path = "res://assets/treasure_hunter/character/helmet/helmet_1.png"
			"balanced":
				helmet_path = "res://assets/treasure_hunter/character/helmet/helmet_0.png"
			_:
				helmet_path = "res://assets/treasure_hunter/character/helmet/helmet_0.png"
	if helmet_path != "":
		paperdoll.set_helmet(helmet_path)
	else:
		paperdoll.set_helmet("")
		paperdoll.set_hair("")

	# 3. Boots
	var boots_path := ""
	if boots_item != null:
		match boots_item.equipment_line:
			"tank":
				boots_path = "res://assets/treasure_hunter/character/boots/boot_2.png"
			"damage":
				boots_path = "res://assets/treasure_hunter/character/boots/boot_1.png"
			_:
				boots_path = "res://assets/treasure_hunter/character/boots/boot_0.png"
	paperdoll.set_boots(boots_path)

	# 4. Back / Cape
	var back_path := ""
	if back_item != null:
		match back_item.equipment_line:
			"tank":
				back_path = "res://assets/treasure_hunter/character/back/back_2.png"
			"damage":
				back_path = "res://assets/treasure_hunter/character/back/back_0.png"
			_:
				back_path = "res://assets/treasure_hunter/character/back/back_1.png"
	paperdoll.set_back(back_path)

	# 5. Weapon
	var weapon_path := ""
	if weapon_item != null:
		match weapon_item.equipment_line:
			"axe":
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_29_weapons_1.png"
			"dagger":
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_30_weapons_2.png"
			_:
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_28_weapons_0.png"
	paperdoll.set_weapon(weapon_path)

	# 6. Title Foot Aura
	_update_title_aura()


func _update_title_aura() -> void:
	if paperdoll == null:
		return
	if GameState.active_title > 0:
		var rolled: Dictionary = ThsTitleDatabase.roll_title(GameState.active_title)
		var rare_type: int = int(rolled.get("rare_type", 0))
		var color: Color = ThsTitleDatabase.get_rarity_color(rare_type)
		paperdoll.set_aura_color(color)
	else:
		paperdoll.set_aura_color(Color(0.25, 0.65, 1.0, 0.4))


## Wearing gear changes the look (owner request 2026-11-09): the armor picks the outfit,
## the weapon is drawn in hand. Keeps the current animation and frame.
func apply_appearance() -> void:
	var armor: ItemData = inventory.get_equipped("armor") if inventory else null
	var weapon: ItemData = inventory.get_equipped("weapon") if inventory else null
	var outfit := PlayerAppearance.outfit_for(armor)
	if outfit != current_outfit or anim.sprite_frames == null:
		var playing := anim.animation
		var frame_index := anim.frame
		var new_frames := PlayerAppearance.frames(outfit)
		if new_frames != null:
			anim.sprite_frames = new_frames
			current_outfit = outfit
			if new_frames.has_animation(playing):
				anim.play(playing)
				anim.frame = mini(frame_index, new_frames.get_frame_count(playing) - 1)
	if weapon_sprite != null:
		weapon_sprite.texture = PlayerAppearance.weapon_texture(PlayerAppearance.weapon_for(weapon))
		_update_weapon_pose()
	if paperdoll != null and paperdoll.visible:
		_apply_paperdoll_appearance(armor, weapon)
	GameEvent.appearance_changed.emit(outfit)


## Held weapon follows the facing; it swings during attacks.
func _update_weapon_pose() -> void:
	if weapon_sprite == null or weapon_sprite.texture == null:
		return
	var key := _direction_to_attack_key(last_dir)
	var swinging := current_state == State.ATTACK
	match key:
		"down":
			weapon_sprite.position = Vector2(5, 3)
			weapon_sprite.z_index = 1
			weapon_sprite.flip_h = false
		"up":
			weapon_sprite.position = Vector2(-5, 1)
			weapon_sprite.z_index = -1
			weapon_sprite.flip_h = true
		"left":
			weapon_sprite.position = Vector2(-5, 3)
			weapon_sprite.z_index = 1
			weapon_sprite.flip_h = true
		_:
			weapon_sprite.position = Vector2(5, 3)
			weapon_sprite.z_index = 1
			weapon_sprite.flip_h = false
	var side := -1.0 if weapon_sprite.flip_h else 1.0
	weapon_sprite.rotation = (side * (1.4 if swinging else 0.35)) if key != "up" else side * 0.2


func _physics_process(delta: float) -> void:
	# Không xử lý gì nếu đã chết
	if current_state == State.DEATH:
		_state_death()
		return
	
	# Hồi stamina theo thời gian
	stats.regen_stamina(delta)
	# Renewal Stone HP regeneration (the LAN host owns client HP)
	if passive_processor != null and LanSession.mode != LanSession.Mode.CLIENT:
		passive_processor.tick_regeneration(delta)
	_tick_statuses(delta)
	if _respawn_invuln > 0.0:
		_respawn_invuln -= delta
	
	# Cập nhật thời gian bất tử (iframe sau khi nhận damage)
	if invincibility_timer > 0:
		invincibility_timer -= delta
		# Hiệu ứng nhấp nháy khi đang bất tử
		anim.modulate.a = 0.5 if fmod(invincibility_timer * 10, 1.0) > 0.5 else 1.0
	else:
		anim.modulate.a = 1.0
	if paperdoll != null and paperdoll.visible:
		paperdoll.modulate.a = anim.modulate.a
	
	var manual_move := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if auto_farm_enabled and manual_move.length_squared() > 0.04:
		set_auto_farm(false, true)
	if auto_dig_enabled and manual_move.length_squared() > 0.04:
		set_auto_dig(false, true)

	# Auto-farm owns movement only while it has a local target. Manual joystick
	# input immediately returns control to the player.
	var auto_handled := (auto_farm_enabled and _drive_auto_farm()) or (auto_dig_enabled and _drive_auto_dig())
	if not auto_handled:
		match current_state:
			State.IDLE:
				_state_idle()
			State.MOVE:
				_state_move()
			State.ATTACK:
				_state_attack()
			State.SKILL:
				_state_skill()
			State.DIG:
				_state_dig()
	
	# Check inventory toggle input (B key)
	if Input.is_action_just_pressed("open_inventory"):
		_toggle_inventory()
		return

	# The source-style contact shadow is static; debug overlays still redraw live.
	if debug_draw_enabled:
		queue_redraw()


# =============================================================================
# STATE MACHINE FUNCTIONS
# =============================================================================

## Xử lý trạng thái IDLE - đứng yên, chờ input
func _state_idle() -> void:
	velocity = Vector2.ZERO
	move_and_slide()
	
	# Ưu tiên 1: Kiểm tra input tấn công (giữ nút = đánh liên tục)
	if _wants_attack():
		_change_state(State.ATTACK)
		return
	
	# Ưu tiên 2: Kiểm tra input di chuyển
	var move_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if move_dir != Vector2.ZERO:
		last_dir = move_dir
		_change_state(State.MOVE)
		return
	
	# Không có input -> phát animation idle
	_play_idle_animation()



## Xử lý trạng thái MOVE - di chuyển theo input
func _state_move() -> void:
	var move_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Ưu tiên 1: Kiểm tra input tấn công (cancel movement)
	if _wants_attack():
		velocity = Vector2.ZERO
		move_and_slide()
		_change_state(State.ATTACK)
		return
	
	# Kiểm tra nếu không còn input di chuyển -> về IDLE
	if move_dir == Vector2.ZERO:
		velocity = Vector2.ZERO
		move_and_slide()
		_change_state(State.IDLE)
		return
	
	# Thực hiện di chuyển
	last_dir = move_dir
	velocity = move_dir * stats.move_speed
	move_and_slide()
	_play_move_animation()

	# Authentic THS movement dust puff
	_dust_timer += get_physics_process_delta_time()
	if _dust_timer >= 0.22 and not GameState.mounted:
		_dust_timer = 0.0
		MovementDustVFX.spawn(get_parent(), global_position)


## Xử lý trạng thái ATTACK - thực hiện đòn tấn công
## Nhân vật đứng yên, đợi animation kết thúc rồi về IDLE
func _state_attack() -> void:
	# Khóa di chuyển trong khi tấn công
	velocity = Vector2.ZERO
	move_and_slide()
	# Animation đang chạy, khi xong sẽ gọi _on_animation_finished


## Xử lý trạng thái SKILL - đang sử dụng active skill
## Player đứng yên, SkillExecutor xử lý effect và emit skill_effect_finished
func _state_skill() -> void:
	velocity = Vector2.ZERO
	move_and_slide()
	# State transition handled by _on_skill_effect_finished()


func _state_dig() -> void:
	var move_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if move_dir.length_squared() > 0.04:
		_cancel_dig_motion()
		last_dir = move_dir
		_change_state(State.MOVE)
		return
	velocity = Vector2.ZERO
	move_and_slide()


## The captured client keeps the joystick active while downed, allowing the
## body/camera to drift until village respawn. Combat remains disabled.
func _state_death() -> void:
	var move_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = move_dir * stats.move_speed
	move_and_slide()


# =============================================================================
# STATE TRANSITION
# =============================================================================

## Chuyển sang trạng thái mới và phát animation tương ứng
func _change_state(new_state: State) -> void:
	current_state = new_state
	match new_state:
		State.IDLE:
			_play_idle_animation()
		State.MOVE:
			_play_move_animation()
		State.ATTACK:
			_play_attack_animation()
		State.DEATH:
			_play_death_animation()
		State.SKILL:
			_play_idle_animation()  # Use idle anim as placeholder during skill
		State.DIG:
			_play_dig_animation()


## Callback khi animation kết thúc
func _on_animation_finished() -> void:
	match current_state:
		State.ATTACK:
			# Tắt hitbox và quay về trạng thái IDLE
			_disable_attack_hitbox()
			_change_state(State.IDLE)
		State.DEATH:
			# Death animation xong - có thể emit signal để xử lý game over
			pass
		State.DIG:
			_change_state(State.IDLE)


# =============================================================================
# HITBOX (ATTACK) - Vùng gây damage
# =============================================================================

## ┌─────────────────────────────────────────────────────────────────────────────┐
## │ ENABLE ATTACK HITBOX                                                        │
## │ ─────────────────────────────────────────────────────────────────────────── │
## │ Được gọi khi bắt đầu attack animation                                       │
## │                                                                             │
## │ Flow:                                                                       │
## │ 1. Lấy direction key từ last_dir (8 hướng)                                 │
## │ 2. Đặt position từ HITBOX_OFFSETS dictionary                               │
## │ 3. Xoay hitbox theo góc của last_dir                                       │
## │ 4. Gọi hitbox.activate() để bắt đầu detect collision                       │
## └─────────────────────────────────────────────────────────────────────────────┘
func _enable_attack_hitbox() -> void:
	var key := _direction_to_key(last_dir)
	
	# Step 1: Đặt vị trí hitbox theo hướng tấn công
	if HITBOX_OFFSETS.has(key):
		attack_hitbox.position = HITBOX_OFFSETS[key]
	
	# Step 2: Xoay hitbox theo hướng (để shape đúng hướng)
	var angle := last_dir.angle()  # Góc trong radians
	attack_hitbox.rotation = angle + PI / 2  # +90 độ để align đúng
	
	# Step 3: Kích hoạt hitbox - bắt đầu detect collision với EnemyHurtbox
	attack_hitbox.activate()
	hitbox_active = true  # Track cho debug visualization


## ┌─────────────────────────────────────────────────────────────────────────────┐
## │ DISABLE ATTACK HITBOX                                                       │
## │ ─────────────────────────────────────────────────────────────────────────── │
## │ Được gọi khi animation attack kết thúc                                      │
## │ Tắt monitoring để không gây damage nữa                                      │
## └─────────────────────────────────────────────────────────────────────────────┘
func _disable_attack_hitbox() -> void:
	attack_hitbox.deactivate()
	hitbox_active = false  # Track cho debug visualization


# =============================================================================
# HURTBOX (DEFENSE) - Vùng nhận damage
# =============================================================================

## Callback khi HurtboxComponent nhận damage từ HitboxComponent
## @param amount: Số damage nhận vào
## @param knockback: Lực đẩy lùi  
## @param from_position: Vị trí nguồn damage
func _on_hurtbox_damage_received(amount: int, knockback: float, from_position: Vector2) -> void:
	if LanSession.mode == LanSession.Mode.CLIENT:
		return
	# print("[PLAYER] _on_hurtbox_damage_received! Amount: ", amount)
	# Bỏ qua nếu đang bất tử hoặc đã chết
	if invincibility_timer > 0 or current_state == State.DEATH:
		# print("[PLAYER] Blocked by invincibility or death state")
		return
	
	_apply_damage(amount)


## Áp dụng damage lên nhân vật và kích hoạt iframe
## @param damage: Số damage nhận vào
func _apply_damage(damage: int) -> void:
	# print("[PLAYER] _apply_damage: ", damage)
	# Gọi take_damage trong stats (sẽ emit signal health_changed)
	if _respawn_invuln > 0.0:
		return
	var before := stats.current_health
	stats.take_damage(damage)
	DamageNumber.spawn(get_tree(), global_position + Vector2(0, -20), str(before - stats.current_health), Color(1, 0.35, 0.3))
	
	# Bật thời gian bất tử (iframe) để tránh bị hit liên tục
	invincibility_timer = invincibility_duration


# =============================================================================
# ANIMATION FUNCTIONS
# =============================================================================

## Phát animation idle theo hướng hiện tại
func _play_idle_animation() -> void:
	var key := _direction_to_key(last_dir)
	var anim_name := "idle_" + key
	if paperdoll != null and paperdoll.visible:
		paperdoll.play(anim_name)
		return
	
	if not anim.sprite_frames.has_animation(anim_name):
		return
	
	anim.speed_scale = 2.0
	if anim.animation != anim_name:
		anim.play(anim_name)


## Phát animation di chuyển theo hướng hiện tại
func _play_move_animation() -> void:
	var key := _direction_to_key(last_dir)
	var anim_name := "move_" + key

	# Workaround: Hỗ trợ typo trong SpriteFrames (move_rigt_down)
	if anim_name == "move_right_down" and not anim.sprite_frames.has_animation(anim_name):
		if anim.sprite_frames.has_animation("move_rigt_down"):
			anim_name = "move_rigt_down"

	if paperdoll != null and paperdoll.visible:
		paperdoll.play(anim_name)
		return

	if not anim.sprite_frames.has_animation(anim_name):
		return

	anim.speed_scale = 2.0
	if anim.animation != anim_name:
		anim.play(anim_name)


## Phát animation tấn công và bật hitbox
func _play_attack_animation() -> void:
	_auto_aim()
	var key := _direction_to_attack_key(last_dir)
	var anim_name := "attack_" + key

	# Bật hitbox để gây damage
	refresh_hitbox_damage()
	_enable_attack_hitbox()
	if GameState.mounted:
		play_mounted_stomp()

	# Authentic THS attack slash arc VFX
	var slash_color := Color(1.0, 0.96, 0.85)
	if passive_processor and passive_processor.get_crit_chance_bonus_percent() > 15:
		slash_color = Color(1.0, 0.85, 0.3)
	AttackSlashVFX.spawn(get_parent(), global_position, last_dir, slash_color)

	if paperdoll != null and paperdoll.visible:
		paperdoll.play(anim_name)
		return

	# Workaround: Hỗ trợ typo trong SpriteFrames (attach_up thay vì attack_up)
	if anim_name == "attack_up" and not anim.sprite_frames.has_animation(anim_name):
		if anim.sprite_frames.has_animation("attach_up"):
			anim_name = "attach_up"

	# Nếu không có animation -> quay về IDLE
	if not anim.sprite_frames.has_animation(anim_name):
		_change_state(State.IDLE)
		return

	# Nếu không có animation -> quay về IDLE
	anim.sprite_frames.set_animation_loop(anim_name, false)
	anim.speed_scale = 4.0
	anim.play(anim_name)


func _play_dig_animation() -> void:
	if paperdoll != null and paperdoll.visible:
		var key := _direction_to_attack_key(last_dir)
		paperdoll.play("attack_" + key)
		return
	_play_idle_animation()
	if _dig_tween != null and _dig_tween.is_valid():
		_dig_tween.kill()
	anim.rotation = -0.08
	anim.position = _rider_base + Vector2(0, 2)
	_dig_tween = create_tween()
	_dig_tween.tween_property(anim, "rotation", 0.1, 0.12)
	_dig_tween.parallel().tween_property(anim, "position", _rider_base + Vector2(0, 5), 0.12)
	_dig_tween.tween_property(anim, "rotation", 0.0, 0.12)
	_dig_tween.parallel().tween_property(anim, "position", _rider_base, 0.12)
	_dig_tween.tween_callback(_finish_dig_swing)


func _finish_dig_swing() -> void:
	if current_state == State.DIG:
		_change_state(State.IDLE)


func _cancel_dig_motion() -> void:
	if _dig_tween != null and _dig_tween.is_valid():
		_dig_tween.kill()
	_dig_tween = null
	anim.rotation = 0.0
	anim.position = _rider_base
	if paperdoll != null and paperdoll.visible:
		paperdoll.play("idle_" + _direction_to_key(last_dir))


## Phát animation chết
func _play_death_animation() -> void:
	# Authentic THS death tombstone marker & ascending spirit
	DeathTombstoneVFX.spawn(get_parent(), global_position)

	if paperdoll != null and paperdoll.visible:
		paperdoll.play("death")
		return
	var key := _direction_to_attack_key(last_dir)
	var anim_name := "death_" + key
	
	# Fallback: Nếu không có animation theo hướng, dùng animation "death" chung
	if not anim.sprite_frames.has_animation(anim_name):
		if anim.sprite_frames.has_animation("death"):
			anim_name = "death"
		else:
			# The current clean-room sheet has no prone frames. A sideways pose keeps
			# the captured downed silhouette readable until replacement art exists.
			anim.rotation = PI / 2.0
			anim.position = SPRITE_BASE_POS + Vector2(0, 7)
			return
	
	anim.speed_scale = 1.0
	anim.play(anim_name)


# =============================================================================
# DIRECTION HELPERS
# =============================================================================

## Chuyển đổi vector hướng thành key string (hỗ trợ 8 hướng)
## @param d: Vector2 hướng di chuyển
## @return: String key (up, down, left, right, left_up, left_down, right_up, right_down)
func _direction_to_key(d: Vector2) -> String:
	var ax := absf(d.x)
	var ay := absf(d.y)

	# Kiểm tra nếu là hướng chéo (cả x và y đều có giá trị đáng kể)
	var diagonal := ax > 0.01 and ay > 0.01

	if diagonal:
		if d.x < 0 and d.y < 0:
			return "left_up"
		elif d.x < 0 and d.y > 0:
			return "left_down"
		elif d.x > 0 and d.y < 0:
			return "right_up"
		else:
			return "right_down"

	# Hướng chính (4 hướng) - ưu tiên trục có giá trị lớn hơn
	if ay >= ax:
		return "up" if d.y < 0 else "down"
	else:
		return "left" if d.x < 0 else "right"


## Chuyển đổi vector hướng thành key string cho attack (chỉ 4 hướng)
## Attack animation thường chỉ có 4 hướng chính
## @param d: Vector2 hướng
## @return: String key (up, down, left, right)
func _direction_to_attack_key(d: Vector2) -> String:
	var ax := absf(d.x)
	var ay := absf(d.y)

	# Ưu tiên trục có giá trị lớn hơn
	if ay >= ax:
		return "up" if d.y < 0 else "down"
	return "left" if d.x < 0 else "right"


## Callback khi stats emit signal died
func _on_died() -> void:
	if current_state == State.DEATH:
		return
	_cancel_dig_motion()
	statuses.clear()
	_refresh_status_speed()
	set_auto_farm(false)
	# Clear all buffs on death
	if buff_component:
		buff_component.clear_all_buffs()
	die()
	apply_death_penalty()
	GameState.set_mounted(false)
	GameEvent.player_died.emit()


## Authentic THS Zone Death Penalty (Dialog 10):
## Safe Zone: 10% gold loss, no items dropped.
## Neutral Zone: 20% gold loss, no items dropped.
## Danger Zone: 30% gold loss, 1 non-equipped inventory item dropped on ground.
func apply_death_penalty() -> Dictionary:
	if inventory == null:
		return {}

	var zone_penalty_gold_rate := 0.10
	var drop_item := false
	match GameState.current_zone:
		"town":
			zone_penalty_gold_rate = 0.10
		"greenwood":
			zone_penalty_gold_rate = 0.20
		"cinderwaste", "frostvale", "ash", "undead", "center":
			zone_penalty_gold_rate = 0.30
			drop_item = true
		_:
			zone_penalty_gold_rate = 0.20

	var lost_gold := int(round(float(inventory.gold) * zone_penalty_gold_rate))
	if lost_gold > 0:
		inventory.gold -= lost_gold
		if get_tree() != null and get_tree().current_scene != null:
			ItemSpawner.spawn_gold(get_tree(), global_position, lost_gold, global_position)

	var dropped_item_id := ""
	if drop_item:
		for slot in inventory.inventory_slots:
			var itm: ItemData = slot.get("item")
			var qty: int = int(slot.get("quantity", 0))
			if itm != null and qty > 0:
				dropped_item_id = itm.id
				slot["quantity"] = qty - 1
				if slot["quantity"] <= 0:
					slot["item"] = null
				inventory.inventory_changed.emit()
				if get_tree() != null and get_tree().current_scene != null:
					ItemSpawner.spawn_item(get_tree(), global_position, dropped_item_id, 1, global_position)
				break

	if lost_gold > 0 or not dropped_item_id.is_empty():
		var msg := "Tử nạn! Mất %d vàng" % lost_gold
		if not dropped_item_id.is_empty():
			msg += " và rơi %s" % dropped_item_id
		GameEvent.toast.emit(msg, Color(1.0, 0.4, 0.4))

	return {"lost_gold": lost_gold, "dropped_item": dropped_item_id}


# =============================================================================
# PUBLIC FUNCTIONS - API cho các script khác gọi vào
# =============================================================================

## Giết nhân vật - chuyển sang trạng thái DEATH
## Được gọi từ bên ngoài hoặc khi HP về 0
func die() -> void:
	if current_state != State.DEATH:
		_change_state(State.DEATH)


## Kiểm tra nhân vật đã chết chưa
## @return: true nếu đang ở trạng thái DEATH
func is_dead() -> bool:
	return current_state == State.DEATH


## Nhận damage từ bên ngoài (enemy gọi vào)
## Có hỗ trợ iframe - không nhận damage liên tục
## @param amount: Số damage nhận vào
func take_damage(amount: int) -> void:
	if LanSession.mode == LanSession.Mode.CLIENT:
		return
	# Bỏ qua nếu đã chết hoặc đang bất tử
	if current_state == State.DEATH:
		return
	if invincibility_timer > 0:
		return
	# Wind Stone: a dodged hit deals nothing and grants no iframes.
	if passive_processor != null and Combat.roll_dodge(passive_processor.get_dodge_percent()):
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -20), "Miss", Color(0.75, 0.9, 1.0))
		return
	
	# Áp dụng damage thông qua hệ thống internal
	_apply_damage(amount)


## A monster's on-hit effect. Damage over time ignores DEF; slows scale move speed.
func apply_status(kind: String, duration: float, magnitude: float) -> void:
	if LanSession.mode == LanSession.Mode.CLIENT or current_state == State.DEATH:
		return
	if statuses.apply(kind, duration, magnitude):
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -30), String(StatusEffects.definitions()[kind].get("name", kind)), StatusEffects.color_of(kind))
		_refresh_status_speed()


func _tick_statuses(delta: float) -> void:
	if statuses.active.is_empty():
		return
	var had := statuses.active.size()
	var dot := statuses.tick(delta)
	if dot > 0 and LanSession.mode != LanSession.Mode.CLIENT and current_state != State.DEATH:
		stats.current_health -= dot
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -20), str(dot), Color(1, 0.6, 0.3))
	if statuses.active.size() != had:
		_refresh_status_speed()
	var tint := Color.WHITE
	for kind: String in statuses.active:
		tint = tint.lerp(StatusEffects.color_of(kind), 0.35 + 0.15 * sin(Time.get_ticks_msec() / 120.0))
	anim.self_modulate = tint


func _refresh_status_speed() -> void:
	stats.status_speed_multiplier = statuses.speed_multiplier()
	if statuses.active.is_empty():
		anim.self_modulate = Color.WHITE


## Hồi máu cho nhân vật
## @param amount: Số HP hồi
func heal(amount: int) -> void:
	if current_state != State.DEATH:
		stats.heal(amount)


## Reset nhân vật về trạng thái ban đầu (dùng cho respawn)
func reset_player() -> void:
	_cancel_dig_motion()
	stats.reset()
	invincibility_timer = 0.0
	anim.modulate.a = 1.0
	anim.rotation = 0.0
	anim.position = _rider_base
	if paperdoll != null:
		paperdoll.reset_pose()
		paperdoll.modulate.a = 1.0
		paperdoll.play("idle_down")
	_change_state(State.IDLE)


## Respawn after death: full HP/stamina and 2s of protection
func respawn() -> void:
	if LanSession.mode == LanSession.Mode.CLIENT:
		LanSession.request_player_respawn()
		return
	set_auto_farm(false)
	reset_player()
	stats.current_stamina = stats.max_stamina
	_respawn_invuln = 2.0
	invincibility_timer = 2.0
	GameEvent.player_respawned.emit()


func apply_lan_vitals(hp: int, authoritative_max_hp: int, dead: bool, respawned: bool, respawn_pos: Vector2) -> void:
	if LanSession.mode != LanSession.Mode.CLIENT or stats == null:
		return
	stats.base_max_health = maxi(1, authoritative_max_hp - stats.equipment_health_bonus - stats.buff_health_bonus)
	var was_dead := current_state == State.DEATH
	if dead:
		if stats.current_health > 0:
			stats.current_health = 0
		elif not was_dead:
			die()
			GameEvent.player_died.emit()
		return
	if respawned or was_dead:
		set_auto_farm(false)
		reset_player()
		global_position = respawn_pos
		stats.current_health = clampi(hp, 1, stats.max_health)
		_respawn_invuln = 2.0
		invincibility_timer = 2.0
		GameEvent.player_respawned.emit()
		return
	var before := stats.current_health
	stats.current_health = clampi(hp, 1, stats.max_health)
	if stats.current_health < before:
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -20), str(before - stats.current_health), Color(1, 0.35, 0.3))
	elif stats.current_health > before:
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -24), "+%d" % (stats.current_health - before), Color(0.4, 1, 0.5))


# =============================================================================
# INVENTORY FUNCTIONS
# =============================================================================

## Initialize inventory system
func _setup_inventory() -> void:
	# Create inventory data
	inventory = InventoryData.new()
	inventory.gold = 0  # Starter gold is granted by give_starter_items()
	
	# Connect equipment change signal to update stats
	inventory.equipment_changed.connect(_on_equipment_changed)
	inventory.equipment_upgraded.connect(_on_equipment_upgraded)
	
	# Load inventory panel scene
	var inventory_scene := preload("res://sense/ui/inventory/inventory_panel.tscn")
	inventory_panel = inventory_scene.instantiate()
	
	# Defer adding to HUD since it may not be in the tree yet during _ready()
	_add_inventory_to_hud.call_deferred()
	

## Add inventory panel to HUD (CanvasLayer) so it renders in screen space
func _add_inventory_to_hud() -> void:
	var hud = get_tree().root.get_node_or_null("Main/HUD")
	if hud:
		hud.add_child(inventory_panel)
	else:
		push_warning("Player: HUD not found, adding inventory panel to self")
		add_child(inventory_panel)
	
	inventory_panel.setup(inventory, stats)
	
	# Connect item use signal from inventory panel
	if inventory_panel.has_signal("item_used"):
		inventory_panel.item_used.connect(_on_item_used)
	
	# Starter items are granted by Main for a brand-new profile


## Starter kit for a brand-new profile (called by Main when no save exists)
func give_starter_items() -> void:
	inventory.gold = 300
	_add_starter_items()


func _add_starter_items() -> void:
	# Get items from ItemDatabase (which has atlas icons configured)
	var health_potion := ItemDatabase.get_item("health_potion")
	if health_potion:
		inventory.add_item(health_potion, 5)
	
	var starter_weapon := ItemDatabase.get_item("ashwood_blade")
	if starter_weapon:
		inventory.add_item(starter_weapon, 1)

	var starter_armor := ItemDatabase.get_item("wayfarer_coat")
	if starter_armor:
		inventory.add_item(starter_armor, 1)
	
	var iron_ore := ItemDatabase.get_item("iron_ore")
	if iron_ore:
		inventory.add_item(iron_ore, 23)

	var herb_segment := ItemDatabase.get_item("herb_segment")
	if herb_segment:
		inventory.add_item(herb_segment, 12)

	# --- Starter socket stones (tutorial t06 teaches socketing) ---
	for stone_id: String in ["stone_guard_1", "stone_critical_1"]:
		var stone := ItemDatabase.get_item(stone_id)
		if stone:
			inventory.add_item(stone, 2)

	# Timed buff consumables for testing
	var speed_elixir := ItemDatabase.get_item("speed_elixir_t1")
	if speed_elixir:
		inventory.add_item(speed_elixir, 2)

	var vitality_tonic := ItemDatabase.get_item("vitality_tonic_t1")
	if vitality_tonic:
		inventory.add_item(vitality_tonic, 2)

	var defense_brew := ItemDatabase.get_item("defense_brew_t1")
	if defense_brew:
		inventory.add_item(defense_brew, 2)


## Toggle inventory panel visibility
func _toggle_inventory() -> void:
	if inventory_panel != null:
		inventory_panel.toggle_inventory()


## Get player's inventory data (for external access)
func get_inventory() -> InventoryData:
	return inventory


## Add item to player inventory
func add_to_inventory(item: ItemData, quantity: int = 1) -> int:
	if inventory != null:
		return inventory.add_item(item, quantity)
	return quantity


## Add gold to player
func add_gold(amount: int) -> void:
	if inventory != null:
		inventory.gold += amount


## Called when equipment changes - update player stats
func _on_equipment_changed(_slot_type: String) -> void:
	if inventory == null:
		return
	apply_appearance()
	if stats != null:
		stats.apply_equipment_bonuses(inventory)
		# Update hitbox damage with new attack stat
		if attack_hitbox != null:
			attack_hitbox.damage = stats.attack_damage
		_refresh_combat_modifiers()
	# Save hydration emits one signal per slot; defer so quests only inspect the
	# final equipment snapshot instead of a partially replaced load state.
	QuestService.refresh_state_objectives.call_deferred(inventory)


func _on_equipment_upgraded(slot_type: String, item_id: String, level: int, cost: int) -> void:
	GameEvent.equipment_upgraded.emit(slot_type, item_id, level, cost)


## Called when player uses an item from inventory
func _on_item_used(result: Dictionary) -> void:
	if not result.get("success", false) or stats == null:
		return
	
	# Handle timed buff consumables (from crafting system)
	if result.get("is_timed_buff", false):
		var buff_item: ItemData = result.get("buff_item")
		if buff_item and buff_component:
			buff_component.apply_buff(buff_item)
			print("[PLAYER] Applied timed buff: ", buff_item.name,
				" | ATK+", buff_item.attack_bonus,
				" DEF+", buff_item.defense_bonus,
				" HP+", buff_item.health_bonus,
				" SPD+", buff_item.speed_bonus,
				" Duration=", buff_item.buff_duration, "s")
			print("[PLAYER] Stats after buff → ATK=", stats.attack_damage,
				" DEF=", stats.defense,
				" MaxHP=", stats.max_health,
				" SPD=", stats.move_speed)
		return
	
	# Handle regular consumables (existing logic)
	var heal_amount: int = result.get("heal_amount", 0)
	if heal_amount > 0:
		if LanSession.mode == LanSession.Mode.CLIENT:
			var item_id := String(result.get("item_id", ""))
			if not LanSession.request_consumable_use(item_id) and inventory:
				inventory.add_item(ItemDatabase.get_item(item_id), int(result.get("consumed_quantity", 1)))
		else:
			stats.heal(heal_amount)
			print("[PLAYER] Used item: healed ", heal_amount, " HP")
	
	var stamina_restore: float = result.get("stamina_restore", 0.0)
	if stamina_restore > 0:
		stats.restore_stamina(stamina_restore)
		print("[PLAYER] Used item: restored ", stamina_restore, " stamina")


## Heal player from pickup
func heal_from_pickup(amount: int) -> void:
	if stats != null:
		stats.heal(amount)


## Restore stamina from pickup
func restore_stamina_from_pickup(amount: float) -> void:
	if stats != null:
		stats.restore_stamina(amount)


# =============================================================================
# COMPONENT SETUP (BuffComponent, PassiveEffectProcessor, SkillComponent, SkillExecutor)
# =============================================================================

## Create and wire decoupled components for buffs, passives, skills
func _setup_components() -> void:
	# --- BuffComponent: manages timed stat buffs ---
	buff_component = BuffComponent.new()
	buff_component.name = "BuffComponent"
	add_child(buff_component)
	buff_component.buffs_changed.connect(_on_buffs_changed)

	# --- PassiveEffectProcessor: on-hit / on-damaged passive effects ---
	passive_processor = PassiveEffectProcessor.new()
	passive_processor.name = "PassiveEffectProcessor"
	add_child(passive_processor)
	passive_processor.get_passive_effects_func = _get_all_passive_effects
	passive_processor.get_owner_stats_func = func() -> CharacterStats: return stats
	passive_processor.get_owner_node_func = func() -> Node2D: return self
	attack_hitbox.resolves_damage = true
	_refresh_combat_modifiers()

	# --- SkillComponent: equipment-bound active skills ---
	skill_component = SkillComponent.new()
	skill_component.name = "SkillComponent"
	add_child(skill_component)
	# Slotted skill runes were retired in save v7; the future "special skill" slot will feed this.
	skill_component.get_active_skills_func = func() -> Array: return []
	skill_component.use_stamina_func = func(cost: float) -> bool: return stats.use_stamina(cost)
	skill_component.skill_activated.connect(_on_skill_activated)

	# --- SkillExecutor: spawns skill hitboxes/effects ---
	skill_executor = SkillExecutor.new()
	skill_executor.name = "SkillExecutor"
	add_child(skill_executor)
	skill_executor.skill_effect_finished.connect(_on_skill_effect_finished)

	# --- Wire existing hitbox/hurtbox to passive processor & impact VFX ---
	attack_hitbox.hit_resolved.connect(func(hurtbox_area: Area2D, amount: int, _critical: bool) -> void:
		var target := hurtbox_area.get_parent()
		if target != null and target.is_in_group("monster"):
			passive_processor.on_hit_landed(hurtbox_area, amount)
		# Authentic THS hit impact spark flash at target
		HitImpactVFX.spawn(get_tree(), hurtbox_area.global_position)
	)
	hurtbox.damage_received.connect(func(amount: int, knockback: float, from_pos: Vector2) -> void:
		passive_processor.on_damage_received(amount, knockback, from_pos)
	)

	# --- Socket stone or equipment changes refresh combat modifiers & visual rig ---
	inventory.gems_changed.connect(func(_slot: String) -> void: _refresh_combat_modifiers())
	inventory.equipment_changed.connect(func(_slot: String) -> void:
		apply_appearance()
		skill_component.rebuild_skills()
		_refresh_combat_modifiers()
	)

	# --- Wire buff/skill components to HUD ---
	_connect_components_to_hud.call_deferred()


## Connect buff and skill components to HUD (deferred since HUD may not exist yet)
func _connect_components_to_hud() -> void:
	var hud = get_tree().root.get_node_or_null("Main/HUD")
	if hud == null:
		return

	# Wire BuffComponent → HUD status icons
	if hud.has_method("connect_buff_component"):
		hud.connect_buff_component(buff_component)

	# Wire SkillComponent → HUD skill display
	if hud.has_method("connect_skill_component"):
		hud.connect_skill_component(skill_component)

	# Wire Hotbar — setup with inventory + skill component
	if hud.has_method("setup_hotbar"):
		hud.setup_hotbar(inventory, skill_component)
		# Connect hotbar item-use signal
		var hotbar: Hotbar = hud.get_hotbar() if hud.has_method("get_hotbar") else null
		if hotbar and not hotbar.hotbar_item_used.is_connected(_on_hotbar_item_used):
			hotbar.hotbar_item_used.connect(_on_hotbar_item_used)


# =============================================================================
# SKILL & BUFF SIGNAL HANDLERS
# =============================================================================

## Called when BuffComponent.buffs_changed fires — recalculate stats
func _on_buffs_changed() -> void:
	stats.apply_buff_bonuses(buff_component)
	_refresh_combat_modifiers()


## Called when SkillComponent.skill_activated fires — enter SKILL state + execute
func _on_skill_activated(skill_id: String) -> void:
	if current_state == State.DEATH:
		return
	_change_state(State.SKILL)
	var skill_data := SkillDatabase.get_skill(skill_id)
	if skill_data:
		skill_executor.execute_skill(skill_data, global_position, last_dir, stats.attack_damage, self)
		GameEvent.skill_used.emit(skill_id)
	# TODO: Play skill animation based on skill_id


## Called when SkillExecutor.skill_effect_finished fires — return to IDLE
func _on_skill_effect_finished(_skill_id: String) -> void:
	if current_state == State.SKILL:
		_change_state(State.IDLE)


## Aggregate passive effects from socket stones + active timed buffs
## Used by PassiveEffectProcessor via injected Callable
func _get_all_passive_effects() -> Array[Dictionary]:
	var effects: Array[Dictionary] = []
	if inventory:
		effects.append_array(inventory.get_all_gem_passive_effects(GameState.active_companion_sockets()))
	effects.append_array(GameState.companion_passive_effects())
	if buff_component:
		effects.append_array(buff_component.get_active_passive_effects())
	return effects


func _refresh_combat_modifiers() -> void:
	if attack_hitbox == null or passive_processor == null:
		return
	attack_hitbox.bonus_crit_chance_percent = passive_processor.get_crit_chance_bonus_percent()
	attack_hitbox.bonus_crit_damage_percent = passive_processor.get_crit_damage_bonus_percent()


func get_lan_combat_modifiers() -> Dictionary:
	if passive_processor == null:
		return {"crit_chance": 0.0, "life_steal": 0.0, "crit_damage": 0.0, "dodge": 0.0, "regeneration": 0.0}
	return {
		"crit_chance": passive_processor.get_crit_chance_bonus_percent(),
		"life_steal": passive_processor.get_life_steal_percent(),
		"crit_damage": passive_processor.get_crit_damage_bonus_percent(),
		"dodge": passive_processor.get_dodge_percent(),
		"regeneration": passive_processor.get_regeneration_per_second(),
	}


## Called when player uses an item from the Hotbar (keys 1-8)
func _on_hotbar_item_used(slot_index: int, _item: ItemData, inv_index: int) -> void:
	if inventory == null or stats == null:
		return
	var slot_data := inventory.get_item_at(inv_index)
	if slot_data.item == null:
		return

	# Equipment — equip it, then update hotbar slot with swapped-in equipment
	if slot_data.item.is_equippable():
		inventory.equip_item(inv_index)
		# After equip, the old equipment (if any) sits at the same inv_index.
		# Tell hotbar to show it instead of clearing the slot.
		var hotbar: Hotbar = _get_hotbar()
		if hotbar:
			hotbar.update_slot_after_equip_swap(slot_index, inv_index)
		return

	# Consumable — use it
	if slot_data.item.is_consumable():
		if is_dead() or not stats.is_alive():
			return
		var result := inventory.use_item(inv_index)
		if result.get("success", false):
			_on_item_used(result)


## Helper to retrieve the Hotbar node from HUD
func _get_hotbar() -> Hotbar:
	var hud = get_tree().root.get_node_or_null("Main/HUD")
	if hud and hud.has_method("get_hotbar"):
		return hud.get_hotbar()
	return null


# =============================================================================
# DEBUG VISUALIZATION
# =============================================================================
## ┌────────────────────────────────────────────────────────────────────────────┐
## │                      DEBUG DRAW VISUALIZATION                              │
## │                                                                            │
## │  Hiển thị khi debug_draw_enabled = true:                                  │
## │  • Vòng tròn state color: Màu theo state hiện tại                        │
## │  • Đường chỉ hướng: last_dir (hướng nhìn/di chuyển)                       │
## │  • Vị trí Hitbox: Hình vuông vàng khi đang attack                        │
## │  • Iframe indicator: Vòng tròn xanh khi đang bất tử                       │
## │  • Velocity vector: Đường xanh lá hiển thị hướng di chuyển               │
## └────────────────────────────────────────────────────────────────────────────┘

func _draw() -> void:
	# If paperdoll is active, it manages its own authentic drop shadow
	if not (paperdoll != null and paperdoll.visible):
		draw_set_transform(Vector2(0, 7), 0.0, Vector2(1.0, 0.38))
		draw_circle(Vector2.ZERO, 10.0, Color(0.08, 0.24, 0.17, 0.72))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# Evolved mounts (form 1–3) show an element aura under them
	if mount_sprite != null and mount_sprite.visible:
		var aura: Color = MountVisual.describe(GameState.active_mount, GameState.mount_skin(GameState.active_mount), GameState.mount_form(GameState.active_mount))["aura"]
		if aura.a > 0.0:
			draw_arc(Vector2.ZERO, 16.0, 0.0, TAU, 32, aura, 2.0)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if not debug_draw_enabled:
		return
	
	var state_color: Color = STATE_COLORS.get(current_state, Color.WHITE)
	
	# Vẽ vòng tròn trạng thái ở trung tâm
	draw_arc(Vector2.ZERO, 12, 0, TAU, 32, state_color, 2.0)
	
	# Vẽ hướng nhìn (last_dir)
	var direction_line := last_dir * 30
	draw_line(Vector2.ZERO, direction_line, state_color, 3.0)
	draw_circle(direction_line, 4, state_color)
	
	# Vẽ velocity vector (hướng di chuyển thực tế)
	if velocity.length() > 1:
		var vel_normalized := velocity.normalized() * 25
		draw_line(Vector2.ZERO, vel_normalized, Color.LIME, 2.0)
		# Mũi tên nhỏ ở cuối
		var arrow_size := 6.0
		var arrow_angle := velocity.angle()
		var arrow_p1 := vel_normalized + Vector2.from_angle(arrow_angle + PI * 0.8) * arrow_size
		var arrow_p2 := vel_normalized + Vector2.from_angle(arrow_angle - PI * 0.8) * arrow_size
		draw_line(vel_normalized, arrow_p1, Color.LIME, 2.0)
		draw_line(vel_normalized, arrow_p2, Color.LIME, 2.0)
	
	# Vẽ hitbox position khi attack
	if hitbox_active and attack_hitbox:
		var hitbox_pos := attack_hitbox.position
		# Hình vuông vàng với viền
		draw_rect(Rect2(hitbox_pos - Vector2(12, 12), Vector2(24, 24)), Color.YELLOW, false, 2.0)
		# X đỏ ở giữa để đánh dấu điểm tấn công
		draw_line(hitbox_pos + Vector2(-6, -6), hitbox_pos + Vector2(6, 6), Color.RED, 2.0)
		draw_line(hitbox_pos + Vector2(6, -6), hitbox_pos + Vector2(-6, 6), Color.RED, 2.0)
	
	# Vẽ indicator khi đang bất tử (iframe)
	if invincibility_timer > 0:
		# Vòng tròn xanh dương nhấp nháy
		var alpha := 0.5 + 0.5 * sin(invincibility_timer * 20)
		var iframe_color := Color(0.3, 0.5, 1.0, alpha)
		draw_arc(Vector2.ZERO, 18, 0, TAU, 32, iframe_color, 3.0)
		# Hiển thị thời gian còn lại
		var time_text := "%.1fs" % invincibility_timer
		draw_string(ThemeDB.fallback_font, Vector2(-15, -25), time_text, HORIZONTAL_ALIGNMENT_CENTER, -1, 10, iframe_color)
	
	# Vẽ các vị trí hitbox có thể (8 hướng) - mờ
	for key in HITBOX_OFFSETS:
		var offset: Vector2 = HITBOX_OFFSETS[key]
		var dot_color := Color(0.5, 0.5, 0.5, 0.3)  # Xám mờ
		if hitbox_active and attack_hitbox.position == offset:
			dot_color = Color.YELLOW  # Vàng sáng nếu đang active
		draw_circle(offset, 3, dot_color)


# =============================================================================
# SURVIVAL RPG INTEGRATION (heroes, mounts, pets, auto-aim, quick actions)
# =============================================================================

func _setup_survival() -> void:
	_build_survival_nameplate()
	mount_sprite = AnimatedSprite2D.new()
	mount_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	mount_sprite.scale = Vector2(MOUNT_WORLD_SCALE, MOUNT_WORLD_SCALE)
	mount_sprite.name = "MountSprite"
	mount_sprite.visible = false
	mount_sprite.z_index = 0  # child order keeps the rider on top; -1 sank under the ground layer
	mount_sprite.z_as_relative = true
	add_child(mount_sprite)
	move_child(mount_sprite, 0)

	GameState.stats_dirty.connect(refresh_profile_stats)
	GameState.mount_changed.connect(func(_m: String, _r: bool) -> void: _update_mount_visual())
	GameState.pet_changed.connect(func(_p: String) -> void: _spawn_pet.call_deferred())
	refresh_profile_stats()
	_update_mount_visual()
	_spawn_pet.call_deferred()


func _build_survival_nameplate() -> void:
	var plate := Node2D.new()
	plate.name = "SurvivalNameplate"
	plate.position = Vector2(0, -42)
	plate.z_index = 60
	add_child(plate)

	_survival_name_label = Label.new()
	_survival_name_label.text = "Guest_Local"
	_survival_name_label.add_theme_font_override("font", SURVIVAL_NAME_FONT)
	_survival_name_label.add_theme_font_size_override("font_size", 20)
	_survival_name_label.add_theme_color_override("font_color", Color(1.0, 0.96, 0.86))
	_survival_name_label.add_theme_color_override("font_outline_color", Color(0.04, 0.03, 0.05))
	_survival_name_label.add_theme_constant_override("outline_size", 5)
	_survival_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_survival_name_label.position = Vector2(-42.25, -16)
	_survival_name_label.size = Vector2(130, 24)
	_survival_name_label.scale = Vector2(0.65, 0.65)
	plate.add_child(_survival_name_label)

	_survival_title_label = Label.new()
	_survival_title_label.name = "SurvivalTitleLabel"
	_survival_title_label.text = ""
	_survival_title_label.add_theme_font_override("font", SURVIVAL_NAME_FONT)
	_survival_title_label.add_theme_font_size_override("font_size", 14)
	_survival_title_label.add_theme_color_override("font_color", Color(0.96, 0.78, 0.22))
	_survival_title_label.add_theme_color_override("font_outline_color", Color(0.04, 0.03, 0.05))
	_survival_title_label.add_theme_constant_override("outline_size", 4)
	_survival_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_survival_title_label.position = Vector2(-42.25, -30)
	_survival_title_label.size = Vector2(130, 18)
	_survival_title_label.scale = Vector2(0.65, 0.65)
	plate.add_child(_survival_title_label)

	var badge := Label.new()
	badge.text = "◆"
	badge.add_theme_font_override("font", SURVIVAL_NAME_FONT)
	badge.add_theme_font_size_override("font_size", 16)
	badge.add_theme_color_override("font_color", Color(0.25, 0.72, 1.0))
	badge.add_theme_color_override("font_outline_color", Color(0.03, 0.05, 0.08))
	badge.add_theme_constant_override("outline_size", 3)
	badge.position = Vector2(-20, 1)
	badge.scale = Vector2(0.6, 0.6)
	plate.add_child(badge)

	_survival_hp_bar = ProgressBar.new()
	_survival_hp_bar.show_percentage = false
	_survival_hp_bar.position = Vector2(-15, 1)
	_survival_hp_bar.size = Vector2(60, 7)
	_survival_hp_bar.scale = Vector2(0.5, 0.5)
	_survival_hp_bar.add_theme_stylebox_override("background", UiTheme.box(Color(0.025, 0.025, 0.03), Color(0.02, 0.02, 0.02), 1))
	_survival_hp_bar.add_theme_stylebox_override("fill", UiTheme.box(Color(0.08, 0.65, 0.16), Color(0.08, 0.65, 0.16), 0))
	plate.add_child(_survival_hp_bar)

	stats.health_changed.connect(_update_survival_nameplate)
	_update_survival_nameplate(stats.current_health, stats.max_health)

	GameState.title_changed.connect(set_character_title)
	if GameState.active_title > 0:
		set_character_title(GameState.active_title)


func set_character_title(title_id: int) -> void:
	if title_id <= 0:
		if _survival_title_label != null:
			_survival_title_label.text = ""
		if stats != null:
			stats.apply_title_bonuses({})
		refresh_hitbox_damage()
		_update_title_aura()
		return

	var rolled := ThsTitleDatabase.roll_title(title_id)
	if rolled.is_empty():
		return
	if _survival_title_label != null:
		_survival_title_label.text = rolled.get("name", "")
		_survival_title_label.add_theme_color_override("font_color", ThsTitleDatabase.get_rarity_color(int(rolled.get("rare_type", 0))))
	if stats != null:
		stats.apply_title_bonuses(rolled)
	refresh_hitbox_damage()
	_update_title_aura()


func _update_survival_nameplate(current: int, maximum: int) -> void:
	if _survival_hp_bar == null:
		return
	_survival_hp_bar.max_value = maxi(maximum, 1)
	_survival_hp_bar.value = current


## Recompute base stats from the character, pet, mount and buildings
func refresh_profile_stats() -> void:
	GameState.apply_to_stats(stats)
	refresh_hitbox_damage()
	_refresh_combat_modifiers()


func refresh_hitbox_damage() -> void:
	if attack_hitbox != null and stats != null:
		attack_hitbox.damage = stats.attack_damage


# --- Mount ------------------------------------------------------------------

func toggle_mount() -> void:
	if is_dead():
		return
	if GameState.active_mount == "":
		GameEvent.toast.emit("No mount yet — open the Mount menu", Color(0.8, 0.8, 0.8))
		return
	GameState.set_mounted(not GameState.mounted)


func _update_mount_visual() -> void:
	if mount_sprite == null:
		return
	var on := GameState.mounted and GameState.active_mount != ""
	mount_sprite.visible = on
	if paperdoll != null:
		paperdoll.set_shadow_visible(not on)
	if on:
		var look := MountVisual.describe(GameState.active_mount, GameState.mount_skin(GameState.active_mount), GameState.mount_form(GameState.active_mount))
		mount_sprite.sprite_frames = MonsterVisualCatalog.get_frames(look["art"])
		mount_sprite.modulate = look["modulate"]
		var frame_size: Vector2i = MonsterVisualCatalog.get_definition(look["art"]).get("frame_size", Vector2i(16, 16))
		_mount_faces_left = bool(MonsterVisualCatalog.get_definition(look["art"]).get("faces_left", false))
		mount_sprite.flip_h = (last_dir.x < 0.0) != _mount_faces_left
		mount_sprite.position = Vector2(0, 17.0 - frame_size.y * MOUNT_WORLD_SCALE * 0.5)
		mount_sprite.rotation = 0.0
		_mount_base_y = mount_sprite.position.y
		_mount_bobs = mount_sprite.sprite_frames != null and mount_sprite.sprite_frames.has_animation("move") and mount_sprite.sprite_frames.get_frame_count("move") == 1
		var anim_name := "move_right" if mount_sprite.sprite_frames != null and mount_sprite.sprite_frames.has_animation("move_right") else "move"
		if mount_sprite.sprite_frames != null and mount_sprite.sprite_frames.has_animation(anim_name):
			mount_sprite.play(anim_name)
		var mount_top := mount_sprite.position.y - frame_size.y * MOUNT_WORLD_SCALE * 0.5
		var saddle := float(CompanionCatalog.mount(GameState.active_mount).get("saddle", DEFAULT_SADDLE))
		var saddle_y := mount_top + frame_size.y * MOUNT_WORLD_SCALE * saddle
		_rider_base = Vector2(0, saddle_y - RIDER_HIP_Y * anim.scale.y)
		anim.position = _rider_base
		_set_rider_cut(RIDER_HIP_Y)
		anim.z_index = 1  # rider sits on top of the mount sprite
		queue_redraw()
	else:
		_rider_base = SPRITE_BASE_POS
		anim.position = _rider_base
		_set_rider_cut(1000.0)
		anim.z_index = 0


func _set_rider_cut(cut_y: float) -> void:
	if not anim.material is ShaderMaterial:
		var mat := ShaderMaterial.new()
		mat.shader = RIDER_SEAT_SHADER
		anim.material = mat
	(anim.material as ShaderMaterial).set_shader_parameter("cut_y", cut_y)


## Every mount can fight: the rider's basic attack plays the shared stomp (sheet 04 §8).
func _mount_allows_combat() -> bool:
	return true


## mounted_attack_stomp: prepare → rear_up → stomp → impact → recover, shared by every mount.
## A new stomp never stacks on a running one (cooldown from data/companions/mounts.json).
func play_mounted_stomp() -> bool:
	if mount_sprite == null or not mount_sprite.visible:
		return false
	var cfg := CompanionCatalog.stomp()
	var now := Time.get_ticks_msec() / 1000.0
	if now < _stomp_ready_at or (_stomp_tween != null and _stomp_tween.is_running()):
		return false
	_stomp_ready_at = now + float(cfg.get("cooldown", 0.6))
	var duration := float(cfg.get("duration", 0.45))
	var facing := -1.0 if mount_sprite.flip_h != _mount_faces_left else 1.0
	var base_pos := mount_sprite.position
	var rider_pos := anim.position
	_stomp_tween = create_tween()
	# prepare + rear_up: front legs lift, rider leans back with the mount
	_stomp_tween.tween_property(mount_sprite, "rotation", -0.35 * facing, duration * 0.35).set_ease(Tween.EASE_OUT)
	_stomp_tween.parallel().tween_property(mount_sprite, "position", base_pos + Vector2(0, -4), duration * 0.35)
	_stomp_tween.parallel().tween_property(anim, "position", rider_pos + Vector2(-2.0 * facing, -5), duration * 0.35)
	# stomp: front legs slam down
	_stomp_tween.tween_property(mount_sprite, "rotation", 0.08 * facing, duration * 0.2).set_ease(Tween.EASE_IN)
	_stomp_tween.parallel().tween_property(mount_sprite, "position", base_pos + Vector2(0, 1), duration * 0.2)
	_stomp_tween.parallel().tween_property(anim, "position", rider_pos + Vector2(0, 1), duration * 0.2)
	# impact
	_stomp_tween.tween_callback(func() -> void:
		var impact := global_position + Vector2(14.0 * facing, 14)
		RingFX.spawn(get_tree(), impact, float(cfg.get("radius", 30.0)), Color(0.95, 0.85, 0.6), 0.25)
	)
	# recover
	_stomp_tween.tween_property(mount_sprite, "rotation", 0.0, duration * 0.45)
	_stomp_tween.parallel().tween_property(mount_sprite, "position", base_pos, duration * 0.45)
	_stomp_tween.parallel().tween_property(anim, "position", rider_pos, duration * 0.45)
	return true


# --- Pet --------------------------------------------------------------------

func _spawn_pet() -> void:
	if pet != null and is_instance_valid(pet):
		pet.queue_free()
		pet = null
	if GameState.active_pet == "" or get_parent() == null:
		return
	pet = PetFollower.new()
	pet.name = "Pet"
	pet.setup(GameState.active_pet, self)
	get_parent().add_child(pet)


# --- Combat helpers ---------------------------------------------------------

func can_auto_dig() -> bool:
	if is_dead() or (auto_farm_enabled and _auto_farm_target != null) or current_state == State.ATTACK or current_state == State.SKILL:
		return false
	if GameState.mounted:
		return false
	var manual_move := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	return manual_move.length_squared() <= 0.04 and (current_state == State.IDLE or current_state == State.DIG)


func play_auto_dig_swing(target_position: Vector2) -> bool:
	if not can_auto_dig():
		return false
	var direction := target_position - global_position
	last_dir = direction.normalized() if direction.length_squared() > 1.0 else Vector2.DOWN
	velocity = Vector2.ZERO
	_change_state(State.DIG)
	return true

func _wants_attack() -> bool:
	return Input.is_action_just_pressed("character_attack") or Input.is_action_pressed("character_attack")


func toggle_auto_farm() -> void:
	if is_dead():
		return
	set_auto_farm(not auto_farm_enabled)


func set_auto_farm(enabled: bool, manual_override: bool = false) -> void:
	if enabled and is_dead():
		return
	if auto_farm_enabled == enabled:
		return
	auto_farm_enabled = enabled
	_auto_farm_target = null
	if not enabled and current_state == State.MOVE:
		velocity = Vector2.ZERO
		_change_state(State.IDLE)
	var suffix := " (manual movement)" if manual_override else ""
	GameEvent.toast.emit("Auto farm %s%s" % ["on" if enabled else "off", suffix], UiTheme.C_GOLD if enabled else UiTheme.C_MUTED)


func set_auto_dig(enabled: bool, manual_override: bool = false) -> void:
	if enabled and is_dead():
		return
	if auto_dig_enabled == enabled:
		return
	auto_dig_enabled = enabled
	if not enabled and current_state == State.MOVE:
		velocity = Vector2.ZERO
		_change_state(State.IDLE)
	var suffix := " (manual movement)" if manual_override else ""
	GameEvent.toast.emit("Auto dig %s%s" % ["on" if enabled else "off", suffix], UiTheme.C_GOLD if enabled else UiTheme.C_MUTED)


## Walk to the nearest plot that can be dug and stand on it; DigSpot does the digging.
## Returns false once standing on it so the normal idle/dig flow runs.
func _drive_auto_dig() -> bool:
	if current_state == State.DEATH or current_state == State.SKILL or current_state == State.ATTACK or GameState.mounted:
		return false
	var best: Node2D = null
	var best_d := AUTO_DIG_SCAN_RANGE
	for n in get_tree().get_nodes_in_group("dig_spot"):
		var spot := n as DigSpot
		if spot == null or spot._depleted:
			continue
		var d := spot.global_position.distance_to(global_position)
		if d < best_d:
			best_d = d
			best = spot
	if best == null:
		if current_state == State.MOVE:
			velocity = Vector2.ZERO
			_change_state(State.IDLE)
		return false
	if best_d <= 8.0:
		if current_state == State.MOVE:
			velocity = Vector2.ZERO
			_change_state(State.IDLE)
		return false
	last_dir = (best.global_position - global_position).normalized()
	velocity = last_dir * stats.move_speed
	move_and_slide()
	current_state = State.MOVE
	_play_move_animation()
	return true


func _drive_auto_farm() -> bool:
	if current_state == State.DEATH or current_state == State.SKILL:
		return false
	if not Combat.is_alive_target(_auto_farm_target):
		_auto_farm_target = Combat.nearest_monster(get_tree(), global_position, AUTO_FARM_SCAN_RANGE)
	if _auto_farm_target == null:
		if current_state == State.MOVE:
			velocity = Vector2.ZERO
			_change_state(State.IDLE)
		return false
	if current_state == State.ATTACK:
		return true

	var offset := _auto_farm_target.global_position - global_position
	var distance := offset.length()
	var reach := AUTO_FARM_ATTACK_RANGE + Combat.body_radius(_auto_farm_target, 8.0)
	if distance > reach:
		last_dir = offset.normalized()
		velocity = last_dir * stats.move_speed
		move_and_slide()
		current_state = State.MOVE
		_play_move_animation()
		return true

	velocity = Vector2.ZERO
	move_and_slide()
	last_dir = offset.normalized() if distance > 0.01 else last_dir
	_change_state(State.ATTACK)
	return true


## Face the nearest monster within AUTO_AIM_RANGE before swinging
func _auto_aim() -> void:
	var target := Combat.nearest_monster(get_tree(), global_position, AUTO_AIM_RANGE)
	if target != null:
		var dir := (target.global_position - global_position).normalized()
		if dir.length() > 0.01:
			last_dir = dir
	if not _mount_allows_combat():
		GameState.set_mounted(false)


## Use the best healing potion in the bag
func quick_use_potion() -> bool:
	if inventory == null or is_dead():
		return false
	for potion_id in ["large_health_potion", "health_potion"]:
		for i in range(inventory.inventory_slots.size()):
			var slot: Dictionary = inventory.inventory_slots[i]
			if slot.item != null and slot.item.id == potion_id:
				var result := inventory.use_item(i)
				if result.get("success", false):
					_on_item_used(result)
					if LanSession.mode != LanSession.Mode.CLIENT:
						DamageNumber.spawn(get_tree(), global_position + Vector2(0, -24), "+%d" % int(result.get("heal_amount", 0)), Color(0.4, 1, 0.5))
					return true
	GameEvent.toast.emit("No potions left", Color(1, 0.6, 0.6))
	return false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_mount"):
		toggle_mount()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("quick_potion"):
		quick_use_potion()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("gear_skill"):
		_use_first_gear_skill()
		get_viewport().set_input_as_handled()


## Mobile "gear" button: fire the first equipment-augment skill that is ready
func _use_first_gear_skill() -> void:
	if skill_component == null:
		return
	for skill: Dictionary in skill_component.available_skills:
		if skill_component.try_activate_skill(skill.get("skill_id", "")):
			return
	GameEvent.toast.emit("No gear skill ready (socket a skill rune)", Color(0.8, 0.8, 0.8))


func _process(delta: float) -> void:
	_update_weapon_pose()
	if mount_sprite != null and mount_sprite.visible and absf(last_dir.x) > 0.1:
		mount_sprite.flip_h = (last_dir.x < 0.0) != _mount_faces_left
	if _mount_bobs and mount_sprite != null and mount_sprite.visible and (_stomp_tween == null or not _stomp_tween.is_running()):
		_mount_bob_t = _mount_bob_t + delta if velocity.length() > 5.0 else 0.0
		mount_sprite.position.y = _mount_base_y - absf(sin(_mount_bob_t * 12.0)) * 2.0
