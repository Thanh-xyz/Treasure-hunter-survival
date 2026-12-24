extends Node
## Unit tests for authentic Treasure Hunter Survival logic recreation.

const ThsEnums = preload("res://sense/globals/ths_enums.gd")
const ThsCardDatabase = preload("res://sense/items/ths_card_database.gd")
const ThsBoxResolver = preload("res://sense/items/ths_box_resolver.gd")
const ThsQuestDatabase = preload("res://sense/globals/ths_quest_database.gd")
const ThsTitleDatabase = preload("res://sense/globals/ths_title_database.gd")
const ThsContentDatabase = preload("res://sense/globals/ths_content_database.gd")
const WorldChest = preload("res://sense/maps/world/world_chest.gd")
const AttackSlashVFX = preload("res://sense/combat/attack_slash_vfx.gd")
const HitImpactVFX = preload("res://sense/combat/hit_impact_vfx.gd")
const MovementDustVFX = preload("res://sense/combat/movement_dust_vfx.gd")
const DeathTombstoneVFX = preload("res://sense/combat/death_tombstone_vfx.gd")

func _ready() -> void:
	var passed := 0
	var failed := 0

	print("=== Running THS Authentic Logic Tests ===")

	if test_ths_enums():
		passed += 1
	else:
		failed += 1

	if test_ths_card_database():
		passed += 1
	else:
		failed += 1

	if test_ths_card_upgrade():
		passed += 1
	else:
		failed += 1

	if test_ths_box_resolver():
		passed += 1
	else:
		failed += 1

	if test_ths_quest_database():
		passed += 1
	else:
		failed += 1

	if test_world_chest_channeling():
		passed += 1
	else:
		failed += 1

	if test_world_chest_reward_application():
		passed += 1
	else:
		failed += 1

	if test_overworld_chest_integration():
		passed += 1
	else:
		failed += 1

	if test_miner_idle_production():
		passed += 1
	else:
		failed += 1

	if test_ths_title_system():
		passed += 1
	else:
		failed += 1

	if test_ths_crafting_fusion():
		passed += 1
	else:
		failed += 1

	if test_zone_death_penalties():
		passed += 1
	else:
		failed += 1

	if test_ths_game_state_card_inventory():
		passed += 1
	else:
		failed += 1

	if test_ths_content_database():
		passed += 1
	else:
		failed += 1

	if test_ths_world_map_ui():
		passed += 1
	else:
		failed += 1

	if test_ths_character_and_vfx():
		passed += 1
	else:
		failed += 1

	for test: Callable in [test_wave2_catalogs, test_wave2_sections, test_wave2_facades, test_wave2_duplicate_guards]:
		if test.call():
			passed += 1
		else:
			failed += 1

	print("THS Logic Tests Finished: %d Passed, %d Failed" % [passed, failed])
	if failed == 0:
		print("ALL THS LOGIC TESTS PASSED")
		get_tree().quit(0)
	else:
		push_error("Some THS logic tests failed!")
		get_tree().quit(1)


func _catalog_call(method: String, args: Array = []) -> Variant:
	return Callable(ThsContentDatabase, method).callv(args)


func _mutate_catalog_copy(value: Variant) -> void:
	if value is Dictionary:
		for child: Variant in value.values():
			_mutate_catalog_copy(child)
		value["__mutation_probe"] = true
	elif value is Array:
		for child: Variant in value:
			_mutate_catalog_copy(child)
		value.append("__mutation_probe")


func test_wave2_catalogs() -> bool:
	print("Testing Wave 2 array catalogs: exhaustive source equality, filters, copies...")
	var domains := [
		[ThsContentDatabase.ITEMS_PATH, "get_all_items", "get_item", "get_items_by_type", "item_type", 121],
		[ThsContentDatabase.COLLECTIONS_PATH, "get_all_collections", "get_collection", "get_collections_by_equipment_type", "equipmentType", 2159],
		[ThsContentDatabase.GAME_EVENTS_PATH, "get_all_game_events", "get_game_event", "get_game_events_by_game_event_id", "gameEventId", 98],
		[ThsContentDatabase.SEASON_EVENTS_PATH, "get_all_season_events", "get_season_event", "get_season_events_by_type", "seasonEventType", 8],
		[ThsContentDatabase.LEADERBOARDS_PATH, "get_all_leaderboards", "get_leaderboard", "get_leaderboards_by_type", "leaderboardType", 44],
	]
	for domain: Array in domains:
		var source: Array = JSON.parse_string(FileAccess.get_file_as_string(domain[0]))
		var actual: Array = _catalog_call(domain[1])
		if source.size() != domain[5] or actual != source:
			print("FAIL: Wave 2 list/source mismatch: ", domain[1])
			return false
		var filter_values: Dictionary = {}
		for row: Dictionary in source:
			var id := int(row["id"])
			var result: Dictionary = _catalog_call(domain[2], [id])
			if result != row:
				print("FAIL: Wave 2 row mismatch: ", domain[2], " / ", id)
				return false
			_mutate_catalog_copy(result)
			if _catalog_call(domain[2], [id]) != row:
				return false
			filter_values[int(row[domain[4]])] = true
			if domain[4] == "seasonEventType" and row["itemRewardIds"].size() != row["itemRewardRareTypes"].size():
				return false
		for value: int in filter_values:
			var expected: Array = []
			for row: Dictionary in source:
				if int(row[domain[4]]) == value:
					expected.append(row)
			var filtered: Array = _catalog_call(domain[3], [value])
			if filtered != expected:
				return false
			_mutate_catalog_copy(filtered)
			if _catalog_call(domain[3], [value]) != expected:
				return false
		for missing: int in [-1, 999999]:
			if not _catalog_call(domain[2], [missing]).is_empty() or not _catalog_call(domain[3], [missing]).is_empty():
				return false
		_mutate_catalog_copy(actual)
		if _catalog_call(domain[1]) != source:
			return false
	print("PASS: Wave 2 array catalogs")
	return true


func test_wave2_sections() -> bool:
	print("Testing Wave 2 section catalogs...")
	var domains := [
		[ThsContentDatabase.SKINS_PATH, "get_skins_data", "get_skins", "get_skin", {"body": 112, "eyes": 146, "face_hair": 128, "hair": 250}],
		[ThsContentDatabase.COSMETICS_PATH, "get_cosmetics_data", "get_cosmetics", "get_cosmetic", {"avatar_frames": 65, "emojis": 16}],
	]
	for domain: Array in domains:
		var source: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(domain[0]))
		var whole: Dictionary = _catalog_call(domain[1])
		if whole != source:
			return false
		for section: String in domain[4]:
			var rows: Array = _catalog_call(domain[2], [section])
			if rows != source[section] or rows.size() != domain[4][section]:
				return false
			for row: Dictionary in source[section]:
				var result: Dictionary = _catalog_call(domain[3], [section, int(row["id"])])
				if result != row:
					return false
				_mutate_catalog_copy(result)
				if _catalog_call(domain[3], [section, int(row["id"])]) != row:
					return false
			if not _catalog_call(domain[3], [section, -1]).is_empty():
				return false
			_mutate_catalog_copy(rows)
			if _catalog_call(domain[2], [section]) != source[section]:
				return false
		for invalid: String in ["", "BODY", "avatar_frames_count", "unknown"]:
			if not _catalog_call(domain[2], [invalid]).is_empty() or not _catalog_call(domain[3], [invalid, 0]).is_empty():
				return false
		_mutate_catalog_copy(whole)
		if _catalog_call(domain[1]) != source:
			return false
	print("PASS: Wave 2 section catalogs")
	return true


