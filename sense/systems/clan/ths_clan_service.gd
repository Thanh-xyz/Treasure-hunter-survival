extends RefCounted
class_name ThsClanService
## Pure rules/transition layer. No saves, clocks, RNG, RPCs, or reward grants.
## Callers supply authoritative elapsed hours and commit returned deltas once.

const Content = preload("res://sense/globals/ths_content_database.gd")
const UNKNOWN := "unpublished_on_wiki"

static func get_rules() -> Dictionary:
	var rules := Content.get_clan_rules()
	# These published wiki rules are not yet represented in the synchronized JSON.
	rules["trap_rules"] = {"repair_cost_diamonds": 10, "max_repairs": 3,
		"repair_window_hours": 6, "requires_forge_blueprint": true,
		"placement": ["center_land_gray", "center_land_snow", "own_clan_village"],
		"visibility": "owner_and_clan", "trigger": "enemy_player",
		"blast_radius": null, "stats_status": UNKNOWN}
	rules["siege_rules"] = {"requires_forge_blueprint": true,
		"summon_location": "center_land", "allegiance": "summoner_clan",
		"target": "nearest_enemy_clan_building_in_range", "balloon_attacker": "Archer Tower"}
	rules["protection_shield"]["cost_amount"] = null
	rules["protection_shield"]["cost_status"] = UNKNOWN
	return rules

static func get_entities(section: String = "all_entities") -> Array:
	var result: Array = []
	for group: String in ["buildings", "traps", "siege_units"]:
		if section != "all_entities" and section != group:
			continue
		for row: Dictionary in Content.get_clan_entities(group):
			var entity := row.duplicate(true)
			entity["section"] = group
			for key: String in ["hp", "damage", "range", "cooldowns", "crafting_cost", "upgrade_cost"]:
				entity[key] = null
			entity["stats_status"] = UNKNOWN
			entity["cost_status"] = UNKNOWN
			result.append(entity)
	return result

static func get_entity(name: String) -> Dictionary:
	for entity: Dictionary in get_entities():
		if entity["name"].to_lower() == name.strip_edges().to_lower():
			return entity
	return {}

static func can_create_clan(day: int, diamonds: int) -> bool:
	var rules := get_rules()
	return day >= int(rules["unlock_day"]) and diamonds >= int(rules["creation_cost_diamonds"])

static func can_occupy_village(clan_score: int, role: String, is_viking: bool = false) -> bool:
	return not is_viking and clan_score >= int(get_rules()["village_occupation_required_score"]) and can_land_final_hit(role)

static func can_land_final_hit(role: String) -> bool:
	return role in get_rules()["final_hit_allowed_roles"]

## Transient state only: royalty is continuous in hours; no unpublished tick cadence.
## Captured is terminal for this siege. Ownership/reset policy belongs to the caller.
static func new_royalty_state() -> Dictionary:
	return {"royalty": float(get_rules()["main_building_royalty"]["max"]), "captured": false}

static func recover_royalty(state: Dictionary, elapsed_hours: float) -> Dictionary:
	var result := state.duplicate(true)
	if not _valid_state(state) or not is_finite(elapsed_hours) or elapsed_hours < 0.0:
		return {"ok": false, "reason": "invalid_input", "state": result}
	if not state["captured"]:
		var rules: Dictionary = get_rules()["main_building_royalty"]
		result["royalty"] = minf(float(rules["max"]), float(state["royalty"]) + elapsed_hours * float(rules["recovery_rate_per_hour"]))
	return {"ok": true, "reason": "recovered", "state": result}

## Role/score guards apply to the hit that would reach zero, not ordinary hits.
static func hit_main_building(state: Dictionary, clan_score: int, role: String,
		is_viking: bool = false, attacker_shield_active: bool = false,
		defender_shield_active: bool = false) -> Dictionary:
	var result := state.duplicate(true)
	var reason := ""
	if not _valid_state(state):
		reason = "invalid_input"
	elif state["captured"]:
		reason = "already_captured"
	elif is_viking:
		reason = "viking_not_capturable"
	elif not can_attack_buildings(attacker_shield_active, defender_shield_active):
		reason = "shield_active"
	else:
		var reduction := float(get_rules()["main_building_royalty"]["hit_reduction"])
		var remaining := maxf(0.0, float(state["royalty"]) - reduction)
		if remaining == 0.0 and not can_occupy_village(clan_score, role):
			reason = "occupation_guard"
		else:
			result["royalty"] = remaining
			result["captured"] = remaining == 0.0
	return {"ok": reason.is_empty(), "reason": "hit" if reason.is_empty() else reason, "state": result}

static func can_activate_protection(level: int, owns_village: bool, role: String) -> bool:
	var rules: Dictionary = get_rules()["protection_shield"]
	return owns_village and level >= int(rules["min_clan_level"]) and can_land_final_hit(role)

