extends RefCounted
class_name ThsWorldScheduleService
## Pure HUD countdown projections; no system clock, persistence or network state.
## Without a region input, next means the earliest window across Asia and EU/US.
## Windows are half-open [start,end); active countdowns are zero (time to start),
## not time to closing. These projections never authorize event admission.

const Arena = preload("res://sense/globals/ths_content_database.gd")
const ArenaRules = preload("res://sense/systems/arena/ths_arena_service.gd")
const Events = preload("res://sense/systems/events/ths_events_vip_service.gd")

static func format_hms(total_seconds: Variant) -> String:
	if not (total_seconds is int or total_seconds is float) or not is_finite(float(total_seconds)) or total_seconds < 0 or floor(float(total_seconds)) != float(total_seconds):
		return "--:--:--"
	if total_seconds is float and total_seconds >= 9223372036854775807:
		return "--:--:--"
	var value := int(total_seconds)
	@warning_ignore("integer_division")
	return "%02d:%02d:%02d" % [value / 3600, (value / 60) % 60, value % 60]

static func _unpublished(name: String) -> Dictionary:
	return {"event_name": name, "remaining_sec": null, "formatted": "--:--:--", "active_now": false, "source_status": "unpublished"}

static func _scheduled(name: String, remaining: int, active: bool) -> Dictionary:
	return {"event_name": name, "remaining_sec": remaining, "formatted": format_hms(remaining), "active_now": active, "source_status": "published"}

static func _last_day(year: int, month: int) -> int:
	return [31, 29 if year % 4 == 0 and (year % 100 != 0 or year % 400 == 0) else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][month - 1]

static func _midnight(unix_time_sec: int) -> int:
	return unix_time_sec - posmod(unix_time_sec, 86400)

static func _supported(unix_time_sec: int) -> bool:
	# Guard calendar conversion/overflow for arbitrary int64 input. Outside this
	# supported Gregorian range, do not manufacture a schedule.
	return unix_time_sec >= 0 and unix_time_sec <= 253396281599

static func get_next_arena_countdown(unix_time_sec: int) -> Dictionary:
	if not _supported(unix_time_sec):
		return _unpublished("Arena / Clan Arena")
	var now := unix_time_sec
	var schedules: Array = Arena.get_arena_event_schedules()
	var best: Dictionary = {}
	var best_delta := 9223372036854775807
	for offset in range(0, 70):
		var day_stamp := _midnight(now) + offset * 86400
		var date := Time.get_datetime_dict_from_unix_time(day_stamp)
		var last := _last_day(date.year, date.month)
		for row: Dictionary in schedules:
			var days := ArenaRules._days(row.days, last)
			if days.is_empty() or date.day < days[0] or date.day > days[1]: continue
			for region in ["asia_utc", "eu_us_utc"]:
				for window: String in row[region]:
					var parts := window.split(" -> ")
					var start := parts[0].split(":")
					var end := parts[1].split(":")
					var start_epoch := day_stamp + int(start[0]) * 3600 + int(start[1]) * 60
					var end_epoch := day_stamp + int(end[0]) * 3600 + int(end[1]) * 60
					var active := now >= start_epoch and now < end_epoch
					var delta := 0 if active else start_epoch - now
					if delta >= 0 and delta < best_delta:
						best_delta = delta
						best = _scheduled(row.event, delta, active)
	return best if not best.is_empty() else _unpublished("Arena / Clan Arena")

static func get_next_world_event_countdown(unix_time_sec: int) -> Dictionary:
	# Only calendar-independent wiki cadence is usable with this API: weekly
	# bonuses and month-end Chaos. "From Day N" and season-day ranges require a
	# season epoch; config server/day/timeType fields do not establish that epoch.
	# FinalWarService.get_rules().unpublished.event_calendar is null: its phase
	# hours alone are NOT a recurrence. Chest has no published calendar either.
	if not _supported(unix_time_sec):
		return _unpublished("World Event / Final War")
	var best := _unpublished("World Event / Final War")
	var best_delta := 9223372036854775807
	var rows := Events.get_all_daily_activities()
	for offset in range(0, 32):
		var stamp := _midnight(unix_time_sec) + offset * 86400
		var date := Time.get_datetime_dict_from_unix_time(stamp)
		for row: Dictionary in rows:
			if row.schedule_kind == "weekday":
				if date.weekday != row.weekday_utc: continue
			elif row.schedule_kind == "month_end":
				if date.day != _last_day(date.year, date.month): continue
			else:
				continue
			# The wiki scraper stores both labelled regions in utc_asia; the
			# utc_eu_us field is reward prose. Select only explicit time windows.
			for line: String in row.utc_asia:
				var endpoints := line.split(" -> ")
				if endpoints.size() != 2: continue
				var start := endpoints[0].split(":")
				var end := endpoints[1].split(":")
				if start.size() != 2 or end.size() != 2: continue
				var begin := stamp + int(start[0]) * 3600 + int(start[1]) * 60
				var finish := stamp + int(end[0]) * 3600 + int(end[1]) * 60
				var active := unix_time_sec >= begin and unix_time_sec < finish
				var delta := 0 if active else begin - unix_time_sec
				if delta >= 0 and delta < best_delta:
					best_delta = delta
					best = _scheduled(row.name, delta, active)
	return best

static func get_daily_reset_countdown(unix_time_sec: int) -> Dictionary:
	# Mathematical next UTC 00:00 boundary, NOT a claim about THS server reset.
	# At precisely midnight the next boundary is 24h away; works pre-epoch too.
	var remaining := 86400 - posmod(unix_time_sec, 86400)
	return {"event_name": "Daily Reset (UTC)", "remaining_sec": remaining, "formatted": format_hms(remaining), "source_status": "published_utc_boundary"}

static func resolve_hud_event_timers(unix_time_sec: int, active_boss_remaining_sec: Variant = null) -> Dictionary:
	var boss := get_next_world_event_countdown(unix_time_sec)
	if format_hms(active_boss_remaining_sec) != "--:--:--":
		boss = {"event_name": "Active Boss", "remaining_sec": int(active_boss_remaining_sec), "formatted": format_hms(active_boss_remaining_sec), "active_now": true, "source_status": "live_spawner"}
	return {"arena": get_next_arena_countdown(unix_time_sec), "boss": boss, "chest": _unpublished("Chest"), "daily_reset": get_daily_reset_countdown(unix_time_sec)}
