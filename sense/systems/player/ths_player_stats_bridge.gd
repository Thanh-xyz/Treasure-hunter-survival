class_name ThsPlayerStatsBridge
extends RefCounted
## Pure presentation adapter for ThsMetaRuntimeController.get_state_summary().
## No autoloads, catalogs, rolls, power calculation, saves or scene effects.
## HEALTH increases capacity (max_hp), never current HP; speed is MOVE_SPEED,
## not ATTACK_SPEED. Units are unchanged (no percent or pixels/second conversion).
const Enums = preload("res://sense/globals/ths_enums.gd")
const STAT_KEYS := ["max_hp", "hp", "atk", "speed", "def", "dodge", "crit", "lifesteal"]
const STAT_MAP := {
	Enums.StatType.HEALTH: "max_hp", Enums.StatType.DAMAGE: "atk",
	Enums.StatType.MOVE_SPEED: "speed", Enums.StatType.DEFENSE: "def",
	Enums.StatType.DODGE: "dodge", Enums.StatType.CRITICAL: "crit",
	Enums.StatType.LIFE_STEAL: "lifesteal",
}
const HUD_KEYS := ["hp", "atk", "speed", "def", "dodge", "crit", "lifesteal", "shield_timer"]
const HUD_LABELS := ["Health", "Damage", "Movement Speed", "Defense", "Dodge", "Critical Chance", "Life Steal", "Shield / Guard timer"]
const MAX_FINITE: float = 1.7976931348623157e308
const MAX_INT: int = 9223372036854775807
const MIN_INT: int = -9223372036854775807 - 1

static func _number(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value))

## Saturate arithmetic overflow, not ordinary signed bonuses or chance units.
static func _add(a: Variant, b: Variant) -> Variant:
	if a is int and b is int:
		if b > 0 and a > MAX_INT - b: return MAX_INT
		if b < 0 and a < MIN_INT - b: return MIN_INT
		return a + b
	var total: float = float(a) + float(b)
	return clampf(total, -MAX_FINITE, MAX_FINITE)

static func _zeros() -> Dictionary:
	var out := {}
	for key: String in STAT_KEYS: out[key] = 0
	return out

static func _base(source: Dictionary) -> Dictionary:
	var out := _zeros()
	for key: String in STAT_KEYS:
		var value: Variant = source.get(key)
		if _number(value): out[key] = value if value >= 0 else 0
	return out

## Gear's transient integer keys and canonical decimal JSON keys only.
static func _gear_key(key: Variant) -> int:
	if key is int and STAT_MAP.has(key): return key
	if key is String:
		for stat: int in STAT_MAP:
			if key == str(stat): return stat
	return -1

static func _enum_number(value: Variant) -> bool:
	return _number(value) and value >= 0 and value < MAX_INT and value == floor(value)

static func _timer(value: Variant) -> String:
	return value if value is String and not value.is_empty() else "00:00:00"

## Detached normalized base + signed bonuses + nonnegative effective stats.
## Only companion row.value is a contribution; minValue/maxValue are NOT rolls.
## Only source-published (statDataType=0, statValueType=0) rows are supported;
## other modifiers fail closed, without inferred multipliers or conversions.
## Current HP is clamped to effective capacity, without healing on equip.
static func compute_effective_stats(base_stats: Dictionary, runtime_summary: Dictionary) -> Dictionary:
	var base := _base(base_stats)
	var gear := _zeros()
	var companion := _zeros()
	var gear_summary: Variant = runtime_summary.get("gear_stats")
	if gear_summary is Dictionary:
		var stats: Variant = gear_summary.get("stats")
		if stats is Dictionary:
			var normalized := {}
			var ambiguous := {}
			for raw_key: Variant in stats:
				var stat := _gear_key(raw_key)
				if stat < 0: continue
				if normalized.has(stat): ambiguous[stat] = true
				normalized[stat] = stats[raw_key]
			for stat: int in STAT_MAP:
				# Ambiguous int/string aliases are rejected rather than double-counted.
				if ambiguous.has(stat): continue
				var value: Variant = normalized.get(stat)
				if _number(value): gear[STAT_MAP[stat]] = value
	var companions: Variant = runtime_summary.get("companions")
	if companions is Dictionary:
		var stats: Variant = companions.get("stats")
		if stats is Array:
			for row: Variant in stats:
				if not row is Dictionary: continue
				if not _enum_number(row.get("statType")): continue
				var stat := _gear_key(int(row.statType))
				if stat < 0: continue
				if not _number(row.get("statDataType")) or row.statDataType != 0: continue
				if not _number(row.get("statValueType")) or row.statValueType != 0: continue
				if not _number(row.get("value")): continue
				var key: String = STAT_MAP[stat]
				companion[key] = _add(companion[key], row.value)
	var effective := _zeros()
	for key: String in STAT_KEYS:
		var total: Variant = _add(_add(base[key], gear[key]), companion[key])
		effective[key] = total if total >= 0 else 0
	effective.hp = min(effective.hp, effective.max_hp)
	var guard: Variant = runtime_summary.get("guard")
	return {"base_stats": base, "gear_bonus": gear, "companion_bonus": companion,
		"effective_stats": effective,
		"shield_timer": _timer(guard.get("formatted_timer")) if guard is Dictionary else "00:00:00",
		"power_formula_status": "unpublished_on_wiki"}

## Eight published rows; the HUD's ninth (power) row belongs to the caller.
## Row: {key, label, value, text}; HP also has max_value. No power is invented.
## str(number) uses engine formatting without custom rounding or unit scaling.
static func format_hud_stat_rows(effective_bundle: Dictionary) -> Array[Dictionary]:
	var raw: Variant = effective_bundle.get("effective_stats")
	var stats := _base(raw if raw is Dictionary else {})
	stats.hp = min(stats.hp, stats.max_hp)
	var rows: Array[Dictionary] = []
	for index: int in HUD_KEYS.size():
		var key: String = HUD_KEYS[index]
		var value: Variant = _timer(effective_bundle.get(key)) if key == "shield_timer" else stats[key]
		var row := {"key": key, "label": HUD_LABELS[index], "value": value, "text": str(value)}
		if key == "hp":
			row.max_value = stats.max_hp
			row.text = "%s/%s" % [str(value), str(stats.max_hp)]
		rows.append(row)
	return rows
