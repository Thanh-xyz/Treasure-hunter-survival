extends Node
const Adapter = preload("res://sense/systems/lan/ths_lan_meta_authority.gd")
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var assertions := 0
var failures := 0

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer: child.stop()
	var groups := [_roles_guards, _registration, _settlement, _clan, _war, _snapshots]
	for test in groups:
		var before := failures
		check(test.call() == true, "group reached end")
		print("%s %s" % [test.get_method(), "PASS" if failures == before else "FAILED"])
	print("Meta LAN authority: %d groups, %d assertions, %d failures" % [groups.size(), assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func intent(op: String, revision: int = 0, id: String = "r1") -> Dictionary:
	return {"operation": op, "expected_revision": revision, "request_id": id}

func host() -> Dictionary:
	return {"is_host": true, "actor_id": "a", "system_authorized": true}

func arena_state() -> Dictionary:
	return {"season_id": "test-season", "phase_id": "phase_1", "revision": 0,
		"players": {"a": {"player_points": 10, "arena_coin": 0, "season_matches": 0,
		"diamonds": 100, "power": 150, "alive": true, "in_zone": true,
		"achievement_eligible": false, "achievement_claimed": false,
		"clan_id": "clan-a", "clan_role": "Leader"}},
		"clans": {"clan-a": {"clan_points": 0, "clan_diamonds": 10}},
		"tickets": {}, "matches": {}, "registration_receipts": {}, "settlement_receipts": {}, "phase_reward_receipts": {}}

func run_plan(state: Dictionary, request: Dictionary, context: Dictionary) -> Dictionary:
	var before := [state, request, context].duplicate(true)
	var result := Adapter.dispatch_intent(state, request, context)
	check([state, request, context] == before, "dispatcher input immutability")
	return result

func _roles_guards() -> bool:
	for pair in [["Leader", "leader"], ["Co-leader", "co_leader"], ["Member", "member"]]:
		for role in pair:
			check(Adapter.normalize_clan_role(role) == pair[0], "wiki role")
			check(Adapter.to_arena_role(role) == pair[1], "Arena role")
	for role in ["", "LEADER", " leader", "Elder", null, 1, {}, []]:
		check(Adapter.normalize_clan_role(role) == "" and Adapter.to_arena_role(role) == "", "unknown role denied")
	var state := Adapter.new_state()
	check(run_plan(state, intent("war_phase"), {}).code == "authority_required", "non-host denied")
	check(run_plan(state, intent("war_phase", 1), host()).code == "stale_revision", "stale rejected")
	var bad := intent("war_phase")
	bad["actor_id"] = "victim"
	check(run_plan(state, bad, host()).code == "invalid_intent", "spoof actor rejected")
	for field in ["role", "balance", "cost", "hour", "result"]:
		bad = intent("war_phase")
		bad[field] = 1
		check(run_plan(state, bad, host()).code == "invalid_intent", "untrusted fact " + field)
	for value in [-1, 0.0, "0", null, true]:
		bad = intent("war_phase")
		bad.expected_revision = value
		check(run_plan(state, bad, host()).code == "invalid_intent", "revision type/range")
	bad = intent("x")
	bad.request_id = "a".repeat(129)
	check(run_plan(state, bad, host()).code == "invalid_intent", "bounded ids")
	check(run_plan(state, intent("x"), host()).code == "unknown_operation", "unknown operation")
	var invalid := state.duplicate(true)
	invalid.revision = -1
	check(run_plan(invalid, intent("war_phase"), host()).code == "invalid_state", "bad state revision")
	check(run_plan(state, intent("clan_hit"), host()).code == "host_facts_required", "missing host facts")
	var context := host()
	context.clan = {"elapsed_hours": "1"}
	check(run_plan(state, intent("clan_recover"), context).code == "host_facts_required", "host fact type validation")
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 invariants")
	return true

func _registration() -> bool:
	for role in ["Leader", "leader", "Co-leader", "co_leader", "Member", "Elder"]:
		var state := Adapter.new_state(arena_state())
		state.arena.players.a.clan_role = role
		var context := host()
		context.admission = {"scheduled_open": true, "registration_open": true, "phase_id": "phase_1"}
		var request := intent("arena_register")
		request["mode"] = "clan"
		var result := run_plan(state, request, context)
		var allowed: bool = role in ["Leader", "leader", "Co-leader", "co_leader"]
		check(result.ok == allowed, "clan role registration parity")
		if not allowed: continue
		if not result.ok: return false
		var next: Dictionary = result.value.next_state
		check(next.revision == 1 and next.arena.revision == 1, "both revisions increment once")
		check(next.arena.clans["clan-a"].clan_diamonds == 0 and next.arena.players.a.diamonds == 100, "only clan wallet charged")
		check(result.value.effects.wallet_debits.size() == 1, "single debit")
		var replay := run_plan(next, request, context)
		check(replay.ok and replay.code == "replay" and replay.value.effects.is_empty(), "stale exact retry idempotent")
		check(replay.value.next_state == next, "replay no state change")
		request.mode = "pvp"
		check(run_plan(next, request, context).code == "request_conflict", "conflicting receipt")
		request = intent("arena_register", 0, "second")
		request["mode"] = "clan"
		check(run_plan(next, request, context).code == "stale_revision", "concurrent spend loses CAS")
		request.expected_revision = 1
		check(not run_plan(next, request, context).ok, "no second debit")
	var request := intent("arena_register")
	request["mode"] = "pvp"
	check(run_plan(Adapter.new_state(arena_state()), request, host()).code == "policy_required", "admission policy passthrough")
	return true

func _settlement() -> bool:
	var battle := arena_state()
	battle.players.a.clan_role = "leader"
	battle.players["b"] = battle.players.a.duplicate(true)
	for actor in ["a", "b"]:
		battle.tickets["t" + actor] = {"owner_id": actor, "mode": "pvp", "consumed": false, "division_id": "arena_1"}
	var rules := Content.get_arena_rules()
	rules.event_schedules = Content.get_arena_event_schedules()
	var matched := Arena.match_plan(battle, {"match_id": "m", "mode": "pvp", "sides": [
		{"id": "a", "ticket_id": "ta", "participants": ["a"]}, {"id": "b", "ticket_id": "tb", "participants": ["b"]}]}, rules, {"start_allowed": true, "matchmaking_approved": true})
	check(matched.ok, "host matched fixture")
	if not matched.ok: return false
	var state := Adapter.new_state(matched.value.next_state)
	var context := host()
	context.result = {"match_id": "m", "mode": "pvp", "winner_id": "a"}
	check(run_plan(state, intent("arena_settle"), context).code == "policy_required", "coin policy passthrough")
	context.policy = {"coin_points_basis": "pre_result"}
	var plan := run_plan(state, intent("arena_settle"), context)
	check(plan.ok and plan.value.effects.coin_credits.size() == 2, "settlement credits")
	var next: Dictionary = plan.value.next_state
	check(run_plan(next, intent("arena_settle"), context).code == "replay", "adapter settlement dedup")
	var service_replay := run_plan(next, intent("arena_settle", 1, "new-id"), context)
	check(service_replay.code == "replay" and service_replay.value.effects.is_empty() and service_replay.value.next_state == next, "service settlement dedup across request ids")
	context.result.winner_id = "b"
	check(run_plan(next, intent("arena_settle", 1, "conflict"), context).code == "settlement_conflict", "conflicting result")
	context.system_authorized = false
	check(run_plan(state, intent("arena_settle"), context).code == "authority_required", "settle server only")
	return true

func _clan() -> bool:
	var state := Adapter.new_state()
	state.clan = Clan.new_royalty_state()
	var context := host()
	var rules := Clan.get_rules()
	context.clan = {"day": int(rules.unlock_day), "diamonds": int(rules.creation_cost_diamonds), "has_clan": false}
	var plan := run_plan(state, intent("clan_create"), context)
	check(plan.ok and plan.value.effects.wallet_debits[0].amount == rules.creation_cost_diamonds, "creation published cost")
	context.clan.has_clan = true
	check(not run_plan(state, intent("clan_create"), context).ok, "already member")
	context.clan = {"score": int(rules.village_occupation_required_score), "role": "co_leader", "is_viking": false}
	check(run_plan(state, intent("clan_occupy"), context).ok, "occupation normalized")
	context.clan.is_viking = true
	check(not run_plan(state, intent("clan_occupy"), context).ok, "Viking occupation denied")
	context.clan.is_viking = false
	context.clan["attacker_shield"] = false
	context.clan["defender_shield"] = false
	state.clan.royalty = float(rules.main_building_royalty.hit_reduction)
	plan = run_plan(state, intent("clan_hit"), context)
	check(plan.ok and plan.value.next_state.clan.captured, "last hit capture")
	context.clan.role = "member"
	check(run_plan(state, intent("clan_hit"), context).code == "occupation_guard", "member cannot last-hit")
	context.clan.role = "nobody"
	check(run_plan(state, intent("clan_hit"), context).code == "unknown_role", "unknown role fail closed")
	context.clan.role = "Leader"
	context.clan.defender_shield = true
	check(run_plan(state, intent("clan_hit"), context).code == "shield_active", "shield host facts")
	context.clan = {"elapsed_hours": 1.0}
	plan = run_plan(state, intent("clan_recover"), context)
	check(plan.ok and plan.value.next_state.clan == Clan.recover_royalty(state.clan, 1.0).state, "royalty service parity")
	context.clan.elapsed_hours = -1.0
	check(not run_plan(state, intent("clan_recover"), context).ok, "negative elapsed")
	return true

func _war() -> bool:
	var state := Adapter.new_state()
	var context := host()
	context.final_war = {"scheduled_today": false, "hour": 19, "minute": 0}
	check(run_plan(state, intent("war_phase"), context).code == "event_inactive", "phase alone not schedule")
	context.final_war.scheduled_today = true
	var plan := run_plan(state, intent("war_phase"), context)
	check(plan.ok and plan.value.next_state.final_war.phase == "Siege", "19:00 Siege boundary")
	context.final_war.hour = 24
	check(not run_plan(state, intent("war_phase"), context).ok, "invalid clock")
	context.final_war.hour = 19
	context.final_war.merge({"npc": War.get_rules().entry_requirements.npc, "ticket_item": War.get_rules().entry_requirements.ticket_item, "has_ticket": true})
	check(run_plan(state, intent("war_enter"), context).code == "policy_required", "unpublished ticket debit disabled")
	context.final_war.merge({"spent": 0, "cost": 1, "is_defender": true})
	plan = run_plan(state, intent("war_budget"), context)
	check(plan.ok and plan.value.next_state.final_war.budget_spent == 1, "verified budget")
	context.final_war.cost = int(War.get_rules().mechanics.defender_clan_diamond_budget) + 1
	check(not run_plan(state, intent("war_budget"), context).ok, "budget cap")
	context.final_war.merge({"current": 0, "additional": 1, "destroyed_in_siege": true, "seconds_since_capture": -1.0})
	check(run_plan(state, intent("war_building"), context).code == "building_guard", "Siege no rebuild")
	context.final_war.seconds_since_capture = 0.0
	check(run_plan(state, intent("war_building"), context).ok, "post capture exception")
	context.final_war.current = int(War.get_rules().mechanics.max_buildings_allowed)
	check(not run_plan(state, intent("war_building"), context).ok, "building cap")
	context.final_war.hour = 22
	context.final_war.cost = 1
	check(not run_plan(state, intent("war_budget"), context).ok, "no spending during Rewards")
	check(not run_plan(state, intent("war_building"), context).ok, "no building during Rewards")
	context.final_war.hour = 19
	context.final_war.merge({"previous_defender": "red", "last_hit_faction": "blue", "eliminated": []})
	plan = run_plan(state, intent("war_capture"), context)
	check(plan.ok and plan.value.next_state.final_war.defender == "blue" and plan.value.next_state.final_war.eliminated == ["red"], "capture state")
	context.final_war.eliminated = ["blue"]
	check(not run_plan(state, intent("war_capture"), context).ok, "eliminated cannot recapture")
	return true

func _snapshots() -> bool:
	var state := Adapter.new_state(arena_state())
	state.clan = Clan.new_royalty_state()
	state.final_war = {"eliminated": ["red"], "defender": "blue", "private": "not public"}
	var before := state.duplicate(true)
	var snapshot := Adapter.build_meta_snapshot(state)
	check(not snapshot.has("receipts") and not snapshot.arena.has("players") and not snapshot.final_war.has("private"), "public compact allowlist")
	var decoded: Dictionary = JSON.parse_string(JSON.stringify(snapshot))
	check(decoded.final_war == snapshot.final_war and int(decoded.revision) == snapshot.revision and float(decoded.clan.royalty) == snapshot.clan.royalty, "JSON roundtrip public values")
	var reordered := Adapter.new_state(arena_state())
	reordered.clan = state.clan.duplicate(true)
	reordered.final_war = {"private": "not public", "defender": "blue", "eliminated": ["red"]}
	check(JSON.stringify(snapshot) == JSON.stringify(Adapter.build_meta_snapshot(reordered)), "canonical bytes independent of key insertion")
	snapshot.final_war.eliminated.append("poison")
	check(state == before and Adapter.build_meta_snapshot(state).final_war.eliminated == ["red"], "deep snapshot isolation")
	var context := host()
	context.final_war = {"scheduled_today": true, "hour": 19, "minute": 0}
	var result := run_plan(state, intent("war_phase"), context)
	result.value.next_state.arena.players.a.diamonds = -100
	check(state == before, "deep plan isolation")
	state.clan["bad"] = NAN
	check(Adapter.build_meta_snapshot(state).is_empty(), "nonfinite fails closed")
	state.clan["bad"] = Vector2.ZERO
	check(Adapter.build_meta_snapshot(state).is_empty(), "engine object types rejected")
	state.clan.erase("bad")
	state.clan[&"bad"] = 1
	check(Adapter.build_meta_snapshot(state).is_empty(), "non-String dictionary key rejected")
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 remains unchanged")
	return true
