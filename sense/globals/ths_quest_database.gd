class_name ThsQuestDatabase
extends RefCounted
## Authentic Quest Database for Treasure Hunter Survival.
## Sourced from Quest.json containing 429 named quests, objectives, and box rewards.

const QUESTS_DATA_PATH := "res://data/quests/ths_quests.json"

static var _quests: Dictionary = {}  # id -> quest Dictionary
static var _by_category: Dictionary = {}  # category -> Array of quest ids
static var _by_type: Dictionary = {}  # type -> Array of quest ids


static func _ensure() -> void:
	if not _quests.is_empty():
		return
	if not FileAccess.file_exists(QUESTS_DATA_PATH):
		push_warning("[ThsQuestDatabase] File not found: %s" % QUESTS_DATA_PATH)
		return
	var text := FileAccess.get_file_as_string(QUESTS_DATA_PATH)
	var parsed: Variant = JSON.parse_string(text)
	if not parsed is Array:
		push_error("[ThsQuestDatabase] Failed to parse JSON from %s" % QUESTS_DATA_PATH)
		return
	for item: Variant in parsed:
		if not item is Dictionary:
			continue
		var quest := item as Dictionary
		var qid := int(quest.get("id", -1))
		if qid < 0:
			continue
		_quests[qid] = quest
		var cat := int(quest.get("category", 0))
		if not _by_category.has(cat):
			_by_category[cat] = []
		_by_category[cat].append(qid)

		var qtype := int(quest.get("type", 0))
		if not _by_type.has(qtype):
			_by_type[qtype] = []
		_by_type[qtype].append(qid)


static func get_quest(quest_id: int) -> Dictionary:
	_ensure()
	return (_quests.get(quest_id, {}) as Dictionary).duplicate(true)


static func has_quest(quest_id: int) -> bool:
	_ensure()
	return _quests.has(quest_id)


static func get_quests_by_category(category: int) -> Array:
	_ensure()
	return (_by_category.get(category, []) as Array).duplicate()


static func get_quests_by_type(quest_type: int) -> Array:
	_ensure()
	return (_by_type.get(quest_type, []) as Array).duplicate()


static func get_quest_count() -> int:
	_ensure()
	return _quests.size()

