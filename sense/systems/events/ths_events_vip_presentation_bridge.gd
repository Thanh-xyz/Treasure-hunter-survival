extends RefCounted
class_name ThsEventsVipPresentationBridge
## Read-only projections, not activation, eligibility, VIP purchases or claims.
## Icons are verified presentation markers, not evidence of event/reward artwork.
const Events = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")

## Zero means Unix epoch, not wall-clock now. Reset is the next mathematical UTC
## boundary, not a verified server reset. World countdown retains source limits.
static func get_events_vip_overview(unix_time_sec: int = 0) -> Dictionary:
	return {"daily_count": Events.get_all_daily_activities().size(),
		"game_event_count": Events.get_all_game_events().size(),
		"season_event_count": Events.get_all_season_events().size(),
		"vip_rule_count": Events.get_vip_rules().size(),
		"daily_reset": Schedule.get_daily_reset_countdown(unix_time_sec).duplicate(true),
		"next_world_event": Schedule.get_next_world_event_countdown(unix_time_sec).duplicate(true),
		"vip_tiers_status": Events.UNKNOWN}

## Source order is preserved; daily IDs are source names, config IDs are numeric,
## VIP IDs are rule keys. No config day/time fields are interpreted as UTC dates.
static func get_event_cards(category: String = "daily") -> Array[Dictionary]:
	var cards: Array[Dictionary] = []
	match category:
		"daily":
			for row: Dictionary in Events.get_all_daily_activities():
				var details: Array[String] = []
				# Scraped utc_asia contains both regions; utc_eu_us is reward prose.
				for line: String in row.utc_asia:
					details.append(line)
				for line: String in row.utc_eu_us:
					details.append(line)
				details.append("Published wiki text; season-day entries require caller season context.")
				cards.append(_card(row.name, row.name, "Daily activity • published wiki text", details, "published_wiki"))
		"game", "season":
			var rows: Array = Events.get_all_game_events() if category == "game" else Events.get_all_season_events()
			for row: Dictionary in rows:
				var title := ("Game Event" if category == "game" else "Season Event") + " #" + str(row.id)
				var details: Array[String] = []
				for entry: Dictionary in row.get("languageItem", []):
					if not str(entry.get("Name", "")).strip_edges().is_empty():
						title = str(entry.Name)
						break
				for entry: Dictionary in row.get("languageItem", []):
					if not str(entry.get("Description", "")).strip_edges().is_empty():
						details.append(str(entry.Description))
						break
				details.append("Config record only; availability is not live eligibility.")
				details.append("Event calendar: unpublished on wiki; no UTC date inferred from config.")
				cards.append(_card(row.id, title, "Game event • config only" if category == "game" else "Season event • config only",
					details, "config_only", str(row.get("iconUrl", ""))))
		"vip":
			var rules := Events.get_vip_rules()
			for key: String in rules:
				var details: Array[String] = [key + ": " + str(rules[key]),
					"VIP tiers, prices and numeric tier rewards: unpublished on wiki."]
				cards.append(_card(key, key.capitalize(), "VIP • published rule, not a tier", details, "published_wiki"))
	return cards.duplicate(true)

## checked counts card icon references (including repeated fallback paths).
static func verify_events_vip_icons() -> Dictionary:
	var checked := 0
	var missing: Array[String] = []
	for category: String in ["daily", "game", "season", "vip"]:
		for card: Dictionary in get_event_cards(category):
			checked += 1
			var path: String = card.icon_path
			if not path.begins_with("res://") or not path.ends_with(".png") or not FileAccess.file_exists(path):
				missing.append(path)
	return {"ok": missing.is_empty(), "checked": checked, "missing": missing}

static func _card(id: Variant, title: String, subtitle: String, details: Array[String], status: String, source_icon: String = "") -> Dictionary:
	return {"id": id, "title": title, "subtitle": subtitle,
		"icon_path": Sprites.resolve_icon_path("ui_tab", source_icon),
		"details": details.duplicate(true), "source_status": status}
