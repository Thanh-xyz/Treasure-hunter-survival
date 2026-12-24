class_name ThsArenaService
extends RefCounted
## Pure preview/reducer kernel. No persistence, economy, clock or network side effects.
## Caller injects get_arena_rules() with event_schedules from
## ThsContentDatabase.get_arena_event_schedules(). Commit only under authority,
## atomically with expected_revision. Never debit a live wallet for ephemeral state.

# Structured transcription of docs/wiki_cache/arena.md:21,30,54-70.
# JSON stores the coin rules as prose; do not parse prose in reward calculation.
static func wiki_rules() -> Dictionary:
	return {"pvp_floor": 1, "pvp_loss_coin": 1, "pvp_win_coin": 2,
		"pvp_mid_exclusive": 80, "pvp_mid_coin": 3, "pvp_high_inclusive": 110,
		"pvp_high_coin": 4, "clan_win_coin": 5, "clan_loss_coin": 2,
		"clan_roles": ["leader", "co_leader"], "draw_counts": false}

static func _out(ok: bool, code: String, value: Dictionary = {}) -> Dictionary:
	return {"ok": ok, "code": code, "value": value.duplicate(true)}

static func _bad(code: String = "invalid_state") -> Dictionary:
	return _out(false, code)

static func _integer(v: Variant, low: int = 0, high: int = 2147483647) -> bool:
	return (v is int or v is float) and is_finite(float(v)) and float(v) == floor(float(v)) and v >= low and v <= high

static func _same_shape(actual: Variant, expected: Variant) -> bool:
	if expected is Dictionary:
		if not actual is Dictionary:
			return false
		for key in expected:
			if not actual.has(key) or not _same_shape(actual[key], expected[key]):
				return false
		return true
	if expected is int:
		return _integer(actual, -2147483647) and actual == expected
	return typeof(actual) == typeof(expected) and actual == expected

static func validate_rules(rules: Dictionary, wiki: Dictionary) -> Dictionary:
	# Pin published schema/values, rejecting missing, mistyped or contradictory rules.
	var expected := {"pvp_arena": {"entry_fee_diamonds": 10, "match_duration_seconds": 120,
		"starting_points": 10, "elimination_points": 1, "points_win": 2, "points_loss": -2, "points_draw": 0,
		"tier_division": {"arena_1": {"max_points": 19, "min_power": 150}, "arena_2": {"min_points": 20}},
		"rewards_per_match": {"draw": {"arena_coin": 0}}},
		"clan_arena": {"entry_fee_clan_diamonds": 10, "match_duration_seconds": 180,
		"min_members_required": 5, "totems_per_clan": 2, "points_floor": 0,
		"points_win": 2, "points_loss": -2, "points_draw": 0,
		"rewards_per_match": {"draw": {"arena_coin": 0}}},
		"achievement": {"matches_required": 100, "reward_type": "Legendary Pet"}}
	if not _same_shape(rules, expected) or not _same_shape(wiki, wiki_rules()):
		return _bad("invalid_rules")
	var schedules: Variant = rules.get("event_schedules")
	if not schedules is Array or schedules.size() != 4:
		return _bad("invalid_rules")
	var seen := []
	for row in schedules:
		if not row is Dictionary or row.get("event") not in ["PvP Arena", "Clan Arena"] or row.get("phase") not in ["Phase 1", "Phase 2"]:
			return _bad("invalid_rules")
		var key: String = row.event + row.phase
		if key in seen or not row.get("days") is String or _days(row.days, 31).is_empty():
			return _bad("invalid_rules")
		seen.append(key)
		for region in ["asia_utc", "eu_us_utc"]:
			if not row.get(region) is Array or row[region].size() != 2:
				return _bad("invalid_rules")
			for window in row[region]:
				if not window is String or _window(window).is_empty():
					return _bad("invalid_rules")
	return _out(true, "valid")

static func _days(text: String, last: int) -> Array:
	if text == "Day 9 - Day 14":
		return [9, 14]
	if text == "Day 10 - Day 15":
		return [10, 15]
	if text == "From Day 22 until the day before the last day of the month":
		return [22, last - 1]
	if text == "From Day 24 until the day before the last day of the month":
		return [24, last - 1]
	return []

