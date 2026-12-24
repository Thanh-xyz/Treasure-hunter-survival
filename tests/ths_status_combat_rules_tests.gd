extends Node

const Rules = preload("res://sense/systems/combat/ths_status_combat_rules_service.gd")
var checks := 0
var failures := 0

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func _read(path: String) -> Dictionary:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _ready() -> void:
	var statuses := _read(Rules.STATUSES_PATH)
	_check(Rules.get_all_statuses() == statuses.statuses, "all exact status records")
	_check(Rules.get_status_ids() == ["burn", "freeze", "poison", "slow"], "sorted stable IDs")
	for id: String in statuses.statuses:
		_check(Rules.get_status(id) == statuses.statuses[id], "exact status " + id)
	for id: String in ["", "Burn", "unknown", " burn "]:
		_check(Rules.get_status(id).is_empty(), "invalid status " + id)
	var copy := Rules.get_all_statuses()
	copy.burn.tick = 999
	var status := Rules.get_status("slow")
	status.max_slow = -1
	var ids := Rules.get_status_ids()
	ids.clear()
	_check(Rules.get_status("burn").tick == 1.0 and Rules.get_status("slow").max_slow == 60.0, "status isolation")
	_check(Rules.get_status_ids().size() == 4, "ID isolation")
	var spawn := _read(Rules.SPAWN_PATH)
	_check(Rules.get_spawn_rules() == spawn, "exact global spawn rules, no fabricated zones")
	copy = Rules.get_spawn_rules()
	copy.elite.chance = 1
	_check(Rules.get_spawn_rules().elite.chance == 0.04, "spawn isolation")
	for zone: String in ["", "greenwood", "frostvale", "unknown", "elite"]:
		_check(Rules.get_zone_spawn_rule(zone).is_empty(), "no authored zone rule " + zone)
	var legacy := _read(Rules.LEGACY_BOSSES_PATH)
	var schedules := Rules.get_boss_schedules()
	_check(schedules.legacy == legacy.world_schedule and schedules.ths.is_empty(), "legacy schedule only")
	schedules.legacy.slots[0][0] = 23
	schedules.metadata.legacy_bosses.provisional = false
	_check(Rules.get_boss_schedules().legacy.slots[0][0] == 9, "nested schedule isolation")
	_check(Rules.get_source_metadata().legacy_bosses.provisional, "metadata isolation")
	_check(Rules.get_source_metadata().statuses.provisional and not Rules.get_source_metadata().ths_bosses.provisional, "honest provenance")
	for id: String in legacy.bosses:
		var boss := Rules.get_boss_definition(id)
		_check(boss._metadata.provisional, "legacy flag " + id)
		boss.erase("_metadata")
		_check(boss == legacy.bosses[id], "exact legacy definition " + id)
		var phases: Array = boss.phases
		for i in range(phases.size()):
			var threshold: float = phases[i].hp
			var phase := Rules.resolve_boss_phase(id, threshold)
			_check(phase.index == i and phase.phase == phases[i], "inclusive threshold " + id)
			if i > 0:
				_check(Rules.resolve_boss_phase(id, threshold + 0.000001).index == i - 1, "above threshold " + id)
			_check(Rules.resolve_boss_phase(id, maxf(0.0, threshold - 0.000001)).index == i, "below threshold " + id)
		_check(Rules.resolve_boss_phase(id, 1.0).index == 0, "full HP " + id)
		_check(Rules.resolve_boss_phase(id, 0.0).index == phases.size() - 1, "zero HP " + id)
	copy = Rules.get_boss_definition("slime_king")
	copy.phases[0].abilities.clear()
	copy = Rules.resolve_boss_phase("slime_king", 1.0)
	copy.phase.abilities.clear()
	_check(Rules.resolve_boss_phase("slime_king", 1.0).phase.abilities.size() == 3, "nested definition/phase isolation")
	var ths := _read(Rules.THS_BOSSES_PATH)
	for row: Dictionary in ths.major_bosses:
		var boss := Rules.get_boss_definition(row.id)
		_check(not boss._metadata.provisional and boss._metadata.section == "major_bosses", "authentic metadata")
		boss.erase("_metadata")
		_check(boss == row, "exact authentic major")
		_check(Rules.resolve_boss_phase(row.id, 0.5).is_empty(), "no invented THS phase")
	for row: Dictionary in ths.all_boss_cards:
		var boss := Rules.get_boss_definition(row.id)
		if boss._metadata.section == "all_boss_cards":
			boss.erase("_metadata")
			_check(boss == row, "exact card-only definition")
	copy = Rules.get_boss_definition(121)
	copy.rewards.last_hit.clear()
	_check(not Rules.get_boss_definition(121).rewards.last_hit.is_empty(), "authentic nested isolation")
	for id: Variant in ["", "unknown", "121", "Red TRex", "SLIME_KING", -1, 121.5, INF, NAN, true, null, [], {}]:
		_check(Rules.get_boss_definition(id).is_empty(), "invalid boss")
		_check(Rules.resolve_boss_phase(id, 0.5).is_empty(), "invalid phase boss")
	for ratio: float in [-0.000001, 1.000001, INF, -INF, NAN]:
		_check(Rules.resolve_boss_phase("slime_king", ratio).is_empty(), "invalid HP ratio")
	print("ThsStatusCombatRulesTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
