class_name ThsContentDatabase
extends RefCounted
## Unified Content Database for Treasure Hunter Survival authentic game data.
## Provides static access to ingredients, mobs, bosses, daily activities, currencies,
## objects, companions (mounts/pets), artifacts, clan, viking, arena, final war, and VIP rules.
## Wave 2 adds raw items, collections, events, leaderboards, skins and cosmetics.
## Read-only definitions only: no eligibility, schedule interpretation or reward grants.

const INGREDIENTS_PATH := "res://data/ingredients/ths_ingredients.json"
const MOBS_PATH := "res://data/monsters/ths_mobs.json"
const BOSSES_PATH := "res://data/bosses/ths_bosses.json"
const DAILY_ACTIVITIES_PATH := "res://data/events/ths_daily_activities.json"
const CURRENCIES_PATH := "res://data/currencies/ths_currencies.json"
const OBJECTS_PATH := "res://data/world/ths_objects.json"
const MOUNTS_PATH := "res://data/companions/ths_mounts.json"
const PETS_PATH := "res://data/companions/ths_pets.json"
const ARTIFACTS_PATH := "res://data/artifacts/ths_artifacts.json"
const CLAN_PATH := "res://data/clan/ths_clan.json"
const ARENA_PATH := "res://data/arena/ths_arena.json"
const VIKING_PATH := "res://data/viking/ths_viking.json"
const FINAL_WAR_PATH := "res://data/final_war/ths_final_war.json"
const VIP_PATH := "res://data/vip/ths_vip.json"
const ITEMS_PATH := "res://data/items/ths_items.json"
const COLLECTIONS_PATH := "res://data/collections/ths_collections.json"
const GAME_EVENTS_PATH := "res://data/events/ths_game_events.json"
const SEASON_EVENTS_PATH := "res://data/events/ths_season_events.json"
const LEADERBOARDS_PATH := "res://data/leaderboards/ths_leaderboards.json"
const SKINS_PATH := "res://data/skins/ths_skins.json"
const COSMETICS_PATH := "res://data/cosmetics/ths_cosmetics.json"

static var _items_list: Array = []
static var _items_by_id: Dictionary = {}
static var _collections_list: Array = []
static var _collections_by_id: Dictionary = {}
static var _game_events_list: Array = []
static var _game_events_by_id: Dictionary = {}
static var _season_events_list: Array = []
static var _season_events_by_id: Dictionary = {}
static var _leaderboards_list: Array = []
static var _leaderboards_by_id: Dictionary = {}
static var _skins_data: Dictionary = {}
static var _skins_by_section: Dictionary = {}
static var _cosmetics_data: Dictionary = {}
static var _cosmetics_by_section: Dictionary = {}

static var _ingredients: Dictionary = {} # card_id -> Dictionary
static var _mobs: Dictionary = {} # card_id -> Dictionary
static var _mobs_by_name: Dictionary = {} # name.to_lower() -> Dictionary
static var _bosses: Dictionary = {} # "major_bosses", "all_boss_cards"
static var _major_bosses_by_name: Dictionary = {} # name.to_lower() -> Dictionary
static var _daily_activities: Dictionary = {} # name.to_lower() -> Dictionary
static var _currencies_by_id: Dictionary = {} # id -> Array of Dictionaries
static var _currencies_list: Array = []
static var _objects: Dictionary = {} # square_blocks, square_blocks_count, provenance
static var _mounts: Dictionary = {} # card_id -> Dictionary
static var _pets: Dictionary = {} # card_id -> Dictionary
static var _artifacts: Dictionary = {} # card_id -> Dictionary
static var _clan_data: Dictionary = {}
static var _arena_data: Dictionary = {}
static var _viking_data: Dictionary = {}
static var _final_war_data: Dictionary = {}
static var _vip_data: Dictionary = {}

static var _loaded: bool = false