func test_wave2_facades() -> bool:
	print("Testing Wave 2 delegated catalogs and row helpers...")
	if ThsContentDatabase.get_all_boxes() != ThsBoxResolver.get_all_boxes() or ThsContentDatabase.get_card(28) != ThsCardDatabase.get_card(28):
		return false
	if ThsContentDatabase.get_quest(20) != ThsQuestDatabase.get_quest(20):
		return false
	for method: String in ["get_box", "get_card", "get_quest", "get_title"]:
		if not _catalog_call(method, [-1]).is_empty():
			return false
	for pair: Array in [["get_box", 276], ["get_card", 28], ["get_quest", 20]]:
		var before: Dictionary = _catalog_call(pair[0], [pair[1]])
		var copy: Dictionary = _catalog_call(pair[0], [pair[1]])
		_mutate_catalog_copy(copy)
		if _catalog_call(pair[0], [pair[1]]) != before:
			return false
	var boxes := ThsContentDatabase.get_all_boxes()
	_mutate_catalog_copy(boxes)
	if ThsContentDatabase.get_all_boxes() != ThsBoxResolver.get_all_boxes():
		return false
	for field: String in ["category", "type"]:
		var quest := ThsQuestDatabase.get_quest(20)
		var value := int(quest[field])
		var expected: Array = ThsQuestDatabase.get_quests_by_category(value) if field == "category" else ThsQuestDatabase.get_quests_by_type(value)
		if _catalog_call("get_quest_ids_by_" + field, [value]) != expected:
			return false
	var titles := ThsContentDatabase.get_all_titles()
	if titles != ThsTitleDatabase.get_all_titles():
		return false
	_mutate_catalog_copy(titles)
	var title := ThsContentDatabase.get_title(1)
	_mutate_catalog_copy(title)
	if ThsContentDatabase.get_title(1) != ThsTitleDatabase.get_title(1) or ThsContentDatabase.get_all_titles() != ThsTitleDatabase.get_all_titles():
		return false
	for block: Dictionary in ThsContentDatabase.get_objects_data()["square_blocks"]:
		if ThsContentDatabase.get_world_block(int(block["block_index"])) != block:
			return false
		var copy := ThsContentDatabase.get_world_block(int(block["block_index"]))
		_mutate_catalog_copy(copy)
		if ThsContentDatabase.get_world_block(int(block["block_index"])) != block:
			return false
	if not ThsContentDatabase.get_world_block(-1).is_empty():
		return false
	for domain: Array in [["clan", ThsContentDatabase.get_clan_rules(), ["buildings", "siege_units", "traps"]], ["viking", ThsContentDatabase.get_viking_data(), ["buildings", "units", "all_entities"]]]:
		for section: String in domain[2]:
			var rows: Array = _catalog_call("get_" + domain[0] + "_entities", [section])
			if rows != domain[1][section]:
				return false
			for row: Dictionary in rows:
				if _catalog_call("get_" + domain[0] + "_entity", [section, "  " + str(row["name"]).to_upper() + "  "]) != row:
					return false
				if domain[0] == "viking" and _catalog_call("get_viking_entity", [section, row["full_name"]]) != row:
					return false
				var copy: Dictionary = _catalog_call("get_" + domain[0] + "_entity", [section, row["name"]])
				_mutate_catalog_copy(copy)
				if _catalog_call("get_" + domain[0] + "_entity", [section, row["name"]]) != row:
					return false
			_mutate_catalog_copy(rows)
			if _catalog_call("get_" + domain[0] + "_entities", [section]) != domain[1][section]:
				return false
		if not _catalog_call("get_" + domain[0] + "_entities", ["unknown"]).is_empty() or not _catalog_call("get_" + domain[0] + "_entity", ["buildings", "unknown"]).is_empty():
			return false
	var schedules := ThsContentDatabase.get_arena_event_schedules()
	if schedules.size() != 4 or schedules != ThsContentDatabase.get_arena_rules()["event_schedules"]:
		return false
	for row: Dictionary in schedules:
		var expected: Array = []
		for other: Dictionary in schedules:
			if other["event"] == row["event"]:
				expected.append(other)
		if ThsContentDatabase.get_arena_event_schedules("  " + str(row["event"]).to_upper() + "  ") != expected:
			return false
	if not ThsContentDatabase.get_arena_event_schedules("unknown").is_empty():
		return false
	_mutate_catalog_copy(schedules)
	if ThsContentDatabase.get_arena_event_schedules() != ThsContentDatabase.get_arena_rules()["event_schedules"]:
		return false
	print("PASS: Wave 2 facades")
	return true


