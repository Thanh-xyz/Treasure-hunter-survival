extends Node

const Rules = preload("res://sense/systems/progression/ths_leaderboards_progression_service.gd")
var checks := 0
var failures := 0

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func _read(path: String) -> Array:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _ready() -> void:
	var boards := _read(Rules.LEADERBOARDS_PATH)
	var titles := _read(Rules.TITLES_PATH)
	var quests := _read(Rules.QUESTS_PATH)
	_check(boards.size() == 44 and titles.size() == 149 and quests.size() == 567, "exact source counts")
	_check(Rules.get_leaderboard_items() == boards, "all boards exact source order")
	_check(Rules.get_all_titles() == titles, "all titles exact source order")
	_check(Rules.get_all_quests() == quests, "all quests including placeholders")
	var available: Array = []
	for row: Dictionary in boards:
		_check(Rules.get_leaderboard_item(row.id) == row, "exact board")
		if row.isAvailable:
			available.append(row)
		var copy := Rules.get_leaderboard_item(row.id)
		copy.languageItem[0].Name = "changed"
		copy.rewardDataConfigs.clear()
		_check(Rules.get_leaderboard_item(row.id) == row, "board nested copy")
	_check(Rules.get_available_leaderboard_items() == available, "availability exact")
	for row: Dictionary in titles:
		_check(Rules.get_title(row.id) == row, "exact title")
		var copy := Rules.get_title(row.id)
		copy.stats.append({"fake": 1})
		_check(Rules.get_title(row.id) == row, "title nested copy protects database")
	_check(Rules.get_titles_by_category(0) == titles, "rare_type grouping (not invented category)")
	_check(Rules.get_titles_by_category(1).is_empty(), "no fabricated rarity")
	for row: Dictionary in quests:
		_check(Rules.get_quest(row.id) == row, "exact quest")
		var copy := Rules.get_quest(row.id)
		copy.levels.append({"fake": 1})
		_check(Rules.get_quest(row.id) == row, "quest nested copy")
		if row.levels.is_empty():
			_check(Rules.evaluate_quest_progress(row.id, {"count": 999}).ready == null, "placeholder never completes")
		else:
			if row.levels.size() > 1:
				_check(Rules.evaluate_quest_progress(row.id, {"count": 999}).reason == "level_index_required_or_invalid", "multi-level requires selection")
			for index: int in range(row.levels.size()):
				var requirement: Dictionary = row.levels[index]
				var progress := {"level_index": index, "count": requirement.max_num, "target_count": requirement.max_num}
				var before := progress.duplicate(true)
				var result := Rules.evaluate_quest_progress(row.id, progress)
				_check(result.requirement == requirement and result.reward_box_id == row.box_id, "exact requirements and reward reference")
				_check(progress == before, "evaluation input immutable")
				if not requirement.stats.is_empty():
					_check(result.ready == null and result.reason == "stat_objective_unresolved", "no invented stat rolls")
				else:
					_check(result.ready == true and result.complete == true, "inclusive assigned threshold")
					progress.count = requirement.max_num + 1
					_check(Rules.evaluate_quest_progress(row.id, progress).ready == true, "above threshold")
					if requirement.max_num > 0:
						progress.count = requirement.max_num - 0.5
						_check(Rules.evaluate_quest_progress(row.id, progress).ready == false, "below threshold")
					if requirement.min_num != requirement.max_num:
						progress.erase("target_count")
						_check(Rules.evaluate_quest_progress(row.id, progress).ready == null, "range requires assigned target")
				result.requirement.box_ids.clear()
				_check(Rules.get_quest(row.id) == row, "evaluation requirement detached")
	for invalid: Variant in [-1, 0.5, "1", "", true, null, [], {}, INF, -INF, NAN, 1e30, 999999]:
		_check(Rules.get_leaderboard_item(invalid).is_empty(), "invalid board ID")
		_check(Rules.get_title(invalid).is_empty(), "invalid title ID")
		_check(Rules.get_quest(invalid).is_empty(), "invalid quest ID")
		_check(Rules.get_titles_by_category(invalid).is_empty(), "invalid title group")
		_check(Rules.evaluate_quest_progress(invalid, {}).reason == "unknown_quest", "unknown evaluation")
	_test_names()
	_test_ranking()
	_test_invalid_progress(quests)
	var copy := Rules.get_leaderboard_items()
	copy[0].cost.append(123)
	copy = Rules.get_available_leaderboard_items()
	copy[0].languageItem.clear()
	copy = Rules.get_all_titles()
	copy[0].stats.append(123)
	copy = Rules.get_titles_by_category(0)
	copy[0].stats.append(456)
	copy = Rules.get_all_quests()
	copy[0].levels.append(123)
	_check(Rules.get_leaderboard_items() == boards and Rules.get_available_leaderboard_items() == available, "catalog board isolation")
	_check(Rules.get_all_titles() == titles and Rules.get_all_quests() == quests, "catalog progression isolation")
	var summary := Rules.get_progression_summary()
	_check(summary.leaderboard_items == 44 and summary.titles == 149 and summary.quests == 567, "manifest counts")
	_check(summary.available_leaderboard_items == available.size(), "manifest availability count")
	_check(summary.sources == {"leaderboards": Rules.LEADERBOARDS_PATH, "titles": Rules.TITLES_PATH, "quests": Rules.QUESTS_PATH}, "provenance exact")
	_check(summary.metadata.reward_formula == null and summary.metadata.rank_cutoffs == null, "no fabricated formulas")
	summary.sources.clear()
	_check(Rules.get_progression_summary().sources.size() == 3, "summary detached")
	print("ThsLeaderboardsProgressionTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _test_names() -> void:
	var board := Rules.get_leaderboard_item(1)
	_check(Rules.resolve_localized_name(board) == "Top Player Event - End Season", "English")
	_check(Rules.resolve_localized_name(board, 35) == "Xếp Hạng Người Chơi Sự Kiện - Cuối mùa", "Vietnamese")
	for index: int in [-1, 1, 999]:
		_check(Rules.resolve_localized_name(board, index) == Rules.resolve_localized_name(board), "English fallback")
	for bad: Variant in [null, {}, "bad", 5, [null], [{"Name": 42}], [{"Name": " "}]]:
		_check(Rules.resolve_localized_name({"languageItem": bad}) == "", "safe malformed language")
	_check(Rules.resolve_localized_name({"name": "Default", "languageItem": []}) == "Default", "default name fallback")
	_check(Rules.resolve_localized_name({"name": null}) == "", "null name safe")

func _test_ranking() -> void:
	var entries: Array = [{"id": 10, "score": 5}, {"id": 2, "score": 5, "nested": [1]}, {"id": "a", "score": 5}, {"id": 1, "score": -1}, {"id": 0, "score": 6}]
	var before := entries.duplicate(true)
	var ranked := Rules.rank_entries(entries)
	_check(ranked.map(func(row: Dictionary): return row.id) == [0, 2, 10, "a", 1], "descending score, numeric/lexical ascending ID")
	_check(ranked.map(func(row: Dictionary): return row.rank) == [1, 2, 3, 4, 5], "ordinal tie policy")
	_check(entries == before, "ranking input unchanged")
	ranked[1].nested.append(9)
	_check(entries == before, "ranking deep copy")
	_check(Rules.rank_entries([]).is_empty(), "empty ranking")
	_check(Rules.rank_entries([null, [], {}, {"score": "5"}, {"score": NAN}, {"score": INF}, {"score": true}]).is_empty(), "malformed score omitted")
	ranked = Rules.rank_entries([{"points": 2.5, "who": "z"}, {"points": 2.5, "who": "a"}], "points", "who")
	_check(ranked[0].who == "a" and ranked[1].rank == 2, "custom keys and float scores")
	ranked = Rules.rank_entries([{"score": 0, "tag": "first"}, {"score": 0, "tag": "second"}, {"score": 0, "id": "z"}, {"score": 0, "id": "a"}])
	_check(ranked[0].id == "a" and ranked[1].id == "z" and ranked[2].tag == "first" and ranked[3].tag == "second", "lexical IDs, missing IDs stable")
	ranked = Rules.rank_entries([{"id": 1, "score": 1, "tag": "first"}, {"id": 1, "score": 1, "tag": "second"}])
	_check(ranked[0].tag == "first" and ranked[1].tag == "second", "duplicate ID stable")

func _test_invalid_progress(quests: Array) -> void:
	var fixed: Dictionary = {}
	var ranged: Dictionary = {}
	for row: Dictionary in quests:
		if row.levels.size() == 1 and row.levels[0].stats.is_empty():
			if row.levels[0].min_num == row.levels[0].max_num:
				fixed = row
			else:
				ranged = row
	for value: Variant in [null, -1, true, "1", [], {}, INF, NAN]:
		_check(Rules.evaluate_quest_progress(fixed.id, {"count": value}).ready == null, "invalid counter")
		_check(Rules.evaluate_quest_progress(ranged.id, {"count": 999, "target_count": value}).ready == null, "invalid assigned target")
	for value: Variant in [null, -1, 0.5, 1, true, "0", INF, NAN, []]:
		_check(Rules.evaluate_quest_progress(fixed.id, {"count": 999, "level_index": value}).ready == null, "invalid level")
	_check(Rules.evaluate_quest_progress(fixed.id, {}).reason == "count_required_or_invalid", "missing counter unknown")
	_check(Rules.evaluate_quest_progress(ranged.id, {"count": 999, "target_count": ranged.levels[0].max_num + 1}).ready == null, "target above bounds")
	_check(Rules.evaluate_quest_progress(ranged.id, {"count": 999, "target_count": ranged.levels[0].min_num - 1}).ready == null, "target below bounds")
