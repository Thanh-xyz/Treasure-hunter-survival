extends Node
const Service = preload("res://sense/systems/collections/ths_collections_artifacts_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	_catalogs()
	_progress()
	_invalid()
	_isolation()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "save/LAN v8 unchanged")
	print("CollectionsArtifacts: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _catalogs() -> void:
	var artifacts := Service.get_all_artifacts()
	check(artifacts.size() == 103 and artifacts == Content.get_all_artifacts(), "103 exact artifacts")
	var categories: Dictionary = {}
	for row: Dictionary in artifacts:
		check(Service.get_artifact(row.id) == row, "artifact lookup")
		categories[row.category] = true
	var total := 0
	for category: String in categories:
		for row: Dictionary in Service.get_artifacts_by_category(category):
			total += 1
			check(row.category == category, "category exact match")
	check(total == 103, "artifact category partition")
	var collections := Service.get_all_collections()
	check(collections.size() == 2159 and collections == Content.get_all_collections(), "2159 exact collections")
	for row: Dictionary in collections:
		check(Service.get_collection(row.id) == row, "collection lookup")
	var equipment := {23: 413, 24: 236, 25: 176, 33: 661, 34: 661, 35: 12}
	for kind: int in equipment:
		var filtered := Service.get_collections_by_equipment_type(kind)
		check(filtered.size() == equipment[kind], "equipment count")
		check(filtered == collections.filter(func(row: Dictionary) -> bool: return row.equipmentType == kind), "equipment partition order")
	var skin_counts := {"body": 112, "eyes": 146, "face_hair": 128, "hair": 250}
	total = 0
	for section: String in skin_counts:
		var rows := Service.get_skins(section)
		total += rows.size()
		check(rows.size() == skin_counts[section] and rows == Content.get_skins(section), "skin section exact")
		for row: Dictionary in rows:
			check(Service.get_skin(section, row.id) == row, "section-qualified skin lookup")
	check(total == 636, "636 skins")
	total = 0
	for section: String in ["avatar_frames", "emojis"]:
		var rows := Service.get_cosmetics(section)
		total += rows.size()
		check(rows.size() == (65 if section == "avatar_frames" else 16) and rows == Content.get_cosmetics(section), "cosmetic section exact")
		for row: Dictionary in rows:
			check(Service.get_cosmetic(section, row.id) == row, "cosmetic lookup")
	check(total == 81, "81 cosmetics")
	var boards := Service.get_all_leaderboards()
	check(boards.size() == 44 and boards == Content.get_all_leaderboards(), "44 exact leaderboards")
	check(not Service.get_leaderboard(0).isAvailable, "unavailable default retained")
	for row: Dictionary in boards:
		check(Service.get_leaderboard(row.id) == row, "leaderboard lookup")
	for kind: int in [0, 1, 2]:
		var rows := Service.get_leaderboards_by_type(kind)
		check(rows.size() == [1, 19, 24][kind], "leaderboard type count")
		check(rows == boards.filter(func(row: Dictionary) -> bool: return row.leaderboardType == kind), "leaderboard partition order")

func _progress() -> void:
	var empty := Service.collection_summary([])
	check(empty.total == 2159 and empty.unlocked_count == 0 and empty.missing_count == 2159 and empty.fraction == 0.0 and not empty.complete, "no ownership")
	var ids: Array = []
	for row: Dictionary in Service.get_all_collections():
		ids.append(int(row.id))
	var all := Service.collection_summary(ids)
	check(all.complete and all.unlocked_count == 2159 and all.fraction == 1.0 and all.missing_ids.is_empty(), "all owned")
	check(all.unlocked_ids == ids, "source order")
	var input := [ids[1], ids[0], ids[1], 99999999]
	var before := input.duplicate(true)
	var partial := Service.collection_summary(input)
	check(partial.unlocked_ids == ids.slice(0, 2) and partial.unlocked_count == 2 and partial.missing_count == 2157 and is_equal_approx(partial.fraction, 2.0 / 2159), "duplicate/unknown membership only")
	check(input == before and partial == Service.collection_summary([ids[0], ids[1]]), "input immutable/order independent")
	check(Service.collection_summary([99999999]) == empty, "unknown IDs ignored")
	check(Service.collection_summary([float(ids[0])]).unlocked_count == 1, "integral JSON IDs")
	var filtered := Service.collection_summary(ids, 35)
	check(filtered.total == 12 and filtered.complete, "filtered completion")
	var none := Service.collection_summary(ids, 99999999)
	check(none.total == 0 and none.fraction == 0.0 and not none.complete, "empty filter not complete")
	ids.reverse()
	check(Service.collection_summary(ids) == all, "full order deterministic")
	partial.unlocked_ids.clear()
	check(Service.collection_summary(input).unlocked_count == 2, "summary isolation")

func _invalid() -> void:
	for bad: Variant in [-1, 1.5, "0", true, null, NAN, INF, {}, [], 1e30]:
		check(Service.get_artifact(bad).is_empty() and Service.get_collection(bad).is_empty() and Service.get_leaderboard(bad).is_empty(), "invalid lookup rejected")
		check(Service.get_skin("hair", bad).is_empty() and Service.get_cosmetic("emojis", bad).is_empty(), "invalid section ID rejected")
		check(Service.get_collections_by_equipment_type(bad).is_empty() and Service.get_leaderboards_by_type(bad).is_empty(), "invalid filter rejected")
		check(Service.collection_summary([bad]).is_empty(), "malformed ownership fails closed")
		if bad != null:
			check(Service.collection_summary([], bad).is_empty(), "malformed summary filter")
	for bad: Variant in [null, {}, "382", true]:
		check(Service.collection_summary(bad).is_empty(), "ownership must be array")
	for section: String in ["", "Hair", " hair", "avatar_frames_count", "body_count", "provenance", "unknown"]:
		check(Service.get_skins(section).is_empty() and Service.get_skin(section, 0).is_empty(), "invalid skin section")
		check(Service.get_cosmetics(section).is_empty() and Service.get_cosmetic(section, 1192).is_empty(), "invalid cosmetic section")
	check(Service.get_skin("body", 0).is_empty() and not Service.get_skin("hair", 0).is_empty(), "no cross-section fallback")
	check(Service.get_cosmetic("emojis", 1192).is_empty(), "no cosmetic cross-section fallback")
	check(Service.get_artifact(99999999).is_empty() and Service.get_collection(99999999).is_empty() and Service.get_leaderboard(99999999).is_empty(), "unknown IDs")
	check(Service.get_artifacts_by_category("unknown").is_empty() and Service.get_leaderboards_by_type(99999999).is_empty(), "unknown filters")

func _isolation() -> void:
	var calls := [Service.get_all_artifacts, Service.get_all_collections, Service.get_all_leaderboards,
		func() -> Array: return Service.get_skins("hair"),
		func() -> Array: return Service.get_cosmetics("emojis"),
		func() -> Array: return Service.get_artifacts_by_category("Personal"),
		func() -> Array: return Service.get_collections_by_equipment_type(35),
		func() -> Array: return Service.get_leaderboards_by_type(2)]
	for query: Callable in calls:
		var baseline: Array = query.call()
		var copy: Array = query.call()
		var row: Dictionary = copy[0]
		# Mutate nested dictionaries/arrays as well as top-level containers.
		for key: Variant in row.keys():
			if row[key] is Array:
				row[key].append({"synthetic_test_mutation": true})
			elif row[key] is Dictionary:
				row[key]["synthetic_test_mutation"] = true
		row["id"] = -1
		copy.clear()
		check(query.call() == baseline, "list/filter nested deep-copy isolation")
	var lookups := [func() -> Dictionary: return Service.get_artifact(222),
		func() -> Dictionary: return Service.get_collection(382),
		func() -> Dictionary: return Service.get_skin("hair", 0),
		func() -> Dictionary: return Service.get_cosmetic("avatar_frames", 1192),
		func() -> Dictionary: return Service.get_leaderboard(1)]
	for query: Callable in lookups:
		var baseline: Dictionary = query.call()
		var copy: Dictionary = query.call()
		for key: Variant in copy.keys():
			if copy[key] is Array:
				copy[key].clear()
			elif copy[key] is Dictionary:
				copy[key].clear()
		copy.clear()
		check(query.call() == baseline, "lookup deep-copy isolation")
