class_name ThsMetaRuntimeController
extends RefCounted
## Trusted local/session API, NOT an RPC endpoint or save/wire schema.
## Commands and imports are host facts. Transport must never forward client
## payloads here unchecked. Construction does not read catalogs or autoloads.
const Authority = preload("res://sense/systems/lan/ths_lan_meta_authority.gd")
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const Vip = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Companions = preload("res://sense/systems/companions/ths_companions_service.gd")
const Appearance = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const Progression = preload("res://sense/systems/progression/ths_leaderboards_progression_service.gd")
const Gear = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
const Guard = preload("res://sense/systems/combat/ths_guard_dig_action_service.gd")
const Encounter = preload("res://sense/systems/combat/ths_encounter_drop_bridge.gd")
var _state: Dictionary = create_default_state()

static func create_default_state(role: String = "offline") -> Dictionary:
	return {"role": role if role in ["offline", "host", "client"] else "client",
		"revision": 0, "appearance": {}, "layers": Appearance.resolve_paperdoll_layers({}),
		"companions": {"mount_id": null, "pet_id": null, "stats": []},
		"quests": {}, "clan": {}, "vip": {"tier": null}, "authority": Authority.new_state(),
		"gear_loadout": {}, "gear_stats": _gear_summary(Gear.compute_loadout_stats({})),
		"guard": _numbers(Guard.create_guard_state()), "dig": _numbers(Guard.create_dig_state())}

func export_snapshot() -> Dictionary:
	return _state.duplicate(true)

func get_state_summary() -> Dictionary:
	var ready := 0
	for row: Dictionary in _state.quests.values():
		if row.evaluation.ready == true: ready += 1
	return {"role": _state.role, "revision": _state.revision,
		"active_loadout": _state.appearance.duplicate(true), "layers": _state.layers.duplicate(true),
		"companions": _state.companions.duplicate(true),
		"quest_progress_counts": {"tracked": _state.quests.size(), "ready": ready},
		"arena": _arena_summary(_state.authority.arena), "clan": _state.clan.duplicate(true),
		"vip": _state.vip.duplicate(true), "gear_loadout": _state.gear_loadout.duplicate(true),
		"gear_stats": _state.gear_stats.duplicate(true), "guard": _state.guard.duplicate(true),
		"dig": _state.dig.duplicate(true)}

## Session scoreboard uses published Arena points, not a second scoring economy.
## PvP floors at 1 (eliminated); Clan floors at 0. Draws do not count toward
## the service's achievement counter, but are visible in this UI projection.
static func _arena_summary(arena: Dictionary) -> Dictionary:
	var summary := arena.duplicate(true)
	var session: Dictionary = arena.get("runtime_session", {})
	var actor: String = session.get("actor_id", "")
	var match_id: String = session.get("match_id", "")
	var battle: Dictionary = arena.get("matches", {}).get(match_id, {})
	var mode: String = battle.get("mode", "pvp")
	var points: Dictionary = arena.get("players" if mode == "pvp" else "clans", {}).get(actor, {})
	summary.merge({"actor_id": actor, "match_id": match_id,
		"score": points.get("player_points" if mode == "pvp" else "clan_points", 0),
		"wins": 0, "losses": 0, "draws": 0, "match_active": not battle.is_empty()}, true)
	for receipt: Dictionary in arena.get("settlement_receipts", {}).values():
		if receipt.get("result", {}).get("match_id") == match_id:
			summary["match_active"] = false
		# Legacy imports did not require per-participant receipt rows. Preserve
		# those imports without interpreting malformed optional display facts.
		if not receipt.get("receipts", []) is Array: continue
		for row: Variant in receipt.get("receipts", []):
			if not row is Dictionary: continue
			if row.get("actor_id") != actor: continue
			match row.get("result"):
				"win": summary["wins"] += 1
				"loss": summary["losses"] += 1
				"draw": summary["draws"] += 1
	return summary

## Evaluation only, including on clients: candidates are not reward grants.
func evaluate_encounter(zone_id: String, entity_id: Variant, hp_ratio: float = 1.0, rng_seed: int = 1) -> Dictionary:
	return {"context": Encounter.resolve_encounter_context(zone_id, entity_id, hp_ratio),
		"drops": Encounter.resolve_encounter_drops(entity_id, rng_seed)}

