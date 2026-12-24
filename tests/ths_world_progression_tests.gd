extends Node
const Service = preload("res://sense/systems/world/ths_world_progression_service.gd")
const Layout = preload("res://sense/maps/world/world_layout.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func read_source(path: String) -> Dictionary:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 contracts unchanged")
	test_catalogs()
	test_zones()
	test_penalties()
	print("World progression: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func test_catalogs() -> void:
	var world := read_source(Service.WORLD_PATH)
	var dig := read_source(Service.DIG_PATH)
	var loot := read_source(Service.LOOT_PATH)
	var objects := read_source(Service.OBJECTS_PATH)
	check(Service.get_overworld() == world, "exact overworld schema")
	check(Service.get_dig_tiles() == dig, "exact dig schema")
	check(Service.get_loot_tables() == loot, "exact loot schema")
	check(Service.get_objects() == objects, "exact approximate object schema")
	for id: String in dig.tiles:
		var tile := Service.get_dig_tile(id)
		check(tile == dig.tiles[id], "exact tile " + id)
		check(not Service.get_loot_table(tile.loot).is_empty(), "tile loot reference " + id)
		tile.respawn[0] = -1
		check(Service.get_dig_tile(id) == dig.tiles[id], "nested tile isolation " + id)
	for id: String in loot.tables:
		var table := Service.get_loot_table(id)
		check(table == loot.tables[id], "exact relative weights/quantities " + id)
		table[0][1] = -1
		check(Service.get_loot_table(id) == loot.tables[id], "nested loot isolation " + id)
	for row: Dictionary in objects.square_blocks:
		var block := Service.get_square_block(row.block_index)
		check(block == row and block.hp_is_approximate, "block fidelity")
		block.hp = -1
		check(Service.get_square_block(row.block_index) == row, "block isolation")
	var copy := Service.get_objects()
	copy.provenance.confidence = "wrong"
	copy.square_blocks.clear()
	check(Service.get_objects() == objects, "objects deep isolation")
	copy = Service.get_overworld()
	copy.rings[0][1] = 999
	check(Service.get_overworld() == world, "world deep isolation")
	copy = Service.get_dig_tiles()
	copy.regions.meadow.tiles.clear()
	check(Service.get_dig_tiles() == dig, "dig catalog isolation")
	copy = Service.get_loot_tables()
	copy.tables.clear()
	check(Service.get_loot_tables() == loot, "loot catalog isolation")
	for bad: Variant in [null, true, 1, 1.5, [], {}, "", "missing", "SOFT_SOIL"]:
		check(Service.get_dig_tile(bad).is_empty(), "invalid tile")
		check(Service.get_loot_table(bad).is_empty(), "invalid loot")
	for bad: Variant in [null, true, "0", -1, 9, 0.5, NAN, INF, [], {}]:
		check(Service.get_square_block(bad).is_empty(), "invalid block")

func test_zones() -> void:
	check(Service.list_zones() == ["village", "meadow", "ash", "snow"], "zone order")
	var zones := Service.list_zones()
	zones.clear()
	check(Service.list_zones().size() == 4, "zone list isolation")
	for row: Array in [[0, 0, "village"], [14, -14, "village"], [15, 0, "meadow"],
		[50, -50, "meadow"], [-150, 0, "ash"], [0, 250, "snow"],
		[300, 300, "snow"], [-300, -300, "snow"], [301, 0, ""], [0, -301, ""]]:
		check(Service.zone_at(row[0], row[1]) == row[2], "known ring")
	# Exhaust both axes, all four edges, corners, wobbling borders and outer clamp.
	for n in range(-302, 303):
		for tile: Vector2i in [Vector2i(n, 0), Vector2i(0, n), Vector2i(n, n),
			Vector2i(n, -n), Vector2i(n, 100), Vector2i(200, n)]:
			var expected := Layout.region_at(tile)
			check(Service.zone_at(tile.x, tile.y) == expected, "layout boundary parity")
			check(Service.is_danger_at(tile.x, tile.y) == (expected in ["ash", "snow"]), "danger parity")
	for bad: Variant in [null, true, "0", [], {}, 0.5, NAN, INF, -INF, 1e30]:
		check(Service.zone_at(bad, 0).is_empty(), "invalid x")
		check(Service.zone_at(0, bad).is_empty(), "invalid y")
		check(not Service.is_danger_at(bad, 0), "invalid danger flag")
	check(Service.zone_at(14.0, -14.0) == "village", "integral JSON coords")

func test_penalties() -> void:
	for row: Array in [["village", "safe", 0.10, 0], ["town", "safe", 0.10, 0],
		["meadow", "neutral", 0.20, 0], ["greenwood", "neutral", 0.20, 0],
		["ash", "danger", 0.30, 1], ["cinderwaste", "danger", 0.30, 1],
		["snow", "danger", 0.30, 1], ["frostvale", "danger", 0.30, 1]]:
		var descriptor := Service.get_death_penalty(row[0])
		check(descriptor.category == row[1], "category")
		check(descriptor.gold_drop_rate == row[2], "Dialog 10 gold rate")
		check(descriptor.item_drop_count == row[3], "Dialog 10 item count")
		check(descriptor.pk_enabled == (row[1] != "safe"), "Dialog 10 PK")
		check(Service.is_danger_zone(row[0]) == (row[1] == "danger"), "alias danger")
		check(descriptor.source == Service.ZONE_RULE_SOURCE, "provenance")
		descriptor.gold_drop_rate = 99
		check(Service.get_death_penalty(row[0]).gold_drop_rate == row[2], "descriptor isolation")
	for bad: Variant in [null, true, 0, [], {}, "", "missing", "ASH", "undead"]:
		check(Service.get_death_penalty(bad).is_empty(), "unknown penalty fails closed")
		check(not Service.is_danger_zone(bad), "unknown zone flag")
