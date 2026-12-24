class_name ThsBoxResolver
extends RefCounted
## Authentic Box & Loot Drop Resolver for Treasure Hunter Survival.
## Sourced from Box.json containing 835 boxes, drop rates, and currency packs.

const BOXES_DATA_PATH := "res://data/boxes/ths_boxes.json"

static var _boxes_by_id: Dictionary = {}  # id -> Array of box Dictionaries
static var _all_boxes: Array = []


static func _ensure() -> void:
	if not _all_boxes.is_empty():
		return
	if not FileAccess.file_exists(BOXES_DATA_PATH):
		push_warning("[ThsBoxResolver] File not found: %s" % BOXES_DATA_PATH)
		return
	var text := FileAccess.get_file_as_string(BOXES_DATA_PATH)
	var parsed: Variant = JSON.parse_string(text)
	if not parsed is Array:
		push_error("[ThsBoxResolver] Failed to parse JSON from %s" % BOXES_DATA_PATH)
		return
	for item: Variant in parsed:
		if not item is Dictionary:
			continue
		var box := item as Dictionary
		_all_boxes.append(box)
		var bid := int(box.get("id", -1))
		if bid >= 0:
			if not _boxes_by_id.has(bid):
				_boxes_by_id[bid] = []
			_boxes_by_id[bid].append(box)


## Returns all box definitions sharing this ID (preserves duplicate source IDs).
static func get_boxes_by_id(box_id: int) -> Array:
	_ensure()
	return (_boxes_by_id.get(box_id, []) as Array).duplicate(true)


## Resolves a single box definition. If multiple records share the ID,
## a discriminator (e.g. rare_type) is strictly required to prevent silent data loss.
static func get_box(box_id: int, discriminator_rare_type: int = -1) -> Dictionary:
	_ensure()
	var list: Array = _boxes_by_id.get(box_id, [])
	if list.is_empty():
		return {}
	if list.size() == 1:
		return (list[0] as Dictionary).duplicate(true)

	if discriminator_rare_type >= 0:
		for b_var: Variant in list:
			var b := b_var as Dictionary
			var packs: Array = b.get("packs", [])
			if not packs.is_empty():
				var first_pack: Dictionary = packs[0]
				if int(first_pack.get("rare_type", -1)) == discriminator_rare_type:
					return b.duplicate(true)
		push_warning("[ThsBoxResolver] Box ID %d has %d entries, but none matched discriminator rare_type %d" % [box_id, list.size(), discriminator_rare_type])
		return {}

	push_error("[ThsBoxResolver] Box ID %d is ambiguous (%d records). A rare_type discriminator is required." % [box_id, list.size()])
	return {}


static func has_box(box_id: int) -> bool:
	_ensure()
	return _boxes_by_id.has(box_id)


static func get_box_count() -> int:
	_ensure()
	return _all_boxes.size()


static func get_unique_box_count() -> int:
	_ensure()
	return _boxes_by_id.size()


static func get_all_boxes() -> Array:
	_ensure()
	return _all_boxes.duplicate(true)


## Resolves a box into granted currencies and rolled item/equipment instances.
## Returns Dictionary: {"gold": int, "diamonds": int, "items": Array[Dictionary]}
static func resolve_box(box_id: int, rng: RandomNumberGenerator = null) -> Dictionary:
	var box := get_box(box_id)
	if box.is_empty():
		return {"gold": 0, "diamonds": 0, "items": []}
	if rng == null:
		rng = RandomNumberGenerator.new()
		rng.randomize()

	var packs := box.get("packs", []) as Array
	if packs.is_empty():
		return {"gold": 0, "diamonds": 0, "items": []}

	var random_type := int(box.get("random_type", 0))
	var result := {"gold": 0, "diamonds": 0, "items": []}

	if random_type == ThsEnums.RandomType.WEIGHTED:
		# Calculate total chance
		var total_chance := 0.0
		for p_var: Variant in packs:
			var p := p_var as Dictionary
			total_chance += float(p.get("chance", 0.0))

		if total_chance <= 0.0:
			total_chance = 100.0

		var roll := rng.randf_range(0.0, total_chance)
		var cumulative := 0.0
		var selected_pack: Dictionary = {}
		for p_var: Variant in packs:
			var p := p_var as Dictionary
			cumulative += float(p.get("chance", 0.0))
			if roll <= cumulative:
				selected_pack = p
				break

		if selected_pack.is_empty() and not packs.is_empty():
			selected_pack = packs[0] as Dictionary

		_grant_pack(selected_pack, result, rng)

	elif random_type == ThsEnums.RandomType.CHECKBOX:
		# Each pack has an independent roll
		for p_var: Variant in packs:
			var p := p_var as Dictionary
			var chance := float(p.get("chance", 0.0))
			var roll := rng.randf_range(0.0, 100.0)
			if roll <= chance:
				_grant_pack(p, result, rng)

	return result


static func _grant_pack(pack: Dictionary, out_result: Dictionary, rng: RandomNumberGenerator) -> void:
	var item_class := int(pack.get("item_class", 0))
	var item_id := int(pack.get("item_id", 0))
	var min_n := int(pack.get("min_num", 1))
	var max_n := int(pack.get("max_num", 1))
	var count := rng.randi_range(min_n, max_n) if max_n >= min_n else min_n

	if item_class == 4: # Currency
		if item_id == ThsEnums.CurrencyType.GOLD:
			out_result["gold"] += count
		elif item_id == ThsEnums.CurrencyType.DIAMOND:
			out_result["diamonds"] += count
	else:
		# Card or Item
		if ThsCardDatabase.has_card(item_id):
			for _i in range(count):
				var instance := ThsCardDatabase.roll_equipment_instance(item_id, rng)
				if not instance.is_empty():
					(out_result["items"] as Array).append(instance)
		else:
			# Non-card generic item
			(out_result["items"] as Array).append({
				"item_id": item_id,
				"count": count,
				"item_class": item_class
			})

