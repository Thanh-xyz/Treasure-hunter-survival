extends Node
## Owner request 2026-11-09: one overworld, the village in the centre, Meadow (±100 tiles), Ash
## (±200) and Snow (±300) as rings with clearly different ground, streamed in chunks.

var _failures: Array[String] = []
var _zones_entered: Array[String] = []


func _ready() -> void:
	SaveService.enabled = false
	_test_regions()
	_test_ground_distinct()
	_test_patches_and_decor()
	_test_village_layout()
	_test_stone_slices()
	await _test_scene()
	if _failures.is_empty():
		print("[OVERWORLD TEST] ALL PASSED")
		get_tree().quit(0)
	else:
		print("[OVERWORLD TEST] %d FAILED" % _failures.size())
		get_tree().quit(1)


func _test_regions() -> void:
	var wobble := float(WorldLayout.data().get("border_wobble", 5.0))
	_check(WorldLayout.region_at(Vector2i.ZERO) == "village", "centre is the village")
	_check(WorldLayout.region_at(Vector2i(WorldLayout.village_half(), -WorldLayout.village_half())) == "village", "village corner")
	_check(WorldLayout.region_at(Vector2i(0, 301)) == "", "nothing beyond ±300")
	_check(WorldLayout.world_half() == 300, "world is ±300 tiles")
	var margin := int(ceil(wobble)) + 1
	for side: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		for along in range(-90, 91, 30):
			var perp := Vector2i(side.y, side.x) * along
			_check(WorldLayout.region_at(side * (100 - margin) + perp) == "meadow", "meadow inside 100 (%s)" % [side * (100 - margin) + perp])
			_check(WorldLayout.region_at(side * (100 + margin) + perp) == "ash", "ash just past 100")
			_check(WorldLayout.region_at(side * (200 - margin) + perp) == "ash", "ash inside 200")
			_check(WorldLayout.region_at(side * (200 + margin) + perp) == "snow", "snow just past 200")
			_check(WorldLayout.region_at(side * 300 + perp) == "snow", "snow up to 300")
	_check(WorldLayout.zone_for_region("meadow") == "greenwood" and WorldLayout.zone_for_region("ash") == "cinderwaste" and WorldLayout.zone_for_region("snow") == "frostvale", "rings use the old field rosters")
	for region: String in ["meadow", "ash", "snow"]:
		_check(WorldLayout.region_at(WorldLayout.altar_tile(region)) == region, "%s altar sits in its region" % region)
	_check(WorldLayout.chunk_of(Vector2i(-1, -1)) == Vector2i(-1, -1) and WorldLayout.chunk_of(Vector2i(15, 16)) == Vector2i(0, 1), "chunk coordinates floor correctly")


## Owner request: colours between regions must be completely different, so no ground cell is
## shared between two regions and no tile borrows its neighbour's ground.
func _cells_of(region: String) -> Dictionary:
	var g: Dictionary = WorldLayout.data()["ground"][region]
	var out := {}
	for key: String in ["base", "patch_fill"]:
		for row: Array in g.get(key, []):
			out[Vector2i(int(row[0][0]), int(row[0][1]))] = true
	var o: Array = g["patch_slice"]
	for y in range(3):
		for x in range(3):
			out[Vector2i(int(o[0]) + x, int(o[1]) + y)] = true
	return out


func _test_ground_distinct() -> void:
	var regions := ["village", "meadow", "ash", "snow"]
	var sets := {}
	for r: String in regions:
		sets[r] = _cells_of(r)
	for i in range(regions.size()):
		for j in range(i + 1, regions.size()):
			for cell: Vector2i in sets[regions[i]]:
				_check(not (sets[regions[j]] as Dictionary).has(cell), "%s and %s share no ground cell (%s)" % [regions[i], regions[j], cell])
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	var mismatched := 0
	for i in range(4000):
		var t := Vector2i(rng.randi_range(-300, 300), rng.randi_range(-300, 300))
		var r := WorldLayout.region_at(t)
		if not (sets[r] as Dictionary).has(WorldLayout.ground_cell(t)):
			mismatched += 1
	_check(mismatched == 0, "every sampled tile uses its own region's ground (%d off)" % mismatched)
	_check(WorldLayout.ground_cell(Vector2i(57, -31)) == WorldLayout.ground_cell(Vector2i(57, -31)), "ground is deterministic")