func evaluate_death_penalty(zone_id: String, current_gold: int) -> Dictionary:
	return Encounter.resolve_player_death_outcome(zone_id, current_gold, _state.gear_loadout.size())

## JSON object keys are strings, unlike the gear service's transient stat keys.
static func _gear_summary(summary: Dictionary) -> Dictionary:
	if summary.is_empty(): return {}
	var stats := {}
	for key in summary.stats: stats[str(key)] = summary.stats[key]
	return {"stats": stats, "stat_types": summary.stat_types.duplicate()}

static func _integer(value: Variant) -> bool:
	return (value is int or value is float) and is_finite(float(value)) \
		and value >= 0 and value <= Authority.MAX_REVISION and value == floor(value)

static func _keys(value: Dictionary, allowed: Array) -> bool:
	for key in value:
		if key not in allowed: return false
	return true

## Normalize JSON's integral floats before calling the strict authority adapter.
static func _numbers(value: Variant) -> Variant:
	if value is float and (_integer(value) or _integer(-value)): return int(value)
	if value is Dictionary:
		var out := {}
		for key in value: out[key] = _numbers(value[key])
		return out
	if value is Array:
		var out := []
		for item in value: out.append(_numbers(item))
		return out
	return value

func import_snapshot(snapshot: Dictionary) -> Dictionary:
	if not Authority._json(snapshot): return {"ok": false, "reason": "invalid_snapshot"}
	var next: Dictionary = _numbers(snapshot)
	# Additive session fields: pre-T061/T063 snapshots remain valid unchanged facts.
	var defaults := create_default_state()
	for key in ["gear_loadout", "gear_stats", "guard", "dig"]:
		if not next.has(key): next[key] = defaults[key].duplicate(true)
	if not _valid_snapshot(next) or not _roundtrip_safe(next): return {"ok": false, "reason": "invalid_snapshot"}
	_state = next.duplicate(true)
	return {"ok": true, "reason": "imported"}

static func _roundtrip_safe(value: Dictionary) -> bool:
	# Godot's default JSON writer may round high-precision inputs. Do not accept
	# a value whose ordinary stringify/parse cycle would change session facts.
	return _numbers(JSON.parse_string(JSON.stringify(value))) == value

static func _valid_snapshot(s: Dictionary) -> bool:
	var defaults := create_default_state()
	if s.size() != defaults.size() or not _keys(s, defaults.keys()): return false
	if s.get("role") not in ["offline", "host", "client"] or not _integer(s.get("revision")): return false
	for key in ["appearance", "layers", "companions", "quests", "clan", "vip", "authority", "gear_loadout", "gear_stats", "guard", "dig"]:
		if not s.get(key) is Dictionary: return false
	var stats := _gear_summary(Gear.compute_loadout_stats(s.gear_loadout))
	if stats.is_empty() or s.gear_stats != _numbers(stats): return false
	if not _keys(s.guard, Guard.create_guard_state().keys()) or s.guard.size() != Guard.create_guard_state().size(): return false
	var guard := Guard.tick_guard(s.guard, 0.0)
	if not guard.ok: return false
	guard.erase("ok")
	if s.guard != _numbers(guard): return false
	if not _dig_snapshot_valid(s.dig): return false
	var appearance := _appearance(s.appearance)
	if not appearance.ok or s.layers != _numbers(appearance.layers): return false
	if not _keys(s.companions, ["mount_id", "pet_id", "stats"]) or s.companions.size() != 3: return false
	var pair := Companions.compute_companion_stats(s.companions.mount_id, s.companions.pet_id)
	if pair.is_empty() or _numbers(pair.stats) != s.companions.stats: return false
	if not _clan_valid(s.clan) or s.vip != {"tier": null}: return false
	for key in s.quests:
		if not key.is_valid_int() or str(int(key)) != key: return false
		var row: Variant = s.quests[key]
		if not row is Dictionary or row.size() != 2 or not row.get("progress") is Dictionary: return false
		if not _quest_valid(int(key), row.progress): return false
		if row.get("evaluation") != _numbers(Progression.evaluate_quest_progress(int(key), row.progress)): return false
	if not Authority._state_valid(s.authority): return false
	if s.authority.size() != 5: return false
	for receipt in s.authority.receipts.values():
		if not receipt is Dictionary or not receipt.get("intent") is Dictionary: return false
	if not s.authority.arena.is_empty() and not Arena._state_valid(s.authority.arena): return false
	if s.authority.arena.has("runtime_session"):
		var session: Variant = s.authority.arena.runtime_session
		if not session is Dictionary or session.size() != 2 or not Authority._id(session.get("actor_id")): return false
		if not session.get("match_id") is String or not s.authority.arena.matches.has(session.match_id): return false
		var battle: Dictionary = s.authority.arena.matches[session.match_id]
		if not s.authority.arena.players.has(session.actor_id) or battle.sides[0].id != session.actor_id: return false
	for receipt in s.authority.arena.get("settlement_receipts", {}).values():
		if not receipt is Dictionary or not receipt.get("result") is Dictionary: return false
	return true

