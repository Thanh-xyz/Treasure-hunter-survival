class_name ThsEconomyBoxesService
extends RefCounted
## Read-only economy inspection shared by offline and host callers. No grants,
## purchases, quest progress, title rolls, or eligibility decisions occur here.

static var _quest_ids: Array = []


static func get_item(item_id: Variant) -> Dictionary:
	return ThsContentDatabase.get_item(int(item_id)) if _id(item_id) else {}


static func get_all_items() -> Array:
	return ThsContentDatabase.get_all_items()


static func get_items_by_type(item_type: Variant) -> Array:
	return ThsContentDatabase.get_items_by_type(int(item_type)) if _id(item_type) else []


## Integer currency-ID wallet keys only. Empty cost is NOT a free-purchase offer.
## This checks costs only, not VIP, stock, IAP authorization or availability.
static func can_afford_item(item_id: Variant, wallet_balances: Dictionary) -> bool:
	var item := get_item(item_id)
	var costs: Variant = item.get("cost")
	if not costs is Array or costs.is_empty():
		return false
	var totals: Dictionary = {}
	for cost: Variant in costs:
		if not cost is Dictionary or not _id(cost.get("currency_id")) or not _amount(cost.get("value")):
			return false
		var currency_id := int(cost.currency_id)
		if get_currency(currency_id).is_empty():
			return false
		totals[currency_id] = float(totals.get(currency_id, 0.0)) + float(cost.value)
		if not is_finite(totals[currency_id]):
			return false
	for currency_id: int in totals:
		if not wallet_balances.has(currency_id) or not _amount(wallet_balances[currency_id]):
			return false
		if float(wallet_balances[currency_id]) < float(totals[currency_id]):
			return false
	return true


static func get_all_currencies() -> Array:
	return ThsContentDatabase.get_all_currencies()


static func get_currencies_by_id(currency_id: Variant) -> Array:
	return ThsContentDatabase.get_currencies_by_id(int(currency_id)) if _id(currency_id) else []


## Exact full name, ignoring outer whitespace and case; never fuzzy matches.
## A supplied discriminator must match even for otherwise unique IDs.
static func get_currency(currency_id: Variant, discriminator_name: String = "") -> Dictionary:
	var matches: Array = []
	var target := discriminator_name.strip_edges().to_lower()
	for row: Dictionary in get_currencies_by_id(currency_id):
		if target.is_empty() or str(row.get("name", "")).strip_edges().to_lower() == target:
			matches.append(row)
	return matches[0].duplicate(true) if matches.size() == 1 else {}


static func get_all_boxes() -> Array:
	return ThsBoxResolver.get_all_boxes()


static func get_boxes_by_id(box_id: Variant) -> Array:
	return ThsBoxResolver.get_boxes_by_id(int(box_id)) if _id(box_id) else []


## rare_type identifies a definition by its first pack, as in ThsBoxResolver.
## -1 means unspecified. Never ignores an explicit mismatching discriminator.
static func get_box(box_id: Variant, rare_type: Variant = -1) -> Dictionary:
	if not (rare_type is int or rare_type is float) or (rare_type != -1 and not _id(rare_type)):
		return {}
	var matches: Array = []
	for row: Dictionary in get_boxes_by_id(box_id):
		var packs: Array = row.get("packs", [])
		if rare_type == -1 or (not packs.is_empty() and packs[0].get("rare_type", -1) == rare_type):
			matches.append(row)
	return matches[0].duplicate(true) if matches.size() == 1 else {}


## Raw chance weights/percentages are retained; sum is NOT a drop probability.
## Does not roll, normalize, recursively open nested boxes, or infer rewards.
static func get_box_loot_summary(box_id: Variant, rare_type: Variant = -1) -> Dictionary:
	var box := get_box(box_id, rare_type)
	if box.is_empty():
		return {}
	var total := 0.0
	for pack: Dictionary in box.packs:
		total += float(pack.chance)
	return {"box_id": int(box_id), "name": box.name, "box_type": box.box_type,
		"random_type": box.random_type, "pack_count": box.packs.size(),
		"total_chance": total, "packs": box.packs.duplicate(true)}


