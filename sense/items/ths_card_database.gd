class_name ThsCardDatabase
extends RefCounted
## Authentic Card & Equipment Database for Treasure Hunter Survival.
## Sourced from Card.json containing 3,641 cards, stats ranges, equipment types, and rarities.

const CARDS_DATA_PATH := "res://data/cards/ths_cards.json"

static var _cards: Dictionary = {}  # id -> card Dictionary
static var _by_equipment_type: Dictionary = {}  # equipment_type -> Array of card ids


static func _ensure() -> void:
	if not _cards.is_empty():
		return
	if not FileAccess.file_exists(CARDS_DATA_PATH):
		push_warning("[ThsCardDatabase] File not found: %s" % CARDS_DATA_PATH)
		return
	var text := FileAccess.get_file_as_string(CARDS_DATA_PATH)
	var parsed: Variant = JSON.parse_string(text)
	if not parsed is Array:
		push_error("[ThsCardDatabase] Failed to parse JSON from %s" % CARDS_DATA_PATH)
		return
	for item: Variant in parsed:
		if not item is Dictionary:
			continue
		var card := item as Dictionary
		var cid := int(card.get("id", -1))
		if cid < 0:
			continue
		_cards[cid] = card
		var eq_type := int(card.get("equipment_type", 0))
		if not _by_equipment_type.has(eq_type):
			_by_equipment_type[eq_type] = []
		_by_equipment_type[eq_type].append(cid)


static func get_card(card_id: int) -> Dictionary:
	_ensure()
	return (_cards.get(card_id, {}) as Dictionary).duplicate(true)


static func has_card(card_id: int) -> bool:
	_ensure()
	return _cards.has(card_id)


static func get_cards_by_equipment_type(eq_type: int) -> Array:
	_ensure()
	return (_by_equipment_type.get(eq_type, []) as Array).duplicate()


static func get_card_count() -> int:
	_ensure()
	return _cards.size()


## Generates a new equipment instance with randomized stats within [minValue, maxValue].
static func roll_equipment_instance(card_id: int, rng: RandomNumberGenerator = null) -> Dictionary:
	var card := get_card(card_id)
	if card.is_empty():
		return {}
	if rng == null:
		rng = RandomNumberGenerator.new()
		rng.randomize()

	var rolled_stats := {}
	var base_stats := card.get("stats", []) as Array
	for s_entry: Variant in base_stats:
		if not s_entry is Dictionary:
			continue
		var stat := s_entry as Dictionary
		var stype := int(stat.get("stat_type", 0))
		var min_v := float(stat.get("min_value", 0.0))
		var max_v := float(stat.get("max_value", 0.0))
		var rolled: float
		if is_equal_approx(min_v, max_v):
			rolled = min_v
		else:
			rolled = rng.randf_range(min_v, max_v)
		# Keep clean 1 or 2 decimal places depending on magnitude
		if rolled >= 10.0:
			rolled = roundf(rolled)
		else:
			rolled = snappedf(rolled, 0.01)
		rolled_stats[stype] = rolled

	return {
		"instance_id": str(card_id) + "_" + str(rng.randi()),
		"card_id": card_id,
		"name": str(card.get("name", "Card_%d" % card_id)),
		"equipment_type": int(card.get("equipment_type", 0)),
		"rare_type": int(card.get("rare_type", 0)),
		"level": 1,
		"upgrade_rate": float(card.get("upgrade_rate", 1.0)),
		"can_upgrade": bool(card.get("can_upgrade", false)),
		"rolled_stats": rolled_stats,
		"icon_url": str(card.get("icon_url", "")),
	}


