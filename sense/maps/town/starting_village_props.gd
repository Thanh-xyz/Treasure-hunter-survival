class_name StartingVillageProps
extends RefCounted
## Scenery, NPCs, lighting and interactable stations for the Starting Village.
## Faithfully reproduces the authentic village layout from docs/real screenshots.

const TEX_LAMP := "res://assets/treasure_hunter/map/buildings/village_lamp.png"
const TEX_GATE := "res://assets/treasure_hunter/map/buildings/village_gate.png"
const TEX_CAULDRON := "res://assets/treasure_hunter/map/chests/pumpkin_pot_anim.png"
const TEX_PUMPKIN := "res://assets/treasure_hunter/animations/general/pumpkin_3_1037.png"
const TEX_CANDLE := "res://assets/treasure_hunter/vfx/magic/white_candle_733.png"

const NPC_DEFS := [
	{
		"id": "kai",
		"name": "Kai",
		"title": "Nhiệm vụ",
		"pos": Vector2(580, 240),
		"tex": "res://assets/treasure_hunter/npcs/kai/kai.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "mira",
		"name": "Mira",
		"title": "Cửa hàng Mira",
		"pos": Vector2(880, 310),
		"tex": "res://assets/treasure_hunter/npcs/mira/mira.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "iris",
		"name": "Iris",
		"title": "Cửa hàng Hồi phục",
		"pos": Vector2(640, 530),
		"tex": "res://assets/treasure_hunter/npcs/general/npc_tutorial.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "celeste",
		"name": "Celeste",
		"title": "Cửa hàng Ngoại Trang",
		"pos": Vector2(640, 370),
		"tex": "res://assets/treasure_hunter/npcs/general/npc_tutorial.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "donx",
		"name": "Donx",
		"title": "Hợp nhất thành phần",
		"pos": Vector2(400, 260),
		"tex": "res://assets/treasure_hunter/npcs/donx/donx.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "nami",
		"name": "Nami",
		"title": "Quản lý Gia Tộc",
		"pos": Vector2(460, 480),
		"tex": "res://assets/treasure_hunter/npcs/nami/nami.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "anbe",
		"name": "Anbe",
		"title": "Cửa hàng Cổ vật",
		"pos": Vector2(640, 160),
		"tex": "res://assets/treasure_hunter/npcs/general/npc_tutorial.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "oliver",
		"name": "Oliver",
		"title": "Đổi tên",
		"pos": Vector2(780, 460),
		"tex": "res://assets/treasure_hunter/npcs/general/npc_tutorial.png",
		"scale": Vector2(1.5, 1.5)
	},
	{
		"id": "bon",
		"name": "Bon",
		"title": "Dịch chuyển",
		"pos": Vector2(760, 150),
		"tex": "res://assets/treasure_hunter/npcs/general/npc_tutorial.png",
		"scale": Vector2(1.5, 1.5)
	}
]

const LAMP_POSITIONS := [
	Vector2(480, 190),
	Vector2(800, 190),
	Vector2(480, 410),
	Vector2(800, 410),
	Vector2(480, 610),
	Vector2(800, 610),
	Vector2(560, 520),
	Vector2(720, 520),
]


static func setup_village(town: Node2D) -> void:
	if town == null or town.has_node("VillageScenery"):
		return

	var scenery := Node2D.new()
	scenery.name = "VillageScenery"
	scenery.y_sort_enabled = true
	town.add_child(scenery)

	_build_central_fountain(scenery)
	_build_healing_aura(scenery)
	_build_pumpkin_cauldron(scenery)
	_build_lamp_posts(scenery)
	_build_pumpkin_lanterns(scenery)
	_build_npcs(scenery)


# --- Central Angelic Fountain (Screenshot 6 & 9) ------------------------------

static func _build_central_fountain(parent: Node2D) -> void:
	var fountain_pos := Vector2(640, 310)
	var fountain := StaticBody2D.new()
	fountain.name = "AngelicFountain"
	fountain.position = fountain_pos
	fountain.y_sort_enabled = true

	# Base circular tiered fountain drawn procedurally for pixel perfection
	var base := _FountainVisual.new()
	base.name = "FountainBase"
	fountain.add_child(base)

	# Collision
	var col := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 24.0
	col.shape = circle
	fountain.add_child(col)

	# Interaction Prompt (Screenshot 6: "Cửa hàng Ngoại trang")
	var prompt := _create_world_prompt("Cửa hàng Ngoại trang", Vector2(-80, 36), Vector2(160, 36))
	fountain.add_child(prompt)

	parent.add_child(fountain)


