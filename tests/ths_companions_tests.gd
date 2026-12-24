extends Node
const Service = preload("res://sense/systems/companions/ths_companions_service.gd")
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
	_stats()
	_progress()
	_invalid()
	_isolation()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "save/LAN v8 unchanged")
	print("ThsCompanions: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _catalogs() -> void:
	for kind: String in ["mounts", "pets"]:
		var source: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/companions/ths_%s.json" % kind))
		var rows := Service.get_all_mounts() if kind == "mounts" else Service.get_all_pets()
		check(rows.size() == (84 if kind == "mounts" else 124), "exact catalog count")
		check(rows == source, "exact source schema, values and order")
		for row: Dictionary in source:
			check((Service.get_mount(row.id) if kind == "mounts" else Service.get_pet(row.id)) == row, "every ID exact lookup")
			check(row.rare_type == 0, "source rarity retained, not inferred")
		check((Service.get_mounts_by_rarity(0) if kind == "mounts" else Service.get_pets_by_rarity(0)) == source, "rarity partition exact")
		check((Service.get_mounts_by_rarity(1) if kind == "mounts" else Service.get_pets_by_rarity(1)).is_empty(), "absent rarity")
	check(Service.get_mount(38).is_empty() and Service.get_pet(43).is_empty(), "no cross-kind fallback")

func _stats() -> void:
	var stats: Array = Service.compute_companion_stats(43, 38).stats
	check(stats == [
		{"statType": 0.0, "statDataType": 0.0, "statValueType": 0.0, "minValue": 40.0, "maxValue": 500.0, "value": 0.0},
		{"statType": 1.0, "statDataType": 0.0, "statValueType": 0.0, "minValue": 2.0, "maxValue": 15.0, "value": 0.0},
		{"statType": 2.0, "statDataType": 0.0, "statValueType": 0.0, "minValue": 0.55, "maxValue": 2.75, "value": 0.0}], "exact combined ranges; zero actual values remain zero")
	check(Service.compute_companion_stats(null, null) == {"stats": []}, "explicit empty slots")
	for mount: Dictionary in Service.get_all_mounts():
		check(Service.compute_companion_stats(mount.id, null).stats == mount.stats, "every mount alone exact")
		for pet: Dictionary in Service.get_all_pets():
			var combined: Array = Service.compute_companion_stats(mount.id, pet.id).stats
			# Independent per-tuple oracle, including nonoverlapping and fractional stats.
			var expected: Dictionary = {}
			for stat: Dictionary in mount.stats + pet.stats:
				var key: Array = [stat.statType, stat.statDataType, stat.statValueType]
				if not expected.has(key):
					expected[key] = [0.0, 0.0, 0.0]
				for i: int in range(3):
					expected[key][i] += stat[["minValue", "maxValue", "value"][i]]
			check(combined.size() == expected.size(), "pair has only source stats")
			for stat: Dictionary in combined:
				check(expected[[stat.statType, stat.statDataType, stat.statValueType]] == [stat.minValue, stat.maxValue, stat.value], "pair exact sum by enum tuple")
	for pet: Dictionary in Service.get_all_pets():
		check(Service.compute_companion_stats(null, pet.id).stats == pet.stats, "every pet alone exact")

func _progress() -> void:
	var empty := Service.collection_progress([])
	check(empty.mounts.total == 84 and empty.pets.total == 124, "fixed source denominators")
	for summary: Dictionary in empty.values():
		check(summary.owned_count == 0 and summary.missing_count == summary.total and summary.fraction == 0.0 and not summary.complete, "empty collection")
	var ids: Array = []
	for row: Dictionary in Service.get_all_mounts() + Service.get_all_pets():
		ids.append(row.id)
	var all := Service.collection_progress(ids)
	for summary: Dictionary in all.values():
		check(summary.complete and summary.owned_count == summary.total and summary.fraction == 1.0 and summary.missing_ids.is_empty(), "full collection")
	ids.reverse()
	check(Service.collection_progress(ids) == all, "source-ordered summaries")
	var input := [43, 38.0, 43, 99999999]
	var before := input.duplicate(true)
	var partial := Service.collection_progress(input)
	check(partial.mounts.owned_ids == [43] and partial.pets.owned_ids == [38], "unique typed ownership")
	check(partial.mounts.missing_count == 83 and partial.pets.missing_count == 123, "partial counts")
	check(partial.mounts.fraction == 1.0 / 84 and partial.pets.fraction == 1.0 / 124, "partial fractions")
	check(input == before and partial == Service.collection_progress([38, 43]), "unknown ignored, input immutable")
	check(Service.collection_progress([99999999]) == empty, "unknown-only ownership")

func _invalid() -> void:
	for bad: Variant in [-1, 1.5, "43", true, null, NAN, INF, -INF, {}, [], 1e30]:
		check(Service.get_mount(bad).is_empty() and Service.get_pet(bad).is_empty(), "invalid lookup")
		check(Service.get_mounts_by_rarity(bad).is_empty() and Service.get_pets_by_rarity(bad).is_empty(), "invalid rarity")
		check(Service.collection_progress([bad]).is_empty(), "malformed ownership fails closed")
		if bad != null:
			check(Service.compute_companion_stats(bad, 38).is_empty() and Service.compute_companion_stats(43, bad).is_empty(), "invalid slot fails whole computation")
	for bad: Variant in [99999999, 0]:
		check(Service.get_mount(bad).is_empty() and Service.get_pet(bad).is_empty(), "unknown lookup")
		check(Service.compute_companion_stats(bad, 38).is_empty() and Service.compute_companion_stats(43, bad).is_empty(), "unknown slot")
	check(Service.compute_companion_stats(38, 43).is_empty(), "wrong-kind slots")
	for bad: Variant in [null, {}, "43", true, 43]:
		check(Service.collection_progress(bad).is_empty(), "ownership requires array")
	check(Service.get_mount(43.0) == Service.get_mount(43), "integral JSON ID accepted")

func _isolation() -> void:
	var lists := [Service.get_all_mounts, Service.get_all_pets,
		func() -> Array: return Service.get_mounts_by_rarity(0),
		func() -> Array: return Service.get_pets_by_rarity(0)]
	for query: Callable in lists:
		var baseline: Array = query.call()
		var copy: Array = query.call()
		copy[0].stats[0].minValue = -999
		copy[0].craft_outputs.clear()
		copy[0].id = -1
		copy.clear()
		check(query.call() == baseline, "list/filter nested deep-copy")
	var lookups := [func() -> Dictionary: return Service.get_mount(43),
		func() -> Dictionary: return Service.get_pet(38),
		func() -> Dictionary: return Service.compute_companion_stats(43, 38)]
	for query: Callable in lookups:
		var baseline: Dictionary = query.call()
		var copy: Dictionary = query.call()
		copy.stats[0].maxValue = -999
		copy.stats.clear()
		copy.clear()
		check(query.call() == baseline, "lookup/stats nested deep-copy")
	var progress := Service.collection_progress([43, 38])
	progress.mounts.owned_ids.clear()
	progress.pets.missing_ids.clear()
	check(Service.collection_progress([43, 38]).mounts.owned_ids == [43], "progress isolation")
