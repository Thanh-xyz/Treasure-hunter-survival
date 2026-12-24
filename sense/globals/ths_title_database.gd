class_name ThsTitleDatabase
extends RefCounted
## Authentic Treasure Hunter Survival Title Database.
## Manages character titles, stat modifiers, and rarity ratings.

const DATA_PATH := "res://data/titles/ths_titles.json"

static var _titles: Dictionary = {} # id -> Dictionary
static var _name_map: Dictionary = {} # name.to_lower() -> Dictionary
static var _loaded: bool = false


static func _ensure_loaded() -> void:
	if _loaded:
		return
	_loaded = true
	if not FileAccess.file_exists(DATA_PATH):
		push_error("[ThsTitleDatabase] Data file not found: %s" % DATA_PATH)
		return

	var file := FileAccess.open(DATA_PATH, FileAccess.READ)
	if file == null:
		push_error("[ThsTitleDatabase] Failed to open: %s" % DATA_PATH)
		return

	var json_str := file.get_as_text()
	file.close()

	var test_json_conv := JSON.new()
	var error := test_json_conv.parse(json_str)
	if error != OK:
		push_error("[ThsTitleDatabase] JSON parse error: %s" % test_json_conv.get_error_message())
		return

	var array: Array = test_json_conv.data
	for t in array:
		var d: Dictionary = t
		var tid: int = int(d.get("id", 0))
		_titles[tid] = d
		var tname: String = str(d.get("name", "")).strip_edges()
		if not tname.is_empty():
			_name_map[tname.to_lower()] = d


static func get_title(id: int) -> Dictionary:
	_ensure_loaded()
	return _titles.get(id, {})


static func get_title_by_name(title_name: String) -> Dictionary:
	_ensure_loaded()
	return _name_map.get(title_name.strip_edges().to_lower(), {})


static func get_all_titles() -> Array:
	_ensure_loaded()
	return _titles.values()


static func get_title_count() -> int:
	_ensure_loaded()
	return _titles.size()


## Roll title stats within [min_value, max_value] ranges
static func roll_title(id: int, rng: RandomNumberGenerator = null) -> Dictionary:
	var def := get_title(id)
	if def.is_empty():
		return {}

	var rolled_stats := {}
	for s in def.get("stats", []):
		var stype: int = int(s.get("stat_type", 0))
		var min_val: float = float(s.get("min_value", 0.0))
		var max_val: float = float(s.get("max_value", 0.0))
		var rolled: float
		if rng != null:
			rolled = rng.randf_range(min_val, max_val)
		else:
			rolled = randf_range(min_val, max_val)
		rolled_stats[stype] = snappedf(rolled, 0.1)

	return {
		"id": id,
		"name": def.get("name", ""),
		"rare_type": def.get("rare_type", 0),
		"stats": rolled_stats,
	}


static func get_rarity_color(rare_type: int) -> Color:
	match rare_type:
		0: return Color("b0b0b0") # Common (Gray)
		1: return Color("5cb85c") # Uncommon (Green)
		2: return Color("337ab7") # Rare (Blue)
		3: return Color("9933cc") # Epic (Purple)
		4: return Color("f0ad4e") # Legendary (Orange/Gold)
		5: return Color("d9534f") # Mythic (Red)
		_: return Color.WHITE

