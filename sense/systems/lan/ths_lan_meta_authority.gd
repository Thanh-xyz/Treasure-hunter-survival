extends RefCounted
class_name ThsLanMetaAuthority
## Pure, opt-in adapter; NOT a transport, authentication provider or save schema.
## host is trusted server-only context, never an RPC payload. The transport must
## bind actor_id to an accepted sender and derive all facts/policies itself.
## Commit next_state and effects atomically using expected_revision. Never apply
## effects on replay. Persist receipts separately if restart dedup is required.
## Adapter revision/receipts are transient and additive, not v8 wire/save fields.
## Clan creation/occupation return effect authorizations, not invented ownership
## IDs. Caller must update host membership/ownership/wallet facts atomically too.
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Content = preload("res://sense/globals/ths_content_database.gd")
const MAX_REVISION := 2147483646

static func normalize_clan_role(role: Variant) -> String:
	match role:
		"Leader", "leader": return "Leader"
		"Co-leader", "co_leader": return "Co-leader"
		"Member", "member": return "Member"
	return ""

static func to_arena_role(role: Variant) -> String:
	return {"Leader": "leader", "Co-leader": "co_leader", "Member": "member"}.get(normalize_clan_role(role), "")

static func new_state(arena: Dictionary = {}) -> Dictionary:
	return {"revision": 0, "arena": arena.duplicate(true), "clan": {}, "final_war": {}, "receipts": {}}

static func _out(ok: bool, code: String, value: Dictionary = {}) -> Dictionary:
	return {"ok": ok, "code": code, "value": value.duplicate(true)}

static func _id(value: Variant) -> bool:
	return value is String and not value.is_empty() and value.length() <= 128

static func _int(value: Variant) -> bool:
	return value is int and value >= 0 and value <= MAX_REVISION

static func _json(value: Variant, depth: int = 0) -> bool:
	if depth > 24:
		return false
	if value == null or value is bool or value is String or value is int:
		return true
	if value is float:
		return is_finite(value)
	if value is Array:
		for item in value:
			if not _json(item, depth + 1): return false
		return true
	if value is Dictionary:
		for key in value:
			if not key is String or not _json(value[key], depth + 1): return false
		return true
	return false

static func _state_valid(state: Dictionary) -> bool:
	if not _int(state.get("revision")) or not _json(state): return false
	for key in ["arena", "clan", "final_war", "receipts"]:
		if not state.get(key) is Dictionary: return false
	return true

## Only operation/request_id/expected_revision and Arena mode are client data.
## Settlement results, calendar, costs, combat observations and roles are host facts.
static func dispatch_intent(state: Dictionary, intent: Dictionary, host: Dictionary) -> Dictionary:
	if host.get("is_host") != true or not _id(host.get("actor_id")):
		return _out(false, "authority_required")
	if not _state_valid(state): return _out(false, "invalid_state")
	if not _json(intent) or JSON.stringify(intent).length() > 2048:
		return _out(false, "invalid_intent")
	for key in intent:
		if key not in ["operation", "request_id", "expected_revision", "mode"]:
			return _out(false, "invalid_intent")
	if not _id(intent.get("operation")) or not _id(intent.get("request_id")) or not _int(intent.get("expected_revision")):
		return _out(false, "invalid_intent")
	var key := JSON.stringify([host.actor_id, intent.request_id])
	if state.receipts.has(key):
		var receipt: Variant = state.receipts[key]
		if not receipt is Dictionary or not receipt.has("intent"): return _out(false, "invalid_state")
		if receipt.intent != intent: return _out(false, "request_conflict")
		return _out(true, "replay", {"expected_revision": state.revision, "next_state": state, "effects": {}, "receipt": receipt})
	if intent.expected_revision != state.revision: return _out(false, "stale_revision")
	if state.revision == MAX_REVISION: return _out(false, "revision_exhausted")
	var next := state.duplicate(true)
	var result: Dictionary
	if intent.operation.begins_with("arena_"):
		result = _arena(next, intent, host)
	elif intent.operation.begins_with("clan_"):
		result = _clan(next, intent.operation, host)
	elif intent.operation.begins_with("war_"):
		result = _war(next, intent.operation, host)
	else:
		return _out(false, "unknown_operation")
	if not result.ok: return result
	# A service replay must never increment the outer revision or repeat effects.
	if result.code == "replay":
		return _out(true, "replay", {"expected_revision": state.revision, "next_state": state, "effects": {}})
	next.revision += 1
	next.receipts[key] = {"intent": intent.duplicate(true), "operation": intent.operation}
	return _out(true, "planned", {"expected_revision": state.revision, "next_state": next, "effects": result.value})

