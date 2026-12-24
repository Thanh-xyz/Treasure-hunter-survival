extends Node
const Bridge = preload("res://sense/systems/player/ths_player_stats_bridge.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Companions = preload("res://sense/systems/companions/ths_companions_service.gd")
const Gear = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer: child.stop()
	_empty_and_base()
	_live_runtime()
	_contributions()
	_malformed()
	_detachment_and_rows()
	print("ThsPlayerStatsBridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _empty_and_base() -> void:
	var empty := Bridge.compute_effective_stats({}, {})
	check(empty.size() == 6 and empty.base_stats.size() == 8, "explicit bundle and canonical stats")
	for section: String in ["base_stats", "gear_bonus", "companion_bonus", "effective_stats"]:
		for key: String in Bridge.STAT_KEYS:
			check(empty[section][key] == 0, "safe empty " + section + "." + key)
	check(empty.shield_timer == "00:00:00", "default timer")
	check(empty.power_formula_status == "unpublished_on_wiki" and not empty.has("power"), "no invented power")
	var base := {"max_hp": 100, "hp": 70, "atk": 12, "speed": 2.5, "def": 4, "dodge": 0.1, "crit": 3, "lifesteal": 0.25}
	var result := Bridge.compute_effective_stats(base, {})
	check(result.base_stats == base and result.effective_stats == base, "empty runtime preserves all finite base units")
	check(Bridge.compute_effective_stats({"hp": 9}, {}).effective_stats.hp == 0, "missing capacity safely clamps HP")
	check(Bridge.compute_effective_stats({"max_hp": 10, "hp": 20}, {}).base_stats.hp == 20, "base auditable before effective HP clamp")
	check(Bridge.compute_effective_stats({"max_hp": 10, "hp": 20}, {}).effective_stats.hp == 10, "HP bounded by capacity")
	var precise: int = 9007199254740993
	check(Bridge.compute_effective_stats({"atk": precise}, {}).effective_stats.atk == precise, "integer precision preserved")

func _live_runtime() -> void:
	var runtime := Runtime.new()
	var before := runtime.export_snapshot()
	check(Bridge.compute_effective_stats({}, runtime.get_state_summary()).gear_bonus == Bridge.compute_effective_stats({}, {}).gear_bonus, "real empty summary")
	check(runtime.export_snapshot() == before, "reading bridge leaves runtime unchanged")
	# Explicit rolled fixtures are arithmetic examples, not balance claims.
	check(runtime.dispatch_command({"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20, "1": 8, "9": 1.5, "5": 2, "10": 0.2, "2": 0.3, "11": 0.4, "3": 999}}}).ok, "real gear equip")
	check(runtime.dispatch_command({"type": "equip_gear_card", "card": {"id": 16, "rolled_stats": {"0": 5, "1": 2}}}).ok, "second gear slot")
	check(runtime.dispatch_command({"type": "equip_companions", "mount_id": 43, "pet_id": 38}).ok, "real companion equip")
	check(runtime.dispatch_command({"type": "activate_guard", "duration_sec": 3661, "cooldown_sec": 4000}).ok, "real guard")
	var summary := runtime.get_state_summary()
	var source := summary.duplicate(true)
	var result := Bridge.compute_effective_stats({"max_hp": 100, "hp": 70, "atk": 10, "speed": 2}, summary)
	check(result.gear_bonus == {"max_hp": 25, "hp": 0, "atk": 10, "speed": 1.5, "def": 2, "dodge": 0.2, "crit": 0.3, "lifesteal": 0.4}, "enum JSON mapping exact; attack speed excluded")
	check(result.effective_stats.max_hp == 125 and result.effective_stats.hp == 70, "capacity bonus does not heal")
	check(result.effective_stats.atk == 20 and result.effective_stats.speed == 3.5, "base plus gear")
	check(result.shield_timer == summary.guard.formatted_timer and result.shield_timer == "01:01:01", "preserve real timer")
	check(summary.companions.stats.size() == Companions.compute_companion_stats(43, 38).stats.size(), "published companion summary shape")
	for row: Dictionary in summary.companions.stats:
		check(row.value == 0, "published companion values zero")
	for key: String in Bridge.STAT_KEYS:
		check(result.companion_bonus[key] == 0, "published companion value zero; ranges not rolls " + key)
	check(summary == source, "summary unmodified")
	check(runtime.dispatch_command({"type": "unequip_gear_slot", "slot": "hair"}).ok, "unequip live")
	check(Bridge.compute_effective_stats({}, runtime.get_state_summary()).gear_bonus.atk == 2, "no cached bonuses")

func _stat(kind: Variant, value: Variant) -> Dictionary:
	return {"statType": kind, "statDataType": 0, "statValueType": 0, "value": value, "minValue": 500, "maxValue": 1000}

func _contributions() -> void:
	var stats: Array = []
	for stat: int in Bridge.STAT_MAP: stats.append(_stat(stat, 2))
	stats.append(_stat(1.0, 3.5)) # JSON integral float field.
	stats.append(_stat(1, -1))
	stats.append(_stat(3, 999))
	var result := Bridge.compute_effective_stats({"max_hp": 100, "hp": 90, "atk": 10}, {"companions": {"stats": stats}, "gear_stats": {"stats": {1: 1}}})
	check(result.companion_bonus.atk == 4.5 and result.effective_stats.atk == 15.5, "only explicit numeric contributions; signed sum")
	for key: String in ["max_hp", "speed", "def", "dodge", "crit", "lifesteal"]:
		check(result.companion_bonus[key] == 2, "companion canonical map " + key)
	check(result.effective_stats.hp == 90 and result.effective_stats.max_hp == 102, "companion capacity no healing")
	var negative := Bridge.compute_effective_stats({"max_hp": 10, "hp": 9, "atk": 1}, {"gear_stats": {"stats": {0: -8, 1: -5}}})
	check(negative.gear_bonus.atk == -5 and negative.effective_stats.atk == 0, "signed breakdown; nonnegative effective")
	check(negative.effective_stats.hp == 2, "reduced capacity clamps current HP")
	check(Bridge.compute_effective_stats({}, {"gear_stats": {"stats": {"1": 3}}}).gear_bonus.atk == 3, "canonical JSON key")
	var gear := Gear.compute_loadout_stats({"hair": {"id": 1, "rolled_stats": {0: 10, 1: 3, 9: 2}}})
	var transient := Bridge.compute_effective_stats({}, {"gear_stats": gear})
	check(transient.gear_bonus.max_hp == 10 and transient.gear_bonus.atk == 3 and transient.gear_bonus.speed == 2, "real gear service integer keys")
	check(Bridge.compute_effective_stats({}, {"gear_stats": {"stats": {1: 3, "1": 4}}}).gear_bonus.atk == 0, "ambiguous aliases rejected")
	var extreme := Bridge.compute_effective_stats({"atk": Bridge.MAX_INT, "speed": 1.7e308}, {"gear_stats": {"stats": {1: 1, 9: 1.7e308}}})
	check(extreme.effective_stats.atk == Bridge.MAX_INT, "integer overflow saturates")
	check(extreme.effective_stats.speed == Bridge.MAX_FINITE, "float overflow saturates finite")
	var underflow := Bridge.compute_effective_stats({}, {"companions": {"stats": [_stat(1, Bridge.MIN_INT), _stat(1, -1), _stat(9, -1.7e308), _stat(9, -1.7e308)]}})
	check(underflow.companion_bonus.atk == Bridge.MIN_INT and underflow.effective_stats.atk == 0, "integer negative overflow safe")
	check(underflow.companion_bonus.speed == -Bridge.MAX_FINITE and underflow.effective_stats.speed == 0, "float negative overflow safe")

func _malformed() -> void:
	for bad: Variant in [NAN, INF, -INF, true, false, "10", null, [], {}, Vector2.ONE]:
		check(Bridge.compute_effective_stats({"atk": bad}, {}).base_stats.atk == 0, "invalid base rejected")
		check(Bridge.compute_effective_stats({}, {"gear_stats": {"stats": {1: bad}}}).gear_bonus.atk == 0, "invalid gear number rejected")
		check(Bridge.compute_effective_stats({}, {"companions": {"stats": [_stat(1, bad)]}}).companion_bonus.atk == 0, "invalid companion number rejected")
	for bad: Variant in [null, [], true, "x", 4, NAN]:
		var result := Bridge.compute_effective_stats({}, {"gear_stats": bad, "companions": bad, "guard": bad})
		check(result.effective_stats.atk == 0 and result.shield_timer == "00:00:00", "malformed sections ignored")
		result = Bridge.compute_effective_stats({}, {"gear_stats": {"stats": bad}, "companions": {"stats": bad}, "guard": {"formatted_timer": bad}})
		check(result.gear_bonus.atk == 0 and result.companion_bonus.atk == 0, "malformed nested stats ignored")
	for key: Variant in ["01", "DAMAGE", "atk", -1, 1.5, 1.0, true, 999]:
		check(Bridge.compute_effective_stats({}, {"gear_stats": {"stats": {key: 9}}}).gear_bonus.atk == 0, "noncanonical gear key ignored")
	for row: Variant in [null, [], 1, {}, {"statType": 1, "value": 8}, _stat("1", 8), _stat(1.5, 8), _stat(true, 8)]:
		check(Bridge.compute_effective_stats({}, {"companions": {"stats": [row]}}).companion_bonus.atk == 0, "malformed companion row rejected")
	for field: String in ["statDataType", "statValueType"]:
		for bad: Variant in [1, "0", true, NAN, INF, null]:
			var row := _stat(1, 8)
			row[field] = bad
			check(Bridge.compute_effective_stats({}, {"companions": {"stats": [row]}}).companion_bonus.atk == 0, "unknown modifier semantics ignored")
	check(Bridge.compute_effective_stats({"atk": -3, "speed": -2}, {}).base_stats.atk == 0, "negative base clamp")
	check(Bridge.compute_effective_stats({}, {"guard": {"formatted_timer": ""}}).shield_timer == "00:00:00", "empty timer fallback")
	var mixed := Bridge.compute_effective_stats({}, {"gear_stats": {"stats": {1: 5, "01": 999, 0: NAN}}, "companions": {"stats": [null, _stat(1, 2), _stat(1, INF)]}})
	check(mixed.effective_stats.atk == 7, "invalid entries do not poison valid siblings")

func _detachment_and_rows() -> void:
	var base := {"max_hp": 100, "hp": 60, "atk": 2, "speed": 2.5, "ignored": {"tags": [1]}}
	var runtime := {"gear_stats": {"stats": {1: 3}}, "companions": {"stats": [_stat(1, 4)]}, "guard": {"formatted_timer": "12:34:56"}}
	var base_before := base.duplicate(true)
	var runtime_before := runtime.duplicate(true)
	var bundle := Bridge.compute_effective_stats(base, runtime)
	check(bundle == Bridge.compute_effective_stats(base, runtime), "deterministic fresh bundle")
	var rows := Bridge.format_hud_stat_rows(bundle)
	check(rows.size() == 8, "eight specified keys; ninth power is caller-owned")
	for index: int in rows.size():
		check(rows[index].key == Bridge.HUD_KEYS[index] and rows[index].label == Bridge.HUD_LABELS[index], "stable ordered clean row")
	check(rows[0] == {"key": "hp", "label": "Health", "value": 60, "max_value": 100, "text": "60/100"}, "HP current/capacity")
	check(rows[1].value == 9 and rows[1].text == "9", "damage display from effective sum")
	check(rows[2].value == 2.5 and rows[2].text == "2.5", "no invented speed conversion")
	check(rows[7].value == "12:34:56" and rows[7].text == "12:34:56", "timer row")
	rows[0].text = "changed"
	rows.clear()
	check(Bridge.format_hud_stat_rows(bundle)[0].text == "60/100", "rows independent")
	bundle.gear_bonus.atk = 900
	check(bundle.effective_stats.atk == 9 and bundle.base_stats.atk == 2 and bundle.companion_bonus.atk == 4, "breakdown dictionaries independently detached")
	bundle.base_stats.clear()
	bundle.companion_bonus.clear()
	bundle.effective_stats.clear()
	check(base == base_before and runtime == runtime_before, "all nested inputs unchanged")
	check(Bridge.compute_effective_stats(base, runtime).effective_stats.atk == 9, "no shared output state")
	var empty_rows := Bridge.format_hud_stat_rows({})
	check(empty_rows[0].text == "0/0" and empty_rows[7].text == "00:00:00", "empty formatter safe")
	check(Bridge.format_hud_stat_rows({"effective_stats": [], "shield_timer": {}}) == empty_rows, "malformed formatter safe")
	check(Bridge.format_hud_stat_rows({"effective_stats": {"atk": NAN, "speed": INF, "hp": -1}}) == empty_rows, "formatter numeric rejection")