static func _load_json_file(path: String) -> Variant:
	if not FileAccess.file_exists(path):
		push_warning("[ThsContentDatabase] File not found: %s" % path)
		return null
	var text := FileAccess.get_file_as_string(path)
	var parsed: Variant = JSON.parse_string(text)
	if parsed == null:
		push_error("[ThsContentDatabase] Failed to parse JSON from %s" % path)
	return parsed


static func ensure_loaded() -> void:
	if _loaded:
		return
	_loaded = true

	# 1. Ingredients
	var ing_raw: Variant = _load_json_file(INGREDIENTS_PATH)
	if ing_raw is Array:
		for item: Variant in ing_raw:
			if item is Dictionary:
				var cid := int(item.get("card_id", -1))
				if cid >= 0:
					_ingredients[cid] = item

	# 2. Mobs
	var mobs_raw: Variant = _load_json_file(MOBS_PATH)
	if mobs_raw is Array:
		for item: Variant in mobs_raw:
			if item is Dictionary:
				var cid := int(item.get("card_id", -1))
				if cid >= 0:
					_mobs[cid] = item
				var cname := str(item.get("canonical_name", item.get("name", ""))).strip_edges().to_lower()
				if not cname.is_empty():
					_mobs_by_name[cname] = item
					_mobs_by_name[cname.replace(" ", "")] = item
				var wname := str(item.get("wiki_name", "")).strip_edges().to_lower()
				if not wname.is_empty():
					_mobs_by_name[wname] = item
					_mobs_by_name[wname.replace(" ", "")] = item

	# 3. Bosses
	var boss_raw: Variant = _load_json_file(BOSSES_PATH)
	if boss_raw is Dictionary:
		_bosses = boss_raw
		var majors: Array = _bosses.get("major_bosses", [])
		for b: Variant in majors:
			if b is Dictionary:
				var bname := str(b.get("name", "")).strip_edges().to_lower()
				if not bname.is_empty():
					_major_bosses_by_name[bname] = b
					_major_bosses_by_name[bname.replace(" ", "")] = b
				var wname := str(b.get("wiki_name", "")).strip_edges().to_lower()
				if not wname.is_empty():
					_major_bosses_by_name[wname] = b
					_major_bosses_by_name[wname.replace(" ", "")] = b
				var alias := str(b.get("alias", "")).strip_edges().to_lower()
				if not alias.is_empty():
					_major_bosses_by_name[alias] = b
					_major_bosses_by_name[alias.replace(" ", "")] = b

	# 4. Daily Activities
	var acts_raw: Variant = _load_json_file(DAILY_ACTIVITIES_PATH)
	if acts_raw is Array:
		for item: Variant in acts_raw:
			if item is Dictionary:
				var aname := str(item.get("name", "")).strip_edges().to_lower()
				if not aname.is_empty():
					_daily_activities[aname] = item

	# 5. Currencies
	var curr_raw: Variant = _load_json_file(CURRENCIES_PATH)
	if curr_raw is Array:
		_currencies_list = (curr_raw as Array).duplicate(true)
		for item: Variant in curr_raw:
			if item is Dictionary:
				var cid := int(item.get("id", -1))
				if cid >= 0:
					if not _currencies_by_id.has(cid):
						_currencies_by_id[cid] = []
					_currencies_by_id[cid].append(item)

	# 6. Objects
	var obj_raw: Variant = _load_json_file(OBJECTS_PATH)
	if obj_raw is Dictionary:
		_objects = obj_raw

	# 7. Companions (Mounts & Pets)
	var mounts_raw: Variant = _load_json_file(MOUNTS_PATH)
	if mounts_raw is Array:
		for item: Variant in mounts_raw:
			if item is Dictionary:
				var cid := int(item.get("id", item.get("card_id", -1)))
				if cid >= 0:
					_mounts[cid] = item

	var pets_raw: Variant = _load_json_file(PETS_PATH)
	if pets_raw is Array:
		for item: Variant in pets_raw:
			if item is Dictionary:
				var cid := int(item.get("id", item.get("card_id", -1)))
				if cid >= 0:
					_pets[cid] = item

	# 8. Artifacts
	var arts_raw: Variant = _load_json_file(ARTIFACTS_PATH)
	if arts_raw is Array:
		for item: Variant in arts_raw:
			if item is Dictionary:
				var cid := int(item.get("id", item.get("card_id", -1)))
				if cid >= 0:
					_artifacts[cid] = item

	# 9. Rules and Sub-systems
	var c_data: Variant = _load_json_file(CLAN_PATH)
	if c_data is Dictionary:
		_clan_data = c_data
	var a_data: Variant = _load_json_file(ARENA_PATH)
	if a_data is Dictionary:
		_arena_data = a_data
	var v_data: Variant = _load_json_file(VIKING_PATH)
	if v_data is Dictionary:
		_viking_data = v_data
	var fw_data: Variant = _load_json_file(FINAL_WAR_PATH)
	if fw_data is Dictionary:
		_final_war_data = fw_data
	var vip_raw: Variant = _load_json_file(VIP_PATH)
	if vip_raw is Dictionary:
		_vip_data = vip_raw

	_load_items()
	_load_collections()
	_load_game_events()
	_load_season_events()
	_load_leaderboards()
	_load_skins()
	_load_cosmetics()


