class_name WorldLayout
extends RefCounted
## The continuous overworld (res://data/world/overworld.json): the village in the centre, then
## Meadow, Ash and Snow as square rings around it. Tile coordinates are relative to the centre
## (0, 0). Everything here is pure and deterministic, so every LAN peer builds the same world.

const DATA_PATH := "res://data/world/overworld.json"

static var _data: Dictionary = {}


static func data() -> Dictionary:
	if _data.is_empty():
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(DATA_PATH))
		if parsed is Dictionary:
			_data = parsed
	return _data


static func tile_px() -> int:
	return int(data().get("tile", 16))


static func chunk_tiles() -> int:
	return int(data().get("chunk_tiles", 16))


static func village_half() -> int:
	return int(data().get("village_half", 14))


## Outer half-extent of the whole world in tiles (the last ring).
static func world_half() -> int:
	var rings: Array = data().get("rings", [])
	return int((rings.back() as Array)[1]) if not rings.is_empty() else 300


static func ring(region: String) -> Array:
	for r: Array in data().get("rings", []):
		if str(r[0]) == region:
			return r
	return []


## Region -> legacy zone id that holds its monster roster / bosses (GameContent.ZONES).
static func zone_for_region(region: String) -> String:
	var r := ring(region)
	return str(r[2]) if not r.is_empty() else ""


static func region_for_zone(zone_id: String) -> String:
	for r: Array in data().get("rings", []):
		if str(r[2]) == zone_id:
			return str(r[0])
	return ""


## Small smooth offset so ring borders wobble instead of running dead straight.
static func wobble(tile: Vector2i) -> float:
	var amp := float(data().get("border_wobble", 5.0))
	return amp * (0.45 * sin(tile.x * 0.13 + 0.7) + 0.35 * sin(tile.y * 0.11 + 1.9) + 0.2 * sin((tile.x + tile.y) * 0.05 + 0.3))


## "village", "meadow", "ash", "snow", or "" outside the world.
static func region_at(tile: Vector2i) -> String:
	var d := maxi(absi(tile.x), absi(tile.y))
	if d <= village_half():
		return "village"
	if d > world_half():
		return ""
	var e := float(d) + wobble(tile)
	for r: Array in data().get("rings", []):
		if e <= float(r[1]):
			return str(r[0])
	return str((data()["rings"].back() as Array)[0])


static func tile_of(world_pos: Vector2) -> Vector2i:
	return Vector2i(floori(world_pos.x / tile_px()), floori(world_pos.y / tile_px()))


static func tile_center(tile: Vector2i) -> Vector2:
	return Vector2(tile) * tile_px() + Vector2.ONE * tile_px() * 0.5


static func region_at_position(world_pos: Vector2) -> String:
	return region_at(tile_of(world_pos))


static func chunk_of(tile: Vector2i) -> Vector2i:
	return Vector2i(floori(float(tile.x) / chunk_tiles()), floori(float(tile.y) / chunk_tiles()))


## Integer hash that is identical on every platform (no engine hash()).
static func hash2(x: int, y: int, salt: int = 0) -> int:
	var h := (x * 73856093) ^ (y * 19349663) ^ (salt * 83492791)
	h = (h ^ (h >> 13)) * 1274126177
	return absi(h ^ (h >> 16))


## Ground atlas cell (on `ground_sheet`) for a tile: the region's plain ground with rare
## variants, plus 9-sliced patches (dirt in the meadow, dark earth in the ash, packed snow) and
## the village plaza. Pure, so every peer draws the same world.
static func ground_cell(tile: Vector2i) -> Vector2i:
	var region := region_at(tile)
	if region.is_empty():
		region = "snow"
	var g: Dictionary = (data().get("ground", {}) as Dictionary).get(region, {})
	var rect := patch_rect_at(tile)
	if rect.size != Vector2i.ZERO:
		return _slice_cell(g, rect, tile)
	return _weighted_cell(g.get("base", []), hash2(tile.x, tile.y, 1))