func test_wave2_duplicate_guards() -> bool:
	print("Testing Wave 2 fail-closed guards; following ambiguity errors/warnings are EXPECTED...")
	if not ThsContentDatabase.get_box(38).is_empty() or not ThsContentDatabase.get_currency(22).is_empty():
		return false
	if not ThsContentDatabase.get_box(38, 99).is_empty() or not ThsContentDatabase.get_currency(22, "unknown").is_empty():
		return false
	var boxes := ThsContentDatabase.get_boxes_by_id(38)
	var currencies := ThsContentDatabase.get_currencies_by_id(22)
	if boxes.size() != 2 or currencies.size() != 2:
		return false
	for rarity: int in [0, 1]:
		var box := ThsContentDatabase.get_box(38, rarity)
		if box not in boxes or box["packs"].size() != 5:
			return false
		var ids: Array = []
		for pack: Dictionary in box["packs"]:
			ids.append(int(pack["item_id"]))
			if int(pack["rare_type"]) != rarity or float(pack["chance"]) != 20.0:
				return false
		if ids != [362, 814, 899, 999, 1066]:
			return false
		_mutate_catalog_copy(box)
		if ThsContentDatabase.get_box(38, rarity) not in boxes:
			return false
	for name: String in ["TeamBattle Kill Point", "Announcement"]:
		var currency := ThsContentDatabase.get_currency(22, " " + name.to_upper() + " ")
		if currency not in currencies or currency["name"] != name:
			return false
	_mutate_catalog_copy(boxes)
	_mutate_catalog_copy(currencies)
	if ThsContentDatabase.get_boxes_by_id(38).size() != 2 or ThsContentDatabase.get_currencies_by_id(22).size() != 2:
		return false
	print("EXPECTED DIAGNOSTIC: resolve_box(38) remains ambiguous; no grants")
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	if ThsBoxResolver.resolve_box(38, rng) != {"gold": 0, "diamonds": 0, "items": []}:
		return false
	# Exercise the shared new-loader guard with isolated fixtures, never live caches.
	var rows: Array = []
	var index: Dictionary = {}
	print("EXPECTED DIAGNOSTICS: duplicate fixture ID 0, three invalid row IDs, ambiguous fixture ID 0")
	ThsContentDatabase._index_rows([{"id": 0, "extra": null}, {"id": 0, "extra": {"nested": [1]}}, {"id": "0"}, {"id": 1.5}, {}], rows, index, "T005 fixture")
	if rows.size() != 2 or index[0].size() != 2 or not ThsContentDatabase._unique_row(index, 0).is_empty():
		return false
	if not ThsContentDatabase._entity_by_name([{"name": "same"}, {"name": " SAME "}], "same", false).is_empty():
		return false
	var invalid_rewards: Array = []
	print("EXPECTED DIAGNOSTIC: invalid parallel season rewards")
	ThsContentDatabase._index_rows([{"id": 0, "itemRewardIds": [1], "itemRewardRareTypes": []}], invalid_rewards, {}, ThsContentDatabase.SEASON_EVENTS_PATH)
	if not invalid_rewards.is_empty():
		return false
	print("EXPECTED DIAGNOSTIC: invalid catalog root shape")
	ThsContentDatabase._index_rows({"id": 0}, invalid_rewards, {}, "T005 invalid root")
	if not invalid_rewards.is_empty():
		return false
	# Unknown fields/nulls survive; equal numeric IDs across sections stay independent.
	var section_a: Array = []
	var section_b: Array = []
	var index_a: Dictionary = {}
	var index_b: Dictionary = {}
	ThsContentDatabase._index_rows([{"id": 0, "future": {"value": null}}], section_a, index_a, "T005 section a")
	ThsContentDatabase._index_rows([{"id": 0, "future": {"value": [1, 2]}}], section_b, index_b, "T005 section b")
	if ThsContentDatabase._unique_row(index_a, 0) != section_a[0] or ThsContentDatabase._unique_row(index_b, 0) != section_b[0]:
		return false
	print("PASS: Wave 2 duplicate guards")
	return true


func test_ths_enums() -> bool:
	print("Testing ThsEnums...")
	if ThsEnums.EquipmentType.WEAPON != 6:
		print("FAIL: WEAPON equipment type is not 6")
		return false
	if ThsEnums.EquipmentType.HORSE != 9:
		print("FAIL: HORSE equipment type is not 9")
		return false
	if ThsEnums.EquipmentType.PET != 11:
		print("FAIL: PET equipment type is not 11")
		return false

	if ThsEnums.StatType.HEALTH != 0 or ThsEnums.StatType.DAMAGE != 1 or ThsEnums.StatType.CRITICAL != 2:
		print("FAIL: StatType core enums mismatch")
		return false

	var stat_name := ThsEnums.get_stat_name(ThsEnums.StatType.HEALTH)
	if stat_name != "Health":
		print("FAIL: Stat name for Health mismatch")
		return false

	var rarity_mult := ThsEnums.get_rarity_multiplier(ThsEnums.RarityType.LEGENDARY)
	if not is_equal_approx(rarity_mult, 2.5):
		print("FAIL: Legendary rarity multiplier mismatch")
		return false

	print("PASS: ThsEnums")
	return true


func test_ths_card_database() -> bool:
	print("Testing ThsCardDatabase...")
	var count := ThsCardDatabase.get_card_count()
	if count < 3000:
		print("FAIL: Expected at least 3000 cards, got %d" % count)
		return false

	# Test weapons 28, 29, 30
	var w0 := ThsCardDatabase.get_card(28)
	if w0.is_empty() or w0.get("name") != "Weapons_0":
		print("FAIL: Card 28 Weapons_0 not found or invalid")
		return false

	var rng := RandomNumberGenerator.new()
	rng.seed = 12345
	var rolled := ThsCardDatabase.roll_equipment_instance(28, rng)
	if rolled.is_empty():
		print("FAIL: Failed to roll equipment instance for Card 28")
		return false

	var stats: Dictionary = rolled.get("rolled_stats", {})
	# Stat 0 (Health) min 2.0 max 20.0
	if stats.has(0):
		var hp: float = stats[0]
		if hp < 2.0 or hp > 20.0:
			print("FAIL: Rolled health %f out of bounds [2.0, 20.0]" % hp)
			return false

	# Stat 1 (Damage) min 5.0 max 50.0
	if stats.has(1):
		var dmg: float = stats[1]
		if dmg < 5.0 or dmg > 50.0:
			print("FAIL: Rolled damage %f out of bounds [5.0, 50.0]" % dmg)
			return false

	print("PASS: ThsCardDatabase")
	return true


func test_ths_card_upgrade() -> bool:
	print("Testing ThsCardDatabase Upgrade...")
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	var instance := ThsCardDatabase.roll_equipment_instance(28, rng)
	var initial_stats: Dictionary = (instance.get("rolled_stats", {}) as Dictionary).duplicate()

	var upgraded := ThsCardDatabase.upgrade_equipment(instance, 1)
	if int(upgraded.get("level", 1)) != 2:
		print("FAIL: Level did not increase to 2")
		return false

	var upgraded_stats: Dictionary = upgraded.get("rolled_stats", {})
	for stype: Variant in initial_stats:
		var init_val := float(initial_stats[stype])
		var up_val := float(upgraded_stats.get(stype, 0.0))
		if up_val < init_val:
			print("FAIL: Upgraded stat %s decreased from %f to %f" % [str(stype), init_val, up_val])
			return false

	print("PASS: ThsCardDatabase Upgrade")
	return true


func test_ths_box_resolver() -> bool:
	print("Testing ThsBoxResolver...")
	var count := ThsBoxResolver.get_box_count()
	if count < 800:
		print("FAIL: Expected at least 800 boxes, got %d" % count)
		return false

	var rng := RandomNumberGenerator.new()
	rng.seed = 9999

	# Test Box 276 (Gold 100)
	var res_gold := ThsBoxResolver.resolve_box(276, rng)
	if int(res_gold.get("gold", 0)) != 100:
		print("FAIL: Box 276 did not grant 100 gold, got %d" % int(res_gold.get("gold", 0)))
		return false

	# Test Box 282 (Diamond 10)
	var res_diamond := ThsBoxResolver.resolve_box(282, rng)
	if int(res_diamond.get("diamonds", 0)) != 10:
		print("FAIL: Box 282 did not grant 10 diamonds, got %d" % int(res_diamond.get("diamonds", 0)))
		return false

	# Test Box 149 (Beginner Weapon Common: 28, 29, 30)
	var res_weapon := ThsBoxResolver.resolve_box(149, rng)
	var items: Array = res_weapon.get("items", [])
	if items.is_empty():
		print("FAIL: Box 149 did not grant any weapon item")
		return false

	var rolled_item: Dictionary = items[0]
	var card_id := int(rolled_item.get("card_id", -1))
	if not card_id in [28, 29, 30]:
		print("FAIL: Box 149 rolled invalid card ID %d (expected 28, 29, or 30)" % card_id)
		return false

	print("PASS: ThsBoxResolver")
	return true


