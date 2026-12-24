class_name Overworld
extends Node2D
## One continuous map (owner request 2026-11-09): the village in the centre, then Meadow
## (tiles ±100), Ash (±200) and Snow (±300) as square rings. World position (0, 0) is the
## village centre. Ground, props, dig plots and monster camps stream in by chunk around the
## players; the region rules live in WorldLayout (pure, identical on every LAN peer).
##
## Zone id stays "town" so respawn, homestead/dungeon returns and LAN zone sync all land here.
## Each ring reuses its old field zone (greenwood / cinderwaste / frostvale in GameContent.ZONES)
## for its monster roster, mini-bosses and area boss; crossing into a ring emits that zone's
## zone_entered so quests such as "travel to Cinderwaste" still complete.

const CAMP_RESPAWN := 12.0
const MAGNET_INTERVAL := 0.15
const SAFE_SPAWN_GAP := 6     ## no monster camps within this many tiles of the village edge

@export var zone_id: String = "town"

## Kept for code that reads a field map's config (GameState.use_boss_card, tests).
var cfg: Dictionary = {}
var spawn_point: Vector2 = Vector2.ZERO
var clock_override: Dictionary = {}

var _ground: TileMapLayer
var _decor: TileMapLayer
var _decor_sources: Dictionary = {}    ## decor sheet key -> TileSet source id
var _chunks: Dictionary = {}           ## Vector2i -> {"nodes": Array, "camps": Array}
var _dig_cooldowns: Dictionary = {}    ## "x:y:i" -> unix time when the plot is back
var _spawn_rng := RandomNumberGenerator.new()
var _schedulers: Dictionary = {}       ## region -> SpawnRules.MiniBossScheduler
var _mini_bosses: Dictionary = {}      ## region -> Monster
var _world_boss: Boss = null
var _defeated_encounters: Dictionary = {}
var _area_boss: Boss = null
var _area_timer: float = 2.0
var _card_boss: Boss = null
var _boss_emit_t: float = 0.0
var _magnet_t: float = 0.0
var _stream_t: float = 0.0
var _last_region: String = ""
var _last_slice_stone: String = ""


func _ready() -> void:
	add_to_group("field_map")
	y_sort_enabled = true
	_spawn_rng.randomize()
	spawn_point = WorldLayout.tile_center(Vector2i(0, 4))
	_build_ground_layer()
	_build_bounds()
	_build_village()
	_build_altars()
	for r: Array in WorldLayout.data().get("rings", []):
		_schedulers[str(r[0])] = SpawnRules.MiniBossScheduler.new()
	_stream_chunks(true)
	_on_entered()


func _enter_tree() -> void:
	if _ground != null:
		_on_entered.call_deferred()


func _on_entered() -> void:
	GameState.current_zone = zone_id
	GameEvent.zone_entered.emit(zone_id)
	_last_region = ""
	var player := GameState.get_player()
	if player:
		var cam := player.get_node_or_null("Camera2D") as Camera2D
		if cam:
			var half := WorldLayout.world_half() * WorldLayout.tile_px()
			cam.limit_left = -half
			cam.limit_top = -half
			cam.limit_right = half
			cam.limit_bottom = half


func get_spawn_position() -> Vector2:
	return spawn_point


## Region under the local player ("village", "meadow", "ash", "snow").
func current_region() -> String:
	var player := GameState.get_player() as Node2D
	return WorldLayout.region_at_position(player.global_position) if player else "village"


# =============================================================================
# BUILD
# =============================================================================