## This describes timing only, NOT a purchase authorization: price is unpublished.
static func protection_phase(elapsed_hours: float) -> String:
	if not is_finite(elapsed_hours) or elapsed_hours < 0.0:
		return "invalid"
	var rules: Dictionary = get_rules()["protection_shield"]
	if elapsed_hours < float(rules["prep_duration_hours"]):
		return "preparation"
	return "active" if elapsed_hours < float(rules["total_duration_hours"]) else "expired"

static func can_attack_buildings(attacker_shield_active: bool, defender_shield_active: bool) -> bool:
	return not attacker_shield_active and not defender_shield_active

## Exact percentage amounts, not rounded currency grants (rounding unpublished).
static func village_plunder(defender_diamonds: float) -> Dictionary:
	if not is_finite(defender_diamonds) or defender_diamonds < 0.0:
		return {}
	var rules: Dictionary = get_rules()["village_plunder"]
	return {"defender_loss": defender_diamonds * float(rules["defender_diamond_lost_pct"]) / 100.0,
		"attacker_gain": defender_diamonds * float(rules["attacker_diamond_gain_pct"]) / 100.0,
		"rounding_status": UNKNOWN}

static func main_building_trophies(attacker: int, defender: int, attacker_owns_village: bool) -> Dictionary:
	var rules: Dictionary = get_rules()["clan_trophy_rules"]["destroy_enemy_main_building"]
	if attacker < 0 or defender < 0 or attacker - defender > int(rules["max_trophy_difference"]):
		return {"attacker_gain": 0, "defender_loss": 0}
	return {"attacker_gain": int(rules["gain"]) if attacker_owns_village else 0,
		"defender_loss": mini(defender, int(rules["loss"]))}

## Apply once per 00:00 UTC boundary supplied by host; no wall-clock reads.
static func daily_trophy_loss(trophies: int, owns_village: bool) -> int:
	var rules: Dictionary = get_rules()["clan_trophy_rules"]["daily_loss_without_village"]
	return int(rules["loss_per_day"]) if not owns_village and trophies > int(rules["trophy_threshold"]) else 0

static func self_destroy_trophies(trophies: int, role: String) -> Dictionary:
	return {"ok": role == "Leader" and trophies >= 0,
		"trophies": mini(trophies, int(get_rules()["clan_trophy_rules"]["self_village_destroyed_by_leader_cap"])) if role == "Leader" and trophies >= 0 else trophies}

static func daily_quest_trophies(all_three_milestones: bool, owns_village: bool) -> int:
	return int(get_rules()["clan_trophy_rules"]["daily_quest_all_milestones"]) if all_three_milestones and owns_village else 0

static func event_trophies(event: String, rank: int) -> int:
	var rules: Dictionary = get_rules()["event_trophy_rewards"].get(event, {})
	if rank < 1:
		return 0
	if rank <= 4:
		return int(rules.get("top%d" % rank, 0))
	if rules.has("top5_10") and rank <= 10:
		return int(rules["top5_10"])
	return int(rules.get("top5_20", 0)) if rank <= 20 else 0

static func can_register_clan_arena(role: String, clan_diamonds: int) -> bool:
	return can_land_final_hit(role) and clan_diamonds >= int(get_rules()["event_trophy_rewards"]["Clan_Arena"]["reg_cost_clan_diamond"])

static func can_repair_trap(is_owner: bool, repairs_used: int, hours_since_trigger: float, diamonds: int) -> bool:
	var rules: Dictionary = get_rules()["trap_rules"]
	return is_owner and repairs_used >= 0 and repairs_used < int(rules["max_repairs"]) and is_finite(hours_since_trigger) and hours_since_trigger >= 0.0 and hours_since_trigger <= float(rules["repair_window_hours"]) and diamonds >= int(rules["repair_cost_diamonds"])

static func can_place_trap(location: String) -> bool:
	return location in get_rules()["trap_rules"]["placement"]

## null means combat capability unpublished; false means a published restriction.
static func siege_attack_permission(attacker_building: String, siege_name: String) -> Variant:
	if get_entity(attacker_building).get("section", "") != "buildings" or get_entity(siege_name).get("section", "") != "siege_units":
		return false
	# Only Balloon has a published attacker restriction. Other combat capability unknown.
	if siege_name == "Balloon":
		return attacker_building == get_rules()["siege_rules"]["balloon_attacker"]
	return null

static func _valid_state(state: Dictionary) -> bool:
	var value: Variant = state.get("royalty")
	if not (value is float or value is int) or not state.get("captured") is bool:
		return false
	return is_finite(float(value)) and float(value) >= 0.0 and float(value) <= float(get_rules()["main_building_royalty"]["max"]) and (state["captured"] == (float(value) == 0.0))