func test_ths_quest_database() -> bool:
	print("Testing ThsQuestDatabase...")
	var count := ThsQuestDatabase.get_quest_count()
	if count < 400:
		print("FAIL: Expected at least 400 quests, got %d" % count)
		return false

	# Quest 20: Find a potion
	var q20 := ThsQuestDatabase.get_quest(20)
	if q20.is_empty() or not q20.get("name", "").begins_with("Find a potion"):
		print("FAIL: Quest 20 not found or name mismatch")
		return false

	var levels: Array = q20.get("levels", [])
	if levels.is_empty():
		print("FAIL: Quest 20 has no levels")
		return false

	print("PASS: ThsQuestDatabase")
	return true


func test_world_chest_channeling() -> bool:
	print("Testing WorldChest Channeling...")
	var chest := WorldChest.create(110, WorldChest.ChestTier.UNDEAD)
	add_child(chest)

	if chest.is_channeling or chest.is_opened:
		print("FAIL: New chest should not be channeling or opened")
		chest.queue_free()
		return false

	# Simulate start channel
	chest.start_channel()
	if not chest.is_channeling:
		print("FAIL: Chest failed to start channeling")
		chest.queue_free()
		return false

	# Simulate damage interruption
	chest._on_player_damaged(10, 5.0, Vector2.ZERO)
	if chest.is_channeling:
		print("FAIL: Chest channeling should be aborted after damage")
		chest.queue_free()
		return false

	# Unlock chest directly
	chest.unlock_chest()
	if not chest.is_opened:
		print("FAIL: Chest should be marked opened")
		chest.queue_free()
		return false

	chest.queue_free()
	print("PASS: WorldChest Channeling")
	return true


func test_world_chest_reward_application() -> bool:
	print("Testing WorldChest exact reward application...")
	var stub := StubPlayer.new()
	stub.add_to_group("player")
	add_child(stub)
	GameState.reset_profile()
	stub.inventory.gold = 25
	stub.inventory.diamonds = 3
	var chest := WorldChest.create(276, WorldChest.ChestTier.SILVER)
	add_child(chest)
	chest._player_in_range = stub
	chest.start_channel()
	chest._process(chest.channel_duration - 0.1)
	if chest.is_opened or stub.inventory.gold != 25:
		return false
	chest._process(0.2)
	if stub.inventory.gold != 125 or stub.inventory.diamonds != 3:
		print("FAIL: Channel completion didn't grant exact box 276 wallet reward")
		return false
	if chest.last_application_result.get("applied", {}).get("gold", 0) != 100:
		return false
	chest.unlock_chest()
	if stub.inventory.gold != 125:
		print("FAIL: Reopening chest duplicated wallet reward")
		return false

	# Exact instance is appended as-is; no card database roll occurs here.
	var exact := {"instance_id": "28_fixed", "card_id": 28, "equipment_type": 6, "rolled_stats": {1: 37.25}, "level": 4}
	var exact_chest := WorldChest.create()
	var before_cards := GameState.ths_cards.size()
	var applied := exact_chest.apply_reward({"gold": 7, "diamonds": 2, "items": [exact]})
	if applied["applied"]["gold"] != 7 or applied["applied"]["diamonds"] != 2:
		return false
	if GameState.ths_cards.size() != before_cards + 1 or GameState.ths_cards.back() != exact:
		print("FAIL: Rolled card instance changed or was rerolled")
		return false
	# Actual resolver -> channel -> signal -> collection, exact fixed RNG instance.
	var card_chest := WorldChest.create(149)
	card_chest.reward_rng = RandomNumberGenerator.new()
	card_chest.reward_rng.seed = 51051
	var expected_rng := RandomNumberGenerator.new()
	expected_rng.seed = 51051
	var expected := ThsBoxResolver.resolve_box(149, expected_rng)
	var opened: Array = []
	var receipts: Array = []
	card_chest.chest_opened.connect(func(id: int, reward: Dictionary): opened.append([id, reward]))
	card_chest.rewards_applied.connect(func(receipt: Dictionary): receipts.append(receipt))
	add_child(card_chest)
	card_chest._player_in_range = stub
	card_chest.start_channel()
	card_chest._process(card_chest.channel_duration)
	if opened.size() != 1 or receipts.size() != 1 or opened[0][0] != 149:
		return false
	if opened[0][1]["items"] != expected["items"] or receipts[0]["applied"]["items"] != expected["items"] or GameState.ths_cards.back() != expected["items"][0]:
		print("FAIL: Resolver/channel changed exact card instance")
		return false
	card_chest.unlock_chest()
	if opened.size() != 1 or receipts.size() != 1 or GameState.ths_cards.size() != before_cards + 2:
		return false
	var unsupported_chest := WorldChest.create(56)
	add_child(unsupported_chest)
	unsupported_chest._player_in_range = stub
	unsupported_chest.start_channel()
	unsupported_chest._process(unsupported_chest.channel_duration)
	var missing: Array = unsupported_chest.last_application_result["unsupported"]
	if missing != [{"entry": {"item_class": 4, "item_id": 3, "count": 10}, "reason": "unsupported_currency"}]:
		print("FAIL: Actual box 56 lost unsupported Shard currency")
		return false
	if stub.inventory.gold != 132 or stub.inventory.diamonds != 5:
		return false
	# Diamond box uses the real supported wallet path too.
	var diamond_chest := WorldChest.create(282)
	add_child(diamond_chest)
	diamond_chest._player_in_range = stub
	diamond_chest.start_channel()
	diamond_chest._process(diamond_chest.channel_duration)
	if stub.inventory.diamonds != 15:
		return false

	# Unsupported currencies stay visible in an explicit unsupported receipt.
	var unsupported := {"entry": {"item_class": 4, "item_id": 999, "count": 2}, "reason": "unsupported_currency"}
	var rejected := exact_chest.apply_reward({"gold": 0, "diamonds": 0, "items": [], "unsupported": [unsupported]})
	if rejected["unsupported"].size() != 1 or rejected["unsupported"][0] != unsupported or not rejected["unapplied"].is_empty():
		print("FAIL: Unsupported currency wasn't reported explicitly")
		return false
	var generic := {"item_id": 999999, "count": 2, "item_class": 0}
	var generic_result := exact_chest.apply_reward({"items": [generic]})
	if generic_result["unsupported"] != [{"entry": generic, "reason": "unsupported_item"}]:
		return false
	# Guard the chest-local lossless selector against resolver drift for every
	# unambiguous source box, both selection modes, and identical RNG consumption.
	var checked_boxes := 0
	for box: Dictionary in ThsBoxResolver.get_all_boxes():
		var id := int(box["id"])
		if ThsBoxResolver.get_boxes_by_id(id).size() != 1:
			continue  # Duplicate 38 remains fail-closed in existing tests.
		for fixed_seed: int in [51, 51051]:
			exact_chest.box_id = id
			exact_chest.reward_rng = RandomNumberGenerator.new()
			exact_chest.reward_rng.seed = fixed_seed
			expected_rng.seed = fixed_seed
			var resolved := exact_chest._resolve_reward()
			resolved.erase("unsupported")
			if resolved != ThsBoxResolver.resolve_box(id, expected_rng) or exact_chest.reward_rng.state != expected_rng.state:
				print("FAIL: Lossless chest adapter drift for box ", id, " seed ", fixed_seed)
				return false
		checked_boxes += 1
	if checked_boxes != 833:
		print("FAIL: Source box coverage changed: ", checked_boxes)
		return false
	print("PASS: Lossless chest selector matches 833 source boxes x 2 seeds, including RNG state")
	stub.remove_from_group("player")
	var no_wallet := exact_chest.apply_reward({"gold": 11})
	if no_wallet["unapplied"] != [{"entry": {"gold": 11, "diamonds": 0}, "reason": "wallet_grant_failed"}] or no_wallet["applied"]["gold"] != 0:
		return false
	chest.queue_free()
	card_chest.queue_free()
	unsupported_chest.queue_free()
	diamond_chest.queue_free()
	exact_chest.free()
	stub.queue_free()
	print("PASS: WorldChest exact reward application")
	return true


