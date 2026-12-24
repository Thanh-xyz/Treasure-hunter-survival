class_name ThsSpriteCatalogService
extends RefCounted
## Pure presentation adapter. Missing/ambiguous art uses a verified question icon.
const Enums = preload("res://sense/globals/ths_enums.gd")
const ROOT := "res://assets/treasure_hunter/"
const FALLBACK := ROOT + "ui/icons/icon_question.png"
const EQUIPMENT := {0: "Hair", 1: "Facial Hair", 2: "Helmet", 3: "Armor", 4: "Boots", 5: "Back", 6: "Weapon", 7: "Body", 8: "Eyes", 9: "Mount", 10: "Item", 11: "Pet", 13: "Key", 16: "Scroll", 29: "Event Item", 33: "Pet Run Skin", 34: "Pet Idle Skin", 35: "Mount Skin", 37: "Clan Egg", 38: "Blueprint"}
## Established THS palette from ThsTitleDatabase; dark fields are derived chrome.
const BORDERS := ["b0b0b0", "5cb85c", "337ab7", "9933cc", "f0ad4e", "d9534f"]
const BACKGROUNDS := ["232323", "122512", "101e2b", "24102f", "302310", "2e1211"]
const CURRENCY := {"1": "icon_gold", "gold": "icon_gold", "gd": "icon_gold", "2": "icon_diamond", "diamond": "icon_diamond", "dm": "icon_diamond", "3": "icon_shard", "shard": "icon_shard", "4": "icon_thc", "thcoin": "icon_thc", "5": "icon_currency_arena", "arena": "icon_currency_arena", "arena_coin": "icon_currency_arena", "15": "icon_clan_diamond", "clan_diamond": "icon_clan_diamond"}
const TABS := {"inventory": "icon_bag", "equipment": "icon_bag", "quest": "icon_question", "boss": "boss_icon", "currency": "icon_gold", "skin": "icon_skin_exchange"}
const CATALOGS := {"equipment": "res://data/cards/ths_cards.json", "mount": "res://data/companions/ths_mounts.json", "pet": "res://data/companions/ths_pets.json", "boss": "res://data/bosses/ths_bosses.json", "box": "res://assets/assets-ths/code-analysis/configs/Box.json", "skin": "res://data/skins/ths_skins.json", "cosmetic": "res://data/cosmetics/ths_cosmetics.json"}
static var _paths: Array[String] = []
static var _by_basename: Dictionary = {}
static var _rows: Dictionary = {}

static func _number_id(value: Variant) -> int:
	if value is String and value.is_valid_int():
		return value.to_int()
	if (value is int or value is float) and is_finite(float(value)) and abs(float(value)) < 1e15 and float(value) == floor(float(value)):
		return int(value)
	return -1

static func get_rarity_style(rare_type: Variant) -> Dictionary:
	var id := _number_id(rare_type)
	if rare_type is String:
		for key: int in Enums.RARITY_NAMES:
			if rare_type.strip_edges().to_lower() == str(Enums.RARITY_NAMES[key]).to_lower():
				id = key
	if id < 0 or id >= BORDERS.size():
		id = 0
	return {"rare_type": id, "name": Enums.RARITY_NAMES[id], "border_hex": "#" + BORDERS[id], "bg_hex": "#" + BACKGROUNDS[id], "text_hex": "#" + BORDERS[id]}

static func get_equipment_type_label(equipment_type: Variant) -> String:
	return EQUIPMENT.get(_number_id(equipment_type), "Equipment #%s" % str(equipment_type))

static func get_stat_type_label(stat_type: Variant) -> String:
	var id := _number_id(stat_type)
	var short_names := {0: "HP", 1: "ATK", 2: "Crit Rate", 5: "DEF", 6: "Crit DMG", 9: "Speed"}
	return short_names.get(id, Enums.STAT_NAMES.get(id, "Stat #%s" % str(stat_type)))

static func _finite_number(value: Variant) -> float:
	return float(value) if (value is int or value is float) and is_finite(float(value)) else 0.0

static func _amount(value: Variant, suffix: String) -> String:
	var number := _finite_number(value)
	var text := str(int(number)) if number == floor(number) else str(number)
	return text + suffix

## Preserve source magnitudes; never guess that 0.05 means 5 percent.
## Explicit is_percent is accepted; statValueType remains unscaled pending evidence.
static func format_stat_bound(stat_entry: Dictionary) -> String:
	var label := get_stat_type_label(stat_entry.get("stat_type", stat_entry.get("statType", -1)))
	var suffix := "%" if stat_entry.get("is_percent", false) == true else ""
	var low: Variant = stat_entry.get("min_value", stat_entry.get("minValue", stat_entry.get("value", 0)))
	var high: Variant = stat_entry.get("max_value", stat_entry.get("maxValue", low))
	var fixed := _finite_number(stat_entry.get("value", 0))
	if _finite_number(low) == 0 and _finite_number(high) == 0 and fixed != 0:
		low = fixed
		high = fixed
	var sign_text := "+" if _finite_number(low) >= 0 else ""
	var text := label + " " + sign_text + _amount(low, suffix)
	return text if _finite_number(low) == _finite_number(high) else text + " ~ " + _amount(high, suffix)