## New catalogs preserve raw fields/order, including unavailable records and nulls.
## Buckets prevent future duplicate IDs from silently overwriting definitions.
static func _index_rows(raw: Variant, rows: Array, index: Dictionary, label: String) -> void:
	if not raw is Array:
		push_error("[ThsContentDatabase] Expected array: %s" % label)
		return
	for row: Variant in raw:
		if not row is Dictionary or not _valid_row_id(row.get("id")):
			push_error("[ThsContentDatabase] Invalid row ID: %s" % label)
			continue
		if label == SEASON_EVENTS_PATH:
			var reward_ids: Variant = row.get("itemRewardIds")
			var reward_rarities: Variant = row.get("itemRewardRareTypes")
			if not reward_ids is Array or not reward_rarities is Array or reward_ids.size() != reward_rarities.size():
				push_error("[ThsContentDatabase] Invalid parallel season rewards: %s" % str(row["id"]))
				continue
		var id := int(row["id"])
		rows.append(row)
		if not index.has(id):
			index[id] = []
		else:
			push_warning("[ThsContentDatabase] Duplicate ID %d: %s" % [id, label])
		index[id].append(row)


static func _valid_row_id(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) >= 0.0 and float(value) == float(int(value))


static func _unique_row(index: Dictionary, id: int) -> Dictionary:
	var bucket: Array = index.get(id, [])
	if bucket.size() > 1:
		push_error("[ThsContentDatabase] Ambiguous catalog ID %d (%d records)" % [id, bucket.size()])
	return (bucket[0] as Dictionary).duplicate(true) if bucket.size() == 1 else {}


static func _filter_rows(rows: Array, field: String, value: int) -> Array:
	var matches: Array = []
	for row: Dictionary in rows:
		if row.has(field) and row[field] != null and int(row[field]) == value:
			matches.append(row)
	return matches.duplicate(true)


static func _load_items() -> void:
	_index_rows(_load_json_file(ITEMS_PATH), _items_list, _items_by_id, ITEMS_PATH)

static func _load_collections() -> void:
	_index_rows(_load_json_file(COLLECTIONS_PATH), _collections_list, _collections_by_id, COLLECTIONS_PATH)

static func _load_game_events() -> void:
	_index_rows(_load_json_file(GAME_EVENTS_PATH), _game_events_list, _game_events_by_id, GAME_EVENTS_PATH)

static func _load_season_events() -> void:
	_index_rows(_load_json_file(SEASON_EVENTS_PATH), _season_events_list, _season_events_by_id, SEASON_EVENTS_PATH)

static func _load_leaderboards() -> void:
	_index_rows(_load_json_file(LEADERBOARDS_PATH), _leaderboards_list, _leaderboards_by_id, LEADERBOARDS_PATH)


