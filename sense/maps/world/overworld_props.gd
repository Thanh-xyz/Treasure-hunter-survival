class_name OverworldProps
extends RefCounted
## Overworld props and buildings:
## 1. Treasure Hunter licensed assets (standalone buildings, pine trees, boulders, village gates).
## 2. Legacy / fallback CC0 tilesets (drawn at integer scale 2 with origin at the base for y-sorting).

const NATURE := preload("res://assets/ninja_adventure/Backgrounds/Tilesets/TilesetNature.png")
const HOUSE := preload("res://assets/ninja_adventure/Backgrounds/Tilesets/TilesetHouse.png")
const SCALE := 2.0

# Treasure Hunter licensed map & building textures
const TH_BUILDING_VIKING := preload("res://assets/treasure_hunter/map/buildings/viking_main_building.png")
const TH_BUILDING_TOWN_HALL := preload("res://assets/treasure_hunter/map/buildings/town_hall_level1.png")
const TH_BUILDING_FORGE := preload("res://assets/treasure_hunter/map/buildings/forge_building.png")
const TH_BUILDING_FROST_TOWER := preload("res://assets/treasure_hunter/map/buildings/frost_tower.png")
const TH_BUILDING_GATE := preload("res://assets/treasure_hunter/map/buildings/village_gate.png")
const TH_BUILDING_LAMP := preload("res://assets/treasure_hunter/map/buildings/village_lamp.png")

const TH_NATURE_PINE_TALL := preload("res://assets/treasure_hunter/map/nature/tree_pine_tall.png")
const TH_NATURE_FOREST_MID := preload("res://assets/treasure_hunter/map/nature/tree_forest_mid.png")
const TH_NATURE_SNOW_PINE := preload("res://assets/treasure_hunter/map/nature/tree_snow_pine.png")
const TH_NATURE_LAKE_ROCK := preload("res://assets/treasure_hunter/map/nature/lake_rock_huge.png")
const TH_NATURE_ROCK_SNOW := preload("res://assets/treasure_hunter/map/nature/rock_snow.png")
const TH_NATURE_FLOWER := preload("res://assets/treasure_hunter/map/nature/flower_village.png")

# Treasure Hunter chests & interactive props
const TH_CHEST_UNDEAD := preload("res://assets/treasure_hunter/map/chests/chest_undead.png")
const TH_CHEST_GOLD := preload("res://assets/treasure_hunter/map/chests/chest_gold.png")
const TH_POT_GOLD := preload("res://assets/treasure_hunter/map/chests/pot_gold.png")
const TH_BOX_DIAMOND := preload("res://assets/treasure_hunter/map/chests/box_diamond.png")

# Treasure Hunter structures
const TH_STRUCT_GOLD_MINER := preload("res://assets/treasure_hunter/map/structures/gold_miner.png")
const TH_STRUCT_CATAPULT := preload("res://assets/treasure_hunter/map/structures/catapult.png")
const TH_STRUCT_CASTLE := preload("res://assets/treasure_hunter/map/structures/castle.png")
const TH_STRUCT_FIREPLACE := preload("res://assets/treasure_hunter/map/structures/fireplace.png")

