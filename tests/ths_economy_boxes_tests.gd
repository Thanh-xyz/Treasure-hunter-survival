extends Node

const Service = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0


func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)


func source(kind: String) -> Array:
	return JSON.parse_string(FileAccess.get_file_as_string("res://data/%s/ths_%s.json" % [kind, kind]))


func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	_items()
	_currencies()
	_boxes()
	_quests()
	_titles()
	_isolation()
	_invalid()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "save and protocol v8")
	print("ThsEconomyBoxes: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)


func _items() -> void:
	var rows := source("items")
	check(rows.size() == 121 and Service.get_all_items() == rows, "121 exact items")
	var types: Dictionary = {}
	for row: Dictionary in rows:
		check(Service.get_item(row.id) == row, "every item exact")
		if not types.has(int(row.item_type)):
			types[int(row.item_type)] = []
		types[int(row.item_type)].append(row)
		var wallet: Dictionary = {}
		for cost: Dictionary in row.cost:
			wallet[int(cost.currency_id)] = float(wallet.get(int(cost.currency_id), 0.0)) + cost.value
		var before := wallet.duplicate(true)
		check(Service.can_afford_item(row.id, wallet) == not row.cost.is_empty(), "every exact price and empty-cost guard")
		check(wallet == before, "wallet not charged")
		for key: int in wallet:
			var short := wallet.duplicate(true)
			short[key] -= 0.01
			check(not Service.can_afford_item(row.id, short), "every cost component required")
	for key: int in types:
		check(Service.get_items_by_type(key) == types[key], "type exact partition")
	check(Service.get_items_by_type(-1).is_empty() and Service.get_item(-1).is_empty(), "unknown items")
	check(not Service.can_afford_item(999999, {2: 1e9}), "unknown item cannot purchase")
	for wallet: Dictionary in [{}, {"2": 2}, {2: "2"}, {2: true}, {2: -1}, {2: NAN}, {2: INF}, {2: null}]:
		check(not Service.can_afford_item(0, wallet), "malformed/missing balance denied")
	check(Service.can_afford_item(0, {2: 2.0}), "numeric exact balance")
	check(Service.can_afford_item(0, {2: 3, "unrelated": NAN}), "unrelated wallet fields ignored")


func _currencies() -> void:
	var rows := source("currencies")
	check(rows.size() == 57 and Service.get_all_currencies() == rows, "57 currency records")
	var ids: Dictionary = {}
	for row: Dictionary in rows:
		ids[row.id] = true
		check(Service.get_currency(row.id, row.name) == row, "all names resolve exactly")
		check(Service.get_currency(row.id, "wrong").is_empty(), "no ignored explicit name")
		if row.id != 22:
			check(Service.get_currency(row.id) == row, "unique currency lookup")
	check(ids.size() == 56, "56 unique currencies")
	check(Service.get_currencies_by_id(22).size() == 2, "duplicate retained")
	for name: String in ["", " ", "TeamBattle", "TeamBattleKillPoint", "AnnouncementX"]:
		check(Service.get_currency(22, name).is_empty(), "22 fail closed")
	check(Service.get_currency(22, " teambattle kill point ").name == "TeamBattle Kill Point", "full normalized name")
	check(Service.get_currency(22, "Announcement").name == "Announcement", "announcement distinct")
	check(Service.get_currency(-1).is_empty() and Service.get_currencies_by_id(-1).is_empty(), "unknown currency")


func _boxes() -> void:
	var rows := source("boxes")
	check(rows.size() == 835 and Service.get_all_boxes() == rows, "835 exact boxes")
	var ids: Dictionary = {}
	for row: Dictionary in rows:
		ids[row.id] = true
		var rare := int(row.packs[0].rare_type) if not row.packs.is_empty() else -1
		check(Service.get_box(row.id, rare) == row, "all explicit box definitions exact")
		if row.id != 38:
			check(Service.get_box(row.id) == row, "unique box lookup")
		var summary := Service.get_box_loot_summary(row.id, rare)
		var total := 0.0
		for pack: Dictionary in row.packs:
			total += pack.chance
		check(summary.packs == row.packs and summary.pack_count == row.packs.size(), "all packs retained")
		check(summary.total_chance == total and summary.random_type == row.random_type and summary.box_type == row.box_type, "raw chance sum and modes")
	check(ids.size() == 834 and Service.get_boxes_by_id(38).size() == 2, "834 IDs and duplicate bucket")
	for rare: int in [-2, -1, 2, 999]:
		check(Service.get_box(38, rare).is_empty() and Service.get_box_loot_summary(38, rare).is_empty(), "38 strict discriminator")
	check(Service.get_box(38, 0).packs[0].rare_type == 0 and Service.get_box(38, 1).packs[0].rare_type == 1, "38 distinct variants")
	check(Service.get_box(0, 0).is_empty(), "unique explicit rarity mismatch denied")
	check(Service.get_box(-1).is_empty() and Service.get_box_loot_summary(-1).is_empty(), "unknown box")
	check(Service.get_box_loot_summary(7).total_chance == 150.0, "independent chances not normalized")


func _quests() -> void:
	var rows := source("quests")
	check(rows.size() == 567 and Service.get_all_quests() == rows, "567 exact quests including placeholders")
	var expected := {"quest_count": 567, "categories": {}, "types": {}}
	for row: Dictionary in rows:
		check(Service.get_quest(row.id) == row, "all quest definitions")
		for pair: Array in [["categories", "category"], ["types", "type"]]:
			var buckets: Dictionary = expected[pair[0]]
			var key := int(row[pair[1]])
			if not buckets.has(key):
				buckets[key] = {"count": 0, "quest_ids": [], "milestone_count": 0}
			buckets[key].count += 1
			buckets[key].quest_ids.append(int(row.id))
			buckets[key].milestone_count += row.levels.size()
		for index: int in range(row.levels.size()):
			check(Service.get_quest_milestone(row.id, index) == row.levels[index], "all raw milestones")
		check(Service.get_quest_milestone(row.id, -1).is_empty() and Service.get_quest_milestone(row.id, row.levels.size()).is_empty(), "every milestone boundary")
	check(Service.get_quest_summary() == expected, "exact category/type summary")
	check(expected.categories.size() == 13 and expected.types.size() == 39, "13 categories 39 types")
	for key: int in expected.categories:
		var filtered: Array = rows.filter(func(row: Dictionary) -> bool: return row.category == key)
		check(Service.get_quests_by_category(key) == filtered, "category rows")
	for key: int in expected.types:
		var filtered: Array = rows.filter(func(row: Dictionary) -> bool: return row.type == key)
		check(Service.get_quests_by_type(key) == filtered, "type rows")
	check(Service.get_quest(-1).is_empty() and Service.get_quest_milestone(-1, 0).is_empty(), "unknown quest")
	check(Service.get_quests_by_category(-1).is_empty() and Service.get_quests_by_type(-1).is_empty(), "unknown quest filters")
	check(Service.get_quest_milestone(21, 0).min_num == 20 and Service.get_quest_milestone(21, 0).box_ids == [23.0, 262.0], "exact milestone values")


func _titles() -> void:
	var rows := source("titles")
	check(rows.size() == 149 and Service.get_all_titles() == rows, "149 exact titles")
	var ids: Array = []
	var totals: Dictionary = {}
	for row: Dictionary in rows:
		check(Service.get_title(row.id) == row, "all titles exact")
		ids.append(int(row.id))
		for stat: Dictionary in row.stats:
			var key: Array = [int(stat.stat_type), int(stat.stat_value_type)]
			if not totals.has(key):
				totals[key] = [0.0, 0.0]
			totals[key][0] += stat.min_value
			totals[key][1] += stat.max_value
	var summary := Service.summarize_unlocked_titles(ids)
	check(summary.count == 149 and summary.title_ids == ids and summary.stats.size() == totals.size(), "all titles once")
	for stat: Dictionary in summary.stats:
		check([stat.min_value, stat.max_value] == totals[[stat.stat_type, stat.stat_value_type]], "all cumulative ranges")
	ids.reverse()
	check(Service.summarize_unlocked_titles(ids) == summary, "source ordered deterministic sum")
	check(Service.summarize_unlocked_titles([]) == {"title_ids": [], "count": 0, "stats": []}, "empty title set")
	check(Service.summarize_unlocked_titles([0]).stats.is_empty(), "None has no fabricated stats")
	var partial := Service.summarize_unlocked_titles([5, 1, 1.0])
	check(partial.title_ids == [1, 5] and partial.count == 2 and partial.stats.size() == 1, "deduplicates numeric IDs")
	check(is_equal_approx(partial.stats[0].min_value, 561.2) and partial.stats[0].max_value == 774.0, "exact shared stat cumulative range")
	for bad: Variant in [-1, 999999, 1.5, "1", true, null, NAN, INF, {}, []]:
		check(Service.summarize_unlocked_titles([1, bad]).is_empty(), "invalid title fails whole summary")
	check(Service.get_title(-1).is_empty(), "unknown title")


func _isolation() -> void:
	var item := Service.get_item(0)
	item.cost[0].value = -1
	check(Service.get_item(0).cost[0].value == 2, "nested item copy")
	var items := Service.get_all_items()
	items[0].cost.clear()
	var filtered := Service.get_items_by_type(1)
	filtered[0].cost.clear()
	check(Service.get_item(0).cost.size() == 1, "item lists copies")
	for currencies: Array in [Service.get_all_currencies(), Service.get_currencies_by_id(22)]:
		currencies[0].name = "mutated"
	var currency := Service.get_currency(22, "Announcement")
	currency.name = "mutated"
	check(Service.get_currency(0).name == "Real Money" and Service.get_currency(22, "TeamBattle Kill Point").name == "TeamBattle Kill Point" and Service.get_currency(22, "Announcement").name == "Announcement", "currency copies")
	for boxes: Array in [Service.get_all_boxes(), Service.get_boxes_by_id(38)]:
		boxes[0].packs[0].chance = -1
	var box := Service.get_box(38, 1)
	box.packs.clear()
	var loot := Service.get_box_loot_summary(38, 0)
	loot.packs[0].chance = -1
	check(Service.get_box(0).packs[0].chance == 50 and Service.get_box(38, 0).packs[0].chance == 20 and Service.get_box(38, 1).packs.size() == 5, "box and summary nested copies")
	var milestone := Service.get_quest_milestone(21, 0)
	milestone.box_ids.clear()
	var quest := Service.get_quest(21)
	quest.levels.clear()
	for quests: Array in [Service.get_all_quests(), Service.get_quests_by_category(1), Service.get_quests_by_type(0)]:
		for row: Dictionary in quests:
			row.levels.clear()
	var quests_summary := Service.get_quest_summary()
	quests_summary.categories[1].quest_ids.clear()
	check(Service.get_quest_milestone(21, 0).box_ids == [23.0, 262.0] and Service.get_quest_summary().categories[1].count == 47, "quest nested copies")
	var title := Service.get_title(1)
	title.stats[0].min_value = -1
	var titles := Service.get_all_titles()
	titles[1].stats.clear()
	var input := [1, 5, 1]
	var before := input.duplicate(true)
	var stats := Service.summarize_unlocked_titles(input)
	stats.stats.clear()
	check(input == before and Service.get_title(1).stats[0].min_value == 281.9 and Service.summarize_unlocked_titles([1]).stats.size() == 1, "title deep copies and input isolation")


func _invalid() -> void:
	for bad: Variant in [null, true, "0", 0.5, -1, NAN, INF, 1e30, {}, []]:
		check(Service.get_item(bad).is_empty() and Service.get_items_by_type(bad).is_empty() and not Service.can_afford_item(bad, {2: 999}), "malformed item input")
		check(Service.get_currency(bad).is_empty() and Service.get_currencies_by_id(bad).is_empty(), "malformed currency input")
		check(Service.get_box(bad).is_empty() and Service.get_boxes_by_id(bad).is_empty() and Service.get_box_loot_summary(bad).is_empty(), "malformed box input")
		if not (bad is int and bad == -1):
			check(Service.get_box(0, bad).is_empty(), "malformed rarity input")
		check(Service.get_quest(bad).is_empty() and Service.get_quests_by_category(bad).is_empty() and Service.get_quests_by_type(bad).is_empty(), "malformed quest input")
		check(Service.get_quest_milestone(21, bad).is_empty() and Service.get_title(bad).is_empty(), "malformed milestone/title input")
	check(Service.get_item(0.0) == Service.get_item(0) and Service.get_quest_milestone(21.0, 0.0) == Service.get_quest_milestone(21, 0), "integral JSON input accepted")