func test_overworld_chest_integration() -> bool:
	print("Testing Overworld Chest Integration...")
	var overworld := Overworld.new()
	add_child(overworld)

	var chests := get_tree().get_nodes_in_group("world_chest")
	if chests.is_empty():
		print("FAIL: Expected at least 1 world chest in Overworld village, found 0")
		overworld.queue_free()
		return false

	var village_chest: WorldChest = null
	for node in chests:
		if node is WorldChest and is_instance_valid(node) and not node.is_queued_for_deletion() and node.get_parent() == overworld:
			village_chest = node as WorldChest
			break

	if village_chest == null:
		print("FAIL: No valid WorldChest found in world_chest group")
		overworld.queue_free()
		return false

	if village_chest.box_id != 277 or village_chest.chest_tier != WorldChest.ChestTier.SILVER:
		print("FAIL: Village chest config mismatch: box_id=%d, tier=%d" % [village_chest.box_id, village_chest.chest_tier])
		overworld.queue_free()
		return false

	overworld.queue_free()
	print("PASS: Overworld Chest Integration")
	return true


class StubPlayer:
	extends CharacterBody2D
	var hurtbox: Area2D = null
	var inventory := InventoryData.new()
	func get_inventory() -> InventoryData:
		return inventory


func test_miner_idle_production() -> bool:
	print("Testing Miner Idle Production...")
	if not GameContent.BUILDINGS.has("gold_miner") or not GameContent.BUILDINGS.has("diamond_miner"):
		print("FAIL: gold_miner or diamond_miner not found in GameContent.BUILDINGS")
		return false

	var gdef: Dictionary = GameContent.BUILDINGS["gold_miner"]
	if gdef.get("produces") != "gold":
		print("FAIL: gold_miner produces property is not 'gold'")
		return false

	var ddef: Dictionary = GameContent.BUILDINGS["diamond_miner"]
	if ddef.get("produces") != "diamonds":
		print("FAIL: diamond_miner produces property is not 'diamonds'")
		return false

	# Setup a stub player with inventory in the "player" group
	var stub := StubPlayer.new()
	stub.add_to_group("player")
	add_child(stub)

	# Setup a plot to test collection
	GameState.reset_profile()
	var initial_gold: int = GameState.get_gold()
	var plot_idx := 0
	GameState.plots[plot_idx] = {
		"id": "gold_miner",
		"level": 1,
		"last_collect": Time.get_unix_time_from_system() - 3600.0  # 1 hour ago
	}

	var pending := GameState.building_pending(plot_idx)
	var expected_per_hour: int = gdef["per_hour"][1]
	if pending != expected_per_hour:
		print("FAIL: Expected %d pending gold, got %d" % [expected_per_hour, pending])
		stub.queue_free()
		return false

	var collected := GameState.collect_building(plot_idx)
	if collected != expected_per_hour:
		print("FAIL: Collected %d gold, expected %d" % [collected, expected_per_hour])
		stub.queue_free()
		return false

	if GameState.get_gold() != initial_gold + expected_per_hour:
		print("FAIL: Wallet gold did not increase by collected amount (got %d, expected %d)" % [GameState.get_gold(), initial_gold + expected_per_hour])
		stub.queue_free()
		return false

	stub.queue_free()
	print("PASS: Miner Idle Production")
	return true


func test_ths_title_system() -> bool:
	print("Testing ThsTitleDatabase and Title System...")
	var count := ThsTitleDatabase.get_title_count()
	if count < 140:
		print("FAIL: Expected at least 140 titles, got %d" % count)
		return false

	var t1 := ThsTitleDatabase.get_title(1)
	if t1.get("name") != "Dragon Warrior":
		print("FAIL: Title 1 is not Dragon Warrior, got %s" % t1.get("name"))
		return false

	var t2 := ThsTitleDatabase.get_title_by_name("Shadow Assassin")
	if int(t2.get("id", 0)) != 2:
		print("FAIL: get_title_by_name('Shadow Assassin') expected id 2, got %s" % t2.get("id"))
		return false

	var rng := RandomNumberGenerator.new()
	rng.seed = 12345
	var rolled := ThsTitleDatabase.roll_title(1, rng)
	if rolled.is_empty() or not rolled.has("stats"):
		print("FAIL: Rolled title 1 is empty or has no stats")
		return false

	# Test applying title bonuses to CharacterStats
	var stats := CharacterStats.new()
	var base_hp := stats.max_health
	var base_atk := stats.attack_damage
	var title_dummy := {
		"id": 1,
		"name": "Test Title",
		"rare_type": 1,
		"stats": {
			ThsEnums.StatType.HEALTH: 50.0,
			ThsEnums.StatType.DAMAGE: 15.0,
		}
	}
	stats.apply_title_bonuses(title_dummy)
	if stats.max_health != base_hp + 50:
		print("FAIL: Expected max_health to increase by 50, got %d (base %d)" % [stats.max_health, base_hp])
		return false
	if stats.attack_damage != base_atk + 15:
		print("FAIL: Expected attack_damage to increase by 15, got %d (base %d)" % [stats.attack_damage, base_atk])
		return false

	# Test clearing title bonuses
	stats.apply_title_bonuses({})
	if stats.max_health != base_hp or stats.attack_damage != base_atk:
		print("FAIL: Clearing title bonuses failed to restore base stats")
		return false

	# Test GameState title active tracking
	GameState.reset_profile()
	if GameState.active_title != 0:
		print("FAIL: Initial active_title should be 0")
		return false
	GameState.set_active_title(1)
	if GameState.active_title != 1:
		print("FAIL: set_active_title(1) failed to update active_title")
		return false

	print("PASS: ThsTitleDatabase and Title System")
	return true


