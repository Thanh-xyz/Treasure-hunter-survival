extends Node
const Bridge = preload("res://sense/systems/combat/ths_encounter_drop_bridge.gd")
var checks := 0
var failures := 0

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)

func _ready() -> void:
	for pair: Array in [["town", "village"], ["greenwood", "meadow"], ["cinderwaste", "ash"], ["frostvale", "snow"]]:
		var context := Bridge.resolve_encounter_context(pair[0], "Turtle")
		_check(context.zone.zone_id == pair[1], "canonical zone")
		_check(context.entity.mob.card_id == 33, "mob name")
		_check(context.pvp_enabled == (pair[1] != "village"), "PK source")
		_check(context.danger_zone == (pair[1] in ["ash", "snow"]), "danger source")
		_check(context.boss_phase == null, "no invented mob phase")
	var boss := Bridge.resolve_encounter_context("snow", "Red Trex", 0.3)
	_check(boss.entity.major_boss.card_id == 121 and boss.entity.boss_card.id == 121, "alias resolves separate boss schemas")
	_check(boss.boss_phase == null and boss.source_status.boss_phase == "unpublished_on_wiki", "no legacy THS phases")
	for hp: float in [1.0, 0.7, 0.3, 0.0]:
		var phase := Bridge.resolve_encounter_context("meadow", "slime_king", hp)
		_check(phase.boss_phase.index == (0 if hp > 0.7 else (1 if hp > 0.3 else 2)), "inclusive legacy phase")
		_check(phase.source_status.boss_phase == "legacy_provisional", "legacy label")
	for hp: float in [-0.1, 1.1, INF, NAN]:
		var invalid := Bridge.resolve_encounter_context("meadow", "slime_king", hp)
		_check(invalid.boss_phase == null and invalid.source_status.boss_phase == "invalid_hp_ratio", "invalid ratio")
	var overlap := Bridge.resolve_encounter_context("meadow", 51)
	_check(overlap.entity.mob.card_id == 51 and overlap.entity.boss_card.id == 51, "overlap retained")
	var unknown := Bridge.resolve_encounter_context("invalid", "missing")
	_check(unknown.zone.is_empty() and unknown.entity.is_empty() and unknown.pvp_enabled == null and unknown.danger_zone == null, "unknown is not safe")
	for invalid: Variant in [null, true, -1, 1.5, INF, NAN, [], {}, "33", ""]:
		_check(not Bridge.resolve_encounter_drops(invalid).ok, "invalid ID")
	var turtle := Bridge.resolve_encounter_drops(33)
	_check(turtle.ok and turtle.candidates.size() == 2 and turtle.grants.is_empty(), "text candidates not grants")
	_check(turtle.candidates[0].probability == null and turtle.candidates[0].selected == null, "unpublished not zero")
	_check(turtle.box_candidates.is_empty() and turtle.box_link_status == "unpublished_on_wiki" and turtle.box_definition_count > 0, "do not join unrelated box IDs")
	var red := Bridge.resolve_encounter_drops("Red Trex")
	_check(red.candidates.size() == 6 and red.candidates[4].entitlement == "participate", "boss entitlement retained")
	var outcomes: Dictionary = {}
	for seed_value: int in range(1, 41):
		var wolf := Bridge.resolve_encounter_drops("White Wolf", seed_value)
		_check(JSON.stringify(wolf) == JSON.stringify(Bridge.resolve_encounter_drops(617, seed_value)), "byte-identical seeded alias replay")
		_check(wolf.candidates[2].probability == 0.3, "published White Wolf 30 percent")
		outcomes[wolf.candidates[2].selected] = true
	_check(outcomes.size() == 2, "local seeded RNG evaluates explicit chance")
	for pair: Array in [["village", 100, 0], ["meadow", 200, 0], ["ash", 300, 1], ["snow", 300, 1]]:
		var death := Bridge.resolve_player_death_outcome(pair[0], 1000, 0)
		_check(death.ok and death.gold_dropped == pair[1] and death.gold_remaining == 1000 - pair[1], "exact percentage settlement")
		_check(death.item_drop_count == pair[2] and death.includes_ingredients == (pair[2] == 1), "source item rule not equipped count clamp")
		_check(death.item_eligibility == "unspecified_in_source" and death.selected_item_slots == null, "no selected slot")
	var fractional := Bridge.resolve_player_death_outcome("ash", 1, 3)
	_check(is_equal_approx(fractional.gold_drop_amount, 0.3) and fractional.gold_dropped == null and fractional.gold_remaining == null, "no invented rounding")
	_check(Bridge.resolve_player_death_outcome("snow", 0).gold_dropped == 0, "zero gold")
	_check(Bridge.resolve_player_death_outcome("snow", 9223372036854775807).gold_dropped == null, "int64 remainder safe")
	_check(not Bridge.resolve_player_death_outcome("snow", -1).ok, "negative gold")
	_check(not Bridge.resolve_player_death_outcome("snow", 0, -1).ok, "negative items")
	_check(not Bridge.resolve_player_death_outcome("missing", 10).ok, "unknown death zone")
	var original := JSON.stringify(Bridge.resolve_encounter_context("snow", 121))
	boss.entity.major_boss.rewards.last_hit.clear()
	boss.entity.boss_card.stats.clear()
	_check(JSON.stringify(Bridge.resolve_encounter_context("snow", 121)) == original, "nested context detached")
	red.candidates.clear()
	_check(Bridge.resolve_encounter_drops(121).candidates.size() == 6, "drop detached")
	fractional.penalty.item_drop_count = 500
	_check(Bridge.resolve_player_death_outcome("ash", 1).penalty.item_drop_count == 1, "death detached")
	seed(9901)
	var expected := randi()
	seed(9901)
	Bridge.resolve_encounter_drops(617, 77)
	_check(randi() == expected, "global RNG unchanged")
	print("ThsEncounterDropBridgeTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