func _test_patches_and_decor() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	var patches := 0
	var decals := 0
	for i in range(4000):
		var t := Vector2i(rng.randi_range(-300, 300), rng.randi_range(-300, 300))
		var rect := WorldLayout.patch_rect_at(t)
		if rect.size != Vector2i.ZERO and rect != WorldLayout.plaza_rect():
			patches += 1
			var r := WorldLayout.region_at(t)
			for corner: Vector2i in [rect.position, rect.end - Vector2i.ONE]:
				_check(WorldLayout.region_at(corner) == r, "patch %s stays inside %s" % [rect, r])
			_check(rect.size.x >= 2 and rect.size.y >= 2, "patches are at least 2x2 so the 9-slice works")
		var decal := WorldLayout.decor_at(t)
		if not decal.is_empty():
			decals += 1
			var own: Array = WorldLayout.data()["decor"][WorldLayout.region_at(t)]["cells"]
			var found := false
			for row: Array in own:
				if str(row[0]) == decal[0] and Vector2i(int(row[1][0]), int(row[1][1])) == decal[1]:
					found = true
			_check(found, "decal at %s comes from its own region" % [t])
	_check(patches > 40, "ground has patches (%d)" % patches)
	_check(decals > 40, "ground has decals (%d)" % decals)


func _test_village_layout() -> void:
	var v: Dictionary = WorldLayout.data()["village"]
	var plaza := WorldLayout.plaza_rect()
	for row: Array in v["buildings"]:
		_check(WorldLayout.region_at(Vector2i(int(row[1][0]), int(row[1][1]))) == "village", "%s is in the village" % row[0])
	for key: String in ["blacksmith", "merchant", "portal"]:
		_check(plaza.has_point(Vector2i(int(v[key][0]), int(v[key][1]))), "%s stands on the plaza" % key)
	_check(plaza.has_point(WorldLayout.tile_of(WorldLayout.tile_center(Vector2i(0, 4)))), "spawn is on the plaza")
	for x in range(plaza.position.x, plaza.end.x):
		_check(WorldLayout.region_at(Vector2i(x, plaza.position.y)) == "village" and WorldLayout.region_at(Vector2i(x, plaza.end.y - 1)) == "village", "plaza inside the village")


## Owner request 2026-11-09: the map is cut into small slices, each yielding one stone type.
func _test_stone_slices() -> void:
	var cfg: Dictionary = WorldLayout.data()["slices"]
	_check(WorldLayout.slice_stone(WorldLayout.slice_of(Vector2i.ZERO)) == "", "the village slice yields no stone")
	var seen := {}
	var same_neighbour := 0
	for sy in range(-14, 15):
		for sx in range(-14, 15):
			var sl := Vector2i(sx, sy)
			var stone := WorldLayout.slice_stone(sl)
			if stone.is_empty():
				continue
			var region := WorldLayout.region_at(WorldLayout.slice_center(sl))
			_check(stone in (cfg["pools"][region] as Array), "slice %s stone %s belongs to %s" % [sl, stone, region])
			seen[stone] = true
			if stone == WorldLayout.slice_stone(sl + Vector2i(-1, 0)) or stone == WorldLayout.slice_stone(sl + Vector2i(0, -1)):
				same_neighbour += 1
	_check(seen.size() >= 9, "many stone types across the map (%d)" % seen.size())
	_check(same_neighbour < 40, "neighbouring slices mostly differ (%d repeats)" % same_neighbour)
	for region: String in cfg["pools"]:
		for stone: String in cfg["pools"][region]:
			for row: Array in cfg["tiers"][region]:
				_check(ItemDatabase.get_item(GemCatalog.item_id(stone, int(row[0]))) != null, "%s tier %d exists" % [stone, int(row[0])])
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	var tile := Vector2i(150, 3)
	var stone_here := WorldLayout.slice_stone_at(tile)
	var hits := 0
	for i in range(2000):
		var drop := WorldLayout.slice_stone_drop(tile, rng)
		if not drop.is_empty():
			hits += 1
			_check(GemCatalog.parse(str(drop["item_id"])).get("type", "") == stone_here, "drop matches the slice stone")
	var expected := int(cfg["stone_chance"]["ash"]) * 20
	_check(absi(hits - expected) < 120, "ash slice drop rate near %d%% (%d / 2000)" % [int(cfg["stone_chance"]["ash"]), hits])


