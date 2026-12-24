extends Node
const Service = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
const Gear = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const Enums = preload("res://sense/globals/ths_enums.gd")
var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	for card: Dictionary in Gear.get_all_cards():
		var slot := Service.resolve_slot_for_card(card)
		var valid := Gear.validate_card_slot(card.id, card.equipment_type)
		check(not slot.is_empty() == valid, "all catalog slots fail closed")
		if valid:
			check(Enums.EquipmentType[slot.to_upper()] == card.equipment_type, "canonical enum name")
			check(Service.resolve_slot_for_card({"id": card.id, "equipmentType": card.equipment_type}) == slot, "camelCase source")
			check(Service.equip_card({}, {"id": card.id}).stats_after.stats.is_empty(), "no inferred unrolled stats")
	_transactions()
	_invalid()
	print("ThsGearTransaction: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _transactions() -> void:
	# Synthetic rolled fixtures are arithmetic examples, not balance claims.
	var a := {"id": 1, "rolled_stats": {0: 20.5, 1: 8}, "metadata": {"tags": ["a"]}}
	var b := {"card_id": 2, "rolled_stats": {"0": 30.75, "5": -2}}
	var loadout := {"hair": a, "helmet": {"id": 16, "rolled_stats": {0: 4, 5: 1}}}
	var original := loadout.duplicate(true)
	var original_b := b.duplicate(true)
	var result := Service.equip_card(loadout, b)
	check(result.ok and result.reason == "" and result.slot == "hair", "atomic replace")
	check(result.returned_card == a and result.equipped_card == b, "swap returns displaced instance")
	check(result.stats_before == {"stats": {0: 24.5, 1: 8, 5: 1}, "stat_types": [0, 1, 5]}, "exact sum sorted stat keys")
	check(result.stats_after.stats == {0: 34.75, 5: -1}, "post-swap total")
	check(result.stat_deltas.stats == {0: 10.25, 1: -8, 5: -2}, "new removed overlapping deltas")
	check(Service.compare_cards(a, b) == result.stat_deltas, "tooltip equals transaction delta")
	check(Service.compute_loadout_stats({"helmet": loadout.helmet, "hair": a}) == result.stats_before, "slot insertion independent")
	var removed := Service.unequip_slot(result.loadout, "hair")
	check(removed.ok and removed.returned_card == b and removed.loadout == {"helmet": loadout.helmet}, "unequip exact instance")
	check(removed.stat_deltas.stats == {0: -30.75, 5: 2}, "unequip deltas")
	check(Service.equip_card({}, a).returned_card == null, "empty slot returns null")
	check(Service.unequip_slot({"hair": a}, "hair").stats_after == {"stats": {}, "stat_types": []}, "last removal empty summary")
	check(Service.compare_cards({}, a).stats == {0: 20.5, 1: 8}, "empty baseline")
	check(Service.compare_cards(a, {}).stats == {0: -20.5, 1: -8}, "empty candidate")
	check(Service.compare_cards(a, a).stats == {0: 0.0, 1: 0}, "identical zero deltas")
	result.returned_card.metadata.tags.clear()
	result.equipped_card.rolled_stats.clear()
	result.loadout.hair.rolled_stats.clear()
	result.stats_after.stats.clear()
	result.stats_before.stats.clear()
	check(loadout == original and b == original_b, "nested outputs detached")
	check(not result.stat_deltas.stats.is_empty(), "result fields detached independently")
	var large: int = 9007199254740993
	check(Service.compute_loadout_stats({"hair": {"id": 1, "rolled_stats": {0: large}}}).stats[0] == large, "integer precision beyond float mantissa")
	check(Service.compare_cards({"id": 1, "rolled_stats": {0: large}}, {"id": 2, "rolled_stats": {0: large + 1}}).stats[0] == 1, "exact large integer subtraction")

func _invalid() -> void:
	var good := {"hair": {"id": 1, "rolled_stats": {0: 1}}}
	for bad: Dictionary in [{}, {"id": -1}, {"id": true}, {"id": "1"}, {"id": NAN}, {"id": 1.5}, {"id": 9999999}, {"id": 32}, {"id": 1, "card_id": 2}, {"id": 1, "equipmentType": 2}, {"id": 1, "rolled_stats": []}]:
		var result := Service.equip_card(good, bad)
		check(not result.ok and result.loadout == good and result.returned_card == null, "invalid instance atomic rollback")
		check(Service.compare_cards({}, bad).is_empty() or bad.is_empty(), "invalid comparison")
	for rolls: Dictionary in [{0: true}, {0: "20"}, {0: NAN}, {0: INF}, {0: -INF}, {"health": 2}, {"01": 2}, {-1: 2}, {0: 1, "0": 2}, {0.5: 1}, {0: {"value": 1}}]:
		var bad := {"id": 1, "rolled_stats": rolls}
		check(not Service.equip_card(good, bad).ok, "malformed rolls rejected")
		check(Service.compute_loadout_stats({"hair": bad}).is_empty(), "malformed aggregate rejected")
	for bad: Dictionary in [{"helmet": {"id": 1}}, {0: {"id": 1}}, {"unknown": {"id": 1}}, {"hair": 1}, {"hair": {"id": 1}, "helmet": {"id": -1}}]:
		check(Service.compute_loadout_stats(bad).is_empty(), "whole malformed loadout rejected")
		check(not Service.equip_card(bad, {"id": 1}).ok and not Service.unequip_slot(bad, "hair").ok, "malformed loadout blocks transactions")
	var rejected := Service.equip_card(good, {})
	rejected.loadout.hair.rolled_stats.clear()
	check(good.hair.rolled_stats == {0: 1}, "rollback detached")
	check(not Service.unequip_slot(good, "helmet").ok and not Service.unequip_slot(good, "HAIR").ok, "missing/noncanonical slot")
	check(Service.compare_cards({"id": 1}, {"id": 16}).is_empty(), "cross-slot rejected")
	check(not Service.equip_card({"hair": {"id": 1, "rolled_stats": {0: 1e308}}}, {"id": 16, "rolled_stats": {0: 1e308}}).ok, "overflow atomic rollback")
	check(not Service.equip_card({"hair": {"id": 1, "rolled_stats": {0: 9223372036854775807}}}, {"id": 16, "rolled_stats": {0: 1}}).ok, "integer overflow atomic rollback")
	check(Service.compare_cards({"id": 1, "rolled_stats": {0: -9223372036854775807 - 1}}, {}).is_empty(), "integer delta overflow rejected")
