extends Node
## All HP, wallets, IDs and rosters below are synthetic deterministic fixtures.
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
var rules: Dictionary
var wiki: Dictionary
var assertions := 0
var failures := 0
var group := ""
var admission := {"scheduled_open": true, "phase_id": "phase_1", "registration_open": true}
var coin_policy := {"coin_points_basis": "pre_result"}

func _ready() -> void:
	# No autosave to real or fixture profile during this scene.
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	rules = Content.get_arena_rules()
	rules.event_schedules = Content.get_arena_event_schedules()
	wiki = Arena.wiki_rules()
	var groups := [a01, a02, a03, a04, a05, a06, a07, a08, a09, a10, a11, a12, a13, a14, a15, a16, a17]
	for i in groups.size():
		group = "A%02d" % (i + 1)
		var before := failures
		groups[i].call()
		print("%s %s" % [group, "PASS" if failures == before else "FAILED"])
	print("Arena: %d groups, %d assertions, %d failures" % [groups.size(), assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func check(condition: bool, label: String) -> void:
	assertions += 1
	if not condition:
		failures += 1
		print("FAIL: %s %s" % [group, label])

func player(points: int = 10) -> Dictionary:
	return {"player_points": points, "arena_coin": 0, "season_matches": 0,
		"achievement_eligible": false, "achievement_claimed": false,
		"diamonds": 100, "power": 150, "alive": true, "in_zone": true}

func fixture() -> Dictionary:
	return {"season_id": "2026-12", "phase_id": "phase_1", "revision": 0,
		"players": {"a": player(), "b": player()}, "clans": {}, "tickets": {}, "matches": {},
		"registration_receipts": {}, "settlement_receipts": {}, "phase_reward_receipts": {}}

func request(id: String = "r1", actor: String = "a") -> Dictionary:
	return {"request_id": id, "actor_id": actor, "mode": "pvp"}

func reg(s: Dictionary, req: Dictionary = request()) -> Dictionary:
	return Arena.registration_plan(s, req, rules, wiki, admission)

func pvp_match(id: String = "m1") -> Dictionary:
	return {"match_id": id, "mode": "pvp", "season_id": "2026-12", "phase_id": "phase_1",
		"sides": [{"id": "a", "participants": ["a"]}, {"id": "b", "participants": ["b"]}], "defeated_ids": []}

func matched(points: int = 10, id: String = "m1") -> Dictionary:
	var s := fixture()
	s.players.a.player_points = points
	s.matches[id] = pvp_match(id)
	return s

func result(winner: String = "a", id: String = "m1", mode: String = "pvp") -> Dictionary:
	return {"match_id": id, "mode": mode, "winner_id": winner}

func settle(s: Dictionary, r: Dictionary = result(), policy: Dictionary = coin_policy) -> Dictionary:
	return Arena.settlement_plan(s, r, rules, wiki, policy)

func obs(ms: int = 120000, ha: int = 50, hb: int = 60) -> Dictionary:
	return {"elapsed_ms": ms, "defeated_ids": [], "hp": {"a": ha, "b": hb}, "max_hp": {"a": 100, "b": 200}}

func clan_fixture() -> Dictionary:
	var s := fixture()
	s.clans = {"red": {"clan_points": 1, "clan_diamonds": 100, "trophy": 77}, "blue": {"clan_points": 0, "clan_diamonds": 100, "trophy": 88}}
	for team in ["red", "blue"]:
		for i in 5:
			var id: String = team + str(i)
			s.players[id] = player()
			s.players[id].clan_id = team
			s.players[id].clan_role = "leader" if i == 0 else "member"
	s.matches.m1 = {"match_id": "m1", "mode": "clan", "season_id": s.season_id, "phase_id": s.phase_id,
		"sides": [{"id": "red", "participants": ["red0", "red1", "red2", "red3", "red4"]},
		{"id": "blue", "participants": ["blue0", "blue1", "blue2", "blue3", "blue4"]}], "defeated_ids": []}
	return s

func clan_obs(ms: int = 179999) -> Dictionary:
	return {"elapsed_ms": ms, "defeated_ids": [], "totems": {"red": [100, 100], "blue": [100, 100]}}

func a01() -> void:
	check(Arena.validate_rules(rules, wiki).ok, "source contract exact known values")
	check(rules.event_schedules.size() == 4, "four DB schedules")
	for path in ["entry_fee_diamonds", "match_duration_seconds", "points_win", "starting_points"]:
		var bad := rules.duplicate(true)
		bad.pvp_arena.erase(path)
		check(not Arena.validate_rules(bad, wiki).ok, "missing " + path)
		bad.pvp_arena[path] = "10"
		check(not Arena.validate_rules(bad, wiki).ok, "mistyped " + path)
	var copy := Content.get_arena_event_schedules()
	copy[0].asia_utc[0] = "bad"
	check(Content.get_arena_event_schedules()[0].asia_utc[0] == "08:30 -> 09:30", "source deep copy")
	var bad := wiki.duplicate(true)
	bad.erase("clan_win_coin")
	check(not Arena.validate_rules(rules, bad).ok, "missing wiki supplement rejected")
	var source := rules.duplicate(true)
	source.clan_arena.min_members_required = 4
	check(not Arena.validate_rules(source, wiki).ok, "never lower Clan requirement to LAN capacity")

func a02() -> void:
	var s := fixture()
	s.players.a.player_points = 0
	s.players.a.diamonds = 10
	var original := s.duplicate(true)
	var plan := reg(s)
	check(plan.ok and plan.value.next_state.players.a.player_points == 10, "first registration 0->10")
	check(plan.value.next_state.players.a.diamonds == 0 and plan.value.next_state.tickets.size() == 1, "one paid ticket")
	check(s == original, "registration immutable")
	var replay := reg(plan.value.next_state)
	check(replay.code == "replay" and replay.value.wallet_debits.is_empty() and replay.value.events.is_empty(), "registration replay no spend")
	check(reg(plan.value.next_state, request("r2")).code == "ticket_active", "not two active tickets")
	for fact in ["diamonds", "alive", "in_zone"]:
		var bad := s.duplicate(true)
		bad.players.a[fact] = 9 if fact == "diamonds" else false
		var before := bad.duplicate(true)
		check(not reg(bad).ok and bad == before, "reject " + fact + " without initialization")
	check(Arena.registration_plan(s, request(), rules, wiki, {}).code == "policy_required", "unknown admission")
	var closed := admission.duplicate()
	closed.registration_open = false
	check(Arena.registration_plan(s, request(), rules, wiki, closed).code == "registration_closed", "closed admission")
	var next: Dictionary = plan.value.next_state.duplicate(true)
	for t: Dictionary in next.tickets.values():
		t.consumed = true
	next.players.a.diamonds = 10
	check(reg(next, request("r2")).value.next_state.players.a.diamonds == 0, "distinct next registration pays again")

func a03() -> void:
	check(not Arena.division(19, 149, rules).ok, "19/149 fails")
	check(Arena.division(19, 150, rules).value.division_id == "arena_1", "19/150 arena1")
	check(Arena.division(20, 149, rules).value.division_id == "arena_2", "arena2 no Power gate")
	check(Arena.division(1, 150, rules).code == "eliminated", "floor eliminated")
	check(Arena.division(0, 0, rules).code == "unregistered", "zero not eliminated")
	check(not Arena.division(-1, 150, rules).ok, "negative invalid")
	var s: Dictionary = settle(matched(20), result("b")).value.next_state
	s.players.a.power = 149
	check(s.players.a.player_points == 18 and reg(s).code == "insufficient_power", "20 loss routes next to arena1")

func clan_request(team: String = "red") -> Dictionary:
	return {"request_id": "reg_" + team, "actor_id": team + "0", "mode": "clan", "clan_id": team}

func clan_ready() -> Dictionary:
	var s := clan_fixture()
	s.matches.clear()
	s = reg(s, clan_request()).value.next_state
	s = reg(s, clan_request("blue")).value.next_state
	return s

func clan_match_request(s: Dictionary) -> Dictionary:
	var sides: Array = clan_fixture().matches.m1.sides.duplicate(true)
	for side: Dictionary in sides:
		for ticket: Dictionary in s.tickets.values():
			if ticket.owner_id == side.id:
				side.ticket_id = ticket.ticket_id
	return {"match_id": "fresh", "mode": "clan", "sides": sides}

func make_match(s: Dictionary, req: Dictionary) -> Dictionary:
	return Arena.match_plan(s, req, rules, {"start_allowed": true, "matchmaking_approved": true})

func a04() -> void:
	for role in ["leader", "co_leader", "member"]:
		var s := clan_fixture()
		s.players.red0.clan_role = role
		var p := reg(s, clan_request())
		check(p.ok == (role != "member"), "clan role " + role)
		if p.ok:
			check(p.value.next_state.clans.red.clan_diamonds == 90 and p.value.next_state.players.red0.diamonds == 100, "only clan wallet")
	var poor := clan_fixture()
	poor.clans.red.clan_diamonds = 9
	check(reg(poor, clan_request()).code == "insufficient_balance", "clan wallet9")
	var s := clan_ready()
	var req := clan_match_request(s)
	check(make_match(s, req).ok, "five members and no trophy restriction")
	var few := req.duplicate(true)
	few.sides[0].participants.pop_back()
	check(make_match(s, few).code == "insufficient_members", "four cannot match")
	var dup := req.duplicate(true)
	dup.sides[0].participants[4] = "red0"
	check(make_match(s, dup).code == "invalid_participants", "duplicate not fifth member")
	for fact in ["alive", "in_zone"]:
		var bad := s.duplicate(true)
		bad.players.red4[fact] = false
		check(not make_match(bad, req).ok, "member eligibility " + fact)

func a05() -> void:
	var m := pvp_match()
	check(Arena.resolve_pvp(m, obs(119999), rules).code == "pending", "pre-timeout pending")
	check(Arena.resolve_pvp(m, obs(), rules).value.winner_id == "a", "HP ratio not absolute")
	check(Arena.resolve_pvp(m, obs(120000, 50, 100), rules).value.winner_id == "", "ratio draw")
	var o := obs(1000, 50, 0)
	o.defeated_ids = ["b"]
	check(Arena.resolve_pvp(m, o, rules).value.winner_id == "a", "instant defeat")
	for value in [-1, 101]:
		check(not Arena.resolve_pvp(m, obs(120000, value), rules).ok, "bad HP")
	o = obs()
	o.max_hp.a = 0
	check(not Arena.resolve_pvp(m, o, rules).ok, "zero maxHP")
	o = obs(1, 0, 0)
	o.defeated_ids = ["a", "b"]
	check(Arena.resolve_pvp(m, o, rules).code == "policy_required", "simultaneous defeat")
	o = obs()
	o.hp.a = 2147483648
	o.max_hp.a = 2147483648
	check(not Arena.resolve_pvp(m, o, rules).ok, "overflow bounded")
	o = obs(120000, 0, 60)
	check(Arena.resolve_pvp(m, o, rules).code == "contradictory_defeat", "zero HP must agree with defeat set")

func a06() -> void:
	var m: Dictionary = clan_fixture().matches.m1
	var o := clan_obs()
	check(Arena.resolve_clan(m, o, rules, {}).code == "pending", "179999 pending")
	o.totems.blue[0] = 0
	check(Arena.resolve_clan(m, o, rules, {}).value.winner_id == "red", "destroy first of two")
	o = clan_obs()
	o.defeated_ids = ["blue0", "blue1", "blue2", "blue3"]
	check(Arena.resolve_clan(m, o, rules, {}).code == "pending", "one surviving prevents win")
	o.defeated_ids.append("blue4")
	check(Arena.resolve_clan(m, o, rules, {}).value.winner_id == "red", "last player defeated")
	m.defeated_ids = ["blue0"]
	check(not Arena.resolve_clan(m, clan_obs(), rules, {}).ok, "no re-entry")
	m.defeated_ids.clear()
	o = clan_obs(180000)
	check(Arena.resolve_clan(m, o, rules, {}).code == "policy_required", "timeout comparator unknown")
	for comparison in [-1, 0, 1]:
		var p := {"totem_hp_comparison": "authoritative_comparison", "comparison": comparison}
		check(Arena.resolve_clan(m, o, rules, p).value.winner_id == (["blue", "", "red"][comparison + 1]), "explicit synthetic comparison")
	o.totems.red[0] = 0
	o.totems.blue[1] = 0
	check(Arena.resolve_clan(m, o, rules, {}).code == "policy_required", "simultaneous clan wins")

func a07() -> void:
	for row in [[10, "a", 12], [10, "b", 8], [10, "", 10], [2, "b", 1]]:
		check(settle(matched(row[0]), result(row[1])).value.next_state.players.a.player_points == row[2], "pvp score/floor")
	check(not settle(matched(1)).ok, "eliminated cannot settle active match")
	for old in [0, 1]:
		var s := clan_fixture()
		s.clans.red.clan_points = old
		var loss := settle(s, result("blue", "m1", "clan"))
		check(loss.value.next_state.clans.red.clan_points == 0, "clan loss floor")
		check(loss.value.next_state.clans.red.trophy == 77, "no Trophy mutation")
	var s := clan_fixture()
	s.clans.red.clan_points = 0
	check(settle(s, result("red", "m1", "clan")).value.next_state.clans.red.clan_points == 2, "clan0 win2")
	check(not settle(matched(), result("forged")).ok, "illegal winner")
	check(settle(matched(), result("")).value.next_state.players.a.arena_coin == 0, "draw coin0")

func a08() -> void:
	for row in [[79, 2], [80, 2], [81, 3], [109, 3], [110, 4], [111, 4]]:
		check(settle(matched(row[0])).value.next_state.players.a.arena_coin == row[1], "win tier " + str(row[0]))
		check(settle(matched(row[0]), result("b")).value.next_state.players.a.arena_coin == 1, "loss1")
	for row in [[80, 2, 3], [108, 3, 4]]:
		check(settle(matched(row[0])).value.next_state.players.a.arena_coin == row[1], "pre basis")
		check(settle(matched(row[0]), result(), {"coin_points_basis": "post_result"}).value.next_state.players.a.arena_coin == row[2], "post basis")
	check(settle(matched(), result(), {}).code == "policy_required", "basis required even away from boundary")
	check(settle(matched(), result(""), {}).ok, "draw requires no basis")

func a09() -> void:
	var s := clan_fixture()
	s.matches.m1.defeated_ids = ["red1"]
	var n: Dictionary = settle(s, result("red", "m1", "clan")).value.next_state
	var totals := [0, 0]
	for i in 5:
		check(n.players["red" + str(i)].arena_coin == 5, "all winners including early defeat")
		check(n.players["blue" + str(i)].arena_coin == 2, "all losers")
		totals[0] += n.players["red" + str(i)].arena_coin
		totals[1] += n.players["blue" + str(i)].arena_coin
	check(totals == [25, 10] and n.players.a.arena_coin == 0, "per fighter not spectator")
	check(n.clans.red.clan_points == 3, "clan score once")
	n = settle(s, result("", "m1", "clan")).value.next_state
	check(n.players.red0.arena_coin == 0 and n.players.blue0.arena_coin == 0, "clan draw0")
	s.matches.m1.sides[0].participants.append("red0")
	check(not settle(s, result("red", "m1", "clan")).ok, "duplicate settlement roster rejected")

func a10() -> void:
	var s := matched()
	s.players.a.season_matches = 98
	var p := settle(s)
	check(p.value.next_state.players.a.season_matches == 99 and p.value.achievement_intents.is_empty(), "98->99")
	var c := clan_fixture()
	c.players.red0 = p.value.next_state.players.a.duplicate(true)
	c.players.red0.clan_id = "red"
	c.players.red0.clan_role = "leader"
	p = settle(c, result("blue", "m1", "clan"))
	check(p.value.next_state.players.red0.season_matches == 100 and p.value.achievement_intents == [{"actor_id": "red0", "reward_type": "Legendary Pet"}], "combined loss99->100 intent")
	var replay := settle(p.value.next_state, result("blue", "m1", "clan"))
	check(replay.code == "replay" and replay.value.achievement_intents.is_empty(), "no duplicate eligibility")
	var n: Dictionary = p.value.next_state.duplicate(true)
	n.matches.m2 = n.matches.m1.duplicate(true)
	n.matches.m2.match_id = "m2"
	p = settle(n, result("blue", "m2", "clan"))
	check(p.value.next_state.players.red0.season_matches == 101 and p.value.achievement_intents.is_empty(), "100->101 no repeat")
	check(p.value.next_state.players.a.season_matches == 0, "spectator not counted")
	s = matched()
	s.players.a.season_matches = 99
	check(settle(s, result("")).value.next_state.players.a.season_matches == 99, "draw does not count")
	n = Arena.season_reset_plan(p.value.next_state, "2027-01").value.next_state
	check(n.players.red0.season_matches == 0 and not n.players.red0.achievement_eligible and not n.players.red0.achievement_claimed, "new season clears achievement")
	check(Arena.season_reset_plan(n, "2027-01").code == "replay", "season repeat no-op")
	s = matched()
	s.players.a.season_matches = 100
	check(settle(s).value.achievement_intents.is_empty(), "never retro-grant at100->101 even if flag absent")
	s.players.a.season_matches = 99
	s.players.a.achievement_claimed = true
	check(settle(s).value.achievement_intents.is_empty(), "claimed reward never repeats")

func query(mode: String, region: String, day: int, second: int, year: int = 2026, month: int = 12) -> Dictionary:
	return {"mode": mode, "region": region, "day": day, "utc_second_of_day": second, "year": year, "month": month}

func opened(q: Dictionary) -> bool:
	var r := Arena.event_window(q, rules)
	return r.ok and r.value.scheduled_open

func a11() -> void:
	# Literal independent expectations for every record/region/window, not self-derived.
	var rows := [["pvp", 9, 14, [[30600, 34200], [48600, 55800]], [[55800, 59400], [73800, 77400]]],
		["pvp", 22, 30, [[30600, 34200], [48600, 55800]], [[55800, 59400], [73800, 77400]]],
		["clan", 10, 15, [[36000, 39600], [57600, 61200]], [[61200, 64800], [79200, 82800]]],
		["clan", 24, 30, [[36000, 39600], [57600, 61200]], [[61200, 64800], [79200, 82800]]]]
	for row in rows:
		for region in ["asia", "eu_us"]:
			for window in row[3 if region == "asia" else 4]:
				var q := query(row[0], region, row[1], window[0])
				var view: Dictionary = Arena.event_window(q, rules).value
				check(view.scheduled_open and view.start_second == window[0] and view.end_second == window[1], "exact UTC window")
				check(view.registration_status == "unknown", "visibility not admission")
				for sample in [[window[0] - 1, false], [window[0], true], [window[1] - 1, true], [window[1], false]]:
					q.utc_second_of_day = sample[0]
					check(opened(q) == sample[1], "half-open boundary")
				q.utc_second_of_day = window[0]
				for sample in [[row[1] - 1, false], [row[1], true], [row[2], true], [row[2] + 1, false]]:
					q.day = sample[0]
					check(opened(q) == sample[1], "inclusive phase day boundary")
	check(opened(query("pvp", "asia", 9, 54000)), "Asia PvP still open15UTC")

func a12() -> void:
	for mode in ["pvp", "clan"]:
		var start := 22 if mode == "pvp" else 24
		var second := 30600 if mode == "pvp" else 36000
		for row in [[2027, 2, 28], [2028, 2, 29], [2027, 4, 30], [2026, 12, 31]]:
			check(not opened(query(mode, "asia", start - 1, second, row[0], row[1])), "before phase2")
			check(opened(query(mode, "asia", start, second, row[0], row[1])), "phase2 start")
			check(opened(query(mode, "asia", row[2] - 1, second, row[0], row[1])), "penultimate day")
			check(not opened(query(mode, "asia", row[2], second, row[0], row[1])), "last day excluded")
	check(not Arena.event_window(query("pvp", "asia", 30, 30600, 2027, 2), rules).ok, "invalid Feb30")
	check(not Arena.event_window(query("pvp", "unknown", 9, 30600), rules).ok, "unknown region")
	check(not Arena.event_window(query("unknown", "asia", 9, 30600), rules).ok, "unknown mode")
	for row in [[2000, true], [2100, false], [2400, true]]:
		var leap_day := Arena.event_window(query("pvp", "asia", 29, 30600, row[0], 2), rules)
		check(leap_day.ok == row[1], "Gregorian century leap exception")
	for invalid in [{"year": 0}, {"month": 13}, {"utc_second_of_day": -1}, {"utc_second_of_day": 86400}, {"day": 9.5}]:
		var q := query("pvp", "asia", 9, 30600)
		q.merge(invalid, true)
		check(not Arena.event_window(q, rules).ok, "invalid UTC/calendar field rejected")

func paid() -> Dictionary:
	return {"receipt_id": "reward1", "paid": true, "season_id": "2026-12", "phase_id": "phase_1"}

func a13() -> void:
	var s := clan_fixture()
	s.players.a.player_points = 1
	s.players.a.season_matches = 99
	check(reg(s).code == "eliminated", "eliminated before payment")
	check(not Arena.phase_reset_plan(s, {}).ok, "no receipt rejected")
	var pending := paid()
	pending.paid = false
	check(not Arena.phase_reset_plan(s, pending).ok, "pending payment rejected")
	var p := Arena.phase_reset_plan(s, paid())
	check(p.value.next_state.players.a.player_points == 0 and reg(p.value.next_state).value.next_state.players.a.player_points == 10, "paid reset then registration")
	check(p.value.next_state.players.a.season_matches == 99 and p.value.next_state.clans == s.clans, "reset preserves season count and clan")
	check(p.value.coin_credits.is_empty(), "no invented ranking payout")
	var n: Dictionary = p.value.next_state.duplicate(true)
	n.players.a.player_points = 12
	var replay := Arena.phase_reset_plan(n, paid())
	check(replay.code == "replay" and replay.value.next_state.players.a.player_points == 12, "receipt replay never resets again")
	var registered: Dictionary = reg(fixture()).value.next_state
	check(Arena.phase_reset_plan(registered, paid()).code == "policy_required", "unknown outstanding ticket disposition guarded")

# Test-only authority adapter: not production networking/persistence integration.
func commit(current: Dictionary, plan: Dictionary, authority: bool = true, wallet_ok: bool = true) -> Dictionary:
	if not authority or not wallet_ok or not plan.ok or plan.value.expected_revision != current.revision:
		return current.duplicate(true)
	return plan.value.next_state.duplicate(true)

func simulated_registration_adapter(state: Dictionary, intent: Dictionary, authenticated_actor: String) -> Dictionary:
	# Intent allowlist: no claimed actor, role, wallet, time, result or reward.
	return reg(state, {"request_id": intent.request_id, "mode": intent.mode, "actor_id": authenticated_actor})

func simulated_observation_adapter(state: Dictionary, intent: Dictionary, authoritative_observation: Dictionary) -> Dictionary:
	# Deliberately accepts only match identity from intent; facts are server-derived.
	return Arena.resolve_pvp(state.matches[intent.match_id], authoritative_observation, rules)

func a14() -> void:
	var s := fixture()
	var original := s.duplicate(true)
	var p := reg(s)
	check(commit(s, p, true, false) == s, "wallet adapter failure commits nothing")
	var n := commit(s, p)
	check(commit(n, p) == n, "stale revision no-op")
	check(s == original, "pure input remains equal")
	var c := clan_ready()
	var req := clan_match_request(c)
	var before := c.duplicate(true)
	var made := make_match(c, req)
	check(c == before and made.ok, "match creation immutable")
	n = made.value.next_state
	check(make_match(n, req).code == "replay", "match creation repeated no consumption")
	var another := req.duplicate(true)
	another.match_id = "another"
	check(not make_match(n, another).ok, "ticket consumed once")
	var payout := settle(n, result("red", "fresh", "clan"))
	var settled: Dictionary = payout.value.next_state
	check(settle(settled, result("red", "fresh", "clan")).code == "replay", "settlement repeated no reward")
	check(settle(settled, result("blue", "fresh", "clan")).code == "settlement_conflict", "contradictory replay rejected")
	var detached: Dictionary = p.value.next_state
	detached.players.a.power = 999
	check(s.players.a.power == 150, "returned plans detached")
	var bad := fixture()
	bad.players.a.diamonds = -1
	check(not reg(bad).ok, "malformed state rejected")
	bad = fixture()
	bad.clans["unknown"] = {"clan_diamonds": 10}
	check(not reg(bad).ok, "missing clan points not defaulted")
	var forged := request()
	forged.mode = "clan"
	check(reg(p.value.next_state, forged).code == "request_conflict", "same id changed request rejected")
	var source := FileAccess.get_file_as_string("res://sense/systems/arena/ths_arena_service.gd")
	for token in ["FileAccess.", "Time.", "randf(", "randi(", "get_tree(", "rpc("]:
		check(not source.contains(token), "no impure dependency " + token)

func a15() -> void:
	var offline := fixture()
	var host := fixture()
	var forged_registration := {"request_id": "identity_test", "mode": "pvp", "actor_id": "b", "diamonds": 9999, "player_points": 110, "clan_role": "leader"}
	var safe_plan := simulated_registration_adapter(host, forged_registration, "a")
	check(safe_plan == reg(host, request("identity_test", "a")), "actor and wallet claims ignored by adapter")
	for req in [request("a_reg", "a"), request("b_reg", "b")]:
		var p := reg(offline, req)
		var h := reg(host, req)
		check(p == h, "same registration effects")
		offline = commit(offline, p)
		host = commit(host, h)
	var sides := []
	for t: Dictionary in host.tickets.values():
		sides.append({"id": t.owner_id, "participants": [t.owner_id], "ticket_id": t.ticket_id})
	var req := {"match_id": "authority", "mode": "pvp", "sides": sides}
	offline = commit(offline, make_match(offline, req))
	host = commit(host, make_match(host, req))
	var trusted: Dictionary = Arena.resolve_pvp(host.matches.authority, obs(), rules).value
	var p := settle(offline, trusted)
	var h := settle(host, trusted)
	check(p == h, "same settlement effects and receipts")
	check(commit(host, h, false) == host, "unauthorized client commit denied")
	# Adapter ignores all forged claimed result/identity/coin/clock, deriving trusted facts.
	var forged := {"match_id": "authority", "actor_id": "b", "winner_id": "b", "arena_coin": 9999, "elapsed_ms": 999999}
	check(simulated_observation_adapter(host, forged, obs()).value == trusted, "result/coin/time claims discarded by simulation")
	offline = commit(offline, p)
	host = commit(host, h)
	check(offline == host, "offline and simulated host deep equality")
	check(commit(host, h) == host, "old projection ignored")

func a16() -> void:
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "save/protocol constants8")
	var service := get_node_or_null("/root/SaveService")
	if service != null:
		var before: Dictionary = service.build_snapshot()
		settle(matched())
		reg(fixture())
		var after: Dictionary = service.build_snapshot()
		check(before.keys() == after.keys(), "existing snapshot keys unchanged")
		check(not after.has("arena") and not after.has("arena_coin"), "no persistence injection")
	else:
		check(false, "SaveService autoload available for compatibility check")

func a17() -> void:
	for feature in ["registration_cutoff", "queue_widening", "refund", "first_start_offset", "disconnect", "simultaneous_defeat"]:
		check(Arena.unavailable(feature).code == "policy_required", "unknown " + feature)
	for feature in ["ranking_rewards", "shop", "pet_item"]:
		check(Arena.unavailable(feature).code == "unavailable", "unavailable " + feature)
	check(Arena.match_plan(clan_ready(), clan_match_request(clan_ready()), rules, {}).code == "policy_required", "no invented matchmaking cadence")
	check(Arena.resolve_clan(clan_fixture().matches.m1, clan_obs(180000), rules, {}).code == "policy_required", "no invented totem aggregation")
	check(settle(matched(), result(), {}).code == "policy_required", "no invented coin basis")