static func _arena(next: Dictionary, intent: Dictionary, host: Dictionary) -> Dictionary:
	var state: Dictionary = next.arena.duplicate(true)
	if not Arena._state_valid(state): return _out(false, "invalid_arena_state")
	for player: Dictionary in state.players.values():
		player["clan_role"] = to_arena_role(player.get("clan_role"))
	var rules := Content.get_arena_rules()
	rules["event_schedules"] = Content.get_arena_event_schedules()
	var result: Dictionary
	match intent.operation:
		"arena_register":
			if intent.get("mode") not in ["pvp", "clan"] or not state.players.has(host.actor_id): return _out(false, "invalid_intent")
			var request := {"actor_id": host.actor_id, "request_id": intent.request_id, "mode": intent.mode}
			if intent.mode == "clan": request["clan_id"] = state.players[host.actor_id].get("clan_id", "")
			if not host.get("admission", {}) is Dictionary: return _out(false, "policy_required")
			result = Arena.registration_plan(state, request, rules, Arena.wiki_rules(), host.get("admission", {}))
		"arena_settle":
			if host.get("system_authorized") != true: return _out(false, "authority_required")
			if not host.get("result") is Dictionary or not host.get("policy", {}) is Dictionary: return _out(false, "policy_required")
			result = Arena.settlement_plan(state, host.result, rules, Arena.wiki_rules(), host.get("policy", {}))
		_: return _out(false, "unknown_operation")
	if not result.ok or result.code == "replay": return result.duplicate(true)
	next.arena = result.value.next_state.duplicate(true)
	var effects: Dictionary = result.value.duplicate(true)
	effects.erase("next_state")
	return _out(true, "planned", effects)

static func _facts(host: Dictionary, section: String, schema: Dictionary) -> bool:
	if not host.get(section) is Dictionary: return false
	var facts: Dictionary = host[section]
	for key in schema:
		if not facts.has(key) or typeof(facts[key]) != schema[key]: return false
	return _json(facts)

static func _clan(next: Dictionary, operation: String, host: Dictionary) -> Dictionary:
	var schemas := {
		"clan_create": {"day": TYPE_INT, "diamonds": TYPE_INT, "has_clan": TYPE_BOOL},
		"clan_occupy": {"score": TYPE_INT, "role": TYPE_STRING, "is_viking": TYPE_BOOL},
		"clan_hit": {"score": TYPE_INT, "role": TYPE_STRING, "is_viking": TYPE_BOOL, "attacker_shield": TYPE_BOOL, "defender_shield": TYPE_BOOL},
		"clan_recover": {"elapsed_hours": TYPE_FLOAT}}
	if not schemas.has(operation): return _out(false, "unknown_operation")
	if not _facts(host, "clan", schemas[operation]): return _out(false, "host_facts_required")
	var f: Dictionary = host.clan
	var result: Dictionary
	match operation:
		"clan_create":
			if f.has_clan or not Clan.can_create_clan(f.day, f.diamonds): return _out(false, "creation_guard")
			return _out(true, "planned", {"creation_authorized": true, "wallet_debits": [{"actor_id": host.actor_id, "currency": "diamond", "amount": Clan.get_rules().creation_cost_diamonds}]})
		"clan_occupy":
			if not Clan.can_occupy_village(f.score, normalize_clan_role(f.role), f.is_viking): return _out(false, "occupation_guard")
			return _out(true, "planned", {"occupation_authorized": true})
		"clan_hit":
			if normalize_clan_role(f.role).is_empty(): return _out(false, "unknown_role")
			result = Clan.hit_main_building(next.clan, f.score, normalize_clan_role(f.role), f.is_viking, f.attacker_shield, f.defender_shield)
		"clan_recover":
			if host.get("system_authorized") != true: return _out(false, "authority_required")
			result = Clan.recover_royalty(next.clan, f.elapsed_hours)
	if not result.ok: return _out(false, result.reason)
	next.clan = result.state.duplicate(true)
	return _out(true, "planned")