## Ground and decal layers. Art is 16 px; the layers are drawn at integer scale 2 so one tile is
## WorldLayout.tile_px() (32) world px and every pixel matches the sprites' pixel size.
func _build_ground_layer() -> void:
	var art_px := 16
	var layer_scale := float(WorldLayout.tile_px()) / art_px
	_ground = TileMapLayer.new()
	_ground.name = "Ground"
	_ground.z_index = -10
	var ts := TileSet.new()
	ts.tile_size = Vector2i(art_px, art_px)
	var source := TileSetAtlasSource.new()
	source.texture = load(str(WorldLayout.data().get("ground_sheet", ""))) as Texture2D
	source.texture_region_size = Vector2i(art_px, art_px)
	for cell in WorldLayout.ground_cells_used():
		source.create_tile(cell)
	ts.add_source(source, 0)
	_ground.tile_set = ts
	_ground.scale = Vector2(layer_scale, layer_scale)
	_ground.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(_ground)
	_decor = TileMapLayer.new()
	_decor.name = "GroundDecor"
	_decor.z_index = -9
	var dts := TileSet.new()
	dts.tile_size = Vector2i(art_px, art_px)
	var sheets: Dictionary = WorldLayout.data().get("decor_sheets", {})
	var id := 0
	for key: String in sheets:
		var src := TileSetAtlasSource.new()
		src.texture = load(str(sheets[key])) as Texture2D
		src.texture_region_size = Vector2i(art_px, art_px)
		var used := {}
		for region: String in WorldLayout.data().get("decor", {}):
			for row: Array in WorldLayout.data()["decor"][region].get("cells", []):
				if str(row[0]) == key:
					used[Vector2i(int(row[1][0]), int(row[1][1]))] = true
		for cell: Vector2i in used:
			src.create_tile(cell)
		dts.add_source(src, id)
		_decor_sources[key] = id
		id += 1
	_decor.tile_set = dts
	_decor.scale = _ground.scale
	_decor.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(_decor)


func _build_bounds() -> void:
	var half := float(WorldLayout.world_half() * WorldLayout.tile_px())
	var walls := StaticBody2D.new()
	walls.name = "Bounds"
	walls.collision_layer = CollisionLayers.Layer.WORLD
	add_child(walls)
	var t := 64.0
	for r: Rect2 in [Rect2(-half - t, -half - t, 2 * half + 2 * t, t), Rect2(-half - t, half, 2 * half + 2 * t, t),
			Rect2(-half - t, -half, t, 2 * half), Rect2(half, -half, t, 2 * half)]:
		var cs := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = r.size
		cs.shape = shape
		cs.position = r.position + r.size * 0.5
		walls.add_child(cs)


## The village: dirt plaza, shops with their NPCs, the guide's house, the dungeon portal and the
## homestead road. Buildings are whole CC0 Ninja Adventure house tiles.
func _build_village() -> void:
	var tile := WorldLayout.tile_px()
	var place := func(key: String, t: Vector2i) -> void:
		if key == "th_chest_gold":
			var chest := WorldChest.create(277, WorldChest.ChestTier.SILVER, "")
			chest.position = Vector2(t) * tile
			add_child(chest)
			return
		var prop := OverworldProps.make(key)
		prop.position = Vector2(t) * tile
		add_child(prop)
	var v: Dictionary = WorldLayout.data().get("village", {})
	var at := func(cell: Variant) -> Vector2i:
		return Vector2i(int(cell[0]), int(cell[1]))
	for row: Array in v.get("buildings", []):
		place.call(str(row[0]), at.call(row[1]))
	for row: Array in v.get("trees", []):
		var prop := OverworldProps.make(str(row[0]))
		prop.position = WorldLayout.tile_center(at.call(row[1])) + Vector2(0, 6)
		add_child(prop)
	var blacksmith: Node2D = preload("res://sense/entities/npcs/blacksmith/blacksmith.tscn").instantiate()
	blacksmith.position = WorldLayout.tile_center(at.call(v.get("blacksmith", [-4, -2])))
	add_child(blacksmith)
	var merchant: Node2D = preload("res://sense/entities/npcs/merchant/general_goods.tscn").instantiate()
	merchant.position = WorldLayout.tile_center(at.call(v.get("merchant", [4, -2])))
	add_child(merchant)
	var portal: Node2D = preload("res://sense/maps/portal/portal.tscn").instantiate()
	portal.position = WorldLayout.tile_center(at.call(v.get("portal", [0, -8])))
	add_child(portal)
	var exit := Vector2(at.call(v.get("homestead_exit", [0, 10]))) * tile
	_add_interaction(exit + Vector2(0, 8), 30.0, "go to your homestead", func() -> void: SceneTransitionService.go_to("homestead"))


