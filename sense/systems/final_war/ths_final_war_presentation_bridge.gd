extends RefCounted
class_name ThsFinalWarPresentationBridge
## Read-only presentation, not event activation, admission, ranking or reward grants.
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")

## Brackets/tiers count published reward groups, NOT a faction/participant count.
## UTC windows are published time-of-day rules, never a scheduled event date.
static func get_final_war_overview() -> Dictionary:
	var rules := War.get_rules()
	return {"title": "Final War", "rules": rules.duplicate(true),
		"phase_count": rules.phases.size(), "bracket_count": rules.rewards.size(),
		"tier_count": rules.rewards.size(), "schedule_status": War.UNKNOWN,
		"event_calendar": null, "points_status": War.UNKNOWN,
		"reward_formula_status": War.UNKNOWN, "provenance": rules.provenance.duplicate(true)}

static func get_final_war_cards() -> Array[Dictionary]:
	var rules := War.get_rules()
	var cards: Array[Dictionary] = []
	cards.append(_card("overview", "Final War", "Published rules, not a live event schedule",
		["Event calendar: unpublished on wiki.", "Points and reward formulas: unpublished on wiki.",
		"Section icons are presentation markers, not reward artwork."], "ui_tab", "boss"))
	var entry: Dictionary = rules.entry_requirements
	cards.append(_card("entry", "How to Join", "Published entry prerequisites",
		["NPC: " + entry.npc, "Ticket item: " + entry.ticket_item, entry.server_switch_warning,
		"Ticket quantity and minimum level: unpublished on wiki."]))
	var mechanics: Dictionary = rules.mechanics
	cards.append(_card("mechanics", "Gameplay / Mechanics", "Published defender rules",
		["Maximum buildings: %d" % mechanics.max_buildings_allowed,
		"Defender Clan Diamond budget: %d" % mechanics.defender_clan_diamond_budget,
		"Starting Main Building level: %d" % mechanics.defender_starting_village_main_level,
		mechanics.equipment_handling, "Building costs and stats: unpublished on wiki."], "currency", "clan_diamond"))
	for phase: Dictionary in rules.phases:
		cards.append(_card("phase_" + str(phase.phase).to_snake_case(), phase.phase,
			phase.time_window_utc + " UTC • event calendar unpublished on wiki", [str(phase.description)]))
	var capture: Dictionary = rules.fortress_capture_and_brawl
	cards.append(_card("capture", "Brawl & Fortress Capture", "Published capture rules",
		[capture.brawl_mode, "Main Building HP recovery: %d%%" % capture.capture_hp_recovery_pct,
		"Rebuild protection: %d seconds" % capture.rebuild_protection_seconds,
		"Previous Defender is eliminated and cannot recapture; ownership can change repeatedly."]))
	cards.append(_card("victory", "Victory Conditions", "Published ownership rules",
		[rules.victory_conditions.champion_rule, "All other factions tie for " + rules.victory_conditions.runner_up + "."]))
	for tier: String in ["top_1", "top_2_12"]:
		var details: Array[String] = ["Every member of a ranked Clan; Final War servers only.",
			"Published reward IDs (amounts only where explicitly suffixed):"]
		for reward: String in rules.rewards[tier]:
			details.append(reward)
		details.append("Random box contents and probabilities: unpublished on wiki.")
		cards.append(_card("rewards_" + tier, "Top 1" if tier == "top_1" else "Top 2–12",
			"Published Clan ranking rewards • not a grant", details))
	return cards.duplicate(true)

static func verify_final_war_icons() -> Dictionary:
	var missing: Array[String] = []
	var cards := get_final_war_cards()
	for card: Dictionary in cards:
		var path: String = card.icon_path
		if not path.begins_with("res://") or not path.ends_with(".png") or not FileAccess.file_exists(path):
			missing.append(path)
	return {"ok": missing.is_empty(), "total": cards.size(), "missing": missing}

static func _card(id: String, title: String, subtitle: String, details: Array[String], category: String = "fallback", icon: String = "") -> Dictionary:
	return {"id": id, "title": title, "subtitle": subtitle,
		"icon_path": Sprites.resolve_icon_path(category, icon),
		"details": details.duplicate(true), "source_status": "published_wiki"}