# --- Iris Healing Aura Circle (Screenshot 8) ----------------------------------

static func _build_healing_aura(parent: Node2D) -> void:
	var aura_pos := Vector2(640, 550)
	var aura := Node2D.new()
	aura.name = "IrisHealingAura"
	aura.position = aura_pos
	aura.z_index = -1 # Lie flat on the ground

	var visual := _HealingAuraVisual.new()
	visual.name = "AuraVisual"
	aura.add_child(visual)

	# Interaction Prompt (Screenshot 8: "Cửa hàng Hồi Máu")
	var prompt := _create_world_prompt("Cửa hàng Hồi Máu", Vector2(-80, 55), Vector2(160, 36))
	aura.add_child(prompt)

	parent.add_child(aura)


# --- Mira's Pumpkin Cauldron (Screenshot 7) -----------------------------------

static func _build_pumpkin_cauldron(parent: Node2D) -> void:
	var pot_pos := Vector2(880, 240)
	var pot := StaticBody2D.new()
	pot.name = "PumpkinCauldron"
	pot.position = pot_pos
	pot.y_sort_enabled = true

	var sprite := Sprite2D.new()
	sprite.name = "CauldronSprite"
	if ResourceLoader.exists(TEX_CAULDRON):
		sprite.texture = load(TEX_CAULDRON)
		sprite.hframes = 2
		sprite.vframes = 2
		sprite.frame = 0
		sprite.scale = Vector2(0.7, 0.7)
		sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	pot.add_child(sprite)

	var col := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 28.0
	col.shape = circle
	col.position = Vector2(0, 10)
	pot.add_child(col)

	# Gentle bubbling frame cycler
	var tween := pot.create_tween().set_loops()
	tween.tween_callback(func():
		if sprite:
			sprite.frame = (sprite.frame + 1) % 4
	).set_delay(0.2)

	parent.add_child(pot)


# --- Lamp Posts & Lighting (Screenshots 5-10) ----------------------------------

static func _build_lamp_posts(parent: Node2D) -> void:
	for pos in LAMP_POSITIONS:
		var lamp := StaticBody2D.new()
		lamp.position = pos
		lamp.y_sort_enabled = true

		var sprite := Sprite2D.new()
		if ResourceLoader.exists(TEX_LAMP):
			sprite.texture = load(TEX_LAMP)
			sprite.offset = Vector2(0, -16)
			sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		lamp.add_child(sprite)

		# Warm fire glow on each lamp post
		var glow := _GlowVisual.new()
		glow.position = Vector2(0, -28)
		lamp.add_child(glow)

		parent.add_child(lamp)


# --- Pumpkin Lanterns with Candles (Screenshots 6, 7, 8, 10) ------------------

static func _build_pumpkin_lanterns(parent: Node2D) -> void:
	var pumpkin_spots := [
		Vector2(840, 280),
		Vector2(855, 290),
		Vector2(750, 480),
		Vector2(765, 490),
		Vector2(590, 560),
		Vector2(605, 570),
	]
	for pos in pumpkin_spots:
		var p_node := Node2D.new()
		p_node.position = pos
		p_node.y_sort_enabled = true

		var sprite := Sprite2D.new()
		if ResourceLoader.exists(TEX_PUMPKIN):
			sprite.texture = load(TEX_PUMPKIN)
			sprite.offset = Vector2(0, -6)
			sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		p_node.add_child(sprite)

		# Candle next to pumpkin
		var candle := Sprite2D.new()
		if ResourceLoader.exists(TEX_CANDLE):
			candle.texture = load(TEX_CANDLE)
			candle.position = Vector2(10, 0)
			candle.offset = Vector2(0, -4)
			candle.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		p_node.add_child(candle)

		parent.add_child(p_node)


# --- NPCs with Vietnamese Titles & Floating Names -----------------------------