func test_ths_crafting_fusion() -> bool:
	print("Testing THS Equipment Crafting and Fusion...")
	# Card 28 is Weapons_0 (Common base weapon)
	var outputs := ThsCardDatabase.get_craft_outputs(28)
	if outputs.is_empty() or not (62 in outputs):
		print("FAIL: Expected Weapons_0 (28) craft outputs to include Weapons_3 (62), got %s" % str(outputs))
		return false

	if not ThsCardDatabase.can_use_for_craft(28):
		print("FAIL: can_use_for_craft(28) should be true")
		return false

	# Upgrade gold cost scaling
	var cost1 := ThsCardDatabase.get_upgrade_gold_cost(28, 1)
	var cost2 := ThsCardDatabase.get_upgrade_gold_cost(28, 2)
	var cost3 := ThsCardDatabase.get_upgrade_gold_cost(28, 3)
	if cost1 != 10 or cost2 != 15 or cost3 != 23:
		print("FAIL: Unexpected upgrade costs: %d, %d, %d (expected 10, 15, 23)" % [cost1, cost2, cost3])
		return false

	# Roll base instance
	var rng := RandomNumberGenerator.new()
	rng.seed = 999
	var base_inst := ThsCardDatabase.roll_equipment_instance(28, rng)

	# Invalid output target
	var invalid_craft := ThsCardDatabase.craft_equipment(base_inst, 99999, 0.0, rng)
	if invalid_craft.get("success", true):
		print("FAIL: Crafting with invalid output id should fail")
		return false

	# Valid craft with guaranteed success
	var craft_res := ThsCardDatabase.craft_equipment(base_inst, 62, 100.0, rng)
	if not craft_res.get("success", false) or int(craft_res.get("card_id", 0)) != 62:
		print("FAIL: Crafting into card 62 failed: %s" % str(craft_res))
		return false

	print("PASS: THS Equipment Crafting and Fusion")
	return true


func test_zone_death_penalties() -> bool:
	print("Testing Authentic Zone Death Penalties...")
	var player_scene := preload("res://sense/entities/player/player.tscn")
	var player = player_scene.instantiate()
	player.set_physics_process(false)
	add_child(player)

	# Setup inventory
	player.inventory = InventoryData.new()
	player.inventory.gold = 1000

	# 1. Town / Safe Zone: 10% gold loss, no items dropped
	GameState.current_zone = "town"
	var p1: Dictionary = player.apply_death_penalty()
	if int(p1.get("lost_gold", 0)) != 100 or player.inventory.gold != 900:
		print("FAIL: Town death should lose 10% gold (100), got %s, remaining gold %d" % [p1.get("lost_gold"), player.inventory.gold])
		player.queue_free()
		return false

	# 2. Greenwood / Neutral Zone: 20% gold loss, no items dropped
	GameState.current_zone = "greenwood"
	var p2: Dictionary = player.apply_death_penalty()
	if int(p2.get("lost_gold", 0)) != 180 or player.inventory.gold != 720:
		print("FAIL: Greenwood death should lose 20% gold (180), got %s, remaining gold %d" % [p2.get("lost_gold"), player.inventory.gold])
		player.queue_free()
		return false

	# 3. Undead / Danger Zone: 30% gold loss + 1 bag item dropped
	GameState.current_zone = "undead"
	var item := ItemDatabase.get_item("wood")
	if item != null:
		player.inventory.add_item(item, 5)
		var wood_before: int = player.inventory.get_item_count("wood")
		var p3: Dictionary = player.apply_death_penalty()
		var expected_lost_gold := int(round(720.0 * 0.30))
		if int(p3.get("lost_gold", 0)) != expected_lost_gold:
			print("FAIL: Undead death should lose 30% gold (%d), got %s" % [expected_lost_gold, p3.get("lost_gold")])
			player.queue_free()
			return false
		if player.inventory.get_item_count("wood") != wood_before - 1:
			print("FAIL: Danger Zone should drop 1 inventory item, before %d, after %d" % [wood_before, player.inventory.get_item_count("wood")])
			player.queue_free()
			return false

	player.queue_free()
	print("PASS: Authentic Zone Death Penalties")
	return true


func test_ths_game_state_card_inventory() -> bool:
	print("Testing GameState THS Card Collection & Equipment...")
	var stub := StubPlayer.new()
	stub.add_to_group("player")
	add_child(stub)

	GameState.reset_profile()
	var base_atk: int = GameState.compute_base_stats()["atk"]

	# Grant card 28 (Weapons_0)
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	var inst: Dictionary = GameState.grant_ths_card(28, rng)
	if GameState.ths_cards.size() != 1:
		print("FAIL: Expected 1 card in ths_cards, got %d" % GameState.ths_cards.size())
		stub.queue_free()
		return false

	var rolled_atk := float(inst.get("rolled_stats", {}).get(ThsEnums.StatType.DAMAGE, 0.0))

	# Equip card
	var eq_success := GameState.equip_ths_card(str(inst["instance_id"]))
	if not eq_success:
		print("FAIL: equip_ths_card failed")
		stub.queue_free()
		return false

	var new_atk: int = GameState.compute_base_stats()["atk"]
	if new_atk != base_atk + int(round(rolled_atk)):
		print("FAIL: Expected attack to increase by %d, before %d, after %d" % [int(round(rolled_atk)), base_atk, new_atk])
		stub.queue_free()
		return false

	# Test upgrade with gold
	stub.inventory.gold = 50
	var initial_gold := stub.inventory.gold
	var up_success := GameState.upgrade_ths_card(str(inst["instance_id"]))
	if not up_success:
		print("FAIL: upgrade_ths_card failed")
		stub.queue_free()
		return false

	if stub.inventory.gold >= initial_gold:
		print("FAIL: Card upgrade should deduct gold from player inventory")
		stub.queue_free()
		return false

	# Unequip card
	var unequip_success := GameState.unequip_ths_card(ThsEnums.EquipmentType.WEAPON)
	if not unequip_success or not GameState.ths_equipped.is_empty():
		print("FAIL: unequip_ths_card failed")
		stub.queue_free()
		return false

	if GameState.compute_base_stats()["atk"] != base_atk:
		print("FAIL: Unequipping card failed to revert base attack stat")
		stub.queue_free()
		return false

	stub.queue_free()
	print("PASS: GameState THS Card Collection & Equipment")
	return true