func _build_altars() -> void:
	for region: String in WorldLayout.data().get("altars", {}):
		var at := WorldLayout.tile_center(WorldLayout.altar_tile(region))
		var arch := OverworldProps.make("arch")
		arch.position = at
		add_child(arch)
		_add_interaction(at, 40.0, "world boss altar", _on_altar_interact)


func _add_interaction(pos: Vector2, radius: float, action: String, callback: Callable) -> void:
	var area: InteractionArea = preload("res://sense/components/interaction_scene.tscn").instantiate()
	var cs := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = radius
	cs.shape = shape
	area.add_child(cs)
	area.position = pos
	add_child(area)
	area.action_name = action
	area.interact = callback


# =============================================================================
# CHUNK STREAMING
# =============================================================================

func _anchor_positions() -> Array[Vector2]:
	var out: Array[Vector2] = []
	var player := GameState.get_player() as Node2D
	if player:
		out.append(player.global_position)
	if LanSession.is_host():
		for pos: Variant in LanSession.peer_positions.values():
			if pos is Vector2:
				out.append(pos)
	if out.is_empty():
		out.append(spawn_point)
	return out


func _stream_chunks(force: bool = false) -> void:
	var active := int(WorldLayout.data().get("active_radius_chunks", 3))
	var keep := int(WorldLayout.data().get("unload_radius_chunks", 5))
	var wanted := {}
	var anchors := _anchor_positions()
	for pos in anchors:
		var c := WorldLayout.chunk_of(WorldLayout.tile_of(pos))
		for dy in range(-active, active + 1):
			for dx in range(-active, active + 1):
				wanted[c + Vector2i(dx, dy)] = true
	for c: Vector2i in wanted:
		if not _chunks.has(c):
			_load_chunk(c)
	for c: Vector2i in _chunks.keys():
		var near := false
		for pos in anchors:
			var ac := WorldLayout.chunk_of(WorldLayout.tile_of(pos))
			if maxi(absi(c.x - ac.x), absi(c.y - ac.y)) <= keep:
				near = true
				break
		if not near:
			_unload_chunk(c)


func is_chunk_loaded(chunk: Vector2i) -> bool:
	return _chunks.has(chunk)


func _load_chunk(c: Vector2i) -> void:
	var n := WorldLayout.chunk_tiles()
	var half := WorldLayout.world_half()
	var entry := {"nodes": [], "camps": []}
	_chunks[c] = entry
	var origin := c * n
	if maxi(absi(origin.x), absi(origin.y)) > half + n:
		return
	for y in range(n):
		for x in range(n):
			var t := origin + Vector2i(x, y)
			if maxi(absi(t.x), absi(t.y)) > half:
				continue
			_ground.set_cell(t, 0, WorldLayout.ground_cell(t))
			var decal := WorldLayout.decor_at(t)
			if not decal.is_empty():
				_decor.set_cell(t, int(_decor_sources.get(decal[0], 0)), decal[1])
	## Chunks that straddle the village edge still get content on their outer tiles: use the
	## region of the corner farthest from the centre.
	var far := origin
	for corner: Vector2i in [origin + Vector2i(n - 1, 0), origin + Vector2i(0, n - 1), origin + Vector2i(n - 1, n - 1)]:
		if maxi(absi(corner.x), absi(corner.y)) > maxi(absi(far.x), absi(far.y)):
			far = corner
	var chunk_region := WorldLayout.region_at(far)
	if WorldLayout.region_at(origin + Vector2i(n / 2, n / 2)) not in ["village", ""]:
		chunk_region = WorldLayout.region_at(origin + Vector2i(n / 2, n / 2))
	if chunk_region == "village" or chunk_region.is_empty():
		return
	_populate_chunk(c, entry, chunk_region)