## Rebuild reachable service facts; never trust imported completion metadata.
static func _dig_snapshot_valid(dig: Dictionary) -> bool:
	if dig == _numbers(Guard.create_dig_state()): return true
	if not Guard._dig_valid(dig): return false
	var seed_value: Variant = dig.get("dig_metadata", {})
	if not seed_value is Dictionary: return false
	seed_value = seed_value.get("rng_seed", 1)
	if not seed_value is int: return false
	var expected := Guard.start_dig(Guard.create_dig_state(), dig.zone_id, dig.duration_sec)
	if not expected.ok: return false
	expected = Guard.tick_dig(expected, dig.elapsed_sec, seed_value)
	if not expected.ok: return false
	if not dig.channeling and not dig.completed:
		if not dig.get("interrupt_reason") is String: return false
		expected = Guard.interrupt_dig(expected, dig.interrupt_reason)
	expected.erase("ok")
	return dig == _numbers(expected)

static func _appearance(slots: Dictionary) -> Dictionary:
	if not _keys(slots, ["body", "eyes", "face_hair", "hair", "helmet", "boots"]): return {"ok": false}
	for slot in slots:
		if slots[slot] == null: continue
		# The appearance facade publishes no helmet/boots catalog. Fail closed.
		if slot in ["helmet", "boots"] or Appearance.get_skin(slot, slots[slot]).is_empty(): return {"ok": false}
	return {"ok": true, "layers": Appearance.resolve_paperdoll_layers(slots)}

static func _clan_valid(selection: Dictionary) -> bool:
	if selection.is_empty(): return true
	return selection.size() == 2 and selection.get("entity_name") is String \
		and not Clan.get_entity(selection.entity_name).is_empty() \
		and Authority.normalize_clan_role(selection.get("role")) == selection.get("role") \
		and not selection.get("role", "").is_empty()

static func _quest_valid(id: Variant, progress: Dictionary) -> bool:
	return _keys(progress, ["count", "level_index", "target_count"]) \
		and Progression.evaluate_quest_progress(id, progress).ready is bool

func _reply(ok: bool, reason: String) -> Dictionary:
	return {"ok": ok, "reason": reason, "revision": _state.revision}

