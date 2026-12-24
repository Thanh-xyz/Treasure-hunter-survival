class_name WorldChest
extends StaticBody2D
## Authentic World Chest for Treasure Hunter Survival.
## Sourced from Box.json, featuring a 3.0-second channeling interaction,
## cancellation upon monster damage, key requirements, and authentic drop resolutions.

signal chest_opened(box_id: int, reward: Dictionary)
signal rewards_applied(result: Dictionary)

enum ChestTier {
	SILVER = 1,
	UNDEAD = 2,
	DIAMOND = 3,
}

@export var box_id: int = 110  # Authentic THS Undead Box
@export var chest_tier: ChestTier = ChestTier.UNDEAD
@export var required_key: String = ""
@export var channel_duration: float = 3.0

var is_opened: bool = false
var is_channeling: bool = false
var current_channel: float = 0.0
var _player_in_range: CharacterBody2D = null
## Optional deterministic RNG; null retains randomized gameplay rolls.
var reward_rng: RandomNumberGenerator = null
var last_application_result: Dictionary = {}

var _sprite: Sprite2D
var _prompt_label: Label
var _progress_bar: ProgressBar
var _interaction_area: Area2D
var _collision_shape: CollisionShape2D


static func create(p_box_id: int = 110, p_tier: ChestTier = ChestTier.UNDEAD, p_key: String = "") -> WorldChest:
	var chest := WorldChest.new()
	chest.box_id = p_box_id
	chest.chest_tier = p_tier
	chest.required_key = p_key
	return chest


func _ready() -> void:
	add_to_group("world_chest")
	collision_layer = CollisionLayers.Layer.WORLD
	collision_mask = 0

	_setup_visuals()
	_setup_interaction_area()
	_setup_ui()


func _setup_visuals() -> void:
	_sprite = Sprite2D.new()
	var texture: Texture2D = null
	match chest_tier:
		ChestTier.SILVER:
			texture = OverworldProps.TH_CHEST_GOLD
		ChestTier.UNDEAD:
			texture = OverworldProps.TH_CHEST_UNDEAD
		ChestTier.DIAMOND:
			texture = OverworldProps.TH_BOX_DIAMOND
		_:
			texture = OverworldProps.TH_CHEST_UNDEAD

	_sprite.texture = texture
	_sprite.offset = Vector2(0, -(_sprite.texture.get_height() if _sprite.texture else 16) / 2.0)
	add_child(_sprite)

	_collision_shape = CollisionShape2D.new()
	var box_shape := RectangleShape2D.new()
	box_shape.size = Vector2(24, 12)
	_collision_shape.shape = box_shape
	_collision_shape.position = Vector2(0, -6)
	add_child(_collision_shape)


func _setup_interaction_area() -> void:
	_interaction_area = Area2D.new()
	_interaction_area.collision_layer = 0
	_interaction_area.collision_mask = CollisionLayers.Layer.PLAYER

	var circle := CircleShape2D.new()
	circle.radius = 28.0
	var area_shape := CollisionShape2D.new()
	area_shape.shape = circle
	area_shape.position = Vector2(0, -6)
	_interaction_area.add_child(area_shape)
	add_child(_interaction_area)

	_interaction_area.body_entered.connect(_on_body_entered)
	_interaction_area.body_exited.connect(_on_body_exited)


func _setup_ui() -> void:
	_prompt_label = Label.new()
	_prompt_label.text = "[E] Mở rương"
	_prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt_label.size = Vector2(80, 16)
	_prompt_label.position = Vector2(-40, -32)
	_prompt_label.scale = Vector2(0.5, 0.5)
	_prompt_label.pivot_offset = Vector2(40, 8)
	_prompt_label.visible = false
	add_child(_prompt_label)

	_progress_bar = ProgressBar.new()
	_progress_bar.min_value = 0.0
	_progress_bar.max_value = 100.0
	_progress_bar.step = 0.1
	_progress_bar.value = 0.0
	_progress_bar.show_percentage = false
	_progress_bar.size = Vector2(32, 4)
	_progress_bar.position = Vector2(-16, -26)
	_progress_bar.visible = false
	add_child(_progress_bar)