static func _window(text: String) -> Array:
	var endpoints := text.split(" -> ")
	if endpoints.size() != 2:
		return []
	var seconds := []
	for endpoint in endpoints:
		var bits := endpoint.split(":")
		if bits.size() != 2 or bits[0].length() != 2 or bits[1].length() != 2 or not bits[0].is_valid_int() or not bits[1].is_valid_int():
			return []
		var h := int(bits[0])
		var m := int(bits[1])
		if h < 0 or h > 23 or m < 0 or m > 59:
			return []
		seconds.append(h * 3600 + m * 60)
	return seconds if seconds[0] < seconds[1] else []

static func event_window(query: Dictionary, rules: Dictionary) -> Dictionary:
	if not validate_rules(rules, wiki_rules()).ok:
		return _bad("invalid_rules")
	if query.get("mode") not in ["pvp", "clan"] or query.get("region") not in ["asia", "eu_us"]:
		return _bad("invalid_query")
	if not _integer(query.get("year"), 1, 9999) or not _integer(query.get("month"), 1, 12) or not _integer(query.get("utc_second_of_day"), 0, 86399):
		return _bad("invalid_date")
	var year := int(query.year)
	var month := int(query.month)
	var last: int = [31, 29 if year % 4 == 0 and (year % 100 != 0 or year % 400 == 0) else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][month - 1]
	if not _integer(query.get("day"), 1, last):
		return _bad("invalid_date")
	var view := {"phase_id": "", "scheduled_open": false, "start_second": -1, "end_second": -1,
		"registration_status": "unknown", "interval_convention": "half_open"}
	for row: Dictionary in rules.event_schedules:
		if row.event != ("PvP Arena" if query.mode == "pvp" else "Clan Arena"):
			continue
		var days := _days(row.days, last)
		if query.day < days[0] or query.day > days[1]:
			continue
		view.phase_id = "phase_1" if row.phase == "Phase 1" else "phase_2"
		for text: String in row[query.region + "_utc"]:
			var window := _window(text)
			if query.utc_second_of_day >= window[0] and query.utc_second_of_day < window[1]:
				view.merge({"scheduled_open": true, "start_second": window[0], "end_second": window[1]}, true)
	return _out(true, "window", view)

static func division(points: int, power: int, rules: Dictionary) -> Dictionary:
	if not validate_rules(rules, wiki_rules()).ok:
		return _bad("invalid_rules")
	if points < 0 or power < 0:
		return _bad("invalid_points")
	if points == 0:
		return _out(true, "unregistered", {"division_id": "", "eliminated": false})
	if points == rules.pvp_arena.elimination_points:
		return _bad("eliminated")
	var tiers: Dictionary = rules.pvp_arena.tier_division
	if points >= tiers.arena_2.min_points:
		return _out(true, "division", {"division_id": "arena_2"})
	if power < tiers.arena_1.min_power:
		return _bad("insufficient_power")
	return _out(true, "division", {"division_id": "arena_1"})

static func _state_valid(state: Dictionary) -> bool:
	for key in ["season_id", "phase_id"]:
		if not state.get(key) is String or state[key].is_empty():
			return false
	if not _integer(state.get("revision")):
		return false
	for key in ["players", "clans", "tickets", "matches", "registration_receipts", "settlement_receipts", "phase_reward_receipts"]:
		if not state.get(key) is Dictionary:
			return false
	for id in state.players:
		var p: Variant = state.players[id]
		if not id is String or id.is_empty() or not p is Dictionary:
			return false
		for key in ["player_points", "arena_coin", "season_matches", "diamonds", "power"]:
			if not _integer(p.get(key)):
				return false
		for key in ["alive", "in_zone", "achievement_eligible", "achievement_claimed"]:
			if not p.get(key) is bool:
				return false
	for id in state.clans:
		var c: Variant = state.clans[id]
		if not c is Dictionary or not _integer(c.get("clan_points")) or not _integer(c.get("clan_diamonds")):
			return false
	for t in state.tickets.values():
		if not t is Dictionary or not t.get("owner_id") is String or t.get("mode") not in ["pvp", "clan"] or not t.get("consumed") is bool or not t.get("division_id") is String:
			return false
	for m in state.matches.values():
		if not m is Dictionary or m.get("mode") not in ["pvp", "clan"] or not _match_valid(m, m.mode) or not m.get("match_id") is String or not m.get("season_id") is String or not m.get("phase_id") is String:
			return false
	return true

