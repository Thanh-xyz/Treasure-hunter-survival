extends Node
const Bridge = preload("res://sense/systems/collections/ths_collections_artifacts_bridge.gd")
const Catalog = preload("res://sense/systems/collections/ths_collections_artifacts_service.gd")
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
	_pages_and_cards()
	_artifacts()
	_isolation()
	print("CollectionsArtifactsBridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _overview() -> void:
	var overview := Bridge.get_collections_overview()
	check(overview.collection_count == 2159 and overview.artifact_count == 103, "exact catalog counts")
	check(overview.sections == {"23": 413, "24": 236, "25": 176, "33": 661, "34": 661, "35": 12}, "exact section partition")
	check(overview.rarities == {"0": 2147, "3": 12} and overview.artifact_rarities == {"0": 103}, "source rarities")
	var categories: Dictionary = {}
	for row: Dictionary in Catalog.get_all_artifacts():
		categories[row.category] = int(categories.get(row.category, 0)) + 1
	check(overview.artifact_categories == categories, "artifact category partition")
	check(overview.source_status == "config_only" and overview.provenance.size() == 2, "honest config provenance")
	for entry: Dictionary in overview.provenance:
		check(entry.source_kind == "licensed_config" and entry.confidence == "exact" and entry.source_file == "configs/Card.json", "manifest provenance retained")
		check(entry.source_sha256.length() == 64 and entry.sources.size() == 1, "nested provenance retained")

func _check_card(card: Dictionary, row: Dictionary) -> void:
	check(card.size() == 7 and card.id == int(row.id), "seven-field card preserves ID")
	check(card.title is String and not card.title.is_empty() and card.subtitle is String and not card.subtitle.is_empty(), "nonempty presentation labels")
	check(card.icon_path.begins_with("res://") and card.icon_path.ends_with(".png") and FileAccess.file_exists(card.icon_path), "PNG exists on disk")
	check(card.rarity == Sprites.get_rarity_style(row.get("rareType", row.get("rare_type", 0))), "source rarity palette")
	check(card.details is Array[String] and card.source_status == "config_only", "typed details and honest source")
	check(card.details.has("Set bonuses, activation costs and drop rates: unpublished_on_wiki."), "no invented mechanics")
	if card.icon_path == Sprites.FALLBACK:
		check(card.details.has("Artwork unresolved; verified question-icon fallback."), "fallback disclosed")

func _pages_and_cards() -> void:
	var first := Bridge.get_collection_cards_page()
	check(first.page == 1 and first.page_size == 12 and first.total_items == 2159 and first.total_pages == 180 and first.items.size() == 12, "default pagination")
	var last := Bridge.get_collection_cards_page(999999)
	check(last.page == 180 and last.items.size() == 11, "last-page clamping")
	check(Bridge.get_collection_cards_page(-10, -3).page == 1 and Bridge.get_collection_cards_page(0, 0).page_size == 1, "nonpositive normalization")
	check(Bridge.get_collection_cards_page(9223372036854775807, 9223372036854775807).items.size() == 2159, "huge integers do not overflow")
	for filter: String in ["missing", " 23", "023", "body", "artifacts", "-1"]:
		var empty := Bridge.get_collection_cards_page(50, 12, filter)
		check(empty.page == 1 and empty.total_items == 0 and empty.total_pages == 0 and empty.items.is_empty(), "unknown/nonexact section empty")
	for section: String in ["23", "24", "25", "33", "34", "35"]:
		var rows := Catalog.get_collections_by_equipment_type(section.to_int())
		var filtered := Bridge.get_collection_cards_page(1, 10000, section)
		check(filtered.total_items == rows.size() and filtered.items.size() == rows.size(), "exact section filtering")
		for index: int in range(rows.size()):
			check(filtered.items[index].id == int(rows[index].id), "filtered source order")
	var source := Catalog.get_all_collections()
	var ids: Array[int] = []
	var unique_paths: Dictionary = {}
	for page: int in range(1, 19):
		var result := Bridge.get_collection_cards_page(page, 127)
		check(result.total_pages == 17 and result.page == mini(page, 17), "custom page arithmetic")
		if page == 18:
			break
		for card: Dictionary in result.items:
			_check_card(card, source[ids.size()])
			ids.append(card.id)
			unique_paths[card.icon_path] = true
	check(ids.size() == 2159 and ids[0] == 382 and ids[-1] == int(source[-1].id), "all pages cover source once")
	for card: Dictionary in Bridge.get_artifact_cards():
		unique_paths[card.icon_path] = true
	var verification := Bridge.verify_collection_icons()
	check(verification.ok and verification.missing.is_empty() and verification.checked == unique_paths.size(), "all unique collection/artifact paths verified")
	print("Icon verification: %d unique paths, %d missing" % [verification.checked, verification.missing.size()])

func _artifacts() -> void:
	var cards := Bridge.get_artifact_cards()
	var source := Catalog.get_all_artifacts()
	check(cards.size() == 103, "all published artifacts")
	for index: int in range(cards.size()):
		_check_card(cards[index], source[index])
		check(cards[index].subtitle == source[index].category, "artifact category subtitle")
		check(cards[index].title == str(source[index].name).replace("_", " "), "artifact source title")
		for stat: Dictionary in source[index].stats:
			check(cards[index].details.has(Sprites.format_stat_bound(stat)), "published stat magnitude preserved")

func _isolation() -> void:
	var queries := [Bridge.get_collections_overview, Bridge.get_collection_cards_page,
		Bridge.get_artifact_cards, Bridge.verify_collection_icons]
	for query: Callable in queries:
		var baseline: Variant = query.call()
		var copy: Variant = query.call()
		_mutate(copy)
		check(query.call() == baseline, "deep-copy determinism for " + str(query))
	var raw := Catalog.get_collection(382)
	var page := Bridge.get_collection_cards_page()
	page.items[0].rarity.clear()
	page.items[0].details.clear()
	page.items[0].id = -1
	check(Catalog.get_collection(382) == raw, "upstream catalog untouched")
	check(Bridge.get_collection_cards_page().items[1].rarity.size() == 5, "sibling rarity isolated")

func _mutate(value: Variant) -> void:
	if value is Dictionary:
		for child: Variant in value.values():
			_mutate(child)
		value.clear()
	elif value is Array:
		for child: Variant in value:
			_mutate(child)
		value.clear()