func _process(delta: float) -> void:
	if is_opened:
		return

	if _player_in_range != null:
		if not is_channeling:
			_prompt_label.visible = true
			if Input.is_action_just_pressed("character_interact") or Input.is_action_just_pressed("ui_accept"):
				start_channel()
		else:
			_prompt_label.visible = false
			current_channel += delta
			_progress_bar.value = (current_channel / channel_duration) * 100.0
			if current_channel >= channel_duration:
				unlock_chest()
	else:
		if is_channeling:
			abort_channel()


func start_channel() -> void:
	if is_opened or is_channeling:
		return

	# Key check if required
	if not required_key.is_empty():
		var has_key := false
		var inventory := GameState.get_inventory()
		if inventory != null:
			has_key = inventory.has_item(required_key, 1)
		if not has_key:
			DamageNumber.spawn(get_tree(), global_position, "Cần chìa khóa: " + required_key, Color(1.0, 0.4, 0.4))
			return

	is_channeling = true
	current_channel = 0.0
	_progress_bar.visible = true
	_progress_bar.value = 0.0

	# Wire interruption on damage
	if _player_in_range != null and _player_in_range.get("hurtbox") != null:
		var hurtbox: Variant = _player_in_range.get("hurtbox")
		if hurtbox is Area2D and hurtbox.has_signal("damage_received"):
			if not hurtbox.damage_received.is_connected(_on_player_damaged):
				hurtbox.damage_received.connect(_on_player_damaged, CONNECT_ONE_SHOT)


func abort_channel() -> void:
	if not is_channeling:
		return
	is_channeling = false
	current_channel = 0.0
	_progress_bar.visible = false


func _on_player_damaged(_amount: int, _knockback: float, _from_pos: Vector2) -> void:
	if is_channeling:
		DamageNumber.spawn(get_tree(), global_position, "Bị ngắt!", Color(1.0, 0.2, 0.2))
		abort_channel()


func unlock_chest() -> void:
	if is_opened:
		return
	is_opened = true
	abort_channel()
	_prompt_label.visible = false

	# Consume required key if present
	if not required_key.is_empty():
		var inventory := GameState.get_inventory()
		var key_item := ItemDatabase.get_item(required_key)
		if inventory != null and key_item != null:
			inventory.remove_item(key_item, 1)

	# Modulate open look
	_sprite.modulate = Color(0.7, 0.7, 0.7, 0.85)

	# Resolve loot via ThsBoxResolver
	var reward := _resolve_reward()
	last_application_result = apply_reward(reward)
	var gold := int(last_application_result["applied"].get("gold", 0))
	var diamonds := int(last_application_result["applied"].get("diamonds", 0))

	if gold > 0:
		DamageNumber.spawn(get_tree(), global_position + Vector2(-10, -16), "+%d Vàng" % gold, Color.GOLD, true)

	if diamonds > 0:
		DamageNumber.spawn(get_tree(), global_position + Vector2(10, -22), "+%d Kim cương!" % diamonds, Color.CYAN, true)

	var items := last_application_result["applied"]["items"] as Array
	for it_var: Variant in items:
		if not it_var is Dictionary:
			continue
		var it := it_var as Dictionary
		var item_name := str(it.get("name", "Vật phẩm"))
		DamageNumber.spawn(get_tree(), global_position + Vector2(0, -28), "+%s" % item_name, Color.GREEN)

	rewards_applied.emit(last_application_result.duplicate(true))
	chest_opened.emit(box_id, reward)
	GameEvent.chest_opened.emit(box_id, global_position)