static func _plan(state: Dictionary, next: Dictionary, events: Array = [], debits: Array = [], credits: Array = [], intents: Array = []) -> Dictionary:
	next.revision = state.revision + 1
	return _out(true, "planned", {"expected_revision": state.revision, "next_state": next,
		"wallet_debits": debits, "coin_credits": credits, "achievement_intents": intents, "events": events})

static func _replay(state: Dictionary, receipt: Dictionary) -> Dictionary:
	return _out(true, "replay", {"expected_revision": state.revision, "next_state": state,
		"receipt": receipt, "wallet_debits": [], "coin_credits": [], "achievement_intents": [], "events": []})

static func registration_plan(state: Dictionary, request: Dictionary, rules: Dictionary, wiki: Dictionary, admission: Dictionary) -> Dictionary:
	if not validate_rules(rules, wiki).ok:
		return _bad("invalid_rules")
	if not _state_valid(state):
		return _bad()
	for key in ["request_id", "actor_id", "mode"]:
		if not request.get(key) is String or request[key].is_empty():
			return _bad("invalid_request")
	if request.mode not in ["pvp", "clan"] or not state.players.has(request.actor_id):
		return _bad("invalid_request")
	var key := JSON.stringify([state.season_id, state.phase_id, request.actor_id, request.request_id])
	if state.registration_receipts.has(key):
		var prior: Dictionary = state.registration_receipts[key]
		return _replay(state, prior) if prior.request == request else _bad("request_conflict")
	if not admission.get("registration_open") is bool or not admission.get("scheduled_open") is bool or admission.get("phase_id") != state.phase_id:
		return _bad("policy_required")
	if not admission.scheduled_open or not admission.registration_open:
		return _bad("registration_closed")
	var p: Dictionary = state.players[request.actor_id]
	if not p.alive or not p.in_zone:
		return _bad("not_eligible")
	var owner: String = request.actor_id if request.mode == "pvp" else str(request.get("clan_id", ""))
	for ticket: Dictionary in state.tickets.values():
		if ticket.owner_id == owner and ticket.mode == request.mode and not ticket.consumed:
			return _bad("ticket_active")
	var next := state.duplicate(true)
	var div := ""
	var fee: int
	var currency: String
	if request.mode == "pvp":
		var effective: int = rules.pvp_arena.starting_points if p.player_points == 0 else p.player_points
		var d := division(effective, p.power, rules)
		if not d.ok:
			return d
		div = d.value.division_id
		fee = rules.pvp_arena.entry_fee_diamonds
		currency = "diamond"
		if p.diamonds < fee:
			return _bad("insufficient_balance")
		next.players[owner].diamonds -= fee
		next.players[owner].player_points = effective
	else:
		if not state.clans.has(owner):
			return _bad("missing_clan_state")
		if p.get("clan_id") != owner or p.get("clan_role") not in wiki.clan_roles:
			return _bad("clan_role_required")
		fee = rules.clan_arena.entry_fee_clan_diamonds
		currency = "clan_diamond"
		if state.clans[owner].clan_diamonds < fee:
			return _bad("insufficient_balance")
		next.clans[owner].clan_diamonds -= fee
	var ticket := {"ticket_id": key, "mode": request.mode, "owner_id": owner, "consumed": false, "division_id": div}
	next.tickets[key] = ticket
	var receipt := {"request": request, "request_id": request.request_id, "ticket_id": key, "division_id": div, "fee_paid": fee}
	next.registration_receipts[key] = receipt.duplicate(true)
	return _plan(state, next, [{"type": "arena_registration_resolved", "receipt": receipt}], [{"owner_id": owner, "currency": currency, "amount": fee}])