## Trusted, ephemeral session setup, NOT paid event registration/matchmaking.
## No live wallet or save is credited/debited. Synthetic opposing/Clan fighters
## are session identities only; published rules still validate the match/settle.
static func _start_arena(authority: Dictionary, command: Dictionary, serial: int) -> Dictionary:
	if not _keys(command, ["type", "actor_id", "mode", "division"]): return {"ok": false, "code": "invalid_command"}
	var actor: Variant = command.get("actor_id", "local_player")
	var mode: Variant = command.get("mode", "pvp")
	var div: Variant = command.get("division", 1)
	if not Authority._id(actor) or mode not in ["pvp", "clan"] or not div is int or div not in [1, 2]:
		return {"ok": false, "code": "invalid_command"}
	if authority.revision >= Authority.MAX_REVISION: return {"ok": false, "code": "revision_exhausted"}
	var arena: Dictionary = authority.arena.duplicate(true)
	if _arena_summary(arena).match_active: return {"ok": false, "code": "match_active"}
	if arena.is_empty():
		arena = {"season_id": "runtime_session", "phase_id": "phase_1", "revision": 0,
			"players": {}, "clans": {}, "tickets": {}, "matches": {},
			"registration_receipts": {}, "settlement_receipts": {}, "phase_reward_receipts": {}}
	var rules := Authority.Content.get_arena_rules()
	rules["event_schedules"] = Authority.Content.get_arena_event_schedules()
	var match_id := "runtime_match_%d" % serial
	if arena.matches.has(match_id): return {"ok": false, "code": "match_conflict"}
	var opponent := JSON.stringify(["runtime_opponent", actor, serial])
	var sides := []
	for owner: String in [actor, opponent]:
		var participants := [owner]
		if mode == "clan":
			for index in range(1, int(rules.clan_arena.min_members_required)):
				participants.append(JSON.stringify(["runtime_member", owner, serial, index]))
			if not arena.clans.has(owner): arena.clans[owner] = {"clan_points": 0, "clan_diamonds": 0}
		for id: String in participants:
			if arena.players.has(id): continue
			arena.players[id] = {"player_points": int(rules.pvp_arena.starting_points) if div == 1 else int(rules.pvp_arena.tier_division.arena_2.min_points),
				"arena_coin": 0, "season_matches": 0, "diamonds": 0,
				"power": int(rules.pvp_arena.tier_division.arena_1.min_power), "alive": true, "in_zone": true,
				"achievement_eligible": false, "achievement_claimed": false, "clan_id": owner if mode == "clan" else ""}
		var ticket_id := JSON.stringify(["runtime_ticket", match_id, owner])
		arena.tickets[ticket_id] = {"ticket_id": ticket_id, "owner_id": owner, "mode": mode,
			"consumed": false, "division_id": "arena_%d" % div if mode == "pvp" else ""}
		sides.append({"id": owner, "participants": participants, "ticket_id": ticket_id})
	var planned := Arena.match_plan(arena, {"match_id": match_id, "mode": mode, "sides": sides}, rules,
		{"start_allowed": true, "matchmaking_approved": true})
	if not planned.ok: return planned
	var next: Dictionary = planned.value.next_state
	next["runtime_session"] = {"actor_id": actor, "match_id": match_id}
	authority["arena"] = next
	authority["revision"] += 1
	return {"ok": true, "code": "planned"}