## Chest-local lossless adapter: mirrors resolver selection/RNG order, but retains
## currency packs that ThsBoxResolver._grant_pack currently discards. Card/item
## rolling remains delegated to that resolver, never repeated during application.
func _resolve_reward() -> Dictionary:
	var reward := {"gold": 0, "diamonds": 0, "items": [], "unsupported": []}
	var box := ThsBoxResolver.get_box(box_id)
	var packs: Array = box.get("packs", [])
	if packs.is_empty():
		return reward
	var rng := reward_rng
	if rng == null:
		rng = RandomNumberGenerator.new()
		rng.randomize()
	var selected: Array = []
	match int(box.get("random_type", 0)):
		ThsEnums.RandomType.WEIGHTED:
			var total := 0.0
			for pack: Dictionary in packs:
				total += float(pack.get("chance", 0.0))
			var roll := rng.randf_range(0.0, total if total > 0.0 else 100.0)
			var cumulative := 0.0
			for pack: Dictionary in packs:
				cumulative += float(pack.get("chance", 0.0))
				if roll <= cumulative:
					selected.append(pack)
					break
			if selected.is_empty():
				selected.append(packs[0])
		ThsEnums.RandomType.CHECKBOX:
			# Interleave selection and grants exactly as the resolver does.
			for pack: Dictionary in packs:
				if rng.randf_range(0.0, 100.0) <= float(pack.get("chance", 0.0)):
					_resolve_pack(pack, reward, rng)
	if int(box.get("random_type", 0)) == ThsEnums.RandomType.WEIGHTED:
		for pack: Dictionary in selected:
			_resolve_pack(pack, reward, rng)
	return reward


func _resolve_pack(pack: Dictionary, reward: Dictionary, rng: RandomNumberGenerator) -> void:
	if int(pack.get("item_class", 0)) == 4 and int(pack.get("item_id", 0)) not in [ThsEnums.CurrencyType.GOLD, ThsEnums.CurrencyType.DIAMOND]:
		var minimum := int(pack.get("min_num", 1))
		var maximum := int(pack.get("max_num", 1))
		var count := rng.randi_range(minimum, maximum) if maximum >= minimum else minimum
		reward["unsupported"].append({"entry": {"item_class": 4, "item_id": int(pack.get("item_id", 0)), "count": count}, "reason": "unsupported_currency"})
	else:
		ThsBoxResolver._grant_pack(pack, reward, rng)


## Partial application is explicit, not atomic. No THS numeric item ID is
## guessed to be a legacy ItemDatabase ID. Unapplied entries remain in receipt.
func apply_reward(reward: Dictionary) -> Dictionary:
	var applied := {"gold": 0, "diamonds": 0, "items": []}
	var result := {"applied": applied, "unsupported": reward.get("unsupported", []).duplicate(true), "unapplied": []}
	var wallet := {"gold": int(reward.get("gold", 0)), "diamonds": int(reward.get("diamonds", 0))}
	if wallet["gold"] != 0 or wallet["diamonds"] != 0:
		if GameState.grant(wallet):
			applied["gold"] = wallet["gold"]
			applied["diamonds"] = wallet["diamonds"]
		else:
			result["unapplied"].append({"entry": wallet, "reason": "wallet_grant_failed"})
	for entry: Variant in reward.get("items", []):
		if entry is Dictionary and entry.has("instance_id") and entry.has("rolled_stats") and ThsCardDatabase.has_card(int(entry.get("card_id", -1))):
			GameState.ths_cards.append(entry.duplicate(true))
			applied["items"].append(entry.duplicate(true))
		else:
			result["unsupported"].append({"entry": entry, "reason": "unsupported_item"})
	if not applied["items"].is_empty():
		GameState.stats_dirty.emit()
	return result


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_opened:
		_player_in_range = body as CharacterBody2D


func _on_body_exited(body: Node2D) -> void:
	if body == _player_in_range:
		_player_in_range = null
		_prompt_label.visible = false
		abort_channel()