## The plaza or patch rectangle (in tiles) covering this tile, or an empty Rect2i.
static func patch_rect_at(tile: Vector2i) -> Rect2i:
	var plaza := plaza_rect()
	if plaza.has_point(tile):
		return plaza
	var region := region_at(tile)
	if region == "village" or region.is_empty():
		return Rect2i()
	var cfg: Dictionary = data().get("patches", {})
	var cell := int(cfg.get("cell", 9))
	var c := Vector2i(floori(float(tile.x) / cell), floori(float(tile.y) / cell))
	var h := hash2(c.x, c.y, 21)
	if h % 100 >= int(cfg.get("chance", 40)):
		return Rect2i()
	var mn: Array = cfg.get("min", [2, 2])
	var mx: Array = cfg.get("max", [5, 4])
	var size := Vector2i(int(mn[0]) + (h >> 7) % (int(mx[0]) - int(mn[0]) + 1), int(mn[1]) + (h >> 11) % (int(mx[1]) - int(mn[1]) + 1))
	## Keep a one-tile margin inside the cell so neighbouring patches never touch.
	var off := Vector2i(1 + (h >> 15) % maxi(cell - size.x - 1, 1), 1 + (h >> 19) % maxi(cell - size.y - 1, 1))
	var rect := Rect2i(c * cell + off, size)
	if not rect.has_point(tile):
		return Rect2i()
	for corner: Vector2i in [rect.position, rect.end - Vector2i.ONE, Vector2i(rect.position.x, rect.end.y - 1), Vector2i(rect.end.x - 1, rect.position.y)]:
		if region_at(corner) != region:
			return Rect2i()
	return rect


static func plaza_rect() -> Rect2i:
	var p: Array = data().get("plaza", [0, 0, 0, 0])
	return Rect2i(int(p[0]), int(p[1]), int(p[2]), int(p[3]))


## 9-slice of a patch: corners and edges from the sheet's 3x3 blob, the inside from patch_fill.
static func _slice_cell(g: Dictionary, rect: Rect2i, tile: Vector2i) -> Vector2i:
	var o: Array = g.get("patch_slice", [0, 0])
	var sx := 0 if tile.x == rect.position.x else (2 if tile.x == rect.end.x - 1 else 1)
	var sy := 0 if tile.y == rect.position.y else (2 if tile.y == rect.end.y - 1 else 1)
	if sx == 1 and sy == 1:
		return _weighted_cell(g.get("patch_fill", []), hash2(tile.x, tile.y, 5))
	return Vector2i(int(o[0]) + sx, int(o[1]) + sy)


## Every ground atlas cell the data can produce (the TileSet only needs these).
static func ground_cells_used() -> Array[Vector2i]:
	var used := {}
	for region: String in data().get("ground", {}):
		var g: Dictionary = data()["ground"][region]
		for key: String in ["base", "patch_fill"]:
			for row: Array in g.get(key, []):
				used[Vector2i(int(row[0][0]), int(row[0][1]))] = true
		var o: Array = g.get("patch_slice", [0, 0])
		for y in range(3):
			for x in range(3):
				used[Vector2i(int(o[0]) + x, int(o[1]) + y)] = true
	var out: Array[Vector2i] = []
	out.assign(used.keys())
	return out


## Optional transparent decal on top of the ground: [sheet key, atlas cell] or []. Decals
## always come from the tile's own region, so each region keeps its own look (no blending).
static func decor_at(tile: Vector2i) -> Array:
	var region := region_at(tile)
	if region.is_empty() or plaza_rect().has_point(tile) or patch_rect_at(tile).size != Vector2i.ZERO:
		return []
	var h := hash2(tile.x, tile.y, 9)
	var source := region
	var chance := int(((data().get("decor", {}) as Dictionary).get(region, {}) as Dictionary).get("chance", 0))
	if h % 100 >= chance:
		return []
	var cells: Array = ((data().get("decor", {}) as Dictionary).get(source, {}) as Dictionary).get("cells", [])
	var total := 0
	for row: Array in cells:
		total += int(row[2])
	if total <= 0:
		return []
	var roll := (h >> 9) % total
	for row: Array in cells:
		roll -= int(row[2])
		if roll < 0:
			return [str(row[0]), Vector2i(int(row[1][0]), int(row[1][1]))]
	return []


