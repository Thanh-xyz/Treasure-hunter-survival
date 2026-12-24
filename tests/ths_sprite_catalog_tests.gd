extends Node

const Service = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const Enums = preload("res://sense/globals/ths_enums.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func exists(path: String) -> bool:
	return path.begins_with(Service.ROOT) and path.ends_with(".png") and (FileAccess.file_exists(path) or ResourceLoader.exists(path))

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	var verified := Service.verify_all_icon_paths()
	check(verified.total > 100 and verified.total == verified.valid and verified.missing.is_empty(), "all catalog PNGs verified")
	verified.missing.append("mutation")
	check(Service.verify_all_icon_paths().missing.is_empty(), "verification deep copy")
	for id: int in Enums.RARITY_NAMES:
		var style := Service.get_rarity_style(id)
		check(style.name == Enums.RARITY_NAMES[id] and style.rare_type == id, "rarity identity")
		check(Service.get_rarity_style(style.name.to_upper()) == style, "rarity name alias")
		for field: String in ["border_hex", "bg_hex", "text_hex"]:
			check(Color.html_is_valid(style[field]), "valid hex")
		style.name = "mutated"
		check(Service.get_rarity_style(id).name == Enums.RARITY_NAMES[id], "rarity isolation")
	for bad: Variant in [null, true, {}, [], "missing", -1, 1.5, NAN, INF]:
		check(Service.get_rarity_style(bad).rare_type == 0, "safe rarity fallback")
	for id: int in Enums.EquipmentType.values():
		check(not Service.get_equipment_type_label(id).begins_with("Equipment #"), "all equipment enums")
	for id: int in Enums.StatType.values():
		check(not Service.get_stat_type_label(id).begins_with("Stat #"), "all stat enums")
	check(Service.get_equipment_type_label(999) == "Equipment #999", "unknown equipment")
	check(Service.get_stat_type_label(999) == "Stat #999", "unknown stat")
	check(Service.format_stat_bound({"statType": 0, "minValue": 20, "maxValue": 100}) == "HP +20 ~ 100", "HP bounds")
	check(Service.format_stat_bound({"stat_type": 9, "min_value": 5, "max_value": 20, "is_percent": true}) == "Speed +5% ~ 20%", "explicit percentage bounds")
	check(Service.format_stat_bound({"statType": 1, "value": -5}) == "ATK -5", "fixed signed value")
	check(Service.format_stat_bound({"statType": 2, "minValue": 0.05, "maxValue": 0.2}) == "Crit Rate +0.05 ~ 0.2", "no guessed scaling")
	for category: String in ["currency", "equipment", "stat", "mount", "pet", "boss", "box", "skin", "cosmetic", "ui_tab", "fallback", "unknown"]:
		for identifier: Variant in ["", 0, 1, 43, "gold", "red_dragon_icon", "inventory", "../../nope", null, {}, []]:
			check(exists(Service.resolve_icon_path(category, identifier)), "verified category " + category)
	check(Service.resolve_icon_path("currency", "gold").ends_with("/icon_gold.png"), "real gold icon")
	check(Service.resolve_icon_path("boss", 39).ends_with("/red_dragon_icon.png"), "real boss icon")
	check(Service.resolve_icon_path("equipment", 1).ends_with("/hair_1.png"), "real hair icon")
	var cards: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/cards/ths_cards.json"))
	for card: Dictionary in cards:
		var before := card.duplicate(true)
		var presentation := Service.get_card_presentation(card)
		check(presentation.id == card.id and exists(presentation.icon_path), "real card identity/icon")
		check(not presentation.display_name.is_empty() and not "_" in presentation.display_name, "clean card name")
		check(presentation.stat_lines.size() == card.stats.size(), "all stat lines")
		presentation.rarity.name = "mutated"
		presentation.stat_lines.append("mutated")
		check(card == before and Service.get_card_presentation(card).stat_lines.size() == card.stats.size(), "nested card isolation")
	var raw: Array = JSON.parse_string(FileAccess.get_file_as_string("res://assets/assets-ths/code-analysis/configs/Card.json"))
	check(Service.get_card_presentation(raw[1]).stat_lines[0] == "HP +20 ~ 100", "camelCase schema")
	check(exists(Service.get_card_presentation({}).icon_path), "empty card")
	print("Sprite catalog: %d assertions, %d failures; %d PNGs verified" % [assertions, failures, verified.total])
	get_tree().quit(0 if failures == 0 else 1)