func dispatch_command(command: Dictionary) -> Dictionary:
	if _state.role == "client": return _reply(false, "authority_required")
	if not Authority._json(command): return _reply(false, "invalid_command")
	if _state.revision >= Authority.MAX_REVISION: return _reply(false, "revision_exhausted")
	var next := _state.duplicate(true)
	var details := {}
	match command.get("type"):
		"start_arena_match":
			var planned := _start_arena(next.authority, command, int(next.revision) + 1)
			if not planned.ok: return _reply(false, planned.code)
			details = _arena_summary(next.authority.arena)
			for key in next.authority.arena: details.erase(key)
		"start_dig", "tick_dig", "interrupt_dig":
			var transition: Dictionary
			match command.type:
				"start_dig":
					if not _keys(command, ["type", "zone_id", "duration_sec"]) or not command.get("zone_id") is String: return _reply(false, "invalid_command")
					if command.has("duration_sec") and not Guard._time(command.duration_sec): return _reply(false, "invalid_command")
					transition = Guard.start_dig(next.dig, command.zone_id, command.duration_sec) if command.has("duration_sec") else Guard.start_dig(next.dig, command.zone_id)
				"tick_dig":
					if not _keys(command, ["type", "delta_sec", "rng_seed"]) or not Guard._time(command.get("delta_sec")) or not command.get("rng_seed", 1) is int: return _reply(false, "invalid_command")
					transition = Guard.tick_dig(next.dig, command.delta_sec, command.get("rng_seed", 1))
				"interrupt_dig":
					if not _keys(command, ["type", "reason"]) or not command.get("reason", "damaged") is String: return _reply(false, "invalid_command")
					transition = Guard.interrupt_dig(next.dig, command.get("reason", "damaged"))
			if not transition.ok: return _reply(false, transition.error)
			transition.erase("ok")
			next.dig = transition
		"equip_gear_card", "unequip_gear_slot":
			var equipping: bool = command.type == "equip_gear_card"
			if equipping:
				if not _keys(command, ["type", "card"]) or not command.get("card") is Dictionary: return _reply(false, "invalid_command")
			else:
				if not _keys(command, ["type", "slot"]) or not command.get("slot") is String: return _reply(false, "invalid_command")
			var transaction := Gear.equip_card(next.gear_loadout, command.card) if equipping else Gear.unequip_slot(next.gear_loadout, command.slot)
			if not transaction.ok: return _reply(false, transaction.reason)
			next.gear_loadout = transaction.loadout
			next.gear_stats = _gear_summary(transaction.stats_after)
			details = {"returned_card": transaction.returned_card, "stat_deltas": _gear_summary(transaction.stat_deltas)}
		"activate_guard", "tick_guard":
			var activating: bool = command.type == "activate_guard"
			if not _keys(command, ["type", "duration_sec", "cooldown_sec"] if activating else ["type", "delta_sec"]): return _reply(false, "invalid_command")
			for key in (["duration_sec", "cooldown_sec"] if activating else ["delta_sec"]):
				if (command.has(key) or not activating) and not Guard._time(command.get(key)): return _reply(false, "invalid_command")
			var defaults := Guard.activate_guard(Guard.create_guard_state())
			var transition := Guard.activate_guard(next.guard, command.get("duration_sec", defaults.remaining_sec), command.get("cooldown_sec", defaults.cooldown_sec)) if activating else Guard.tick_guard(next.guard, command.delta_sec)
			if not transition.ok: return _reply(false, transition.error)
			transition.erase("ok")
			next.guard = transition
		"equip_appearance":
			if not _keys(command, ["type", "slots"]) or not command.get("slots") is Dictionary: return _reply(false, "invalid_command")
			var resolved := _appearance(command.slots)
			if not resolved.ok: return _reply(false, "unknown_appearance")
			next.appearance = command.slots.duplicate(true)
			next.layers = resolved.layers
		"equip_companions":
			if not _keys(command, ["type", "mount_id", "pet_id"]) or not command.has_all(["mount_id", "pet_id"]): return _reply(false, "invalid_command")
			var combined := Companions.compute_companion_stats(command.mount_id, command.pet_id)
			if combined.is_empty(): return _reply(false, "unknown_companion")
			next.companions = {"mount_id": command.mount_id, "pet_id": command.pet_id, "stats": combined.stats}
		"record_quest_progress":
			if not _keys(command, ["type", "quest_id", "progress"]) or not command.get("progress") is Dictionary: return _reply(false, "invalid_command")
			if not _quest_valid(command.get("quest_id"), command.progress): return _reply(false, "unresolved_quest")
			next.quests[str(int(command.quest_id))] = {"progress": command.progress.duplicate(true), "evaluation": Progression.evaluate_quest_progress(command.quest_id, command.progress)}
		"record_arena_result":
			if not _keys(command, ["type", "actor_id", "request_id", "result", "policy"]) or not command.get("result") is Dictionary or not command.get("policy", {}) is Dictionary: return _reply(false, "invalid_command")
			if not Authority._id(command.get("actor_id")) or not Authority._id(command.get("request_id")): return _reply(false, "authority_required")
			var rules := Authority.Content.get_arena_rules()
			rules["event_schedules"] = Authority.Content.get_arena_event_schedules()
			var preview := Arena.settlement_plan(next.authority.arena, command.result, rules, Arena.wiki_rules(), command.get("policy", {}))
			if not preview.ok: return _reply(false, preview.code)
			if preview.code == "replay": return _reply(true, "unchanged")
			var planned := Authority.dispatch_intent(next.authority,
				{"operation": "arena_settle", "request_id": command.get("request_id"), "expected_revision": int(next.authority.revision)},
				{"is_host": true, "actor_id": command.get("actor_id"), "system_authorized": true, "result": command.result, "policy": command.get("policy", {})})
			if not planned.ok: return _reply(false, planned.code)
			next.authority = planned.value.next_state
		"set_clan_selection":
			if not _keys(command, ["type", "selection"]) or not command.get("selection") is Dictionary or not _clan_valid(command.selection): return _reply(false, "invalid_clan_selection")
			next.clan = command.selection.duplicate(true)
		"set_vip_tier":
			if not _keys(command, ["type", "tier"]) or not command.has("tier"): return _reply(false, "invalid_command")
			# No tier IDs, thresholds or amounts are published by this service.
			if command.tier != null: return _reply(false, Vip.get_daily_vip_tier_rewards().get("status", "unpublished_on_wiki"))
			next.vip = {"tier": null}
		_: return _reply(false, "unknown_command")
	next = _numbers(next)
	if next == _state:
		details.merge(_reply(true, "unchanged"))
		return _numbers(details)
	next.revision += 1
	if not _valid_snapshot(next) or not _roundtrip_safe(next): return _reply(false, "invalid_result_state")
	_state = _numbers(next)
	details.merge(_reply(true, "applied"))
	return _numbers(details)