static func _scan(directory: String) -> void:
	for file: String in DirAccess.get_files_at(directory):
		if file.ends_with(".png"):
			_paths.append(directory.path_join(file))
	for child: String in DirAccess.get_directories_at(directory):
		_scan(directory.path_join(child))

static func _ensure_index() -> void:
	if not _paths.is_empty():
		return
	_scan(ROOT)
	_paths.sort()
	for path: String in _paths:
		var key := path.get_file().get_basename().to_lower()
		# Duplicated names are not sufficient evidence of unique art.
		_by_basename[key] = "" if _by_basename.has(key) else path

static func _verified(path: String) -> bool:
	return path.begins_with(ROOT) and path.ends_with(".png") and (FileAccess.file_exists(path) or ResourceLoader.exists(path))

static func _find(name: String) -> String:
	_ensure_index()
	var path: String = _by_basename.get(name.get_file().get_basename().to_lower(), "")
	return path if _verified(path) else ""

static func _collect_rows(value: Variant, output: Array) -> void:
	if value is Array:
		for row: Variant in value:
			_collect_rows(row, output)
	elif value is Dictionary:
		if value.has("id"):
			output.append(value)
		else:
			for child: Variant in value.values():
				if child is Array or child is Dictionary:
					_collect_rows(child, output)

static func _catalog_row(category: String, identifier: Variant) -> Dictionary:
	if not CATALOGS.has(category):
		return {}
	if not _rows.has(category):
		var rows: Array = []
		_collect_rows(JSON.parse_string(FileAccess.get_file_as_string(CATALOGS[category])), rows)
		_rows[category] = rows
	for row: Dictionary in _rows[category]:
		if _number_id(identifier) >= 0 and _number_id(row.get("id")) == _number_id(identifier):
			return row.duplicate(true)
	return {}

## Numeric identifiers are catalog/card IDs, not equipment-type IDs. Strings
## accept exact source iconUrl basenames, names, or verified production paths.
static func resolve_icon_path(category: String, identifier: Variant = "") -> String:
	var key := str(identifier).strip_edges().to_lower()
	var name := ""
	if category == "currency":
		name = CURRENCY.get(key, key)
	elif category == "ui_tab":
		name = TABS.get(key, key)
	elif category == "stat":
		var id := _number_id(identifier)
		for enum_name: String in Enums.StatType:
			if Enums.StatType[enum_name] == id:
				name = "stat_stat_" + enum_name.to_lower()
		if name.is_empty():
			name = key
	elif CATALOGS.has(category):
		var row := _catalog_row(category, identifier)
		name = str(row.get("icon_url", row.get("iconUrl", "")))
		if name.is_empty():
			name = str(row.get("name", key)).replace(" ", "_") + ("_icon" if category == "boss" else "")
	elif category != "fallback":
		return FALLBACK if _verified(FALLBACK) else ""
	var path := _find(name)
	if path.is_empty() and identifier is String and _verified(identifier):
		path = identifier
	return path if not path.is_empty() else (FALLBACK if _verified(FALLBACK) else "")

static func get_card_presentation(card: Dictionary) -> Dictionary:
	var id: Variant = card.get("id", -1)
	var equipment := get_equipment_type_label(card.get("equipment_type", card.get("equipmentType", -1)))
	var name := str(card.get("name", "")).strip_edges()
	if name.is_empty() and card.get("languageItem") is Array:
		for entry: Variant in card.languageItem:
			if entry is Dictionary and not str(entry.get("Name", "")).strip_edges().is_empty():
				name = str(entry.Name).strip_edges()
				break
	if name.is_empty():
		name = equipment + " #" + str(id)
	name = name.replace("_", " ")
	var lines: Array[String] = []
	var stats: Variant = card.get("stats", [])
	if stats is Array:
		for stat: Variant in stats:
			if stat is Dictionary:
				lines.append(format_stat_bound(stat))
	var icon := resolve_icon_path("equipment", id)
	var source_icon := str(card.get("icon_url", card.get("iconUrl", "")))
	if not source_icon.is_empty():
		var candidate := _find(source_icon)
		if not candidate.is_empty():
			icon = candidate
	return {"id": id.duplicate(true) if id is Array or id is Dictionary else id, "display_name": name, "equipment_label": equipment, "rarity": get_rarity_style(card.get("rare_type", card.get("rareType", 0))), "icon_path": icon, "stat_lines": lines}

## Checks all indexed production PNGs, not just successful lookups.
static func verify_all_icon_paths() -> Dictionary:
	_ensure_index()
	var missing: Array[String] = []
	for path: String in _paths:
		if not _verified(path):
			missing.append(path)
	if not _verified(FALLBACK) and not missing.has(FALLBACK):
		missing.append(FALLBACK)
	return {"total": _paths.size(), "valid": _paths.size() - missing.size(), "missing": missing}
