extends RefCounted
class_name ThsEventsVipService
## Read-only rules shared by offline play and the LAN host. No clock, RNG,
## claims, persistence or reward grants. UTC calendar context is caller-owned.

const Content = preload("res://sense/globals/ths_content_database.gd")
const UNKNOWN := "unpublished_on_wiki"

## Invalid display/index inputs return null rather than silently clamping.
static func day_display_to_index(day_start_display: int) -> Variant:
	return day_start_display - 1 if day_start_display >= 1 else null

static func day_index_to_display(day_start_index: int) -> Variant:
	# Avoid int64 overflow when converting untrusted host/UI input.
	return day_start_index + 1 if day_start_index >= 0 and day_start_index < 9223372036854775807 else null

## Original wiki row plus derived day metadata (never a UTC time-window claim).
## day_start_* are null for calendar/range schedules without a single start.
static func get_daily_activity(name: String) -> Dictionary:
	var row := Content.get_daily_activity(name)
	return {} if row.is_empty() else _describe_daily(row)

static func get_all_daily_activities() -> Array:
	var result: Array = []
	for row: Dictionary in Content.get_all_daily_activities():
		result.append(_describe_daily(row))
	return result

## true/false for known day eligibility; null when calendar context is missing.
## weekday_utc uses Godot's Sunday=0 .. Saturday=6, -1 means unknown.
## is_last_day_of_month must be bool or null (unknown). No assumed season length.
static func is_daily_activity_active_on_day(name: String, season_day: int, weekday_utc: int = -1, is_last_day_of_month: Variant = null) -> Variant:
	if season_day < 1 or weekday_utc < -1 or weekday_utc > 6:
		return false
	if is_last_day_of_month != null and not is_last_day_of_month is bool:
		return false
	var row := get_daily_activity(name)
	if row.is_empty():
		return false
	match row["schedule_kind"]:
		"from_day":
			return season_day >= row["day_start_display"]
		"day_ranges":
			for span: Array in row["day_ranges_display"]:
				if season_day >= span[0] and season_day <= span[1]:
					return true
			return false
		"weekday":
			return null if weekday_utc == -1 else weekday_utc == row["weekday_utc"]
		"month_end":
			return is_last_day_of_month
	return null

## Includes only confirmed active entries; unresolved calendar entries are omitted.
static func get_daily_activities_active_on_day(season_day: int, weekday_utc: int = -1, is_last_day_of_month: Variant = null) -> Array:
	var result: Array = []
	for row: Dictionary in get_all_daily_activities():
		if is_daily_activity_active_on_day(row["name"], season_day, weekday_utc, is_last_day_of_month) == true:
			result.append(row)
	return result

## Config rows remain verbatim, including camelCase, nested arrays and order.
static func get_game_event(event_id: int) -> Dictionary:
	return Content.get_game_event(event_id)

static func get_all_game_events() -> Array:
	return Content.get_all_game_events()

## Exact top-level field equality (AND); {} selects all, missing field selects none.
## This is config filtering, not inferred time/server/reward eligibility.
static func filter_game_events(fields: Dictionary = {}) -> Array:
	return _filter(get_all_game_events(), fields)

static func get_season_event(event_id: int) -> Dictionary:
	return Content.get_season_event(event_id)

static func get_all_season_events() -> Array:
	return Content.get_all_season_events()

static func filter_season_events(fields: Dictionary = {}) -> Array:
	return _filter(get_all_season_events(), fields)

## Exact published data; tier quantities intentionally remain unpublished.
static func get_vip_data() -> Dictionary:
	return Content.get_vip_data()

static func get_vip_rules() -> Dictionary:
	return get_vip_data()["rules"].duplicate(true)

static func get_vip_reward_categories() -> Array:
	return get_vip_data()["reward_categories"].duplicate(true)

static func get_daily_vip_tier_rewards() -> Dictionary:
	var result: Dictionary = get_vip_data()["tier_reward_quantities"].duplicate(true)
	result["amounts"] = null
	return result

## Abstract zero-based cadence: seasons 1..3 -> 0, 4..6 -> 1, etc.
## NOT an index into seasons_documented: wiki lists 24/25/26/27 as one group.
## No historical pool identity/epoch is inferred from those headings.
static func get_pool_cycle_index(season_number: int) -> Variant:
	if season_number < 1:
		return null
	var frequency := int(get_vip_rules()["pool_refresh_frequency_seasons"])
	@warning_ignore("integer_division")
	return (season_number - 1) / frequency

static func _filter(rows: Array, fields: Dictionary) -> Array:
	var result: Array = []
	for row: Dictionary in rows:
		var matches := true
		for key: Variant in fields:
			if not row.has(key) or row[key] != fields[key]:
				matches = false
				break
		if matches:
			result.append(row.duplicate(true))
	return result

static func _describe_daily(source: Dictionary) -> Dictionary:
	var row := source.duplicate(true)
	row.merge({"day_start_display": null, "day_start_index": null,
		"schedule_kind": "unknown", "day_ranges_display": [], "weekday_utc": null})
	var text: String = row["utc_asia"][0]
	var pattern := RegEx.new()
	pattern.compile("^From Day ([0-9]+)")
	var found := pattern.search(text)
	if found != null:
		row["schedule_kind"] = "from_day"
		row["day_start_display"] = int(found.get_string(1))
		row["day_start_index"] = day_display_to_index(row["day_start_display"])
	elif text.begins_with("Day "):
		row["schedule_kind"] = "day_ranges"
		pattern.compile("Day ([0-9]+) - ([0-9]+)")
		for span: RegExMatch in pattern.search_all(text):
			row["day_ranges_display"].append([int(span.get_string(1)), int(span.get_string(2))])
	elif text.begins_with("Every Saturday") or text.begins_with("Every Sunday"):
		row["schedule_kind"] = "weekday"
		row["weekday_utc"] = 6 if text.begins_with("Every Saturday") else 0
	elif text.begins_with("Last Day of Month"):
		row["schedule_kind"] = "month_end"
	return row
