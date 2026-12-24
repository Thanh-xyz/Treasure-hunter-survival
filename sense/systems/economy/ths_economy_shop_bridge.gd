class_name ThsEconomyShopBridge
extends RefCounted
## Read-only presentation, not a shop/purchase authority. All containers are fresh.
const Economy = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const SOURCES := ["data/boxes/ths_boxes.json", "data/currencies/ths_currencies.json",
	"data/ingredients/ths_ingredients.json", "data/items/ths_items.json"]


static func get_economy_overview() -> Dictionary:
	var items := Economy.get_all_items()
	var priced := 0
	for item: Dictionary in items:
		if not item.get("cost", []).is_empty():
			priced += 1
	var provenance: Array[Dictionary] = []
	var manifest: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/manifest/ths_source_manifest.json"))
	for entry: Dictionary in manifest:
		if entry.get("target_file", "") in SOURCES:
			provenance.append(entry.duplicate(true))
	return {"box_count": Economy.get_all_boxes().size(),
		"currency_count": Economy.get_all_currencies().size(),
		"ingredient_count": Content.get_all_ingredients().size(), "item_count": items.size(),
		"provenance": provenance, "pricing_status": {
			"item_costs": "config_only", "items_with_cost": priced,
			"items_without_cost": items.size() - priced,
			"empty_cost": "not_a_free_offer", "box_prices": "not_provided_by_bridge",
			"currency_conversion_rates": "unpublished_on_wiki",
			"drop_probabilities": "not_inferred_from_raw_config_chances",
			"purchase_authority": false}}


## One-based, source-ordered; size clamped to 1..100, page clamped to available
## pages (empty search: page=1, total_pages=0). Query matches name or numeric ID,
## case-insensitively after trimming. Composite card IDs retain duplicate boxes.
static func get_box_cards_page(page: int = 1, page_size: int = 12, query: String = "") -> Dictionary:
	var rows: Array[Dictionary] = []
	var needle := query.strip_edges().to_lower()
	for row: Dictionary in Economy.get_all_boxes():
		if needle.is_empty() or str(row.name).to_lower().contains(needle) or str(int(row.id)).contains(needle):
			rows.append(row)
	var size := clampi(page_size, 1, 100)
	var pages := ceili(float(rows.size()) / size)
	var current := clampi(page, 1, maxi(1, pages))
	var cards: Array[Dictionary] = []
	var start := (current - 1) * size
	for index: int in range(start, mini(start + size, rows.size())):
		cards.append(_box_card(rows[index]))
	return {"page": current, "page_size": size, "total_items": rows.size(),
		"total_pages": pages, "items": cards}


static func _box_card(row: Dictionary) -> Dictionary:
	var rare := int(row.packs[0].rare_type) if not row.packs.is_empty() else -1
	var details: Array[String] = ["Source box ID: %d" % int(row.id),
		"First pack rarity discriminator: %d" % rare,
		"Pack definitions: %d" % row.packs.size(),
		"Box type: %d; random type: %d" % [int(row.box_type), int(row.random_type)],
		"Raw config chances are not normalized drop probabilities.",
		"Shop price: not provided by this box definition bridge."]
	return _card("box:%d:%d" % [int(row.id), rare], row.name, "Box definition • config only",
		Sprites.resolve_icon_path("box", int(row.id)), details)


## All source records, including both currency ID 22 definitions. This is not
## a wallet and is_available is a source flag, not live purchase eligibility.
static func get_currency_cards() -> Array[Dictionary]:
	var cards: Array[Dictionary] = []
	for row: Dictionary in Economy.get_all_currencies():
		var details: Array[String] = ["Source currency ID: %d" % int(row.id),
			"Available in config: %s" % str(row.is_available),
			"Conversion rate: unpublished on wiki."]
		if row.get("code") != null and not str(row.code).is_empty():
			details.append("Code: " + str(row.code))
		if not str(row.get("description", "")).is_empty():
			details.append(str(row.description))
		var icon := Sprites.resolve_icon_path("currency", int(row.id))
		if not str(row.get("icon_url", "")).is_empty():
			icon = Sprites.resolve_icon_path("currency", row.icon_url)
		cards.append(_card("currency:%d:%s" % [int(row.id), row.name], row.name,
			"Currency definition • config only", icon, details))
	return cards


## Unique resolved paths across ALL box/currency cards, not just page one.
## A question icon is an honest, verified fallback, not proof of matching art.
static func verify_economy_icons() -> Dictionary:
	var paths: Dictionary = {}
	for row: Dictionary in Economy.get_all_boxes():
		paths[_box_card(row).icon_path] = true
	for card: Dictionary in get_currency_cards():
		paths[card.icon_path] = true
	var missing: Array[String] = []
	for path: String in paths:
		if not path.begins_with("res://") or not path.ends_with(".png") or not FileAccess.file_exists(path):
			missing.append(path)
	missing.sort()
	return {"ok": missing.is_empty(), "checked": paths.size(), "missing": missing}


static func _card(id: String, title: String, subtitle: String, icon: String, details: Array[String]) -> Dictionary:
	return {"id": id, "title": title, "subtitle": subtitle, "icon_path": icon,
		"details": details.duplicate(true), "source_status": "config_only"}