static func _weighted_cell(table: Array, h: int) -> Vector2i:
	var total := 0
	for row: Array in table:
		total += int(row[1])
	if total <= 0:
		return Vector2i.ZERO
	var roll := h % total
	for row: Array in table:
		roll -= int(row[1])
		if roll < 0:
			return Vector2i(int(row[0][0]), int(row[0][1]))
	return Vector2i(int(table[0][0][0]), int(table[0][0][1]))


# =============================================================================
# STONE SLICES — small square slices, each yielding one socket-stone type
# =============================================================================

static func slice_size() -> int:
	return int((data().get("slices", {}) as Dictionary).get("size", 20))


static func slice_of(tile: Vector2i) -> Vector2i:
	var n := slice_size()
	return Vector2i(floori(float(tile.x) / n), floori(float(tile.y) / n))


static func slice_center(slice: Vector2i) -> Vector2i:
	var n := slice_size()
	return slice * n + Vector2i(n / 2, n / 2)


static func _slice_pool(slice: Vector2i) -> Array:
	var region := region_at(slice_center(slice))
	return ((data().get("slices", {}) as Dictionary).get("pools", {}) as Dictionary).get(region, [])


## Sum of per-step offsets (each 1..n-1) from 0 to `i`, so consecutive values never match mod n.
static func _step_sum(i: int, n: int, salt: int) -> int:
	var total := 0
	var k := 0
	var step := 1 if i >= 0 else -1
	while k != i:
		k += step
		total += step * (1 + hash2(k, salt, 37) % (n - 1))
	return total


## Stone type (e.g. "stone_fire") a slice yields; "" in the village or outside the world.
## Column and row offsets are built from non-zero steps, so a slice never shares its stone with
## the slice to its left/right or above/below inside one ring.
static func slice_stone(slice: Vector2i) -> String:
	var pool := _slice_pool(slice)
	if pool.is_empty():
		return ""
	var n := pool.size()
	if n == 1:
		return str(pool[0])
	var idx := posmod(_step_sum(slice.x, n, 1) + _step_sum(slice.y, n, 2), n)
	return str(pool[idx])


static func slice_stone_at(tile: Vector2i) -> String:
	return slice_stone(slice_of(tile))


## Extra drop when a plot at `tile` is dug out: {"item_id", "quantity"} or {}.
static func slice_stone_drop(tile: Vector2i, rng: RandomNumberGenerator) -> Dictionary:
	var stone := slice_stone_at(tile)
	var region := region_at(tile)
	var cfg: Dictionary = data().get("slices", {})
	if stone.is_empty() or rng.randi_range(1, 100) > int((cfg.get("stone_chance", {}) as Dictionary).get(region, 0)):
		return {}
	var tiers: Array = (cfg.get("tiers", {}) as Dictionary).get(region, [[1, 1]])
	var total := 0
	for row: Array in tiers:
		total += int(row[1])
	var roll := rng.randi_range(1, maxi(total, 1))
	var tier := int(tiers[0][0])
	for row: Array in tiers:
		roll -= int(row[1])
		if roll <= 0:
			tier = int(row[0])
			break
	return {"item_id": GemCatalog.item_id(stone, tier), "quantity": 1}


## Seeded RNG for one chunk's content (props, plots, camps): same on every peer.
static func chunk_rng(chunk: Vector2i, salt: int) -> RandomNumberGenerator:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash2(chunk.x, chunk.y, salt)
	return rng


static func altar_tile(region: String) -> Vector2i:
	var a: Array = (data().get("altars", {}) as Dictionary).get(region, [0, 0])
	return Vector2i(int(a[0]), int(a[1]))
