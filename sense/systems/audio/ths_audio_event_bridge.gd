class_name ThsAudioEventBridge
extends RefCounted
## Stateless presentation adapter. Does not grant rewards or access autoloads.
## AudioService has no equip/guard/dig-specific sounds: existing cues below are
## intentional fallbacks, not new audio IDs or gameplay balance.
const Audio = preload("res://sense/globals/audio_service.gd")


static func resolve_cue_for_command(command: Dictionary, result: Dictionary) -> Dictionary:
	if not result.get("ok") is bool or result.get("ok") != true:
		return _resolution("", "command_failed")
	if result.get("reason") == "unchanged":
		return _resolution("", "unchanged")
	if result.get("reason") != "applied":
		return _resolution("", "mutation_not_confirmed")
	match command.get("type"):
		"equip_gear_card", "unequip_gear_slot", "equip_companions", "equip_appearance":
			return _resolution("upgrade", "equipment_changed")
		"activate_guard":
			return _resolution("upgrade", "guard_activated")
		"start_dig":
			return _resolution("attack", "dig_started")
		"tick_dig":
			# Raw runtime replies omit dig state. Callers may attach a detached
			# post-command summary as result.dig; never guess completion from dt.
			var dig: Variant = result.get("dig")
			if not dig is Dictionary:
				return _resolution("", "completion_context_required")
			if dig.get("completed") is bool and dig.get("completed") == true \
					and dig.get("channeling") is bool and dig.get("channeling") == false:
				return _resolution("loot_pickup", "dig_completed")
			return _resolution("", "dig_in_progress")
		"interrupt_dig":
			return _resolution("button_click", "dig_interrupted")
		"set_clan_selection":
			return _resolution("button_click", "clan_selection_changed")
		"record_arena_result":
			return _resolution("loot_pickup", "arena_result_recorded")
	return _resolution("", "unsupported_command")


static func resolve_cue_for_chest_receipt(receipt: Dictionary) -> Dictionary:
	var applied: Variant = receipt.get("applied")
	if applied is Dictionary:
		for currency in ["gold", "diamonds"]:
			var amount: Variant = applied.get(currency)
			if (amount is int or amount is float) and is_finite(float(amount)) and amount > 0:
				return _resolution("chest_open", "rewards_applied")
		var items: Variant = applied.get("items")
		if items is Array:
			for item: Variant in items:
				if item is Dictionary and not item.is_empty():
					return _resolution("chest_open", "rewards_applied")
	return _resolution("", "nothing_applied")


static func dispatch_sfx(audio_service: Object, resolution: Dictionary) -> Dictionary:
	if not resolution.get("should_play") is bool or resolution.get("should_play") != true:
		return _dispatch(false, "", "suppressed")
	var cue: Variant = resolution.get("cue_id")
	if not cue is String or not Audio.EVENT_SOUNDS.values().has(StringName(cue)):
		return _dispatch(false, "", "invalid_cue")
	if not is_instance_valid(audio_service):
		return _dispatch(false, cue, "audio_service_unavailable")
	if not audio_service.has_method("play_sound"):
		return _dispatch(false, cue, "unsupported_audio_service")
	var record: Variant = audio_service.call("play_sound", StringName(cue))
	if not record is Dictionary or record.is_empty():
		return _dispatch(false, cue, "dispatch_rejected")
	# Logical dispatch succeeds even when no licensed stream is registered.
	return _dispatch(true, cue, "dispatched")


## Optional convenience helper for AudioService's established event names only.
static func dispatch_sfx_for_event(audio_service: Object, event_name: String) -> Dictionary:
	var event_id := StringName(event_name)
	if not Audio.EVENT_SOUNDS.has(event_id):
		return _dispatch(false, "", "unsupported_event")
	return dispatch_sfx(audio_service, _resolution(str(Audio.EVENT_SOUNDS[event_id]), "event"))


static func _resolution(cue: String, reason: String) -> Dictionary:
	return {"should_play": not cue.is_empty(), "cue_id": cue, "reason": reason}


static func _dispatch(dispatched: bool, cue: String, reason: String) -> Dictionary:
	return {"dispatched": dispatched, "cue_id": cue, "reason": reason}