static func get_quest(quest_id: Variant) -> Dictionary:
	return ThsContentDatabase.get_quest(int(quest_id)) if _id(quest_id) else {}


## The quest facade has no all-IDs API. Read only the source IDs here; all
## definitions and category/type indexes still come through the shared facade.
static func get_all_quests() -> Array:
	if _quest_ids.is_empty():
		var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(ThsQuestDatabase.QUESTS_DATA_PATH))
		if not raw is Array:
			return []
		var ids: Array = []
		for row: Variant in raw:
			if not row is Dictionary or not _id(row.get("id")) or ids.has(int(row.id)):
				return []
			ids.append(int(row.id))
		_quest_ids = ids
	var rows: Array = []
	for quest_id: int in _quest_ids:
		var row := get_quest(quest_id)
		if row.is_empty():
			return []
		rows.append(row)
	return rows


static func get_quests_by_category(category: Variant) -> Array:
	return _quests_from_ids(ThsContentDatabase.get_quest_ids_by_category(int(category))) if _id(category) else []


static func get_quests_by_type(quest_type: Variant) -> Array:
	return _quests_from_ids(ThsContentDatabase.get_quest_ids_by_type(int(quest_type))) if _id(quest_type) else []


static func _quests_from_ids(ids: Array) -> Array:
	var rows: Array = []
	for quest_id: int in ids:
		rows.append(get_quest(quest_id))
	return rows


## Returns {quest_count, categories, types}; each enum-keyed bucket contains
## {count, quest_ids, milestone_count}, preserving source order and placeholders.
static func get_quest_summary() -> Dictionary:
	var rows := get_all_quests()
	var result := {"quest_count": rows.size(), "categories": {}, "types": {}}
	for row: Dictionary in rows:
		for pair: Array in [["categories", "category"], ["types", "type"]]:
			var key := int(row[pair[1]])
			var buckets: Dictionary = result[pair[0]]
			if not buckets.has(key):
				buckets[key] = {"count": 0, "quest_ids": [], "milestone_count": 0}
			buckets[key].count += 1
			buckets[key].quest_ids.append(int(row.id))
			buckets[key].milestone_count += row.levels.size()
	return result


## Milestones are raw levels, indexed from ZERO; no invented base milestone.
static func get_quest_milestone(quest_id: Variant, milestone_index: Variant) -> Dictionary:
	if not _id(milestone_index):
		return {}
	var levels: Array = get_quest(quest_id).get("levels", [])
	if int(milestone_index) >= levels.size():
		return {}
	return levels[int(milestone_index)].duplicate(true)


static func get_title(title_id: Variant) -> Dictionary:
	return ThsContentDatabase.get_title(int(title_id)) if _id(title_id) else {}


static func get_all_titles() -> Array:
	return ThsContentDatabase.get_all_titles()


## Unique IDs, source-ordered. Unknown/malformed IDs fail the ENTIRE summary.
## Sum definition ranges by (stat_type, stat_value_type), never roll a value
## or claim these ranges are actual applied player stats.
static func summarize_unlocked_titles(title_ids: Array) -> Dictionary:
	var wanted: Dictionary = {}
	for value: Variant in title_ids:
		if not _id(value) or get_title(int(value)).is_empty():
			return {}
		wanted[int(value)] = true
	var result := {"title_ids": [], "count": 0, "stats": []}
	var indexes: Dictionary = {}
	for title: Dictionary in get_all_titles():
		if not wanted.has(int(title.id)):
			continue
		result.title_ids.append(int(title.id))
		result.count += 1
		for stat: Dictionary in title.stats:
			var key: Array = [int(stat.stat_type), int(stat.stat_value_type)]
			if not indexes.has(key):
				indexes[key] = result.stats.size()
				result.stats.append({"stat_type": key[0], "stat_value_type": key[1], "min_value": 0.0, "max_value": 0.0})
			var combined: Dictionary = result.stats[indexes[key]]
			combined.min_value += float(stat.min_value)
			combined.max_value += float(stat.max_value)
	return result


static func _amount(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) >= 0.0


static func _id(value: Variant) -> bool:
	return _amount(value) and float(value) < float(9223372036854775807) and float(value) == float(int(value))