func test_ths_content_database() -> bool:
	print("Testing ThsContentDatabase...")
	ThsContentDatabase.ensure_loaded()

	# 1. Ingredients
	var ings := ThsContentDatabase.get_all_ingredients()
	if ings.size() != 30:
		print("FAIL: Expected 30 ingredients, got %d" % ings.size())
		return false
	var ing64 := ThsContentDatabase.get_ingredient(64)
	if ing64.is_empty() or ing64.get("code_name") != "Stone_1":
		print("FAIL: Ingredient 64 invalid: %s" % str(ing64))
		return false

	# 2. Mobs
	var mobs := ThsContentDatabase.get_all_mobs()
	if mobs.size() != 15:
		print("FAIL: Expected 15 mobs, got %d" % mobs.size())
		return false
	var mono := ThsContentDatabase.get_mob("Mono evil")
	if mono.is_empty() or int(mono.get("card_id", 0)) != 209:
		print("FAIL: Mob 'Mono evil' (card 209) not found or invalid")
		return false
	var wolf := ThsContentDatabase.get_mob("White Wolf")
	if wolf.is_empty() or int(wolf.get("card_id", 0)) != 617:
		print("FAIL: Mob 'White Wolf' (card 617) not found")
		return false

	# 3. Bosses & Contract Canonical Schema
	var major_bosses := ThsContentDatabase.get_all_major_bosses()
	if major_bosses.size() != 15:
		print("FAIL: Expected 15 major bosses, got %d" % major_bosses.size())
		return false
	var red_trex := ThsContentDatabase.get_major_boss("Red Trex")
	if red_trex.is_empty() or int(red_trex.get("card_id", 0)) != 121:
		print("FAIL: Major boss 'Red Trex' (card 121) not found")
		return false
	var grumble := ThsContentDatabase.get_major_boss("Grumble Troll")
	if grumble.is_empty() or int(grumble.get("card_id", 0)) != 84:
		print("FAIL: Major boss 'Grumble Troll' (card 84) not found")
		return false
	var undead_trex := ThsContentDatabase.get_major_boss("Undead Trex")
	if undead_trex.is_empty() or int(undead_trex.get("card_id", 0)) != 224:
		print("FAIL: Major boss 'Undead Trex' (card 224) not found")
		return false
	var highnoon := ThsContentDatabase.get_major_boss("High noon Phantom")
	if highnoon.is_empty() or int(highnoon.get("card_id", 0)) != 874:
		print("FAIL: Major boss 'High noon Phantom' (card 874) not found")
		return false
	if not undead_trex.has("rewards") or not undead_trex["rewards"].has("last_hit"):
		print("FAIL: Undead TRex missing rewards.last_hit structure")
		return false

	# Boss cards canonical schema contract
	var all_boss_cards := ThsContentDatabase.get_all_boss_cards()
	if all_boss_cards.size() != 51:
		print("FAIL: Expected 51 boss cards in canonical schema, got %d" % all_boss_cards.size())
		return false
	if ThsContentDatabase.get_boss_cards_count() != 51:
		print("FAIL: Boss cards count field must equal 51")
		return false
	for bc_var: Variant in all_boss_cards:
		var bc := bc_var as Dictionary
		var bc_id := int(bc.get("id", 0))
		if not ThsCardDatabase.has_card(bc_id):
			print("FAIL: Boss card %d not found in ThsCardDatabase" % bc_id)
			return false

	# 4. Daily Activities
	var acts := ThsContentDatabase.get_all_daily_activities()
	if acts.size() != 21:
		print("FAIL: Expected 21 daily activities, got %d" % acts.size())
		return false
	var wb := ThsContentDatabase.get_daily_activity("World Boss")
	if wb.is_empty() or not wb.has("utc_asia") or not wb.has("utc_eu_us"):
		print("FAIL: Daily activity 'World Boss' not found or missing UTC schedules")
		return false

	# 5. Currencies & Preserved Duplicate Source IDs
	var currs := ThsContentDatabase.get_all_currencies()
	if currs.size() != 57:
		print("FAIL: Expected 57 currencies, got %d" % currs.size())
		return false
	var gold := ThsContentDatabase.get_currency(1)
	if gold.is_empty() or gold.get("name") != "Gold":
		print("FAIL: Currency 1 (Gold) not found")
		return false

	# Test Currency ID 22 duplicate preservation
	var curr22_list := ThsContentDatabase.get_currencies_by_id(22)
	if curr22_list.size() != 2:
		print("FAIL: Currency ID 22 must contain exactly 2 records, got %d" % curr22_list.size())
		return false
	# Ambiguous call without discriminator must return empty and not pick silently
	print("EXPECTED DIAGNOSTIC: Currency ID 22 is ambiguous (2 records)")
	var amb_curr := ThsContentDatabase.get_currency(22)
	if not amb_curr.is_empty():
		print("FAIL: Singular get_currency(22) without discriminator must fail due to ambiguity")
		return false
	var tb_curr := ThsContentDatabase.get_currency(22, "TeamBattle Kill Point")
	if tb_curr.is_empty() or tb_curr.get("name") != "TeamBattle Kill Point":
		print("FAIL: Discriminator resolution for 'TeamBattle Kill Point' failed")
		return false
	var ann_curr := ThsContentDatabase.get_currency(22, "Announcement")
	if ann_curr.is_empty() or ann_curr.get("name") != "Announcement":
		print("FAIL: Discriminator resolution for 'Announcement' failed")
		return false

	# Test Box ID 38 duplicate preservation
	var box38_list := ThsBoxResolver.get_boxes_by_id(38)
	if box38_list.size() != 2:
		print("FAIL: Box ID 38 must contain exactly 2 records, got %d" % box38_list.size())
		return false
	# Ambiguous call without discriminator must return empty
	print("EXPECTED DIAGNOSTIC: Box ID 38 is ambiguous (2 records)")
	var amb_box := ThsBoxResolver.get_box(38)
	if not amb_box.is_empty():
		print("FAIL: Singular get_box(38) without discriminator must fail due to ambiguity")
		return false
	var box38_0 := ThsBoxResolver.get_box(38, 0)
	if box38_0.is_empty() or int((box38_0.get("packs", [{}])[0] as Dictionary).get("rare_type", -1)) != 0:
		print("FAIL: Box 38 discriminator rare_type 0 failed")
		return false
	var box38_1 := ThsBoxResolver.get_box(38, 1)
	if box38_1.is_empty() or int((box38_1.get("packs", [{}])[0] as Dictionary).get("rare_type", -1)) != 1:
		print("FAIL: Box 38 discriminator rare_type 1 failed")
		return false

	# 6. Companions
	var mounts := ThsContentDatabase.get_all_mounts()
	var pets := ThsContentDatabase.get_all_pets()
	if mounts.size() != 84:
		print("FAIL: Expected 84 mounts, got %d" % mounts.size())
		return false
	if pets.size() != 124:
		print("FAIL: Expected 124 pets, got %d" % pets.size())
		return false

	# 7. Artifacts
	var arts := ThsContentDatabase.get_all_artifacts()
	if arts.size() != 103:
		print("FAIL: Expected 103 artifacts, got %d" % arts.size())
		return false

	# 8. Objects & Blocks
	var objs := ThsContentDatabase.get_objects_data()
	if not objs.has("square_blocks"):
		print("FAIL: Objects data missing square_blocks")
		return false
	var blocks: Array = objs.get("square_blocks", [])
	if blocks.is_empty():
		print("FAIL: Blocks array is empty")
		return false
	var first_block: Dictionary = blocks[0]
	if not bool(first_block.get("hp_is_approximate", false)):
		print("FAIL: Block HP should have hp_is_approximate: true")
		return false

	# 9. Sub-system rules
	var clan := ThsContentDatabase.get_clan_rules()
	if clan.is_empty() or not clan.has("main_building_royalty"):
		print("FAIL: Clan rules missing main_building_royalty")
		return false
	if not clan.has("buildings") or clan["buildings"].size() != 17:
		print("FAIL: Clan missing 17 buildings")
		return false
	if not clan.has("traps") or clan["traps"].size() != 5:
		print("FAIL: Clan missing 5 traps")
		return false
	if not clan.has("siege_units") or clan["siege_units"].size() != 2:
		print("FAIL: Clan missing 2 siege units")
		return false
	var arena := ThsContentDatabase.get_arena_rules()
	if arena.is_empty() or not arena.has("pvp_arena"):
		print("FAIL: Arena rules missing pvp_arena")
		return false
	var viking := ThsContentDatabase.get_viking_data()
	if viking.is_empty() or not viking.has("units"):
		print("FAIL: Viking data missing units")
		return false

	print("PASS: ThsContentDatabase")
	return true