# Match creation freezes actual fighters and consumes both paid tickets once.
# Matchmaking similarity/widening is a controller policy, never a guessed number.
static func match_plan(state: Dictionary, request: Dictionary, rules: Dictionary, admission: Dictionary) -> Dictionary:
	if not _state_valid(state) or not validate_rules(rules, wiki_rules()).ok:
		return _bad()
	if not request.get("match_id") is String or request.match_id.is_empty() or not request.get("sides") is Array or request.sides.size() != 2:
		return _bad("invalid_match")
	if state.matches.has(request.match_id):
		return _replay(state, state.matches[request.match_id]) if state.matches[request.match_id].request == request else _bad("match_conflict")
	if admission.get("start_allowed") != true or admission.get("matchmaking_approved") != true:
		return _bad("policy_required")
	if request.get("mode") not in ["pvp", "clan"]:
		return _bad("invalid_match")
	var all_ids := []
	var owners := []
	var tickets := []
	for side in request.sides:
		if not side is Dictionary or not side.get("participants") is Array or not state.tickets.has(side.get("ticket_id")):
			return _bad("invalid_match")
		var ticket: Dictionary = state.tickets[side.ticket_id]
		if ticket.consumed or ticket.mode != request.mode or ticket.owner_id != side.get("id") or side.id in owners:
			return _bad("invalid_ticket")
		owners.append(side.id)
		tickets.append(side.ticket_id)
		if side.participants.size() < (int(rules.clan_arena.min_members_required) if request.mode == "clan" else 1) or (request.mode == "pvp" and side.participants != [side.id]):
			return _bad("insufficient_members")
		for id in side.participants:
			if id in all_ids or not state.players.has(id):
				return _bad("invalid_participants")
			all_ids.append(id)
			var p: Dictionary = state.players[id]
			if not p.alive or not p.in_zone or (request.mode == "clan" and p.get("clan_id") != side.id):
				return _bad("not_eligible")
		if request.mode == "pvp":
			var d := division(state.players[side.id].player_points, state.players[side.id].power, rules)
			if not d.ok or d.value.get("division_id") != ticket.division_id:
				return _bad("division_changed")
	if request.mode == "pvp" and state.tickets[tickets[0]].division_id != state.tickets[tickets[1]].division_id:
		return _bad("division_mismatch")
	var next := state.duplicate(true)
	for id in tickets:
		next.tickets[id].consumed = true
	next.matches[request.match_id] = {"match_id": request.match_id, "mode": request.mode,
		"season_id": state.season_id, "phase_id": state.phase_id, "sides": request.sides.duplicate(true), "request": request.duplicate(true), "defeated_ids": []}
	return _plan(state, next, [{"type": "arena_match_changed", "match_id": request.match_id}])

static func _match_valid(m: Dictionary, mode: String) -> bool:
	if m.get("mode") != mode or not m.get("sides") is Array or m.sides.size() != 2:
		return false
	var ids := []
	var owners := []
	for s in m.sides:
		if not s is Dictionary or not s.get("id") is String or s.id.is_empty() or s.id in owners or not s.get("participants") is Array or s.participants.is_empty():
			return false
		owners.append(s.id)
		if mode == "pvp" and s.participants != [s.id]:
			return false
		for id in s.participants:
			if not id is String or id.is_empty() or id in ids:
				return false
			ids.append(id)
	return true

static func _observation_valid(m: Dictionary, o: Dictionary) -> bool:
	if not _integer(o.get("elapsed_ms")) or not o.get("defeated_ids") is Array:
		return false
	var ids: Array = m.sides[0].participants + m.sides[1].participants
	var seen := []
	for id in o.defeated_ids:
		if id not in ids or id in seen:
			return false
		seen.append(id)
	for id in m.get("defeated_ids", []):
		if id not in o.defeated_ids:
			return false # defeated fighters cannot re-enter
	return true

static func _result(m: Dictionary, winner: String, defeated: Array) -> Dictionary:
	return _out(true, "resolved", {"match_id": m.get("match_id", ""), "mode": m.mode, "winner_id": winner, "defeated_ids": defeated})