static func _load_sections(path: String, sections: Array, index: Dictionary) -> Dictionary:
	var raw: Variant = _load_json_file(path)
	if not raw is Dictionary:
		push_error("[ThsContentDatabase] Expected dictionary: %s" % path)
		return {}
	for section: String in sections:
		if not raw.get(section) is Array:
			push_error("[ThsContentDatabase] Expected section array: %s/%s" % [path, section])
			return {}
	var data: Dictionary = raw.duplicate(true)
	for section: String in sections:
		var rows: Array = []
		var buckets: Dictionary = {}
		_index_rows(raw[section], rows, buckets, path + "/" + section)
		data[section] = rows
		index[section] = buckets
	return data


static func _load_skins() -> void:
	_skins_data = _load_sections(SKINS_PATH, ["body", "eyes", "face_hair", "hair"], _skins_by_section)

static func _load_cosmetics() -> void:
	_cosmetics_data = _load_sections(COSMETICS_PATH, ["avatar_frames", "emojis"], _cosmetics_by_section)


# === Query API ===

static func get_ingredient(card_id: int) -> Dictionary:
	ensure_loaded()
	return (_ingredients.get(card_id, {}) as Dictionary).duplicate(true)

static func get_all_ingredients() -> Array:
	ensure_loaded()
	return _ingredients.values().duplicate(true)

static func get_mob(name_or_alias: String) -> Dictionary:
	ensure_loaded()
	return (_mobs_by_name.get(name_or_alias.strip_edges().to_lower(), {}) as Dictionary).duplicate(true)

static func get_mob_by_card_id(card_id: int) -> Dictionary:
	ensure_loaded()
	return (_mobs.get(card_id, {}) as Dictionary).duplicate(true)

static func get_all_mobs() -> Array:
	ensure_loaded()
	return _mobs.values().duplicate(true)

static func get_major_boss(name_or_alias: String) -> Dictionary:
	ensure_loaded()
	var q := name_or_alias.strip_edges().to_lower()
	if _major_bosses_by_name.has(q):
		return (_major_bosses_by_name[q] as Dictionary).duplicate(true)
	var q_no_spaces := q.replace(" ", "")
	if _major_bosses_by_name.has(q_no_spaces):
		return (_major_bosses_by_name[q_no_spaces] as Dictionary).duplicate(true)
	return {}

static func get_all_major_bosses() -> Array:
	ensure_loaded()
	return (_bosses.get("major_bosses", []) as Array).duplicate(true)

static func get_all_boss_cards() -> Array:
	ensure_loaded()
	return (_bosses.get("all_boss_cards", []) as Array).duplicate(true)

static func get_boss_cards_count() -> int:
	ensure_loaded()
	return int(_bosses.get("all_boss_cards_count", (_bosses.get("all_boss_cards", []) as Array).size()))

static func get_daily_activity(name: String) -> Dictionary:
	ensure_loaded()
	return (_daily_activities.get(name.strip_edges().to_lower(), {}) as Dictionary).duplicate(true)

static func get_all_daily_activities() -> Array:
	ensure_loaded()
	return _daily_activities.values().duplicate(true)

## Returns all currency definitions sharing this ID (preserves duplicate source IDs).
static func get_currencies_by_id(id: int) -> Array:
	ensure_loaded()
	return (_currencies_by_id.get(id, []) as Array).duplicate(true)

