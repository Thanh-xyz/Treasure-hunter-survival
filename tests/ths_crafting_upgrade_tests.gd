extends Node
const Service = preload("res://sense/systems/crafting/ths_crafting_upgrade_service.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
const Gems = preload("res://sense/items/gems/gem_catalog.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func source(path: String) -> Variant:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	_catalogs()
	_previews()
	_ingredients()
	_invalid()
	_isolation()
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 unchanged")
	print("ThsCraftingUpgrade: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _catalogs() -> void:
	check(Service.get_equipment_balance() == source(Service.BALANCE_PATH), "exact balance")
	var templates: Array = source(Service.TEMPLATES_PATH).templates
	check(Service.get_all_equipment_templates() == templates and templates.size() == 16, "all templates source order")
	for row: Dictionary in templates:
		check(Service.get_equipment_template(row.id) == row, "every template exact")
	var data: Dictionary = source(Service.GEMS_PATH)
	var ids: Array = []
	for gem: Dictionary in Service.get_all_gems():
		ids.append(gem.id)
		check(Service.get_gem(gem.id) == gem, "gem roundtrip")
		check(gem.value == float(data.types[gem.type].base_value) * float(data.tiers[gem.tier - 1].multiplier), "source product")
		check(gem.value == Gems.value_of(gem.id), "existing runtime interoperable")
		check(gem.tier_definition == data.tiers[gem.tier - 1], "raw tier fields")
		for key: String in data.types[gem.type]:
			check(gem[key] == data.types[gem.type][key], "raw type fields")
		check(not Service.can_fuse_gems(gem.id, 5), "insufficient stones")
		check(Service.can_fuse_gems(gem.id, 6) == (gem.tier < 4), "threshold and max tier")
		check(Service.can_fuse_gems(gem.id, 12) == (gem.tier < 4), "surplus supports one fusion")
	check(ids == Gems.all_item_ids() and ids.size() == 44, "canonical IDs/order")

func _previews() -> void:
	var balance: Dictionary = source(Service.BALANCE_PATH)
	check(not balance.has("upgrade_cost"), "cost absent from authorized source")
	for level: int in range(1, 11):
		check(is_equal_approx(Service.preview_upgrade_multiplier(level), 1.0 + 0.12 * (level - 1)), "linear total budget growth")
		for rarity: String in balance.rarity_order:
			var preview := Service.preview_upgrade_cost(level, rarity)
			if level == 10:
				check(preview.is_empty(), "max level cannot upgrade")
			else:
				check(preview == {"resolved": false, "reason": "missing_upgrade_cost_config", "cost": null,
					"current_level": level, "next_level": level + 1, "rarity": rarity, "source": Service.BALANCE_PATH}, "no fabricated cost")
	check(Service.preview_upgrade_multiplier(1) == 1.0 and is_equal_approx(Service.preview_upgrade_multiplier(10), 2.08), "endpoints")

func _ingredients() -> void:
	var rows: Array = source("res://data/ingredients/ths_ingredients.json")
	check(Service.get_all_ingredients() == rows and rows.size() == 30, "exact synchronized ingredients")
	var unresolved := 0
	for row: Dictionary in rows:
		check(Service.get_ingredient(row.card_id) == row, "all ingredient IDs")
		if row.tier == null:
			unresolved += 1
			check(row.confidence == "config_only" and row.wiki_match_status == "unresolved", "uncertainty preserved")
	check(unresolved == 5, "five null tiers remain unknown")
	for tier: int in range(1, 6):
		var expected: Array = []
		for row: Dictionary in rows:
			if row.tier == tier:
				expected.append(row)
		check(Service.get_ingredients_by_tier(tier) == expected, "exact tier partition including fifth")

func _invalid() -> void:
	for bad: Variant in [null, true, false, [], {}, "1", -1, 0, 1.5, NAN, INF, -INF, 1e30]:
		check(Service.preview_upgrade_multiplier(bad) == 0.0, "bad level")
		check(Service.preview_upgrade_cost(bad, "common").is_empty(), "bad cost level")
		check(not Service.can_fuse_gems("stone_guard_1", bad), "bad/insufficient count")
		check(Service.get_ingredient(bad).is_empty(), "bad ingredient")
		check(Service.get_ingredients_by_tier(bad).is_empty(), "bad tier")
	for bad: Variant in [null, true, [], {}, 1, "", "unknown", " stone_guard_1", "stone_guard_01", "stone_guard_+1", "stone_guard_5"]:
		check(Service.get_gem(bad).is_empty() and not Service.can_fuse_gems(bad, 6), "bad gem ID")
		check(Service.get_equipment_template(bad).is_empty(), "bad template")
		check(Service.preview_upgrade_cost(1, bad).is_empty(), "bad rarity")
	check(Service.preview_upgrade_multiplier(11) == 0.0, "above max")
	check(Service.get_ingredient(999999).is_empty() and Service.get_ingredients_by_tier(6).is_empty(), "unknown ingredients")
	check(Service.can_fuse_gems("stone_guard_1", 6.0), "integral JSON number")

func _isolation() -> void:
	var balance := Service.get_equipment_balance()
	balance.lines.tank.base_share.hp = -100
	check(Service.get_equipment_balance() == source(Service.BALANCE_PATH), "nested balance isolation")
	var templates := Service.get_all_equipment_templates()
	templates[0].name = "changed"
	var template := Service.get_equipment_template("ironbark_helm")
	template.clear()
	check(Service.get_all_equipment_templates() == source(Service.TEMPLATES_PATH).templates, "template isolation")
	var gems := Service.get_all_gems()
	var before := gems.duplicate(true)
	gems[0].tier_definition.multiplier = -1
	var gem := Service.get_gem("stone_guard_1")
	gem.tier_definition.clear()
	check(Service.get_all_gems() == before, "nested gem isolation")
	var ingredients := Service.get_all_ingredients()
	ingredients[0].stats[0].min_value = -1
	var ingredient := Service.get_ingredient(358)
	ingredient.confidence = "exact"
	var tier := Service.get_ingredients_by_tier(1)
	tier[0].sources.clear()
	check(Service.get_all_ingredients() == source("res://data/ingredients/ths_ingredients.json"), "nested ingredient isolation")
	var cost := Service.preview_upgrade_cost(1, "common")
	cost.resolved = true
	check(not Service.preview_upgrade_cost(1, "common").resolved, "preview isolation")
