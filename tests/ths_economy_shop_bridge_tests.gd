extends Node

const Bridge = preload("res://sense/systems/economy/ths_economy_shop_bridge.gd")
const Economy = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
var assertions := 0
var failures := 0


func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)


func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	_overview()
	_pages()
	_currencies_and_icons()
	_isolation()
	print("ThsEconomyShopBridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)


func _overview() -> void:
	var overview := Bridge.get_economy_overview()
	check(overview.box_count == 835 and overview.currency_count == 57, "exact definition counts, not unique ID counts")
	check(overview.ingredient_count == 30 and overview.item_count == 121, "exact ingredient/item counts")
	var status: Dictionary = overview.pricing_status
	check(status.items_with_cost == 120 and status.items_without_cost == 1, "partial item pricing coverage")
	check(status.item_costs == "config_only" and status.empty_cost == "not_a_free_offer", "no free offer inferred")
	check(status.currency_conversion_rates == "unpublished_on_wiki" and not status.purchase_authority, "no conversion or authority invented")
	check(status.drop_probabilities == "not_inferred_from_raw_config_chances", "no chance normalization")
	var manifest: Array = JSON.parse_string(FileAccess.get_file_as_string("res://data/manifest/ths_source_manifest.json"))
	var expected: Array = []
	for row: Dictionary in manifest:
		if row.target_file in Bridge.SOURCES:
			expected.append(row)
	check(overview.provenance == expected and expected.size() >= 4, "exact manifest provenance for all domains")


func _valid_card(card: Dictionary) -> void:
	for key: String in ["id", "title", "subtitle", "icon_path", "details", "source_status"]:
		check(card.has(key), "card field " + key)
	check(not card.title.is_empty() and not card.subtitle.is_empty(), "nonempty presentation")
	check(card.details is Array[String] and not card.details.is_empty(), "typed details")
	check(card.source_status == "config_only", "honest config status")
	var path: String = card.icon_path
	check(path.begins_with("res://") and path.ends_with(".png") and FileAccess.file_exists(path), "verified disk PNG")
	check(not card.has("price") and not card.has("probability"), "no fabricated offer or probability")


func _pages() -> void:
	var first := Bridge.get_box_cards_page()
	check(first.page == 1 and first.page_size == 12 and first.total_items == 835 and first.total_pages == 70 and first.items.size() == 12, "default pagination")
	check(Bridge.get_box_cards_page(70).items.size() == 7, "last partial page")
	check(Bridge.get_box_cards_page(-9, 0).page == 1 and Bridge.get_box_cards_page(-9, 0).page_size == 1, "negative page and zero size")
	check(Bridge.get_box_cards_page(9223372036854775807, 9223372036854775807).page == 9, "extreme integers clamp before offset")
	check(Bridge.get_box_cards_page(1, -12).page_size == 1 and Bridge.get_box_cards_page(1, 101).page_size == 100, "size bounds")
	var empty := Bridge.get_box_cards_page(20, 12, "nonexistent_box_!@#")
	check(empty.page == 1 and empty.total_pages == 0 and empty.total_items == 0 and empty.items.is_empty(), "empty search")
	check(Bridge.get_box_cards_page(1, 12, "  POISON AOE  ") == Bridge.get_box_cards_page(1, 12, "poison aoe"), "trimmed case-insensitive search")
	check(Bridge.get_box_cards_page(1, 12, "   ") == first, "whitespace search")
	var rows := Economy.get_all_boxes()
	var ids: Dictionary = {}
	var index := 0
	for page: int in range(1, 10):
		var result := Bridge.get_box_cards_page(page, 100)
		for card: Dictionary in result.items:
			_valid_card(card)
			var row: Dictionary = rows[index]
			var rare := int(row.packs[0].rare_type) if not row.packs.is_empty() else -1
			check(card.id == "box:%d:%d" % [int(row.id), rare] and card.title == row.name, "every source definition in order")
			check(card.icon_path == Sprites.resolve_icon_path("box", int(row.id)), "catalog-resolved box icon")
			check(card.details.has("Pack definitions: %d" % row.packs.size()), "exact pack count")
			check(not ids.has(card.id), "no duplicate card key")
			ids[card.id] = true
			index += 1
	check(index == 835 and ids.has("box:38:0") and ids.has("box:38:1"), "all boxes; duplicate 38 retained")
	var filtered := Bridge.get_box_cards_page(1, 100, "38")
	var expected := 0
	for row: Dictionary in rows:
		if str(int(row.id)).contains("38") or str(row.name).to_lower().contains("38"):
			expected += 1
	check(filtered.total_items == expected, "numeric ID search")


func _currencies_and_icons() -> void:
	var cards := Bridge.get_currency_cards()
	var rows := Economy.get_all_currencies()
	check(cards.size() == 57, "all published currency records")
	var ids: Dictionary = {}
	var paths: Dictionary = {}
	for index: int in range(cards.size()):
		var card: Dictionary = cards[index]
		_valid_card(card)
		check(card.title == rows[index].name and card.id == "currency:%d:%s" % [int(rows[index].id), rows[index].name], "exact currency identity and source order")
		check(not ids.has(card.id), "currency keys unique")
		ids[card.id] = true
		paths[card.icon_path] = true
	check(ids.has("currency:22:Announcement") and ids.has("currency:22:TeamBattle Kill Point"), "duplicate currency retained")
	check(cards[1].icon_path == Sprites.resolve_icon_path("currency", 1) and cards[0].icon_path == Sprites.FALLBACK, "known and honest fallback art")
	for page: int in range(1, 10):
		for card: Dictionary in Bridge.get_box_cards_page(page, 100).items:
			paths[card.icon_path] = true
	var verified := Bridge.verify_economy_icons()
	check(verified == {"ok": true, "checked": paths.size(), "missing": []}, "unique full-catalog icon verification")
	print("Economy icons: %d unique paths across 892 cards" % verified.checked)


func _isolation() -> void:
	var overview := Bridge.get_economy_overview()
	var expected := overview.duplicate(true)
	overview.provenance[0].sources.clear()
	overview.pricing_status.items_with_cost = -1
	check(Bridge.get_economy_overview() == expected, "nested overview detached")
	var page := Bridge.get_box_cards_page()
	var page_before := page.duplicate(true)
	page.items[0].details.clear()
	page.items[0].title = "mutated"
	page.items.clear()
	check(Bridge.get_box_cards_page() == page_before, "nested page detached")
	var currencies := Bridge.get_currency_cards()
	var currencies_before := currencies.duplicate(true)
	currencies[0].details.clear()
	currencies[0].title = "mutated"
	check(Bridge.get_currency_cards() == currencies_before, "currency cards detached")
	var icons := Bridge.verify_economy_icons()
	icons.missing.append("mutated")
	check(Bridge.verify_economy_icons().missing.is_empty(), "verification detached")
	check(Economy.get_all_boxes().size() == 835 and Economy.get_all_currencies()[0].name == "Real Money", "source state untouched")
