class_name ThsGuardDigActionService
extends RefCounted
## Pure, caller-owned transient state. No damage mitigation, grants, save writes,
## clock reads or global RNG. All action timing/transition policies are LOCAL,
## not published THS constants. Cooldown runs concurrently from activation.
const World = preload("res://sense/systems/world/ths_world_progression_service.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const POLICY := "local_provisional_default"

static func create_guard_state() -> Dictionary:
	return {"active": false, "remaining_sec": 0.0, "cooldown_sec": 0.0,
		"formatted_timer": "00:00:00", "policy_source": POLICY}

static func create_dig_state() -> Dictionary:
	return {"channeling": false, "elapsed_sec": 0.0, "duration_sec": 0.0,
		"zone_id": "", "completed": false}

static func _time(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and value >= 0.0

static func _guard_valid(state: Dictionary) -> bool:
	return state.get("active") is bool and _time(state.get("remaining_sec")) and _time(state.get("cooldown_sec")) and state.remaining_sec < 9223372036854775807.0

static func _dig_valid(state: Dictionary) -> bool:
	return state.get("channeling") is bool and state.get("completed") is bool and state.get("zone_id") is String and _time(state.get("elapsed_sec")) and _time(state.get("duration_sec")) and state.elapsed_sec <= state.duration_sec and not (state.channeling and (state.completed or state.duration_sec == 0.0))

## Results ARE the next state (not an envelope). Errors retain all caller fields
## in a detached copy. Each transition replaces ok/error from earlier calls.
static func _result(state: Dictionary, error: String = "") -> Dictionary:
	var result := state.duplicate(true)
	result.ok = error.is_empty()
	result.erase("error")
	if not error.is_empty():
		result.error = error
	return result

static func activate_guard(state: Dictionary, duration_sec: float = 5.0, cooldown_sec: float = 12.0) -> Dictionary:
	if not _guard_valid(state): return _result(state, "invalid_state")
	if not _time(duration_sec) or duration_sec == 0.0 or duration_sec >= 9223372036854775807.0 or not _time(cooldown_sec):
		return _result(state, "invalid_duration")
	if state.active: return _result(state, "already_active")
	if state.cooldown_sec > 0.0: return _result(state, "on_cooldown")
	var result := _result(state)
	result.active = true
	result.remaining_sec = duration_sec
	result.cooldown_sec = cooldown_sec
	result.formatted_timer = Schedule.format_hms(int(ceil(duration_sec)))
	result.policy_source = POLICY
	return result

static func tick_guard(state: Dictionary, delta_sec: float) -> Dictionary:
	if not _guard_valid(state): return _result(state, "invalid_state")
	if not _time(delta_sec): return _result(state, "invalid_delta")
	var result := _result(state)
	result.remaining_sec = maxf(0.0, float(state.remaining_sec) - delta_sec) if state.active else 0.0
	result.cooldown_sec = maxf(0.0, float(state.cooldown_sec) - delta_sec)
	result.active = result.remaining_sec > 0.0
	result.formatted_timer = Schedule.format_hms(int(ceil(result.remaining_sec)))
	result.policy_source = POLICY
	return result

static func start_dig(state: Dictionary, zone_id: String, duration_sec: float = 2.5) -> Dictionary:
	if not _dig_valid(state): return _result(state, "invalid_state")
	if not _time(duration_sec) or duration_sec == 0.0: return _result(state, "invalid_duration")
	var zone := World.get_death_penalty(zone_id)
	if zone.is_empty(): return _result(state, "unknown_zone")
	if state.channeling: return _result(state, "already_channeling")
	var result := _result(state)
	result.channeling = true
	result.elapsed_sec = 0.0
	result.duration_sec = duration_sec
	result.zone_id = zone.zone_id
	result.completed = false
	result.policy_source = POLICY
	result.erase("dig_metadata")
	result.erase("interrupt_reason")
	return result

## Metadata only: exposes existing provisional region tile candidates and slice
## rules, NOT rolled loot or rewards. No tile/location input exists to authorize
## a weighted selection or socket-stone grant. Seed is retained for host context.
static func _dig_metadata(zone_id: String, rng_seed: int) -> Dictionary:
	var tiles := World.get_dig_tiles()
	var candidates: Array = []
	for tile_id: String in tiles.get("regions", {}).get(zone_id, {}).get("tiles", []):
		var definition := World.get_dig_tile(tile_id)
		candidates.append({"tile_id": tile_id, "definition": definition,
			"loot_table": World.get_loot_table(definition.get("loot", ""))})
	var slices: Dictionary = World.get_overworld().get("slices", {})
	return {"zone_id": zone_id, "rng_seed": rng_seed, "source_status": "provisional_overworld",
		"source": World.DIG_PATH, "slice_source": World.WORLD_PATH,
		"tile_candidates": candidates, "stone_chance": slices.get("stone_chance", {}).get(zone_id),
		"stone_tiers": slices.get("tiers", {}).get(zone_id, []),
		"stone_pool": slices.get("pools", {}).get(zone_id, []), "grants": []}.duplicate(true)

static func tick_dig(state: Dictionary, delta_sec: float, rng_seed: int = 1) -> Dictionary:
	if not _dig_valid(state): return _result(state, "invalid_state")
	if not _time(delta_sec): return _result(state, "invalid_delta")
	if state.channeling and World.get_death_penalty(state.zone_id).is_empty(): return _result(state, "unknown_zone")
	var result := _result(state)
	if not state.channeling: return result
	# Subtract first to avoid overflowing when both finite inputs are huge.
	var remaining: float = state.duration_sec - state.elapsed_sec
	result.elapsed_sec = state.duration_sec if delta_sec >= remaining else float(state.elapsed_sec) + delta_sec
	if result.elapsed_sec == result.duration_sec:
		result.completed = true
		result.channeling = false
		result.dig_metadata = _dig_metadata(state.zone_id, rng_seed)
	return result

static func interrupt_dig(state: Dictionary, reason: String = "damaged") -> Dictionary:
	if not _dig_valid(state): return _result(state, "invalid_state")
	var result := _result(state)
	if state.channeling:
		result.channeling = false
		result.completed = false
		result.interrupt_reason = reason
		result.erase("dig_metadata")
	return result
