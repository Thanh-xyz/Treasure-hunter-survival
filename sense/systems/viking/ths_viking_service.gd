extends RefCounted
class_name ThsVikingService
## Read-only Viking rules shared by offline callers and the authoritative LAN host.
## Published text is evidence, NOT an executable reward grant or combat stat block.

const Content = preload("res://sense/globals/ths_content_database.gd")
const UNKNOWN := "unpublished_on_wiki"

static func get_rules() -> Dictionary:
	var data := Content.get_viking_data()
	return {
		"location": data.get("location", ""),
		"scroll_source": data.get("scroll_source", ""),
		"viking_levels": data.get("viking_levels", []).duplicate(true),
		"provenance": data.get("provenance", {}).duplicate(true),
		"unlock_requirements": null, "building_costs": null,
		"raid_sequence": null, "defense_layout": null,
		"summon_scroll_cost": null, "rules_status": UNKNOWN,
	}

static func get_entities(section: String = "all_entities") -> Array:
	var result: Array = []
	for row: Dictionary in Content.get_viking_entities(section):
		result.append(_describe(row))
	return result

static func get_entity(name: String) -> Dictionary:
	var row := Content.get_viking_entity("all_entities", name)
	return {} if row.is_empty() else _describe(row)

## A valid result means published membership only, not permission to build/summon.
static func validate_entity(name: String, level: String) -> Dictionary:
	var entity := get_entity(name)
	if entity.is_empty():
		return {"valid": false, "reason": "unknown_entity"}
	if not level in get_rules()["viking_levels"]:
		return {"valid": false, "reason": "unknown_level"}
	if not level in entity["published_levels"]:
		return {"valid": false, "reason": "not_published_for_level"}
	return {"valid": true, "reason": "published_membership_only"}

## Published raid/defense roster, not a fabricated spawn plan. No live state changes.
static func get_raid_structure(level: String) -> Dictionary:
	if not level in get_rules()["viking_levels"]:
		return {}
	var result := {"level": level, "units": [], "buildings": [],
		"raid_sequence": null, "defense_layout": null, "rules_status": UNKNOWN}
	for section: String in ["units", "buildings"]:
		for entity: Dictionary in get_entities(section):
			if level in entity["published_levels"]:
				entity["level_details"] = entity["details_by_level"][level]
				result[section].append(entity)
	return result

static func _describe(row: Dictionary) -> Dictionary:
	var result := row.duplicate(true)
	result["kind"] = "unit"
	for building: Dictionary in Content.get_viking_entities("buildings"):
		if building["name"] == row["name"]:
			result["kind"] = "building"
	result["hp"] = null
	result["damage"] = null
	result["cooldowns"] = null
	result["stats_status"] = UNKNOWN
	result["unlock_requirements"] = null
	result["building_costs"] = null
	result["rules_status"] = UNKNOWN
	result["details_by_level"] = _details_by_level(row)
	result["published_levels"] = []
	for level: String in get_rules()["viking_levels"]:
		if result["details_by_level"].has(level):
			result["published_levels"].append(level)
	return result

static func _details_by_level(row: Dictionary) -> Dictionary:
	var result := {}
	var full_name: String = row["full_name"]
	var text: String = row["wiki_details"]
	# Boss origins are explicitly published in their full names, not inferred stats.
	if full_name.contains("(From "):
		var origin := full_name.get_slice("(From ", 1).trim_suffix(")")
		for level: String in get_rules()["viking_levels"]:
			if origin.contains(level):
				result[level] = text
		return result
	# Split published rarity labels, retaining their exact value/reward text.
	var labels := RegEx.new()
	labels.compile("(Common(?:/\\s*Rare)?|Rare|Epic)\\s*:")
	var matches := labels.search_all(text)
	for i in range(matches.size()):
		var label: RegExMatch = matches[i]
		var end: int = matches[i + 1].get_start() if i + 1 < matches.size() else text.length()
		var details := text.substr(label.get_end(), end - label.get_end()).strip_edges()
		for level: String in get_rules()["viking_levels"]:
			if label.get_string(1).contains(level):
				result[level] = details
	return result
