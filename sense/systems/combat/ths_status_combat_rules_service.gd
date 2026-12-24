class_name ThsStatusCombatRulesService
extends RefCounted
## Read-only rules shared by offline callers and LAN hosts. No clocks, RNG,
## persistence or combat mutation. Legacy rules are NOT authentic THS balance.
const STATUSES_PATH := "res://data/combat/statuses.json"
const SPAWN_PATH := "res://data/monsters/spawn_rules.json"
const LEGACY_BOSSES_PATH := "res://data/bosses/bosses.json"
const THS_BOSSES_PATH := "res://data/bosses/ths_bosses.json"

static func _table(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	return raw.duplicate(true) if raw is Dictionary else {}

static func _dictionary(value: Variant) -> Dictionary:
	return value.duplicate(true) if value is Dictionary else {}

static func get_all_statuses() -> Dictionary:
	return _dictionary(_table(STATUSES_PATH).get("statuses"))

## IDs are exact and case-sensitive; unknown IDs never fall back.
static func get_status(status_id: String) -> Dictionary:
	return _dictionary(get_all_statuses().get(status_id))

static func get_status_ids() -> Array:
	var ids := get_all_statuses().keys()
	ids.sort()
	return ids

## Global elite/mini_boss rules, including the source's provisional comment.
static func get_spawn_rules() -> Dictionary:
	return _table(SPAWN_PATH)

## The current source has NO zone records. Do not apply global rules to an
## arbitrary zone or invent a zone list. Currently returns {} for every ID.
static func get_zone_spawn_rule(zone_id: String) -> Dictionary:
	if zone_id.is_empty():
		return {}
	var zones := _dictionary(get_spawn_rules().get("zones"))
	return _dictionary(zones.get(zone_id))

## Keep namespaces separate: ths_bosses.json publishes spawn descriptions,
## but no world schedule or phase thresholds. Never copy legacy slots to THS.
static func get_boss_schedules() -> Dictionary:
	return {
		"legacy": _dictionary(_table(LEGACY_BOSSES_PATH).get("world_schedule")),
		"ths": {},
		"metadata": get_source_metadata(),
	}

static func get_source_metadata() -> Dictionary:
	return {
		"statuses": {"path": STATUSES_PATH, "provisional": true},
		"spawn_rules": {"path": SPAWN_PATH, "provisional": true, "zone_rules": "not_present_in_source"},
		"legacy_bosses": {"path": LEGACY_BOSSES_PATH, "provisional": true},
		"ths_bosses": {
			"path": THS_BOSSES_PATH, "provisional": false,
			"schedule": "not_present_in_source", "phases": "not_present_in_source",
		},
	}

## Exact legacy string IDs or authentic numeric config IDs (int/integral float).
## No name/alias coercion. THS major records take precedence over card-only
## records; the schemas are not merged. _metadata identifies the source section.
static func get_boss_definition(boss_id: Variant) -> Dictionary:
	if boss_id is String:
		var bosses := _dictionary(_table(LEGACY_BOSSES_PATH).get("bosses"))
		return _with_metadata(_dictionary(bosses.get(boss_id)), LEGACY_BOSSES_PATH, "bosses", true)
	if not (boss_id is int or boss_id is float):
		return {}
	if not is_finite(float(boss_id)) or boss_id < 0 or float(boss_id) != floor(float(boss_id)):
		return {}
	var ths := _table(THS_BOSSES_PATH)
	for section: String in ["major_bosses", "all_boss_cards"]:
		var rows: Variant = ths.get(section, [])
		if not rows is Array:
			continue
		for row: Variant in rows:
			if row is Dictionary and row.get("id") == boss_id:
				return _with_metadata(row, THS_BOSSES_PATH, section, false)
	return {}

static func _with_metadata(row: Dictionary, path: String, section: String, provisional: bool) -> Dictionary:
	if row.is_empty():
		return {}
	var result := row.duplicate(true)
	result["_metadata"] = {"path": path, "section": section, "provisional": provisional}
	return result

## Returns {index: zero-based int, phase: deep-copied source descriptor,
## _metadata: source}. Exact thresholds are inclusive: HP <= threshold enters
## that phase; zero HP resolves the last phase, not an invented death phase.
## Invalid ratios/IDs and authentic records without thresholds return {}.
static func resolve_boss_phase(boss_id: Variant, hp_ratio: float) -> Dictionary:
	if not is_finite(hp_ratio) or hp_ratio < 0.0 or hp_ratio > 1.0:
		return {}
	var boss := get_boss_definition(boss_id)
	var phases: Variant = boss.get("phases", [])
	if not phases is Array or phases.is_empty():
		return {}
	var selected := 0
	var previous := INF
	for i in range(phases.size()):
		var phase: Variant = phases[i]
		if not phase is Dictionary:
			return {}
		var threshold: Variant = phase.get("hp")
		if not (threshold is int or threshold is float):
			return {}
		if not is_finite(float(threshold)) or threshold < 0.0 or threshold > 1.0 or threshold >= previous:
			return {}
		if i == 0 and threshold != 1.0:
			return {}
		previous = threshold
		if hp_ratio <= threshold:
			selected = i
	return {"index": selected, "phase": phases[selected].duplicate(true), "_metadata": boss["_metadata"].duplicate(true)}