## Upgrades an equipment instance level, boosting rolled stats by the authentic growth curve.
static func upgrade_equipment(instance: Dictionary, levels_to_add: int = 1) -> Dictionary:
	if instance.is_empty() or levels_to_add <= 0:
		return instance
	var updated := instance.duplicate(true)
	var current_level := int(updated.get("level", 1))
	var new_level := current_level + levels_to_add
	var rate := float(updated.get("upgrade_rate", 1.0))

	# Authentic THS growth formula: (1.0 + (level - 1) * 0.12 * upgrade_rate)
	var old_multiplier := 1.0 + float(current_level - 1) * 0.12 * rate
	var new_multiplier := 1.0 + float(new_level - 1) * 0.12 * rate

	var stats: Dictionary = updated.get("rolled_stats", {})
	var upgraded_stats := {}
	for stype: Variant in stats:
		var current_val := float(stats[stype])
		# Back out to base value then apply new multiplier
		var base_val := current_val / old_multiplier if old_multiplier > 0.0 else current_val
		var new_val := base_val * new_multiplier
		if new_val >= 10.0:
			new_val = roundf(new_val)
		else:
			new_val = snappedf(new_val, 0.01)
		upgraded_stats[int(stype)] = new_val

	updated["level"] = new_level
	updated["rolled_stats"] = upgraded_stats
	return updated


## Returns the list of card IDs that this card can be fused or crafted into.
static func get_craft_outputs(card_id: int) -> Array[int]:
	var card := get_card(card_id)
	var raw: Array = card.get("craft_outputs", [])
	var out: Array[int] = []
	for x in raw:
		out.append(int(x))
	return out


static func can_use_for_craft(card_id: int) -> bool:
	var card := get_card(card_id)
	return bool(card.get("use_for_craft", false))


## Calculates the gold cost to upgrade an item from current_level to next level.
## Authentic formula: BaseCost * (1.5 ^ (level - 1)).
static func get_upgrade_gold_cost(card_id: int, current_level: int) -> int:
	var card := get_card(card_id)
	var base_cost := 10
	var costs: Array = card.get("upgrade_cost", [])
	if not costs.is_empty():
		var first_cost: Dictionary = costs[0]
		if int(first_cost.get("currencyId", 1)) == 1:
			base_cost = maxi(1, int(first_cost.get("value", 10)))
	var factor := pow(1.5, float(maxi(current_level - 1, 0)))
	return maxi(1, int(round(float(base_cost) * factor)))


## Performs authentic equipment tier crafting / fusion (Dialog 0 & 5).
## Combines a base card instance into a target output card.
## Success rate is enhanced by base item level and bonus ingredient craft chance.
static func craft_equipment(base_instance: Dictionary, target_output_id: int, success_bonus_percent: float = 0.0, rng: RandomNumberGenerator = null) -> Dictionary:
	if base_instance.is_empty():
		return {"success": false, "reason": "empty_base"}
	var base_id := int(base_instance.get("card_id", -1))
	var valid_outputs := get_craft_outputs(base_id)
	if not target_output_id in valid_outputs:
		return {"success": false, "reason": "invalid_output_recipe"}

	if rng == null:
		rng = RandomNumberGenerator.new()
		rng.randomize()

	# Determine output index / tier (0 = Tier 1, 1 = Tier 2, 2 = Tier 3)
	var output_idx := valid_outputs.find(target_output_id)
	var base_chance := 0.60
	match output_idx:
		0: base_chance = 0.60
		1: base_chance = 0.45
		2: base_chance = 0.30
		_: base_chance = 0.30

	# Each level of base gear adds +5% craft chance
	var level_bonus := float(int(base_instance.get("level", 1)) - 1) * 0.05
	var total_chance := clampf(base_chance + level_bonus + success_bonus_percent / 100.0, 0.05, 0.95)

	var roll := rng.randf()
	if roll <= total_chance:
		var result_instance := roll_equipment_instance(target_output_id, rng)
		result_instance["success"] = true
		result_instance["chance"] = total_chance
		return result_instance
	else:
		return {
			"success": false,
			"failed": true,
			"chance": total_chance,
			"reason": "craft_failed",
		}


