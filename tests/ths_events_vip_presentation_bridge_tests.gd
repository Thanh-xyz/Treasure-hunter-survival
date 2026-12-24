extends Node
const Bridge = preload("res://sense/systems/events/ths_events_vip_presentation_bridge.gd")
const Events = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	_test_overview()
	_test_cards()
	var audit := Bridge.verify_events_vip_icons()
	_check(audit == {"ok": true, "checked": 130, "missing": []}, "all 130 card icon references verified")
	audit.missing.append("mutated")
	_check(Bridge.verify_events_vip_icons().missing.is_empty(), "audit detached")
	print("ThsEventsVipPresentationBridgeTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _test_overview() -> void:
	for stamp: int in [0, 1, 86399, 86400, 1798243200, -1, 253396281600, 9223372036854775807, -9223372036854775807 - 1]:
		var overview := Bridge.get_events_vip_overview(stamp)
		_check(overview.daily_count == 21 and overview.game_event_count == 98 and overview.season_event_count == 8 and overview.vip_rule_count == 3, "exact source counts")
		_check(overview.daily_reset == Schedule.get_daily_reset_countdown(stamp), "exact reset including boundaries/int64")
		_check(overview.next_world_event == Schedule.get_next_world_event_countdown(stamp), "exact world schedule including unsupported timestamps")
		_check(overview.vip_tiers_status == "unpublished_on_wiki", "tiers remain unpublished")
		var original := overview.duplicate(true)
		overview.daily_reset.clear()
		overview.next_world_event.clear()
		_check(Bridge.get_events_vip_overview(stamp) == original, "overview nested detachment")
	_check(Bridge.get_events_vip_overview() == Bridge.get_events_vip_overview(0), "default epoch deterministic")

func _test_cards() -> void:
	var sources := {"daily": Events.get_all_daily_activities(), "game": Events.get_all_game_events(), "season": Events.get_all_season_events(), "vip": Events.get_vip_rules().keys()}
	for category: String in sources:
		var cards := Bridge.get_event_cards(category)
		var snapshot := cards.duplicate(true)
		_check(cards.size() == sources[category].size(), "one card per source " + category)
		var ids: Array = []
		for i in cards.size():
			var card: Dictionary = cards[i]
			_check(card.size() == 6 and card.has_all(["id", "title", "subtitle", "icon_path", "details", "source_status"]), "exact card contract")
			_check(card.title is String and not card.title.is_empty() and card.subtitle is String and not card.subtitle.is_empty(), "nonempty presentation")
			_check(card.details is Array[String] and not card.details.is_empty(), "typed details")
			_check(card.icon_path.begins_with("res://") and card.icon_path.ends_with(".png") and FileAccess.file_exists(card.icon_path), "icon exists on disk")
			_check(not ids.has(card.id), "unique category ID")
			ids.append(card.id)
			if category == "daily":
				var row: Dictionary = sources[category][i]
				_check(card.id == row.name and card.title == row.name, "daily exact name and source order")
				for line: String in row.utc_asia + row.utc_eu_us:
					_check(card.details.has(line), "wiki text preserved without region reinterpretation")
			elif category == "vip":
				var key: String = sources[category][i]
				_check(card.id == key and card.details.has(key + ": " + str(Events.get_vip_rules()[key])), "exact VIP rule only")
				_check(card.details.has("VIP tiers, prices and numeric tier rewards: unpublished on wiki."), "no fabricated VIP table")
			else:
				var row: Dictionary = sources[category][i]
				_check(card.id == row.id, "config stable ID/order")
				var expected_title := ""
				for entry: Dictionary in row.languageItem:
					if not str(entry.get("Name", "")).strip_edges().is_empty():
						expected_title = entry.Name
						break
				if not expected_title.is_empty():
					_check(card.title == expected_title, "first published localization name")
				_check(card.icon_path == Sprites.resolve_icon_path("ui_tab", row.iconUrl), "source icon resolves through verified catalog/fallback")
				_check(card.details.has("Event calendar: unpublished on wiki; no UTC date inferred from config."), "no inferred event dates")
			_check(card.source_status == ("config_only" if category in ["game", "season"] else "published_wiki"), "honest provenance")
			card.details.clear()
			card.title = "mutated"
		cards.clear()
		_check(Bridge.get_event_cards(category) == snapshot, "cards deep isolated " + category)
	_check(Bridge.get_event_cards() == Bridge.get_event_cards("daily"), "default daily")
	for invalid: String in ["", "DAILY", " daily", "rewards", "unknown"]:
		_check(Bridge.get_event_cards(invalid).is_empty(), "invalid category rejected")
	_check(Events.get_vip_rules().size() == 3 and Events.get_daily_vip_tier_rewards().amounts == null, "VIP upstream unchanged")

func _check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error("FAIL: " + label)
