extends RefCounted
class_name ThsFinalWarService
## Pure Final War rules: no clocks, saves, RPCs, RNG or inventory grants.
## Host/caller supplies event activation and commits any effects exactly once.

const Content = preload("res://sense/globals/ths_content_database.gd")
const UNKNOWN := "unpublished_on_wiki"

static func get_rules() -> Dictionary:
	var rules := Content.get_final_war_data()
	# Wiki-only constraints, without inventing ticket costs or calendar cadence.
	rules["reward_eligibility"] = {"final_war_server_only": true, "every_ranked_clan_member": true}
	rules["capture_rules"] = {"previous_defender_eliminated": true, "eliminated_cannot_recapture": true,
		"captor": "last_hit_faction", "ownership_can_change_repeatedly": true}
	rules["unpublished"] = {"status": UNKNOWN, "event_calendar": null, "ticket_quantity": null,
		"minimum_level": null, "building_costs": null, "building_stats": null,
		"random_box_contents": null, "random_box_probabilities": null}
	return rules

## UTC minute resolution. At the overlapping 19:00 endpoint Siege takes over.
## This is a time-of-day resolver, NOT proof that an event is scheduled today.
## Returns published phase name, "inactive" before preparation, or "invalid".
static func resolve_phase(utc_hour: int, utc_minute: int) -> String:
	if utc_hour < 0 or utc_hour > 23 or utc_minute < 0 or utc_minute > 59:
		return "invalid"
	var phases: Array = get_rules()["phases"]
	var minute := utc_hour * 60 + utc_minute
	for i in range(phases.size() - 1, -1, -1):
		var row: Dictionary = phases[i]
		var window: PackedStringArray = row["time_window_utc"].split("–")
		var start := _minute(window[0])
		var end := _minute(window[1])
		if minute >= start and minute <= end:
			return row["phase"]
	return "inactive"

## Checks only published entry prerequisites. Possession is not a ticket debit;
## quantity and additional admission restrictions are unpublished.
static func can_enter(npc: String, ticket_item: String, has_ticket: bool) -> bool:
	var entry: Dictionary = get_rules()["entry_requirements"]
	return npc == entry["npc"] and ticket_item == entry["ticket_item"] and has_ticket

## Caller supplies a verified cost; this guard does NOT invent a building price.
static func can_spend_defender_budget(spent: int, cost: int, is_defender: bool) -> bool:
	var budget := int(get_rules()["mechanics"]["defender_clan_diamond_budget"])
	return is_defender and spent >= 0 and cost >= 0 and spent <= budget and cost <= budget - spent

static func can_add_buildings(current: int, additional: int = 1) -> bool:
	var cap := int(get_rules()["mechanics"]["max_buildings_allowed"])
	return current >= 0 and additional >= 0 and current <= cap and additional <= cap - current

## During Siege, a destroyed defense cannot be rebuilt, except the explicitly
## published post-capture rebuild protection. Calendar/ownership is caller-owned.
static func can_rebuild_defense(phase: String, destroyed_in_siege: bool,
		is_defender: bool, seconds_since_capture: float = -1.0) -> bool:
	if not is_defender or not is_finite(seconds_since_capture) or seconds_since_capture < -1.0:
		return false
	if phase == "Preparation":
		return true
	if phase != "Siege":
		return false
	var protection := float(get_rules()["fortress_capture_and_brawl"]["rebuild_protection_seconds"])
	return not destroyed_in_siege or (seconds_since_capture >= 0.0 and seconds_since_capture < protection)

## Published capture effects, not an HP/damage simulation. Eliminated factions
## cannot recapture. Inputs and global state are never changed.
static func capture_fortress(previous_defender: String, last_hit_faction: String,
		eliminated: Array, phase: String) -> Dictionary:
	if phase != "Siege" or previous_defender.is_empty() or last_hit_faction.is_empty() or previous_defender == last_hit_faction or previous_defender in eliminated or last_hit_faction in eliminated:
		return {"ok": false, "reason": "capture_guard"}
	var removed := eliminated.duplicate(true)
	removed.append(previous_defender)
	var capture: Dictionary = get_rules()["fortress_capture_and_brawl"]
	return {"ok": true, "defender": last_hit_faction, "eliminated": removed,
		"main_building_hp_recovery_pct": int(capture["capture_hp_recovery_pct"]),
		"rebuild_protection_seconds": int(capture["rebuild_protection_seconds"])}

## No invented tie-breaking: the end owner wins; every other faction ties second.
static func final_rank(faction: String, end_owner: String) -> Variant:
	if faction.is_empty() or end_owner.is_empty():
		return null
	return 1 if faction == end_owner else 2

static func can_receive_rewards(rank: int, is_clan_member: bool, is_final_war_server: bool) -> bool:
	return rank >= 1 and rank <= 12 and is_clan_member and is_final_war_server

## Exact source icon/item IDs including published _xN suffixes; no random draws
## or inferred quantities for unsuffixed icons. UI must not grant these directly.
static func get_rewards(rank: int) -> Array:
	if rank < 1 or rank > 12:
		return []
	return get_rules()["rewards"]["top_1" if rank == 1 else "top_2_12"].duplicate(true)

static func _minute(text: String) -> int:
	var parts := text.strip_edges().split(":")
	return int(parts[0]) * 60 + int(parts[1])