func _test_scene() -> void:
	GameEvent.zone_entered.connect(func(z: String) -> void: _zones_entered.append(z))
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	for _i in range(5):
		await get_tree().process_frame
	main.startup_gate._choose_local()
	await get_tree().create_timer(1.0).timeout
	var map := get_tree().get_first_node_in_group("field_map")
	_check(map is Overworld, "town is the overworld")
	if not map is Overworld:
		return
	var world := map as Overworld
	var player := GameState.get_player() as Node2D
	_check(GameState.current_zone == "town", "start zone is town")
	_check(world.current_region() == "village", "player starts in the village")
	_check(get_tree().get_nodes_in_group("monster").filter(func(m) -> bool: return WorldLayout.region_at_position((m as Node2D).global_position) == "village").is_empty(), "no monsters in the village")
	_check(world.is_chunk_loaded(Vector2i.ZERO), "centre chunk loaded")
	# Village: card bosses refuse to spawn there.
	GameState.get_inventory().add_item(ItemDatabase.get_item("card_ash_destroyer"), 1)
	_check(GameState.use_boss_card("card_ash_destroyer") != "", "boss card is refused in the village")
	# Walk into the Ash ring.
	_zones_entered.clear()
	player.global_position = WorldLayout.tile_center(Vector2i(150, 0))
	world._stream_chunks()
	world._track_region()
	var chunk := WorldLayout.chunk_of(Vector2i(150, 0))
	_check(world.is_chunk_loaded(chunk), "chunk under the player streams in")
	_check(not world.is_chunk_loaded(Vector2i.ZERO), "far chunks unload")
	_check(world.current_region() == "ash", "region is ash")
	_check("cinderwaste" in _zones_entered, "entering the ash completes 'travel to Cinderwaste' (%s)" % [_zones_entered])
	var spots := get_tree().get_nodes_in_group("dig_spot").filter(func(s) -> bool: return is_instance_valid(s) and not (s as Node).is_queued_for_deletion() and WorldLayout.region_at_position((s as Node2D).global_position) == "ash")
	_check(not spots.is_empty(), "dig plots spawn in the ash")
	var in_chunk := spots.filter(func(sp) -> bool: return WorldLayout.chunk_of(WorldLayout.tile_of((sp as Node2D).global_position)) == chunk)
	_check(in_chunk.size() >= 15, "plots are dense (%d in one chunk)" % in_chunk.size())
	_check(spots.all(func(sp) -> bool: return (sp as DigSpot).bonus_roll.is_valid()), "every overworld plot rolls its slice stone")
	world._track_slice()
	_check(world.current_slice_stone() == WorldLayout.slice_stone_at(WorldLayout.tile_of(player.global_position)), "slice under the player is tracked")
	if not spots.is_empty():
		var tile: String = (spots[0] as DigSpot).tile_id
		_check(tile in DigTileCatalog.region_tiles("ash"), "ash plots use ash tiles (%s)" % tile)
		_check(not DigTileCatalog.sprite(tile).is_empty(), "plot has sprite art")
	_check(not DigTileCatalog.sprite("", true).is_empty(), "dug-out plots have a hole sprite")
	# The Ash card works out in the Ash ring and the boss appears there.
	var before := get_tree().get_nodes_in_group("monster").size()
	_check(GameState.use_boss_card("card_ash_destroyer") == "", "Ash card summons in the Ash ring")
	_check(GameState.get_inventory().get_item_count("card_ash_destroyer") == 0, "the card is used up")
	var bosses := get_tree().get_nodes_in_group("monster").filter(func(m) -> bool: return m is Boss and is_instance_valid(m))
	var card_boss: Boss = world._card_boss
	_check(card_boss != null and WorldLayout.region_at_position(card_boss.global_position) == "ash", "card boss stands in the Ash (%d -> %d monsters)" % [before, get_tree().get_nodes_in_group("monster").size()])
	# Riding: the rider sits in the saddle (legs hidden) and stands again on dismount.
	GameState.mounts["gale_stag"] = GameState._new_mount_record()
	GameState.select_mount("gale_stag")
	GameState.set_mounted(true)
	var rider: AnimatedSprite2D = player.anim
	var mat := rider.material as ShaderMaterial
	_check(mat != null and float(mat.get_shader_parameter("cut_y")) < 100.0, "mounted rider's legs are hidden")
	_check(rider.position.y < player.mount_sprite.position.y, "rider sits above the mount's centre")
	GameState.set_mounted(false)
	_check(float(mat.get_shader_parameter("cut_y")) >= 1000.0 and rider.position == player.SPRITE_BASE_POS, "dismounting shows the whole character again")
	world.queue_free()
	await get_tree().process_frame


func _check(ok: bool, label: String) -> void:
	if not ok:
		_failures.append(label)
		print("FAIL: %s" % label)