static func resolve_pvp(m: Dictionary, o: Dictionary, rules: Dictionary) -> Dictionary:
	if not validate_rules(rules, wiki_rules()).ok or not _match_valid(m, "pvp") or not _observation_valid(m, o):
		return _bad("invalid_observation")
	var ratios := []
	for s: Dictionary in m.sides:
		if not o.get("hp") is Dictionary or not o.get("max_hp") is Dictionary or not _integer(o.hp.get(s.id)) or not _integer(o.max_hp.get(s.id), 1) or o.hp[s.id] > o.max_hp[s.id]:
			return _bad("invalid_hp")
		ratios.append([int(o.hp[s.id]), int(o.max_hp[s.id])])
		if (s.id in o.defeated_ids) != (o.hp[s.id] == 0):
			return _bad("contradictory_defeat")
	if o.defeated_ids.size() == 2:
		return _bad("policy_required")
	if o.defeated_ids.size() == 1:
		return _result(m, m.sides[1].id if o.defeated_ids[0] == m.sides[0].id else m.sides[0].id, o.defeated_ids)
	if o.elapsed_ms < rules.pvp_arena.match_duration_seconds * 1000:
		return _out(true, "pending")
	# <= INT32_MAX operands guarantee signed INT64 cross-products do not overflow.
	var a: int = ratios[0][0] * ratios[1][1]
	var b: int = ratios[1][0] * ratios[0][1]
	return _result(m, "" if a == b else (m.sides[0].id if a > b else m.sides[1].id), o.defeated_ids)

static func resolve_clan(m: Dictionary, o: Dictionary, rules: Dictionary, policy: Dictionary) -> Dictionary:
	if not validate_rules(rules, wiki_rules()).ok or not _match_valid(m, "clan") or not _observation_valid(m, o):
		return _bad("invalid_observation")
	var defeated_sides := []
	for s: Dictionary in m.sides:
		if not o.get("totems") is Dictionary or not o.totems.get(s.id) is Array or o.totems[s.id].size() != int(rules.clan_arena.totems_per_clan):
			return _bad("invalid_totems")
		var destroyed := false
		for hp in o.totems[s.id]:
			if not _integer(hp):
				return _bad("invalid_totems")
			destroyed = destroyed or hp == 0
		var all_defeated := true
		for id in s.participants:
			all_defeated = all_defeated and id in o.defeated_ids
		if destroyed or all_defeated:
			defeated_sides.append(s.id)
	if defeated_sides.size() == 2:
		return _bad("policy_required")
	if defeated_sides.size() == 1:
		return _result(m, m.sides[1].id if defeated_sides[0] == m.sides[0].id else m.sides[0].id, o.defeated_ids)
	if o.elapsed_ms < rules.clan_arena.match_duration_seconds * 1000:
		return _out(true, "pending", {"defeated_ids": o.defeated_ids})
	# Explicitly injected comparison, NOT a built-in sum/percentage assumption.
	if policy.get("totem_hp_comparison") != "authoritative_comparison" or not policy.get("comparison") is int or policy.comparison not in [-1, 0, 1]:
		return _bad("policy_required")
	return _result(m, "" if policy.comparison == 0 else (m.sides[0].id if policy.comparison > 0 else m.sides[1].id), o.defeated_ids)

