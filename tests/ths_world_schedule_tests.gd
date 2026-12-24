extends Node
const Service = preload("res://sense/systems/world/ths_world_schedule_service.gd")
var checks := 0
var failures := 0
func _ready() -> void:
	_check(Service.format_hms(360000) == "100:00:00", "100 hours")
	_check(Service.format_hms(null) == "--:--:--" and Service.format_hms(-1) == "--:--:--" and Service.format_hms("1") == "--:--:--", "invalid format")
	_check(Service.get_daily_reset_countdown(86399).remaining_sec == 1, "before midnight")
	_check(Service.get_daily_reset_countdown(86400).remaining_sec == 86400, "midnight rollover")
	var before_start := Time.get_unix_time_from_datetime_dict({"year": 2026, "month": 1, "day": 9, "hour": 8, "minute": 29, "second": 59})
	var at_start := Time.get_unix_time_from_datetime_dict({"year": 2026, "month": 1, "day": 9, "hour": 8, "minute": 30, "second": 0})
	var after_start := Time.get_unix_time_from_datetime_dict({"year": 2026, "month": 1, "day": 9, "hour": 8, "minute": 30, "second": 1})
	_check(Service.get_next_arena_countdown(before_start).remaining_sec == 1, "arena immediately before start")
	_check(Service.get_next_arena_countdown(at_start).active_now, "arena active at start")
	_check(Service.get_next_arena_countdown(after_start).remaining_sec == 0, "arena active after start")
	var end := at_start + 3600
	_check(not Service.get_next_arena_countdown(end).active_now, "half-open end")
	_check(Service.get_next_arena_countdown(end - 1).active_now, "before end")
	for invalid: Variant in [NAN, INF, -INF, true, [], {}, 1.5, 1e30]:
		_check(Service.format_hms(invalid) == "--:--:--", "invalid input")
	_check(Service.format_hms(0) == "00:00:00" and Service.format_hms(3661.0) == "01:01:01", "format units")
	_check(Service.get_daily_reset_countdown(-1).remaining_sec == 1, "pre-epoch UTC")
	_check(Service.get_next_arena_countdown(-1).source_status == "unpublished", "unsupported calendar")
	var saturday := Time.get_unix_time_from_datetime_string("2026-12-26T07:00:00")
	var world := Service.get_next_world_event_countdown(saturday)
	_check(world.event_name == "Event x2 Gold" and world.active_now and world.remaining_sec == 0, "Saturday bonus")
	_check(Service.get_next_world_event_countdown(saturday - 1).remaining_sec == 1, "before Saturday bonus")
	_check(not Service.get_next_world_event_countdown(saturday + 3 * 3600).active_now, "bonus half-open end")
	_check(Service.get_next_world_event_countdown(-1).remaining_sec == null, "honest unknown")
	var leap := Time.get_unix_time_from_datetime_string("2028-02-28T08:30:00")
	_check(Service.get_next_arena_countdown(leap).active_now, "leap penultimate day")
	_check(not Service.get_next_arena_countdown(leap + 86400).active_now, "leap last day excluded")
	var december := Time.get_unix_time_from_datetime_string("2026-12-30T08:30:00")
	_check(Service.get_next_arena_countdown(december).active_now, "December penultimate day")
	_check(not Service.get_next_arena_countdown(december + 86400).active_now, "December last day excluded")
	_check(Service.resolve_hud_event_timers(0, 4).boss.formatted == "00:00:04", "active boss")
	_check(Service.resolve_hud_event_timers(0, 0).boss.active_now, "zero boss countdown")
	_check(Service.resolve_hud_event_timers(0, -1).boss == Service.get_next_world_event_countdown(0), "invalid boss falls back")
	_check(Service.resolve_hud_event_timers(0).chest.source_status == "unpublished", "chest unknown")
	var timers := Service.resolve_hud_event_timers(0)
	timers.arena.event_name = "mutated"
	_check(Service.get_next_arena_countdown(0).event_name != "mutated", "detached result")
	_check(Service.resolve_hud_event_timers(saturday) == Service.resolve_hud_event_timers(saturday), "determinism")
	print("ThsWorldScheduleTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)
