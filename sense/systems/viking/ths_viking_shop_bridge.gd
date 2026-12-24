extends RefCounted
class_name ThsVikingShopBridge
const Viking = preload("res://sense/systems/viking/ths_viking_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")

static func get_viking_overview() -> Dictionary:
	var rules := Viking.get_rules()
	return {"location": rules.location, "scroll_source": rules.scroll_source,
		"access_status": "unpublished_on_wiki", "unlock_requirements": null,
		"summon_scroll_cost": null, "price_status": "unpublished_on_wiki",
		"levels": rules.viking_levels.duplicate(true), "unit_count": Viking.get_entities("units").size(),
		"building_count": Viking.get_entities("buildings").size(), "entity_count": Viking.get_entities().size(),
		"boss_count": 4, "provenance": rules.provenance.duplicate(true), "rules_status": rules.rules_status}

static func get_viking_presentation_cards() -> Array[Dictionary]:
	var cards: Array[Dictionary] = []
	var overview := get_viking_overview()
	cards.append(_card("viking_village", "Viking Village", "Village activity • " + overview.location,
		Sprites.resolve_icon_path("ui_tab", "boss"), ["Viking levels: " + ", ".join(overview.levels),
		"Scroll source: " + overview.scroll_source, "Unlock requirements and summon cost: unpublished on wiki."], "published_overview"))
	for section: String in ["units", "buildings"]:
		for entity: Dictionary in Viking.get_entities(section):
			var details: Array[String] = []
			for level: String in entity.published_levels:
				details.append(level + ": " + str(entity.details_by_level[level]))
			if details.is_empty():
				details.append("Published entity; level-specific details unavailable.")
			var boss := str(entity.name).contains("King") or str(entity.name).contains("Leader")
			var icon := Sprites.resolve_icon_path("boss" if boss else "fallback", entity.name)
			cards.append(_card(str(entity.name).to_snake_case(), str(entity.name), "Viking " + ("boss" if boss else entity.kind), icon, details, "published_wiki"))
	return cards

static func verify_viking_icons() -> Dictionary:
	var missing: Array[String] = []
	var cards := get_viking_presentation_cards()
	for card: Dictionary in cards:
		var path: String = card.icon_path
		if not path.begins_with("res://") or not path.ends_with(".png") or not FileAccess.file_exists(path):
			missing.append(path)
	return {"ok": missing.is_empty(), "total": cards.size(), "missing": missing}

static func _card(id: String, title: String, subtitle: String, icon: String, details: Array[String], status: String) -> Dictionary:
	return {"id": id, "title": title, "subtitle": subtitle, "icon_path": icon, "details": details.duplicate(true), "source_status": status}