func _populate_chunk(c: Vector2i, entry: Dictionary, region: String) -> void:
	var n := WorldLayout.chunk_tiles()
	var origin := c * n
	var tile := WorldLayout.tile_px()
	var rng := WorldLayout.chunk_rng(c, 11)
	var props: Array = (WorldLayout.data().get("props", {}) as Dictionary).get(region, [])
	var count := int((WorldLayout.data().get("props_per_chunk", {}) as Dictionary).get(region, 0))
	var taken := {}   ## tiles already used by a prop (and its surroundings) or a plot
	for i in range(count):
		var t := origin + Vector2i(rng.randi_range(1, n - 2), rng.randi_range(1, n - 2))
		if not _free_tile(t, region) or taken.has(t):
			continue
		var key := _weighted_key(props, rng)
		if not OverworldProps.has(key):
			continue
		var prop := OverworldProps.make(key)
		prop.position = WorldLayout.tile_center(t) + Vector2(0, 6)
		add_child(prop)
		entry["nodes"].append(prop)
		for dy in range(-2, 1):
			for dx in range(-1, 2):
				taken[t + Vector2i(dx, dy)] = true
	## Digging is the core loop: plots cover every ring densely, each slice adding its stone.
	var plots := int((WorldLayout.data().get("dig_spots_per_chunk", {}) as Dictionary).get(region, 0))
	for i in range(plots):
		var t := origin + Vector2i(rng.randi_range(0, n - 1), rng.randi_range(0, n - 1))
		var tile_region := WorldLayout.region_at(t)
		if taken.has(t) or tile_region.is_empty() or tile_region == "village" or not _free_tile(t, tile_region):
			continue
		taken[t] = true
		var spot := DigSpot.create(WorldLayout.hash2(t.x, t.y, 3), DigTileCatalog.pick_tile(tile_region, rng))
		spot.position = WorldLayout.tile_center(t)
		var stone_tile := t
		spot.bonus_roll = func(r: RandomNumberGenerator) -> Dictionary: return WorldLayout.slice_stone_drop(stone_tile, r)
		var key := "%d:%d:%d" % [c.x, c.y, i]
		spot.set_meta("cooldown_key", key)
		add_child(spot)
		var back_at := float(_dig_cooldowns.get(key, 0.0))
		var now := Time.get_unix_time_from_system()
		if back_at > now:
			spot._depleted = true
			spot._respawn_left = back_at - now
			spot.monitoring = false
		entry["nodes"].append(spot)
	# Authentic THS world chests (25% chance per chunk in wilderness rings)
	if rng.randf() < 0.25:
		var ct := origin + Vector2i(rng.randi_range(2, n - 3), rng.randi_range(2, n - 3))
		var c_region := WorldLayout.region_at(ct)
		if _free_tile(ct, c_region) and not taken.has(ct):
			taken[ct] = true
			var c_tier := WorldChest.ChestTier.SILVER
			var c_box := 277
			var c_key := ""
			match c_region:
				"ash":
					c_tier = WorldChest.ChestTier.UNDEAD
					c_box = 110
					c_key = "undead_key"
				"snow":
					c_tier = WorldChest.ChestTier.DIAMOND
					c_box = 156
					c_key = "diamond_key"
				_:
					c_tier = WorldChest.ChestTier.SILVER
					c_box = 277
					c_key = ""
			var wchest := WorldChest.create(c_box, c_tier, c_key)
			wchest.position = WorldLayout.tile_center(ct)
			add_child(wchest)
			entry["nodes"].append(wchest)
	if LanSession.mode == LanSession.Mode.CLIENT:
		return
	var camps := int((WorldLayout.data().get("camps_per_chunk", {}) as Dictionary).get(region, 0))
	var roster: Array = (GameContent.ZONES.get(WorldLayout.zone_for_region(region), {}) as Dictionary).get("spawns", [])
	for i in range(camps):
		var t := origin + Vector2i(rng.randi_range(2, n - 3), rng.randi_range(2, n - 3))
		if maxi(absi(t.x), absi(t.y)) <= WorldLayout.village_half() + SAFE_SPAWN_GAP or WorldLayout.region_at(t) != region:
			continue
		var monster_id := _weighted_key(roster, rng)
		if monster_id.is_empty():
			continue
		var camp := {"id": monster_id, "pos": WorldLayout.tile_center(t), "monster": null, "timer": 0.0}
		entry["camps"].append(camp)
		_spawn_camp(camp)


