extends Node

const Service = preload("res://sense/globals/audio_service.gd")
signal chest_opened(box_id: int, position: Vector2)
signal player_died
var _failures := 0
var _checks := 0
var _signals := 0


func _ready() -> void:
	var audio := Service.new()
	add_child(audio)
	_test_autoload(audio)
	audio.playback_enabled = false
	audio.sound_dispatched.connect(func(_event: Dictionary): _signals += 1)
	_check(audio.register_sound(&"theme", &"bgm", "res://missing/theme.ogg"), "register logical BGM")
	_check(not audio.register_sound(&"bad", &"invalid"), "reject invalid channel")
	_check(not audio.set_channel_volume(&"invalid", 1.0), "invalid volume channel")
	_check(not audio.set_channel_muted(&"invalid", true), "invalid mute channel")
	_check(not audio.set_channel_bus(&"invalid", &"Master"), "invalid bus channel")
	_check(audio.get_channel_state(&"invalid").is_empty(), "invalid state")
	AudioServer.add_bus()
	var bus_index := AudioServer.bus_count - 1
	AudioServer.set_bus_name(bus_index, "T017_Test")
	audio.set_channel_bus(&"bgm", &"T017_Test")
	_check(audio.play_sound(&"theme")["bus"] == &"T017_Test", "configured bus routing")
	audio.set_channel_bus(&"bgm", &"NoSuchBus")
	_check(audio.play_sound(&"theme")["bus"] == &"Master", "missing bus fallback")
	AudioServer.remove_bus(bus_index)
	for channel: StringName in Service.CHANNELS:
		audio.set_channel_volume(channel, -2.0)
		_check(audio.get_channel_state(channel)["volume"] == 0.0, "clamp low")
		audio.set_channel_volume(channel, 2.0)
		_check(audio.get_channel_state(channel)["volume"] == 1.0, "clamp high")
		audio.set_channel_volume(channel, NAN)
		_check(audio.get_channel_state(channel)["volume"] == 0.0, "NaN silent")
		audio.set_channel_volume(channel, INF)
		_check(audio.get_channel_state(channel)["volume"] == 0.0, "infinity silent")
		audio.set_channel_volume(channel, 0.5)
		audio.set_channel_muted(channel, true)
		_check(audio.get_channel_state(channel)["volume_db"] == Service.SILENCE_DB, "mute silent")
		audio.set_channel_muted(channel, false)
		_check(is_equal_approx(audio.get_channel_state(channel)["volume_db"], linear_to_db(0.5)), "unmute preserves gain")
	_check(Service.volume_to_db(0.0) == -80.0 and Service.volume_to_db(1.0) == 0.0, "finite dB endpoints")
	for event_id: StringName in Service.EVENT_SOUNDS:
		var record := audio.dispatch_event(event_id)
		_check(record["sound_id"] == Service.EVENT_SOUNDS[event_id] and record["event_id"] == event_id, "event mapping %s" % event_id)
		_check(record["asset_missing"] and not record["played"], "silent missing asset")
	_check(audio.dispatch_event(&"unknown").is_empty() and audio.play_sound(&"unknown").is_empty(), "unknown IDs no-op")
	_check(audio.dispatch_event(&"button_click")["channel"] == &"ui", "UI routing")
	_check(audio.dispatch_event(&"attack")["channel"] == &"sfx", "SFX routing")
	var expected := {&"attack": &"attack", &"hit": &"hit", &"loot_pickup": &"loot_pickup",
		&"chest_opened": &"chest_open", &"level_up": &"level_up", &"equipment_upgraded": &"upgrade",
		&"button_click": &"button_click", &"boss_spawned": &"boss_spawn",
		&"player_died": &"death", &"player_respawned": &"respawn"}
	for event_id: StringName in expected:
		_check(audio.dispatch_event(event_id)["sound_id"] == expected[event_id], "required mapping %s" % event_id)
	audio.playback_enabled = true
	_check(audio.play_sound(&"theme")["asset_missing"], "missing disk asset safe with playback enabled")
	audio.clear_dispatch_history()
	audio.connect_game_events(self)
	audio.connect_game_events(self)
	chest_opened.emit(1, Vector2.ZERO)
	player_died.emit()
	_check(audio.get_dispatch_history().size() == 2, "idempotent hooks, zero/multiple arguments")
	audio.disconnect_game_events()
	player_died.emit()
	_check(audio.get_dispatch_history().size() == 2, "disconnect hooks")
	var copy := audio.get_dispatch_history()
	copy[0]["sound_id"] = &"changed"
	_check(audio.get_dispatch_history()[0]["sound_id"] == &"chest_open", "history defensive copy")
	for index in range(140):
		audio.dispatch_event(&"attack")
	_check(audio.get_dispatch_history().size() == 128, "bounded history")
	_check(_signals > 140, "logical dispatch signal")
	var stream := AudioStreamGenerator.new()
	_check(ResourceSaver.save(stream, "user://t017_test.tres") == OK, "save isolated stream")
	audio.register_sound(&"theme", &"bgm", "user://t017_test.tres")
	_check(audio.play_sound(&"theme")["played"], "existing stream plays")
	var player := audio.get_child(0) as AudioStreamPlayer
	_check(player != null and player.bus == &"Master", "physical player bus fallback")
	audio.set_channel_muted(&"bgm", true)
	_check(player.stream_paused, "mute pauses actual player")
	audio.set_channel_muted(&"bgm", false)
	_check(not player.stream_paused, "unmute resumes actual player")
	audio.set_channel_volume(&"bgm", 0.0)
	_check(player.stream_paused, "zero volume is absolute silence")
	audio.stop_channel(&"bgm")
	_check(not player.playing, "channel stop")
	audio.queue_free()
	await get_tree().process_frame
	print("AudioServiceTests: %d checks, %d failures" % [_checks, _failures])
	get_tree().quit(0 if _failures == 0 else 1)


func _test_autoload(standalone: Service) -> void:
	var global_audio := get_node_or_null("/root/ThsAudioService") as Service
	_check(global_audio != null, "ThsAudioService autoload exists and is AudioService")
	_check(SaveService.SAVE_VERSION == 8, "save version remains 8")
	_check(LanSession.PROTOCOL_VERSION == 8, "protocol version remains 8")
	if global_audio == null:
		return
	# Even a standalone instance bearing the autoload name must not auto-bind.
	standalone.name = "ThsAudioService"
	standalone.request_ready()
	remove_child(standalone)
	add_child(standalone)
	global_audio.clear_dispatch_history()
	standalone.clear_dispatch_history()
	GameEvent.chest_opened.emit(1, Vector2.ZERO)
	GameEvent.player_died.emit()
	var history := global_audio.get_dispatch_history()
	_check(history.size() == 2, "autoload binds supported GameEvent signals exactly once")
	if history.size() == 2:
		_check(history[0]["event_id"] == &"chest_opened" and history[0]["sound_id"] == &"chest_open", "global chest sound mapping")
		_check(history[1]["event_id"] == &"player_died" and history[1]["sound_id"] == &"death", "global death sound mapping")
		_check(history[0]["asset_missing"] and not history[0]["played"], "autoload missing audio assets safe with default playback")
	_check(standalone.get_dispatch_history().is_empty(), "standalone instance remains isolated from GameEvent")
	global_audio.clear_dispatch_history()


func _check(condition: bool, label: String) -> void:
	_checks += 1
	if not condition:
		_failures += 1
		push_error("FAIL: " + label)
