extends Node
const Bridge = preload("res://sense/systems/final_war/ths_final_war_presentation_bridge.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
var checks := 0
var failures := 0

func _ready() -> void:
	var rules := War.get_rules()
	var overview := Bridge.get_final_war_overview()
	_check(overview.rules == rules, "all published rules and unknowns preserved")
	_check(overview.phase_count == 3 and overview.bracket_count == 2 and overview.tier_count == 2, "published phase and reward group counts")
	_check(overview.schedule_status == War.UNKNOWN and overview.event_calendar == null, "no invented dates")
	_check(overview.points_status == War.UNKNOWN and overview.reward_formula_status == War.UNKNOWN, "no invented points or reward formula")
	_check(overview.provenance == rules.provenance, "source provenance")
	var cards := Bridge.get_final_war_cards()
	_check(cards.size() == 10 and cards == Bridge.get_final_war_cards(), "complete deterministic sections")
	var by_id: Dictionary = {}
	for card: Dictionary in cards:
		_check(card.keys().size() == 6 and card.has_all(["id", "title", "subtitle", "icon_path", "details", "source_status"]), "card shape")
		_check(card.id is String and not card.id.is_empty() and not by_id.has(card.id), "unique stable ID")
		_check(card.title is String and not card.title.is_empty() and card.subtitle is String and not card.subtitle.is_empty(), "labels")
		_check(card.details is Array[String] and not card.details.is_empty(), "typed details")
		_check(card.source_status == "published_wiki", "honest source status")
		_check(card.icon_path.begins_with("res://") and card.icon_path.ends_with(".png") and FileAccess.file_exists(card.icon_path), "PNG on disk")
		_check(card.icon_path == Sprites.resolve_icon_path("fallback") or card.icon_path == Sprites.resolve_icon_path("ui_tab", "boss") or card.icon_path == Sprites.resolve_icon_path("currency", "clan_diamond"), "catalog icon only")
		by_id[card.id] = card
	for phase: Dictionary in rules.phases:
		var card: Dictionary = by_id["phase_" + str(phase.phase).to_snake_case()]
		_check(card.title == phase.phase and card.details == [phase.description], "exact phase text")
		_check(card.subtitle.contains(phase.time_window_utc) and card.subtitle.contains("UTC") and card.subtitle.contains("event calendar unpublished"), "windows not calendar dates")
	for tier: String in rules.rewards:
		var details: Array = by_id["rewards_" + tier].details
		_check(details.slice(2, details.size() - 1) == rules.rewards[tier], "exact reward IDs including suffixes")
		_check(details[-1] == "Random box contents and probabilities: unpublished on wiki.", "no invented box contents")
	_check(by_id.entry.details.has("NPC: " + rules.entry_requirements.npc) and by_id.entry.details.has("Ticket item: " + rules.entry_requirements.ticket_item), "source entry")
	_check(by_id.mechanics.details.has("Defender Clan Diamond budget: 200000") and by_id.mechanics.details.has("Maximum buildings: 20"), "source mechanics")
	_check(by_id.capture.details.has("Main Building HP recovery: 100%") and by_id.capture.details.has("Rebuild protection: 60 seconds"), "source capture")
	var icons := Bridge.verify_final_war_icons()
	_check(icons == {"ok": true, "total": cards.size(), "missing": []}, "verify all card icons")
	overview.rules.rewards.top_1.clear()
	overview.rules.phases[0].description = "changed"
	overview.provenance.clear()
	cards[0].details.clear()
	cards[1].title = "changed"
	cards.clear()
	icons.missing.append("changed")
	_check(Bridge.get_final_war_overview().rules == rules, "deep overview isolation")
	_check(Bridge.get_final_war_overview().provenance == rules.provenance, "provenance isolation")
	_check(Bridge.get_final_war_cards()[0].details.size() == 3 and Bridge.get_final_war_cards()[1].title == "How to Join", "deep card isolation")
	_check(Bridge.verify_final_war_icons().missing.is_empty() and War.get_rules() == rules, "verification and upstream isolation")
	print("ThsFinalWarPresentationBridgeTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)
