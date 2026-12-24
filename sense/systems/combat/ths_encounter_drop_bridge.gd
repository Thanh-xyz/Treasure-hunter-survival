class_name ThsEncounterDropBridge
extends RefCounted
## Pure evaluation only: no reward grants, inventory selection or state writes.
const Combat = preload("res://sense/systems/combat/ths_combat_drop_service.gd")
const Rules = preload("res://sense/systems/combat/ths_status_combat_rules_service.gd")
const World = preload("res://sense/systems/world/ths_world_progression_service.gd")
const Economy = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")


## Keep mob, major-boss and combat-card schemas separate, including overlapping
## Camp Fire IDs. Numeric strings are names, never coerced to card IDs.
static func _entity(entity_id: Variant) -> Dictionary:
	var mob: Dictionary
	var major: Dictionary
	var card: Dictionary
	if entity_id is String:
		mob = Combat.get_mob(entity_id)
		major = Combat.get_major_boss(entity_id)
		card = Combat.get_boss_card(entity_id)
	else:
		mob = Combat.get_mob_by_card_id(entity_id)
		major = Combat.get_major_boss_by_card_id(entity_id)
		card = Combat.get_boss_card_by_card_id(entity_id)
	var boss_id: Variant = card.get("id", major.get("card_id", entity_id))
	var boss := Rules.get_boss_definition(boss_id)
	if mob.is_empty() and major.is_empty() and card.is_empty() and boss.is_empty():
		return {}
	return {"mob": mob, "major_boss": major, "boss_card": card,
		"boss_definition": boss, "boss_id": boss_id}


static func resolve_encounter_context(zone_id: String, entity_id: Variant, hp_ratio: float = 1.0) -> Dictionary:
	var penalty := World.get_death_penalty(zone_id)
	var zone: Dictionary = {}
	if not penalty.is_empty():
		var world := World.get_overworld()
		zone = {"zone_id": penalty.zone_id, "source": World.WORLD_PATH,
			"ring": null, "village_half": world.get("village_half")}
		for ring: Array in world.get("rings", []):
			if ring[0] == penalty.zone_id:
				zone.ring = ring.duplicate(true)
	var entity := _entity(entity_id)
	var phase: Dictionary = {}
	if not entity.is_empty():
		phase = Rules.resolve_boss_phase(entity.boss_id, hp_ratio)
	var phase_status := "unpublished_on_wiki"
	if not is_finite(hp_ratio) or hp_ratio < 0.0 or hp_ratio > 1.0:
		phase_status = "invalid_hp_ratio"
	elif not phase.is_empty():
		phase_status = "legacy_provisional" if phase._metadata.provisional else "published"
	return {"zone": zone, "entity": entity, "boss_phase": phase if not phase.is_empty() else null,
		"pvp_enabled": penalty.get("pk_enabled"), "danger_zone": penalty.get("danger_zone"),
		"source_status": {"zone": "resolved" if not zone.is_empty() else "unknown_zone",
			"entity": "resolved" if not entity.is_empty() else "unknown_entity",
			"boss_phase": phase_status, "rules": Rules.get_source_metadata()}}.duplicate(true)


## Reward text is a candidate, NOT a guaranteed grant or a box-ID association.
## Only the explicit '% receive' clause publishes an occurrence probability.
## Other slash-separated text and boss entitlement groups remain verbatim.
static func resolve_encounter_drops(entity_id: Variant, rng_seed: int = 1) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = rng_seed
	var entity := _entity(entity_id)
	var candidates: Array = []
	if not entity.is_empty():
		var description: String = entity.mob.get("reward_description", "")
		if not description.is_empty():
			var clause := RegEx.new()
			clause.compile("([0-9]+(?:\\.[0-9]+)?)% receive (.+)$")
			for text: String in description.split("/"):
				var match_clause := clause.search(text.strip_edges())
				var probability: Variant = null
				var selected: Variant = null
				if match_clause != null:
					var percent := float(match_clause.get_string(1))
					if percent >= 0.0 and percent <= 100.0:
						probability = percent / 100.0
						selected = rng.randf() < probability
				candidates.append({"description": text.strip_edges(), "entitlement": "unspecified_in_source",
					"probability": probability, "selected": selected,
					"source_status": "published_probability" if probability != null else "unpublished_drop_rates"})
		var rewards: Dictionary = entity.major_boss.get("rewards", {})
		for group: String in rewards:
			for text: String in rewards[group]:
				candidates.append({"description": text, "entitlement": group,
					"probability": null, "selected": null, "source_status": "unpublished_drop_rates"})
	# The box catalog publishes pack chances but NO mob/boss -> box relation.
	# Neither equal numeric IDs nor similar names establish that relationship.
	var box_count := Economy.get_all_boxes().size()
	return {"ok": not entity.is_empty(), "rng_seed": rng_seed, "candidates": candidates,
		"box_candidates": [], "grants": [], "unpublished_drop_rates": true,
		"source_status": "unpublished_on_wiki" if not entity.is_empty() else "unknown_entity",
		"box_link_status": "unpublished_on_wiki", "box_definition_count": box_count,
		"item_eligibility": "unspecified_in_source"}.duplicate(true)


## Dialog 10 gives percentages, not integer rounding or slot eligibility.
## gold_drop_amount is the mathematical percentage. Integer settlement is null
## when rounding would be required; this bridge must not pick a rounding policy.
## equipped_item_count is context only: ingredients may also be eligible.
static func resolve_player_death_outcome(zone_id: String, current_gold: int, equipped_item_count: int = 0) -> Dictionary:
	if current_gold < 0 or equipped_item_count < 0:
		return {"ok": false, "error": "negative_gold_or_item_count"}
	var penalty := World.get_death_penalty(zone_id)
	if penalty.is_empty():
		return {"ok": false, "error": "unknown_zone"}
	# Source rates are whole percentages. Quotient/remainder avoids int64 overflow
	# and float precision loss in deciding whether integer settlement is exact.
	var percent := roundi(float(penalty.gold_drop_rate) * 100.0)
	@warning_ignore("integer_division")
	var whole := (current_gold / 100) * percent
	var remainder := (current_gold % 100) * percent
	@warning_ignore("integer_division")
	var integral := whole + remainder / 100
	var exact := remainder % 100 == 0
	return {"ok": true, "zone_id": penalty.zone_id, "penalty": penalty,
		"current_gold": current_gold, "equipped_item_count": equipped_item_count,
		"gold_drop_rate": penalty.gold_drop_rate,
		"gold_drop_amount": float(whole) + float(remainder) / 100.0,
		"gold_dropped": integral if exact else null,
		"gold_remaining": current_gold - integral if exact else null,
		"gold_rounding": "unspecified_in_source",
		"item_drop_count": penalty.item_drop_count, "includes_ingredients": penalty.includes_ingredients,
		"item_eligibility": "unspecified_in_source", "selected_item_slots": null,
		"source_status": "config_verified", "source": penalty.source}.duplicate(true)