## key -> [type ("nature" | "house" | "standalone"), data (Rect2i | Texture2D), collision footprint in world px]
const PROPS := {
	# Treasure Hunter original village structures
	"viking_main_building": ["standalone", TH_BUILDING_VIKING, Vector2(110, 36)],
	"town_hall_level1": ["standalone", TH_BUILDING_TOWN_HALL, Vector2(60, 24)],
	"forge_building": ["standalone", TH_BUILDING_FORGE, Vector2(76, 28)],
	"frost_tower": ["standalone", TH_BUILDING_FROST_TOWER, Vector2(60, 28)],
	"village_gate": ["standalone", TH_BUILDING_GATE, Vector2(36, 16)],
	"village_lamp": ["standalone", TH_BUILDING_LAMP, Vector2(20, 10)],

	# Treasure Hunter world structures & outposts
	"th_castle": ["standalone", TH_STRUCT_CASTLE, Vector2(180, 50)],
	"th_catapult": ["standalone", TH_STRUCT_CATAPULT, Vector2(90, 30)],
	"th_fireplace": ["standalone", TH_STRUCT_FIREPLACE, Vector2(60, 24)],
	"th_gold_miner": ["standalone", TH_STRUCT_GOLD_MINER, Vector2(40, 20)],

	# Treasure Hunter chests & containers
	"th_chest_undead": ["standalone", TH_CHEST_UNDEAD, Vector2(24, 16)],
	"th_chest_gold": ["standalone", TH_CHEST_GOLD, Vector2(24, 16)],
	"th_pot_gold": ["standalone", TH_POT_GOLD, Vector2(20, 14)],
	"th_box_diamond": ["standalone", TH_BOX_DIAMOND, Vector2(32, 20)],

	# Treasure Hunter nature props
	"th_tree_pine_tall": ["standalone", TH_NATURE_PINE_TALL, Vector2(24, 12)],
	"th_tree_forest_mid": ["standalone", TH_NATURE_FOREST_MID, Vector2(18, 10)],
	"th_tree_snow_pine": ["standalone", TH_NATURE_SNOW_PINE, Vector2(22, 12)],
	"th_lake_rock_huge": ["standalone", TH_NATURE_LAKE_ROCK, Vector2(160, 60)],
	"th_rock_snow": ["standalone", TH_NATURE_ROCK_SNOW, Vector2(24, 12)],
	"th_flower_village": ["standalone", TH_NATURE_FLOWER, Vector2.ZERO],

	# Legacy props (retained for backward compatibility)
	"tree_round_green": ["nature", Rect2i(0, 0, 2, 2), Vector2(18, 10)],
	"tree_pine_green": ["nature", Rect2i(6, 0, 2, 2), Vector2(14, 10)],
	"tree_big_green": ["nature", Rect2i(16, 0, 2, 2), Vector2(18, 10)],
	"tree_dead": ["nature", Rect2i(4, 0, 2, 2), Vector2(14, 10)],
	"tree_snow_pine": ["nature", Rect2i(8, 0, 2, 2), Vector2(14, 10)],
	"tree_snow_pine2": ["nature", Rect2i(10, 0, 2, 2), Vector2(14, 10)],
	"tree_snow_round": ["nature", Rect2i(12, 0, 2, 2), Vector2(18, 10)],
	"rock_brown": ["nature", Rect2i(13, 8, 2, 2), Vector2(22, 12)],
	"rock_gray": ["nature", Rect2i(16, 8, 2, 2), Vector2(22, 12)],
	"rocks_brown": ["nature", Rect2i(12, 5, 4, 3), Vector2(70, 22)],
	"rocks_gray": ["nature", Rect2i(16, 5, 4, 3), Vector2(70, 22)],
	"boulder_snow": ["nature", Rect2i(2, 12, 2, 2), Vector2(26, 14)],
	"bush": ["nature", Rect2i(0, 10, 1, 1), Vector2.ZERO],
	"flower": ["nature", Rect2i(0, 11, 1, 1), Vector2.ZERO],
	"house_orange": ["house", Rect2i(0, 0, 4, 3), Vector2(120, 40)],
	"house_beige": ["house", Rect2i(4, 0, 4, 3), Vector2(120, 40)],
	"house_red": ["house", Rect2i(12, 0, 4, 3), Vector2(120, 40)],
	"shop": ["house", Rect2i(16, 0, 3, 3), Vector2(90, 40)],
	"forge": ["house", Rect2i(19, 0, 4, 3), Vector2(120, 40)],
	"torii": ["house", Rect2i(0, 5, 3, 2), Vector2.ZERO],
	"arch": ["house", Rect2i(29, 20, 4, 3), Vector2.ZERO],
}


static func has(key: String) -> bool:
	return PROPS.has(key)


static func make_sprite(key: String) -> Sprite2D:
	var entry: Array = PROPS[key]
	var spr := Sprite2D.new()
	spr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if str(entry[0]) == "standalone":
		var tex := entry[1] as Texture2D
		spr.texture = tex
		spr.scale = Vector2.ONE
		spr.position = Vector2(0, -tex.get_height() * 0.5 + 2.0)
	else:
		var rect: Rect2i = entry[1]
		spr.texture = NATURE if entry[0] == "nature" else HOUSE
		spr.region_enabled = true
		spr.region_rect = Rect2(Vector2(rect.position * 16), Vector2(rect.size * 16))
		spr.scale = Vector2(SCALE, SCALE)
		spr.position = Vector2(0, -rect.size.y * 16 * SCALE * 0.5 + 2.0)
	return spr


## A prop with a collision footprint at its base (or just a sprite when the footprint is zero).
static func make(key: String) -> Node2D:
	var footprint: Vector2 = PROPS[key][2]
	if footprint == Vector2.ZERO:
		var holder := Node2D.new()
		holder.add_child(make_sprite(key))
		return holder
	var body := StaticBody2D.new()
	body.collision_layer = CollisionLayers.Layer.WORLD
	body.collision_mask = 0
	body.add_child(make_sprite(key))
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = footprint
	shape.shape = rect
	shape.position = Vector2(0, -footprint.y * 0.5)
	body.add_child(shape)
	return body
