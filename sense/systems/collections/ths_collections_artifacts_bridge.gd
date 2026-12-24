class_name ThsCollectionsArtifactsBridge
extends RefCounted
## Read-only catalog presentation. No ownership, activation, set bonus or drop rule.
const Catalog = preload("res://sense/systems/collections/ths_collections_artifacts_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const MANIFEST := "res://data/manifest/ths_source_manifest.json"
const COLLECTIONS := "data/collections/ths_collections.json"
const ARTIFACTS := "data/artifacts/ths_artifacts.json"

## Section keys are exact decimal equipmentType strings, not skin/cosmetic tables.
## Rarity keys likewise preserve source rareType values, including unavailable rows.
static func get_collections_overview() -> Dictionary:
	var collections := Catalog.get_all_collections()
	var artifacts := Catalog.get_all_artifacts()
	var sections: Dictionary = {}
	var rarities: Dictionary = {}
	var categories: Dictionary = {}
	var artifact_rarities: Dictionary = {}
	for row: Dictionary in collections:
		_increment(sections, str(int(row.equipmentType)))
		_increment(rarities, str(int(row.rareType)))
	for row: Dictionary in artifacts:
		_increment(categories, str(row.category))
		_increment(artifact_rarities, str(int(row.rare_type)))
	var provenance: Array[Dictionary] = []
	var manifest: Variant = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if manifest is Array:
		for entry: Variant in manifest:
			if entry is Dictionary and entry.get("target_file", "") in [COLLECTIONS, ARTIFACTS]:
				provenance.append(entry.duplicate(true))
	return {"collection_count": collections.size(), "artifact_count": artifacts.size(),
		"sections": sections, "rarities": rarities, "artifact_categories": categories,
		"artifact_rarities": artifact_rarities, "source_status": "config_only",
		"provenance": provenance}.duplicate(true)

## Source order; exact section matching. Nonpositive page/size become 1.
## Oversized page clamps to last; empty results have page=1 and total_pages=0.
static func get_collection_cards_page(page: int = 1, page_size: int = 12, section_filter: String = "") -> Dictionary:
	var rows: Array = []
	for row: Dictionary in Catalog.get_all_collections():
		if section_filter.is_empty() or section_filter == str(int(row.equipmentType)):
			rows.append(row)
	var size := maxi(1, page_size)
	var total := rows.size()
	@warning_ignore("integer_division")
	var pages: int = (total - 1) / size + 1 if total > 0 else 0
	var current := clampi(page, 1, maxi(1, pages))
	var start := (current - 1) * size
	var items: Array[Dictionary] = []
	for index: int in range(start, start + mini(size, total - start)):
		items.append(_card(rows[index], false))
	return {"page": current, "page_size": size, "total_items": total,
		"total_pages": pages, "items": items}.duplicate(true)

static func get_artifact_cards() -> Array[Dictionary]:
	var cards: Array[Dictionary] = []
	for row: Dictionary in Catalog.get_all_artifacts():
		cards.append(_card(row, true))
	return cards.duplicate(true)

## Checks unique resolved paths across BOTH catalogs, including fallback paths.
## checked is a unique-path count, not an entry count or proof of exact artwork.
static func verify_collection_icons() -> Dictionary:
	var paths: Dictionary = {}
	for row: Dictionary in Catalog.get_all_collections():
		paths[_card(row, false).icon_path] = true
	for card: Dictionary in get_artifact_cards():
		paths[card.icon_path] = true
	var missing: Array[String] = []
	for path: String in paths:
		if not _verified(path):
			missing.append(path)
	missing.sort()
	return {"ok": missing.is_empty(), "checked": paths.size(), "missing": missing}.duplicate(true)

static func _increment(counts: Dictionary, key: String) -> void:
	counts[key] = int(counts.get(key, 0)) + 1

static func _verified(path: String) -> bool:
	return path.begins_with("res://") and path.ends_with(".png") and FileAccess.file_exists(path)

static func _card(row: Dictionary, artifact: bool) -> Dictionary:
	var presentation := Sprites.get_card_presentation(row)
	var icon: String = presentation.icon_path
	if not _verified(icon):
		icon = Sprites.resolve_icon_path("fallback")
	var details: Array[String] = []
	for line: String in presentation.stat_lines:
		details.append(line)
	if not artifact:
		# Only the source's first (English) description; never infer unlock costs.
		var language: Array = row.get("languageItem", [])
		if not language.is_empty() and language[0] is Dictionary:
			var description := str(language[0].get("Description", "")).strip_edges()
			if not description.is_empty():
				details.append(description)
		details.append("Available in source: " + str(row.get("isAvailable", false)))
	details.append("Set bonuses, activation costs and drop rates: unpublished_on_wiki.")
	if icon == Sprites.FALLBACK:
		details.append("Artwork unresolved; verified question-icon fallback.")
	return {"id": int(row.id), "title": presentation.display_name,
		"subtitle": str(row.get("category", "")) if artifact else "Collection section " + str(int(row.equipmentType)),
		"icon_path": icon, "rarity": presentation.rarity.duplicate(true),
		"details": details, "source_status": "config_only"}.duplicate(true)