func _free_tile(t: Vector2i, region: String) -> bool:
	if WorldLayout.region_at(t) != region:
		return false
	for altar_region: String in WorldLayout.data().get("altars", {}):
		if (WorldLayout.altar_tile(altar_region) - t).length() < 6.0:
			return false
	return true


func _weighted_key(table: Array, rng: RandomNumberGenerator) -> String:
	var total := 0
	for row: Array in table:
		total += int(row[1])
	if total <= 0:
		return ""
	var roll := rng.randi_range(1, total)
	for row: Array in table:
		roll -= int(row[1])
		if roll <= 0:
			return str(row[0])
	return str(table.back()[0])


func _unload_chunk(c: Vector2i) -> void:
	var entry: Dictionary = _chunks[c]
	var n := WorldLayout.chunk_tiles()
	for node: Variant in entry["nodes"]:
		if node is DigSpot and is_instance_valid(node) and (node as DigSpot)._depleted:
			_dig_cooldowns[str((node as DigSpot).get_meta("cooldown_key"))] = Time.get_unix_time_from_system() + (node as DigSpot)._respawn_left
		if is_instance_valid(node):
			(node as Node).queue_free()
	for camp: Dictionary in entry["camps"]:
		var m: Variant = camp.get("monster")
		if m != null and is_instance_valid(m) and not (m as Monster).is_dead() and (m as Monster).target == null:
			(m as Monster).queue_free()
	var origin := c * n
	for y in range(n):
		for x in range(n):
			_ground.erase_cell(origin + Vector2i(x, y))
			_decor.erase_cell(origin + Vector2i(x, y))
	_chunks.erase(c)


func _elites_alive() -> int:
	var count := 0
	for entry: Dictionary in _chunks.values():
		for camp: Dictionary in entry["camps"]:
			var m: Variant = camp.get("monster")
			if m != null and is_instance_valid(m) and (m as Monster).elite:
				count += 1
	return count


func _spawn_camp(camp: Dictionary) -> void:
	var elite := SpawnRules.roll_elite(_spawn_rng, _elites_alive())
	var m := Monster.create(camp["id"], elite)
	m.network_zone_id = zone_id
	m.position = camp["pos"] + Vector2(randf_range(-16, 16), randf_range(-16, 16))
	add_child(m)
	camp["monster"] = m
	camp["timer"] = CAMP_RESPAWN
	if elite:
		RingFX.spawn(get_tree(), m.global_position, 34.0, Color(1.0, 0.82, 0.25), 0.6)
		GameEvent.toast.emit("An elite %s prowls nearby" % GameContent.MONSTERS[camp["id"]].get("elite_name", GameContent.MONSTERS[camp["id"]]["name"]), Color(1.0, 0.82, 0.25))


# =============================================================================
# RUNTIME
# =============================================================================

func _process(delta: float) -> void:
	_stream_t -= delta
	if _stream_t <= 0.0:
		_stream_t = 0.25
		_stream_chunks()
	_track_region()
	_magnet_t -= delta
	if _magnet_t <= 0.0:
		_magnet_t = MAGNET_INTERVAL
		_magnet_loot()
	if LanSession.mode == LanSession.Mode.CLIENT:
		return
	for entry: Dictionary in _chunks.values():
		for camp: Dictionary in entry["camps"]:
			var m: Variant = camp["monster"]
			if m == null or not is_instance_valid(m) or (m as Monster).is_dead():
				camp["timer"] = float(camp["timer"]) - delta
				if float(camp["timer"]) <= 0.0:
					_spawn_camp(camp)
	_process_world_boss(delta)
	_process_mini_bosses(delta)
	_process_area_boss(delta)


## Crossing into a ring: toast + that zone's zone_entered (quests "travel to …").
func _track_region() -> void:
	_track_slice()
	var region := current_region()
	if region == _last_region:
		return
	var first := _last_region.is_empty()
	_last_region = region
	if region == "village":
		if not first:
			GameEvent.toast.emit("Hearthmoor village (safe)", UiTheme.C_GOOD)
		return
	var legacy_zone := WorldLayout.zone_for_region(region)
	GameEvent.zone_entered.emit(legacy_zone)
	GameEvent.toast.emit("Entering %s" % GameContent.ZONES.get(legacy_zone, {}).get("name", region), Color(1.0, 0.85, 0.5))


