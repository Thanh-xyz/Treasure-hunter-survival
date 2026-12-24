extends Node
const Bridge = preload("res://sense/systems/audio/ths_audio_event_bridge.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Audio = preload("res://sense/globals/audio_service.gd")
var checks := 0
var failures := 0


func check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		print("FAIL: " + label)


func _ready() -> void:
	var expected := {"equip_gear_card": "upgrade", "unequip_gear_slot": "upgrade",
		"equip_companions": "upgrade", "equip_appearance": "upgrade", "activate_guard": "upgrade",
		"start_dig": "attack", "tick_dig": "loot_pickup", "interrupt_dig": "button_click",
		"set_clan_selection": "button_click", "record_arena_result": "loot_pickup"}
	var audio := Audio.new()
	audio.playback_enabled = false
	for kind: String in expected:
		var command := {"type": kind, "nested": {"untouched": []}}
		var result := {"ok": true, "reason": "applied", "revision": 1,
			"dig": {"completed": true, "channeling": false}}
		var before := [command.duplicate(true), result.duplicate(true)]
		var resolved := Bridge.resolve_cue_for_command(command, result)
		check(resolved.should_play and resolved.cue_id == expected[kind], "happy " + kind)
		check(Bridge.dispatch_sfx(audio, resolved).dispatched, "recognized by real AudioService " + kind)
		check(command == before[0] and result == before[1], "inputs untouched " + kind)
		resolved.cue_id = "tampered"
		check(Bridge.resolve_cue_for_command(command, result).cue_id == expected[kind], "detached " + kind)
		for failed in [{"ok": false}, {}, {"ok": 1}]:
			check(Bridge.resolve_cue_for_command(command, failed) == {
				"should_play": false, "cue_id": "", "reason": "command_failed"}, "failure " + kind)
		check(not Bridge.resolve_cue_for_command(command, {"ok": true, "reason": "unchanged"}).should_play, "noop " + kind)
	check(not Bridge.resolve_cue_for_command({"type": "tick_guard"}, {"ok": true, "reason": "applied"}).should_play, "silent guard tick")
	check(not Bridge.resolve_cue_for_command({}, {"ok": true, "reason": "applied"}).should_play, "unknown command")
	check(not Bridge.resolve_cue_for_command({"type": "start_dig"}, {"ok": true}).should_play, "unconfirmed mutation")
	_test_runtime_dig()
	for applied in [{"gold": 1}, {"diamonds": 1}, {"items": [{"card_id": 1}]}]:
		var receipt := {"applied": applied, "unsupported": [{"count": 99}]}
		var before := receipt.duplicate(true)
		check(Bridge.resolve_cue_for_chest_receipt(receipt).cue_id == "chest_open", "applied receipt")
		check(receipt == before, "receipt immutable")
	for receipt in [{}, {"gold": 100}, {"applied": []}, {"unapplied": [{"gold": 1}]},
		{"applied": {"gold": 0, "diamonds": -1, "items": []}},
		{"applied": {"gold": NAN, "diamonds": INF, "items": [null, {}, 1]}},
		{"applied": {"gold": true, "diamonds": "10"}}]:
		check(not Bridge.resolve_cue_for_chest_receipt(receipt).should_play, "empty or malformed receipt")
	var resolution := {"should_play": true, "cue_id": "upgrade"}
	check(not Bridge.dispatch_sfx(null, resolution).dispatched, "null service safe")
	var object := RefCounted.new()
	check(Bridge.dispatch_sfx(object, resolution).reason == "unsupported_audio_service", "wrong service safe")
	check(not Bridge.dispatch_sfx(audio, {"should_play": true, "cue_id": "invented"}).dispatched, "invalid cue safe")
	var count := audio.get_dispatch_history().size()
	for suppressed in [{}, {"should_play": false, "cue_id": "upgrade"}, {"should_play": 1, "cue_id": "upgrade"}]:
		check(not Bridge.dispatch_sfx(audio, suppressed).dispatched, "suppressed resolution")
	check(audio.get_dispatch_history().size() == count, "suppressed means no calls")
	check(Bridge.dispatch_sfx_for_event(audio, "chest_opened").cue_id == "chest_open", "event alias")
	check(not Bridge.dispatch_sfx_for_event(audio, "unknown").dispatched, "unknown event safe")
	check(not Bridge.dispatch_sfx_for_event(null, "hit").dispatched, "null event helper")
	var global_audio := get_node_or_null("/root/ThsAudioService") as Audio
	check(global_audio != null, "real autoload exists")
	if global_audio != null:
		var playback := global_audio.playback_enabled
		global_audio.playback_enabled = false
		global_audio.clear_dispatch_history()
		var dispatched := Bridge.dispatch_sfx(global_audio, resolution)
		check(dispatched.dispatched and dispatched.cue_id == "upgrade", "real autoload logical dispatch")
		var history := global_audio.get_dispatch_history()
		check(history.size() == 1 and history[0].sound_id == &"upgrade" and not history[0].played, "headless logical record")
		dispatched.cue_id = "tampered"
		check(resolution.cue_id == "upgrade" and global_audio.get_dispatch_history()[0].sound_id == &"upgrade", "dispatch detached")
		global_audio.clear_dispatch_history()
		global_audio.playback_enabled = playback
	check(SaveService.SAVE_VERSION == 8 and LanSession.PROTOCOL_VERSION == 8, "save and protocol unchanged")
	audio.free()
	print("ThsAudioEventBridgeTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)


func _test_runtime_dig() -> void:
	var runtime := Runtime.new()
	# Existing runtime-suite zone with a test-only custom channel duration.
	var start := {"type": "start_dig", "zone_id": "greenwood", "duration_sec": 2.0}
	check(Bridge.resolve_cue_for_command(start, runtime.dispatch_command(start)).cue_id == "attack", "real start outcome")
	check(runtime.get_state_summary().dig.channeling, "real runtime dig starts")
	var tick := {"type": "tick_dig", "delta_sec": 1.0}
	var result := runtime.dispatch_command(tick)
	check(Bridge.resolve_cue_for_command(tick, result).reason == "completion_context_required", "raw reply cannot imply completion")
	result.dig = runtime.get_state_summary().dig
	check(not Bridge.resolve_cue_for_command(tick, result).should_play, "partial tick silent")
	result = runtime.dispatch_command(tick)
	result.dig = runtime.get_state_summary().dig
	check(Bridge.resolve_cue_for_command(tick, result).cue_id == "loot_pickup", "completion from detached post-state")
	result = runtime.dispatch_command(tick)
	result.dig = runtime.get_state_summary().dig
	check(not Bridge.resolve_cue_for_command(tick, result).should_play, "completed replay silent")