## Resolves a single currency definition. If multiple records share the ID,
## a discriminator name is strictly required to prevent silent data loss.
static func get_currency(id: int, discriminator_name: String = "") -> Dictionary:
	ensure_loaded()
	var list: Array = _currencies_by_id.get(id, [])
	if list.is_empty():
		return {}
	if list.size() == 1:
		return (list[0] as Dictionary).duplicate(true)

	if not discriminator_name.strip_edges().is_empty():
		var target := discriminator_name.strip_edges().to_lower()
		for c_var: Variant in list:
			var c := c_var as Dictionary
			var cname := str(c.get("name", "")).strip_edges().to_lower()
			if cname == target or cname.replace(" ", "") == target.replace(" ", ""):
				return c.duplicate(true)
		push_warning("[ThsContentDatabase] Currency ID %d has %d entries, but none matched discriminator '%s'" % [id, list.size(), discriminator_name])
		return {}

	push_error("[ThsContentDatabase] Currency ID %d is ambiguous (%d records). A name discriminator is required." % [id, list.size()])
	return {}

static func get_all_currencies() -> Array:
	ensure_loaded()
	return _currencies_list.duplicate(true)

## Helper forwarding to ThsBoxResolver.get_boxes_by_id
static func get_boxes_by_id(box_id: int) -> Array:
	return ThsBoxResolver.get_boxes_by_id(box_id)

static func get_mount(card_id: int) -> Dictionary:
	ensure_loaded()
	return (_mounts.get(card_id, {}) as Dictionary).duplicate(true)

static func get_all_mounts() -> Array:
	ensure_loaded()
	return _mounts.values().duplicate(true)

static func get_pet(card_id: int) -> Dictionary:
	ensure_loaded()
	return (_pets.get(card_id, {}) as Dictionary).duplicate(true)

static func get_all_pets() -> Array:
	ensure_loaded()
	return _pets.values().duplicate(true)

static func get_artifact(card_id: int) -> Dictionary:
	ensure_loaded()
	return (_artifacts.get(card_id, {}) as Dictionary).duplicate(true)

static func get_all_artifacts() -> Array:
	ensure_loaded()
	return _artifacts.values().duplicate(true)

static func get_objects_data() -> Dictionary:
	ensure_loaded()
	return _objects.duplicate(true)

static func get_clan_rules() -> Dictionary:
	ensure_loaded()
	return _clan_data.duplicate(true)

static func get_arena_rules() -> Dictionary:
	ensure_loaded()
	return _arena_data.duplicate(true)

static func get_viking_data() -> Dictionary:
	ensure_loaded()
	return _viking_data.duplicate(true)

static func get_final_war_data() -> Dictionary:
	ensure_loaded()
	return _final_war_data.duplicate(true)

static func get_vip_data() -> Dictionary:
	ensure_loaded()
	return _vip_data.duplicate(true)


static func get_item(item_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_items_by_id, item_id)

static func get_all_items() -> Array:
	ensure_loaded()
	return _items_list.duplicate(true)

static func get_items_by_type(item_type: int) -> Array:
	ensure_loaded()
	return _filter_rows(_items_list, "item_type", item_type)

static func get_collection(collection_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_collections_by_id, collection_id)

static func get_all_collections() -> Array:
	ensure_loaded()
	return _collections_list.duplicate(true)

static func get_collections_by_equipment_type(equipment_type: int) -> Array:
	ensure_loaded()
	return _filter_rows(_collections_list, "equipmentType", equipment_type)

static func get_game_event(event_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_game_events_by_id, event_id)

static func get_all_game_events() -> Array:
	ensure_loaded()
	return _game_events_list.duplicate(true)

static func get_game_events_by_game_event_id(game_event_id: int) -> Array:
	ensure_loaded()
	return _filter_rows(_game_events_list, "gameEventId", game_event_id)

static func get_season_event(event_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_season_events_by_id, event_id)

static func get_all_season_events() -> Array:
	ensure_loaded()
	return _season_events_list.duplicate(true)

static func get_season_events_by_type(season_event_type: int) -> Array:
	ensure_loaded()
	return _filter_rows(_season_events_list, "seasonEventType", season_event_type)

static func get_leaderboard(leaderboard_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_leaderboards_by_id, leaderboard_id)

static func get_all_leaderboards() -> Array:
	ensure_loaded()
	return _leaderboards_list.duplicate(true)