static func _build_npcs(parent: Node2D) -> void:
	for d in NPC_DEFS:
		var npc := CharacterBody2D.new()
		npc.name = "NPC_%s" % d["id"].capitalize()
		npc.position = d["pos"]
		npc.y_sort_enabled = true

		# Sprite
		var sprite := Sprite2D.new()
		sprite.name = "Sprite"
		if ResourceLoader.exists(d["tex"]):
			sprite.texture = load(d["tex"])
		sprite.scale = d["scale"]
		sprite.offset = Vector2(0, -12)
		sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		npc.add_child(sprite)

		# Collision (small base cylinder)
		var col := CollisionShape2D.new()
		var circle := CircleShape2D.new()
		circle.radius = 12.0
		col.shape = circle
		col.position = Vector2(0, -2)
		npc.add_child(col)

		# Titles & Name (Screenshot standard: Gold title on top, Green name below)
		var title_lbl := Label.new()
		title_lbl.text = d["title"]
		title_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		title_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		title_lbl.position = Vector2(-120, -52)
		title_lbl.size = Vector2(240, 20)
		title_lbl.add_theme_font_size_override("font_size", 14)
		title_lbl.add_theme_color_override("font_color", Color(0.96, 0.78, 0.22)) # Gold/Yellow
		npc.add_child(title_lbl)

		var name_lbl := Label.new()
		name_lbl.text = d["name"]
		name_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		name_lbl.position = Vector2(-120, -34)
		name_lbl.size = Vector2(240, 22)
		name_lbl.add_theme_font_size_override("font_size", 17)
		name_lbl.add_theme_color_override("font_color", Color(0.35, 0.92, 0.42)) # Vibrant Green
		npc.add_child(name_lbl)

		parent.add_child(npc)


# --- Helper: World Button Prompt (Screenshots 6 & 8) --------------------------

static func _create_world_prompt(text: String, rel_pos: Vector2, p_size: Vector2) -> Control:
	var ctrl := Control.new()
	ctrl.position = rel_pos
	ctrl.size = p_size

	var panel := Panel.new()
	panel.size = p_size
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.12, 0.44, 0.78, 0.92) # Blue prompt button
	sb.border_color = Color(0.3, 0.65, 0.98)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(6)
	panel.add_theme_stylebox_override("panel", sb)
	ctrl.add_child(panel)

	var lbl := Label.new()
	lbl.text = text
	lbl.size = p_size
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 16)
	lbl.add_theme_color_override("font_color", Color(1, 1, 1))
	ctrl.add_child(lbl)

	return ctrl


# --- Custom Visual Drawers for Polish & Performance ---------------------------

class _FountainVisual extends Node2D:
	func _draw() -> void:
		# Concentric tiered fountain basin
		draw_circle(Vector2(0, 0), 32.0, Color(0.25, 0.28, 0.35))
		draw_circle(Vector2(0, 0), 28.0, Color(0.15, 0.18, 0.22))
		draw_circle(Vector2(0, 0), 24.0, Color(0.2, 0.6, 0.85, 0.9)) # Pool water
		draw_circle(Vector2(0, 0), 16.0, Color(0.4, 0.8, 1.0, 0.8)) # Glowing ripple
		draw_circle(Vector2(0, -10), 10.0, Color(0.9, 0.92, 0.98))   # Angel pedestal / statue


class _HealingAuraVisual extends Node2D:
	var _pulse: float = 0.0

	func _process(delta: float) -> void:
		_pulse += delta * 2.0
		queue_redraw()

	func _draw() -> void:
		var alpha: float = 0.5 + sin(_pulse) * 0.15
		# Concentric healing rings
		draw_arc(Vector2.ZERO, 72.0, 0, TAU, 36, Color(0.96, 0.78, 0.15, alpha), 3.0)
		draw_arc(Vector2.ZERO, 58.0, 0, TAU, 32, Color(0.98, 0.85, 0.3, alpha * 0.8), 2.0)
		draw_arc(Vector2.ZERO, 40.0, 0, TAU, 28, Color(1.0, 0.92, 0.4, alpha * 0.6), 1.5)
		draw_circle(Vector2.ZERO, 70.0, Color(0.95, 0.75, 0.1, 0.08))


class _GlowVisual extends Node2D:
	var _flicker: float = 0.0

	func _process(delta: float) -> void:
		_flicker += delta * 5.0
		queue_redraw()

	func _draw() -> void:
		var rad: float = 14.0 + sin(_flicker) * 2.0
		draw_circle(Vector2.ZERO, rad, Color(1.0, 0.7, 0.2, 0.3))
		draw_circle(Vector2.ZERO, 6.0, Color(1.0, 0.9, 0.5, 0.7))