func test_ths_world_map_ui() -> bool:
	print("Testing Authentic THS World Map UI...")
	var menu: Control = load("res://sense/ui/mobile/game_menu.gd").new()
	if menu == null:
		print("FAIL: Could not instantiate game_menu")
		return false

	# Test 1: Village land data
	var v_data: Dictionary = menu._get_target_land_data("village")
	if v_data.get("name") != "Làng Chính (Main Village)":
		print("FAIL: Village name incorrect: ", v_data.get("name"))
		menu.queue_free()
		return false
	if v_data.get("gold_loss") != "0%":
		print("FAIL: Village gold loss should be 0%, got: ", v_data.get("gold_loss"))
		menu.queue_free()
		return false
	if v_data.get("equip_loss") != "Không rơi":
		print("FAIL: Village equip loss should be Không rơi, got: ", v_data.get("equip_loss"))
		menu.queue_free()
		return false

	# Test 2: Campfire land data
	var c_data: Dictionary = menu._get_target_land_data("campfire")
	if not "Campfire" in c_data.get("name", ""):
		print("FAIL: Campfire name incorrect: ", c_data.get("name"))
		menu.queue_free()
		return false
	if c_data.get("gold_loss") != "0%":
		print("FAIL: Campfire gold loss should be 0%, got: ", c_data.get("gold_loss"))
		menu.queue_free()
		return false

	# Test 3: Green Zone land data
	var g_data: Dictionary = menu._get_target_land_data("greenwood")
	if g_data.get("gold_loss") != "10%":
		print("FAIL: Green Zone gold loss should be 10%, got: ", g_data.get("gold_loss"))
		menu.queue_free()
		return false
	if g_data.get("equip_loss") != "Không rơi":
		print("FAIL: Green Zone equip loss should be Không rơi, got: ", g_data.get("equip_loss"))
		menu.queue_free()
		return false

	# Test 4: Mire King Boss Altar
	var b_data: Dictionary = menu._get_target_land_data("boss")
	if not "Mire King" in b_data.get("name", ""):
		print("FAIL: Boss altar name incorrect: ", b_data.get("name"))
		menu.queue_free()
		return false

	# Test 5: Open map tab build
	menu.open("map")
	if menu.current_tab != "map":
		print("FAIL: Current tab should be map, got: ", menu.current_tab)
		menu.queue_free()
		return false

	menu.queue_free()
	print("PASS: Authentic THS World Map UI")
	return true


func test_ths_character_and_vfx() -> bool:
	print("Testing Authentic THS Character Rig & VFX...")
	# 1. Paperdoll test
	var paperdoll_scene := load("res://sense/entities/player/character_paperdoll.tscn") as PackedScene
	if paperdoll_scene == null:
		print("FAIL: Could not load character_paperdoll.tscn")
		return false
	var paperdoll := paperdoll_scene.instantiate() as CharacterPaperdoll
	if paperdoll == null:
		print("FAIL: Could not instantiate character_paperdoll")
		return false
	add_child(paperdoll)

	# Test boots and back
	paperdoll.set_boots("res://assets/treasure_hunter/character/boots/boot_2.png")
	if paperdoll.foot_l.texture == null or not "boot_2" in paperdoll.foot_l.texture.resource_path:
		print("FAIL: FootL texture not updated with boot_2")
		paperdoll.queue_free()
		return false

	paperdoll.set_back("res://assets/treasure_hunter/character/back/back_0.png")
	if paperdoll.cape.texture == null or not paperdoll.cape.visible:
		print("FAIL: Cape texture not set or not visible")
		paperdoll.queue_free()
		return false

	# Test helmet on bald starter stays bald, and on haired character hides/restores hair
	paperdoll.set_helmet("res://assets/treasure_hunter/character/helmet/helmet_knight.png")
	if not paperdoll.helmet.visible or paperdoll.hair.visible:
		print("FAIL: Equipping helmet should show helmet and hide hair")
		paperdoll.queue_free()
		return false

	paperdoll.set_helmet("")
	if paperdoll.helmet.visible or paperdoll.hair.visible:
		print("FAIL: Removing helmet on bald character should keep hair hidden")
		paperdoll.queue_free()
		return false

	paperdoll.set_hair("res://assets/treasure_hunter/character/hair/hair_1.png")
	paperdoll.set_helmet("res://assets/treasure_hunter/character/helmet/helmet_knight.png")
	if not paperdoll.helmet.visible or paperdoll.hair.visible:
		print("FAIL: Equipping helmet should hide equipped hair")
		paperdoll.queue_free()
		return false

	paperdoll.set_helmet("")
	if paperdoll.helmet.visible or not paperdoll.hair.visible:
		print("FAIL: Removing helmet should hide helmet and restore equipped hair")
		paperdoll.queue_free()
		return false

	# Test foot aura color
	paperdoll.set_aura_color(Color.GOLD)
	if paperdoll.aura == null or not paperdoll.aura.visible:
		print("FAIL: Aura not created or not visible")
		paperdoll.queue_free()
		return false

	paperdoll.queue_free()

	# 2. AttackSlashVFX test
	var slash := AttackSlashVFX.new()
	if slash.SLASH_FRAMES.size() != 5:
		print("FAIL: Expected 5 slash frames, got %d" % slash.SLASH_FRAMES.size())
		slash.queue_free()
		return false
	slash.setup_direction(Vector2.RIGHT, Color.WHITE)
	slash.queue_free()

	# 3. HitImpactVFX test
	var impact := HitImpactVFX.new()
	if impact.IMPACT_TEX == "":
		print("FAIL: Impact texture constant is empty")
		impact.queue_free()
		return false
	impact.queue_free()

	# 4. MovementDustVFX test
	var dust := MovementDustVFX.new()
	if dust.DUST_FRAMES.size() != 6:
		print("FAIL: Expected 6 dust frames, got %d" % dust.DUST_FRAMES.size())
		dust.queue_free()
		return false
	dust.queue_free()

	# 5. DeathTombstoneVFX test
	var tomb := DeathTombstoneVFX.new()
	if tomb.TOMBSTONE_TEX == "":
		print("FAIL: Tombstone texture constant is empty")
		tomb.queue_free()
		return false
	tomb.queue_free()

	print("PASS: Authentic THS Character Rig & VFX")
	return true