## Walking into a new stone slice names the stone it yields.
func _track_slice() -> void:
	var player := GameState.get_player() as Node2D
	if player == null:
		return
	var stone := WorldLayout.slice_stone_at(WorldLayout.tile_of(player.global_position))
	if stone == _last_slice_stone:
		return
	_last_slice_stone = stone
	if not stone.is_empty():
		GameEvent.toast.emit("%s vein — dig here for %ss" % [GemCatalog.type_def(stone).get("name", stone), GemCatalog.type_def(stone).get("name", stone)], Color(0.75, 0.9, 1.0))


func current_slice_stone() -> String:
	return _last_slice_stone


func _process_world_boss(delta: float) -> void:
	_boss_emit_t -= delta
	if _boss_emit_t > 0.0:
		return
	_boss_emit_t = 0.5
	var status := WorldBossSchedule.status_at(clock_override if not clock_override.is_empty() else Time.get_datetime_dict_from_system())
	var alive := _world_boss != null and is_instance_valid(_world_boss) and not _world_boss.is_dead()
	if alive and (not bool(status["active"]) or str(status["encounter_id"]) != _world_boss.encounter_id):
		GameEvent.toast.emit("%s returns to its slumber." % _world_boss.def.get("name", "The boss"), Color(0.8, 0.8, 1.0))
		_world_boss.queue_free()
		_world_boss = null
		alive = false
	if bool(status["active"]) and not alive:
		var enc := str(status["encounter_id"])
		var region := WorldLayout.region_for_zone(str(status["zone"]))
		if not region.is_empty() and not _defeated_encounters.has(enc) and not GameState.has_claimed(enc):
			_summon_world_boss(str(status["boss_id"]), enc, WorldLayout.tile_center(WorldLayout.altar_tile(region)))
			alive = true
	if alive:
		GameEvent.world_boss_timer.emit(zone_id, -float(status["seconds_left"]))
	else:
		GameEvent.world_boss_timer.emit(zone_id, float(status["seconds_to_next"]))


func _summon_world_boss(boss_id: String, encounter_id: String, at: Vector2) -> Boss:
	var boss := Monster.create(boss_id) as Boss
	boss.encounter_id = encounter_id
	boss.network_zone_id = zone_id
	boss.position = at + Vector2(0, 40)
	add_child(boss)
	_world_boss = boss
	boss.monster_died.connect(func(_m: Monster) -> void: _defeated_encounters[encounter_id] = true)
	RingFX.spawn(get_tree(), boss.position, 60.0, Color(0.8, 0.3, 1.0), 0.6)
	return boss


## Mini-bosses (sheet 05 §7): one scheduler per ring, only while a player is in that ring; they
## appear in the ring, away from the village, near (but not on top of) the player.
func _process_mini_bosses(delta: float) -> void:
	var region := current_region()
	if not _schedulers.has(region):
		return
	var alive: Variant = _mini_bosses.get(region)
	if alive != null and is_instance_valid(alive) and not (alive as Monster).is_dead():
		return
	var scheduler: SpawnRules.MiniBossScheduler = _schedulers[region]
	if scheduler.tick(delta, _spawn_rng):
		var pool: Array = (GameContent.ZONES.get(WorldLayout.zone_for_region(region), {}) as Dictionary).get("mini_bosses", [])
		if not pool.is_empty():
			spawn_mini_boss(str(pool[_spawn_rng.randi_range(0, pool.size() - 1)]), region)