static func get_leaderboards_by_type(leaderboard_type: int) -> Array:
	ensure_loaded()
	return _filter_rows(_leaderboards_list, "leaderboardType", leaderboard_type)

static func get_skins_data() -> Dictionary:
	ensure_loaded()
	return _skins_data.duplicate(true)

static func get_skins(section: String) -> Array:
	ensure_loaded()
	return (_skins_data.get(section, []) as Array).duplicate(true) if _skins_by_section.has(section) else []

static func get_skin(section: String, card_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_skins_by_section.get(section, {}), card_id)

static func get_cosmetics_data() -> Dictionary:
	ensure_loaded()
	return _cosmetics_data.duplicate(true)

static func get_cosmetics(section: String) -> Array:
	ensure_loaded()
	return (_cosmetics_data.get(section, []) as Array).duplicate(true) if _cosmetics_by_section.has(section) else []

static func get_cosmetic(section: String, card_id: int) -> Dictionary:
	ensure_loaded()
	return _unique_row(_cosmetics_by_section.get(section, {}), card_id)

static func get_box(box_id: int, discriminator_rare_type: int = -1) -> Dictionary:
	return ThsBoxResolver.get_box(box_id, discriminator_rare_type).duplicate(true)

static func get_all_boxes() -> Array:
	return ThsBoxResolver.get_all_boxes().duplicate(true)

static func get_card(card_id: int) -> Dictionary:
	return ThsCardDatabase.get_card(card_id).duplicate(true)

static func get_quest(quest_id: int) -> Dictionary:
	return ThsQuestDatabase.get_quest(quest_id).duplicate(true)

static func get_quest_ids_by_category(category: int) -> Array:
	return ThsQuestDatabase.get_quests_by_category(category).duplicate(true)

static func get_quest_ids_by_type(quest_type: int) -> Array:
	return ThsQuestDatabase.get_quests_by_type(quest_type).duplicate(true)

static func get_title(title_id: int) -> Dictionary:
	return ThsTitleDatabase.get_title(title_id).duplicate(true)

static func get_all_titles() -> Array:
	return ThsTitleDatabase.get_all_titles().duplicate(true)

static func get_world_block(block_index: int) -> Dictionary:
	ensure_loaded()
	var matches: Array = _filter_rows(_objects.get("square_blocks", []), "block_index", block_index)
	return matches[0] if matches.size() == 1 else {}

static func get_clan_entities(section: String) -> Array:
	ensure_loaded()
	return (_clan_data.get(section, []) as Array).duplicate(true) if section in ["buildings", "siege_units", "traps"] else []

static func get_clan_entity(section: String, name: String) -> Dictionary:
	return _entity_by_name(get_clan_entities(section), name, false)

static func get_viking_entities(section: String) -> Array:
	ensure_loaded()
	return (_viking_data.get(section, []) as Array).duplicate(true) if section in ["buildings", "units", "all_entities"] else []

static func get_viking_entity(section: String, name: String) -> Dictionary:
	return _entity_by_name(get_viking_entities(section), name, true)

static func _entity_by_name(rows: Array, name: String, match_full_name: bool) -> Dictionary:
	var matches: Array = []
	var target := name.strip_edges().to_lower()
	if target.is_empty():
		return {}
	for row: Dictionary in rows:
		if str(row.get("name", "")).strip_edges().to_lower() == target or (match_full_name and str(row.get("full_name", "")).strip_edges().to_lower() == target):
			matches.append(row)
	return (matches[0] as Dictionary).duplicate(true) if matches.size() == 1 else {}

static func get_arena_event_schedules(event: String = "") -> Array:
	ensure_loaded()
	var rows: Array = _arena_data.get("event_schedules", [])
	var target := event.strip_edges().to_lower()
	if target.is_empty():
		return rows.duplicate(true)
	var matches: Array = []
	for row: Dictionary in rows:
		if str(row.get("event", "")).strip_edges().to_lower() == target:
			matches.append(row)
	return matches.duplicate(true)