static func settlement_plan(state: Dictionary, result: Dictionary, rules: Dictionary, wiki: Dictionary, policy: Dictionary) -> Dictionary:
	if not _state_valid(state) or not validate_rules(rules, wiki).ok:
		return _bad()
	if not state.matches.has(result.get("match_id")):
		return _bad("unknown_match")
	var m: Dictionary = state.matches[result.match_id]
	if not _match_valid(m, m.get("mode", "")) or m.mode not in ["pvp", "clan"] or m.season_id != state.season_id or m.phase_id != state.phase_id or result.get("mode") != m.mode:
		return _bad("invalid_result")
	if result.get("winner_id") not in ["", m.sides[0].id, m.sides[1].id]:
		return _bad("invalid_result")
	var ledger_key := JSON.stringify([m.season_id, m.phase_id, m.match_id])
	if state.settlement_receipts.has(ledger_key):
		var prior: Dictionary = state.settlement_receipts[ledger_key]
		return _replay(state, prior) if prior.result == result else _bad("settlement_conflict")
	var draw: bool = result.winner_id == ""
	if m.mode == "pvp" and not draw and policy.get("coin_points_basis") not in ["pre_result", "post_result"]:
		return _bad("policy_required")
	var next := state.duplicate(true)
	var credits := []
	var intents := []
	var events := []
	var receipts := []
	for s: Dictionary in m.sides:
		var outcome := "draw" if draw else ("win" if s.id == result.winner_id else "loss")
		var r: Dictionary = rules.pvp_arena if m.mode == "pvp" else rules.clan_arena
		var old: int
		var points: int
		if m.mode == "clan":
			if not state.clans.has(s.id):
				return _bad("missing_clan_state")
			old = state.clans[s.id].clan_points
			points = maxi(int(r.points_floor), old + int(r["points_" + outcome]))
			next.clans[s.id].clan_points = points
		else:
			if not state.players.has(s.id) or state.players[s.id].player_points <= r.elimination_points:
				return _bad("inactive_player")
			old = state.players[s.id].player_points
			points = maxi(int(wiki.pvp_floor), old + int(r["points_" + outcome]))
			next.players[s.id].player_points = points
		for id in s.participants:
			if not next.players.has(id):
				return _bad("invalid_participants")
			var coin := 0
			if not draw:
				if m.mode == "clan":
					coin = wiki["clan_" + outcome + "_coin"]
				elif outcome == "loss":
					coin = wiki.pvp_loss_coin
				else:
					var basis: int = old if policy.coin_points_basis == "pre_result" else points
					coin = wiki.pvp_high_coin if basis >= wiki.pvp_high_inclusive else (wiki.pvp_mid_coin if basis > wiki.pvp_mid_exclusive else wiki.pvp_win_coin)
			var p: Dictionary = next.players[id]
			p.arena_coin += coin
			if not draw:
				p.season_matches += 1
				if p.season_matches == rules.achievement.matches_required and not p.achievement_eligible and not p.achievement_claimed:
					p.achievement_eligible = true
					intents.append({"actor_id": id, "reward_type": rules.achievement.reward_type})
			var key := JSON.stringify([m.season_id, m.phase_id, m.match_id, id])
			var receipt := {"settlement_id": key, "actor_id": id, "match_id": m.match_id, "result": outcome,
				"points_before": old, "points_after": points, "points_delta_applied": points - old,
				"arena_coin_delta": coin, "season_matches": p.season_matches, "achievement_eligible": p.achievement_eligible}
			receipts.append(receipt)
			credits.append({"actor_id": id, "currency": "arena_coin", "amount": coin})
			events.append({"type": "arena_match_settled", "receipt": receipt})
	next.settlement_receipts[ledger_key] = {"result": result.duplicate(true), "receipts": receipts}
	return _plan(state, next, events, [], credits, intents)

static func phase_reset_plan(state: Dictionary, receipt: Dictionary) -> Dictionary:
	if not _state_valid(state):
		return _bad()
	if not receipt.get("receipt_id") is String or receipt.receipt_id.is_empty() or receipt.get("paid") != true or receipt.get("season_id") != state.season_id or receipt.get("phase_id") != state.phase_id:
		return _bad("paid_phase_receipt_required")
	var key := JSON.stringify([state.season_id, state.phase_id])
	if state.phase_reward_receipts.has(key):
		return _replay(state, state.phase_reward_receipts[key]) if state.phase_reward_receipts[key] == receipt else _bad("receipt_conflict")
	for ticket: Dictionary in state.tickets.values():
		if not ticket.consumed:
			return _bad("policy_required") # outstanding ticket disposition unpublished
	var next := state.duplicate(true)
	for p: Dictionary in next.players.values():
		p.player_points = 0
	next.phase_reward_receipts[key] = receipt.duplicate(true)
	return _plan(state, next, [{"type": "arena_phase_changed", "points_reset_applied": true}])

static func season_reset_plan(state: Dictionary, next_season_id: String) -> Dictionary:
	if not _state_valid(state) or next_season_id.is_empty():
		return _bad()
	if next_season_id == state.season_id:
		return _replay(state, {})
	# Caller validates chronological season transition. No guessed Clan/point reset.
	var next := state.duplicate(true)
	next.season_id = next_season_id
	for p: Dictionary in next.players.values():
		p.season_matches = 0
		p.achievement_eligible = false
		p.achievement_claimed = false
	return _plan(state, next)

static func unavailable(operation: String) -> Dictionary:
	return _bad("unavailable" if operation in ["ranking_rewards", "shop", "pet_item"] else "policy_required")