static func _war(next: Dictionary, operation: String, host: Dictionary) -> Dictionary:
	# Scheduled date is verified by host; phase time alone never opens an event.
	if not _facts(host, "final_war", {"scheduled_today": TYPE_BOOL, "hour": TYPE_INT, "minute": TYPE_INT}): return _out(false, "host_facts_required")
	var f: Dictionary = host.final_war
	if not f.scheduled_today: return _out(false, "event_inactive")
	var phase := War.resolve_phase(f.hour, f.minute)
	if phase in ["invalid", "inactive"]: return _out(false, "event_inactive")
	var schemas := {
		"war_phase": {}, "war_enter": {"npc": TYPE_STRING, "ticket_item": TYPE_STRING, "has_ticket": TYPE_BOOL},
		"war_budget": {"spent": TYPE_INT, "cost": TYPE_INT, "is_defender": TYPE_BOOL},
		"war_building": {"current": TYPE_INT, "additional": TYPE_INT, "destroyed_in_siege": TYPE_BOOL, "is_defender": TYPE_BOOL, "seconds_since_capture": TYPE_FLOAT},
		"war_capture": {"previous_defender": TYPE_STRING, "last_hit_faction": TYPE_STRING, "eliminated": TYPE_ARRAY}}
	if not schemas.has(operation): return _out(false, "unknown_operation")
	if not _facts(host, "final_war", schemas[operation]): return _out(false, "host_facts_required")
	if operation == "war_budget" and phase not in ["Preparation", "Siege"]:
		return _out(false, "budget_guard")
	var effects := {}
	match operation:
		"war_phase": pass
		"war_enter":
			if not War.can_enter(f.npc, f.ticket_item, f.has_ticket): return _out(false, "entry_guard")
			return _out(false, "policy_required", {"reason": "ticket_quantity_unpublished", "published_prerequisites_met": true})
		"war_budget":
			if not War.can_spend_defender_budget(f.spent, f.cost, f.is_defender): return _out(false, "budget_guard")
			next.final_war["budget_spent"] = f.spent + f.cost
		"war_building":
			if not War.can_add_buildings(f.current, f.additional) or not War.can_rebuild_defense(phase, f.destroyed_in_siege, f.is_defender, f.seconds_since_capture): return _out(false, "building_guard")
			next.final_war["building_count"] = f.current + f.additional
		"war_capture":
			if host.get("system_authorized") != true: return _out(false, "authority_required")
			for faction in f.eliminated:
				if not _id(faction): return _out(false, "host_facts_required")
			effects = War.capture_fortress(f.previous_defender, f.last_hit_faction, f.eliminated, phase)
			if not effects.ok: return _out(false, effects.reason)
			next.final_war["defender"] = effects.defender
			next.final_war["eliminated"] = effects.eliminated.duplicate(true)
	next.final_war["phase"] = phase
	return _out(true, "planned", effects)

## Allowlisted public projection. No receipts, policies, wallets or host context.
## Invalid/non-JSON-safe input fails closed to an empty snapshot.
static func build_meta_snapshot(state: Dictionary) -> Dictionary:
	if not _state_valid(state): return {}
	var snapshot := {"revision": state.revision, "arena": {}, "clan": {}, "final_war": {}}
	var fields := {"arena": ["season_id", "phase_id", "revision"], "clan": ["royalty", "captured"], "final_war": ["phase", "defender", "eliminated", "building_count", "budget_spent"]}
	for section: String in fields:
		for key: String in fields[section]:
			if state[section].has(key): snapshot[section][key] = state[section][key]
	return _canonical(snapshot)

static func _canonical(value: Variant) -> Variant:
	if value is Dictionary:
		var result := {}
		var keys: Array = value.keys()
		keys.sort()
		for key in keys: result[key] = _canonical(value[key])
		return result
	if value is Array:
		var result := []
		for item in value: result.append(_canonical(item))
		return result
	return value