func spawn_mini_boss(boss_id: String, region: String = "") -> Monster:
	if region.is_empty():
		region = current_region()
	var existing: Variant = _mini_bosses.get(region)
	if existing != null and is_instance_valid(existing) and not (existing as Monster).is_dead():
		return null
	var player := GameState.get_player() as Node2D
	var base := player.global_position if player else spawn_point
	var pos := base
	for attempt in range(40):
		var p := base + Vector2.from_angle(_spawn_rng.randf() * TAU) * _spawn_rng.randf_range(220.0, 420.0)
		if WorldLayout.region_at_position(p) == region:
			pos = p
			break
	var boss := Monster.create(boss_id)
	boss.network_zone_id = zone_id
	boss.position = pos
	add_child(boss)
	_mini_bosses[region] = boss
	var scheduler: SpawnRules.MiniBossScheduler = _schedulers.get(region)
	if scheduler:
		boss.monster_died.connect(func(_m: Monster) -> void: scheduler.on_defeated())
	GameEvent.toast.emit("%s appeared nearby!" % GameContent.MONSTERS[boss_id]["name"], Color(1.0, 0.5, 0.35))
	return boss


func _process_area_boss(delta: float) -> void:
	for region: String in WorldLayout.data().get("area_boss_spots", {}):
		var boss_id := str((GameContent.ZONES.get(WorldLayout.zone_for_region(region), {}) as Dictionary).get("area_boss", ""))
		if boss_id.is_empty() or (_area_boss != null and is_instance_valid(_area_boss) and not _area_boss.is_dead()):
			continue
		var spot: Array = WorldLayout.data()["area_boss_spots"][region]
		var t := Vector2i(int(spot[0]), int(spot[1]))
		if not is_chunk_loaded(WorldLayout.chunk_of(t)):
			continue
		_area_timer -= delta
		if _area_timer > 0.0:
			continue
		_area_timer = float(BossCatalog.boss(boss_id).get("respawn", 600.0))
		_area_boss = Monster.create(boss_id) as Boss
		_area_boss.network_zone_id = zone_id
		_area_boss.position = WorldLayout.tile_center(t)
		add_child(_area_boss)


## Boss Summon Card: appears beside the player; null (card kept) while one is alive.
func summon_card_boss(boss_id: String) -> Boss:
	if _card_boss != null and is_instance_valid(_card_boss) and not _card_boss.is_dead():
		return null
	if BossCatalog.boss(boss_id).is_empty():
		return null
	var player := GameState.get_player() as Node2D
	var pos := (player.global_position if player else spawn_point) + Vector2(0, -90)
	_card_boss = Monster.create(boss_id) as Boss
	_card_boss.network_zone_id = zone_id
	add_child(_card_boss)
	_card_boss.global_position = pos
	_card_boss.home = pos
	RingFX.spawn(get_tree(), pos, 70.0, Color(0.9, 0.5, 1.0), 0.8)
	GameEvent.toast.emit("%s answers the summons!" % GameContent.MONSTERS[boss_id]["name"], Color(0.9, 0.5, 1.0))
	return _card_boss


func _on_altar_interact() -> void:
	var status := WorldBossSchedule.status_at(Time.get_datetime_dict_from_system())
	var next := str(status["next_boss"])
	var wait := int(status["seconds_to_next"])
	if bool(status["active"]):
		GameEvent.toast.emit("%s is up at the %s altar!" % [GameContent.MONSTERS[status["boss_id"]]["name"], GameContent.ZONES[status["zone"]]["name"]], Color(1, 0.6, 0.4))
		return
	GameEvent.toast.emit("Next world boss: %s at %s in %dh %02dm." % [GameContent.MONSTERS.get(next, {}).get("name", next), GameContent.ZONES.get(str(status["next_zone"]), {}).get("name", ""), wait / 3600, (wait % 3600) / 60], Color(1, 0.8, 0.5))


func _magnet_loot() -> void:
	var player := GameState.get_player() as Node2D
	if player == null:
		return
	var radius := 30.0 + float(GameState.compute_base_stats().get("magnet", 0.0))
	var root := get_tree().current_scene
	if root == null:
		return
	for child in root.get_children():
		if child is GameItem and not child._is_collected and child.pickup_mode != GameItem.PickupMode.INTERACT:
			if (child as Node2D).global_position.distance_to(player.global_position) <= radius:
				child.magnet_collect(player, 0.2)
