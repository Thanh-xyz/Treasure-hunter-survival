class_name ThsLeaderboardsProgressionService
extends RefCounted
## Read-only progression facade. Ranking is local ordinal ordering, NOT a THS
## reward formula. Quest evaluation consumes host-verified objective counters;
## it neither matches gameplay events nor grants rewards or persists completion.

const LEADERBOARDS_PATH := "res://data/leaderboards/ths_leaderboards.json"
const TITLES_PATH := "res://data/titles/ths_titles.json"
const QUESTS_PATH := "res://data/quests/ths_quests.json"
static var _quests: Array = []
static var _quests_loaded := false

static func _number(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(value)

static func _id(value: Variant) -> bool:
	return _number(value) and value >= 0 and value < 9223372036854775807 and value == int(value)

static func get_leaderboard_items() -> Array:
	return ThsContentDatabase.get_all_leaderboards().duplicate(true)

static func get_leaderboard_item(item_id: Variant) -> Dictionary:
	return ThsContentDatabase.get_leaderboard(int(item_id)).duplicate(true) if _id(item_id) else {}

static func get_available_leaderboard_items() -> Array:
	var result: Array = []
	for row: Dictionary in get_leaderboard_items():
		if row.get("isAvailable") == true:
			result.append(row)
	return result

static func resolve_localized_name(entry: Dictionary, lang_index: int = 0) -> String:
	var languages: Variant = entry.get("languageItem")
	if languages is Array:
		for index: int in [lang_index, 0]:
			if index >= 0 and index < languages.size() and languages[index] is Dictionary:
				var value: Variant = languages[index].get("Name")
				if value is String and not value.strip_edges().is_empty():
					return value
	var fallback: Variant = entry.get("name", "")
	return fallback if fallback is String else ""

## Finite numeric scores only (no string coercion); malformed rows are omitted.
## IDs: finite numbers sort numerically before strings (lexical), then missing/
## unsupported IDs. Equal score+ID preserves input order. Ranks are 1,2,3 even
## on ties; no inferred rank cutoffs, eligibility or rewards.
static func rank_entries(entries: Array, score_key: String = "score", id_key: String = "id") -> Array:
	var decorated: Array = []
	for i: int in range(entries.size()):
		var row: Variant = entries[i]
		if row is Dictionary and _number(row.get(score_key)):
			decorated.append({"row": row.duplicate(true), "index": i})
	decorated.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var x: Dictionary = a.row
		var y: Dictionary = b.row
		if x[score_key] != y[score_key]:
			return x[score_key] > y[score_key]
		var xid: Variant = x.get(id_key)
		var yid: Variant = y.get(id_key)
		var xt := 0 if _number(xid) else (1 if xid is String else 2)
		var yt := 0 if _number(yid) else (1 if yid is String else 2)
		if xt != yt:
			return xt < yt
		if xt < 2 and xid != yid:
			return xid < yid
		return a.index < b.index)
	var result: Array = []
	for i: int in range(decorated.size()):
		var row: Dictionary = decorated[i].row
		row["rank"] = i + 1
		result.append(row)
	return result

static func get_all_titles() -> Array:
	return ThsTitleDatabase.get_all_titles().duplicate(true)

static func get_title(title_id: Variant) -> Dictionary:
	return ThsTitleDatabase.get_title(int(title_id)).duplicate(true) if _id(title_id) else {}

## Titles have no category field: this API groups by source rare_type.
static func get_titles_by_category(category: Variant) -> Array:
	var result: Array = []
	if not _id(category):
		return result
	for row: Dictionary in get_all_titles():
		if row.get("rare_type") == category:
			result.append(row)
	return result

static func get_all_quests() -> Array:
	# QuestDatabase exposes lookup/count but no enumeration. Keep source order,
	# including placeholder quests; never assume contiguous IDs for enumeration.
	if not _quests_loaded:
		var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(QUESTS_PATH))
		if raw is Array:
			_quests = raw.duplicate(true)
		_quests_loaded = true
	return _quests.duplicate(true)

static func get_quest(quest_id: Variant) -> Dictionary:
	return ThsQuestDatabase.get_quest(int(quest_id)).duplicate(true) if _id(quest_id) else {}

## Input: count (finite >=0 verified objective counter), optional level_index
## (zero-based; required for multi-level quests), target_count (required when
## min_num != max_num; assigned by caller within source bounds). Stat objectives
## are deliberately unresolved: source ranges do not publish assigned rolls.
## ready/complete are identical threshold predicates, NOT persisted/claimed state.
static func evaluate_quest_progress(quest_id: Variant, current_progress: Dictionary) -> Dictionary:
	var quest := get_quest(quest_id)
	var result := {"quest_id": quest.get("id"), "ready": null, "complete": null,
		"reason": "unknown_quest", "requirement": {}, "target_count": null,
		"count": null, "reward_box_id": quest.get("box_id"),
		"metadata": {"source": QUESTS_PATH, "grants_rewards": false,
			"objective_counter_must_be_verified": true}}
	if quest.is_empty():
		return result
	var levels: Array = quest.get("levels", [])
	result.reason = "requirements_absent"
	if levels.is_empty():
		return result
	var index: Variant = current_progress.get("level_index", 0 if levels.size() == 1 else null)
	result.reason = "level_index_required_or_invalid"
	if not _id(index) or index >= levels.size():
		return result
	var requirement: Dictionary = levels[int(index)].duplicate(true)
	result.requirement = requirement
	result.reason = "stat_objective_unresolved"
	if not requirement.get("stats", []).is_empty():
		return result
	var minimum: Variant = requirement.get("min_num")
	var maximum: Variant = requirement.get("max_num")
	result.reason = "requirements_absent"
	if not _number(minimum) or not _number(maximum) or minimum < 0 or maximum < minimum:
		return result
	var target: Variant = current_progress.get("target_count", minimum if minimum == maximum else null)
	result.reason = "target_count_required_or_invalid"
	if not _number(target) or target < minimum or target > maximum:
		return result
	result.target_count = target
	var count: Variant = current_progress.get("count")
	result.reason = "count_required_or_invalid"
	if not _number(count) or count < 0:
		return result
	result.count = count
	result.ready = count >= target
	result.complete = result.ready
	result.reason = "threshold_met" if result.ready else "in_progress"
	return result

static func get_progression_summary() -> Dictionary:
	return {"leaderboard_items": get_leaderboard_items().size(),
		"available_leaderboard_items": get_available_leaderboard_items().size(),
		"titles": get_all_titles().size(), "quests": get_all_quests().size(),
		"sources": {"leaderboards": LEADERBOARDS_PATH, "titles": TITLES_PATH, "quests": QUESTS_PATH},
		"metadata": {"title_grouping_field": "rare_type", "ranking_policy": "local_ordinal",
			"reward_formula": null, "rank_cutoffs": null, "grants_rewards": false}}
