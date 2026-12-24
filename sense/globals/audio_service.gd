class_name AudioService
extends Node
## Local presentation only; no save state. Only ThsAudioService auto-binds GameEvent.
## Default paths are intentionally empty until licensed sounds are supplied.

signal sound_dispatched(event: Dictionary)

const CHANNELS := [&"bgm", &"sfx", &"ui"]
const SILENCE_DB := -80.0
const HISTORY_LIMIT := 128
const EVENT_SOUNDS := {
	&"attack": &"attack", &"hit": &"hit", &"loot_pickup": &"loot_pickup",
	&"chest_open": &"chest_open", &"chest_opened": &"chest_open",
	&"level_up": &"level_up", &"upgrade": &"upgrade", &"equipment_upgraded": &"upgrade",
	&"button_click": &"button_click", &"boss_spawn": &"boss_spawn", &"boss_spawned": &"boss_spawn",
	&"death": &"death", &"player_died": &"death",
	&"respawn": &"respawn", &"player_respawned": &"respawn",
}

## False retains logical dispatch without creating players.
var playback_enabled := true
var _sounds: Dictionary = {}
var _channels: Dictionary = {}
var _players: Dictionary = {}
var _history: Array[Dictionary] = []
var _bindings: Array[Dictionary] = []


func _init() -> void:
	for channel: StringName in CHANNELS:
		_channels[channel] = {"bus": &"Master", "volume": 1.0, "muted": false}
	for sound_id: StringName in EVENT_SOUNDS.values():
		register_sound(sound_id, &"ui" if sound_id == &"button_click" else &"sfx")
	register_sound(&"bgm", &"bgm")


func _ready() -> void:
	# Identity (not just a node name) keeps standalone test/scene instances isolated.
	var root := get_tree().root
	if root.get_node_or_null("ThsAudioService") != self:
		return
	var events := root.get_node_or_null("GameEvent")
	if events != null:
		connect_game_events(events)


static func volume_to_db(volume: float) -> float:
	if not is_finite(volume) or volume <= 0.0:
		return SILENCE_DB
	return maxf(SILENCE_DB, linear_to_db(minf(volume, 1.0)))


func register_sound(sound_id: StringName, channel: StringName, path: String = "") -> bool:
	if sound_id == &"" or not _channels.has(channel):
		return false
	_sounds[sound_id] = {"channel": channel, "path": path}
	return true


func set_channel_bus(channel: StringName, bus: StringName) -> bool:
	if not _channels.has(channel):
		return false
	_channels[channel]["bus"] = bus
	_refresh_players(channel)
	return true


func set_channel_volume(channel: StringName, volume: float) -> bool:
	if not _channels.has(channel):
		return false
	_channels[channel]["volume"] = clampf(volume, 0.0, 1.0) if is_finite(volume) else 0.0
	_refresh_players(channel)
	return true


func set_channel_muted(channel: StringName, muted: bool) -> bool:
	if not _channels.has(channel):
		return false
	_channels[channel]["muted"] = muted
	_refresh_players(channel)
	return true


func get_channel_state(channel: StringName) -> Dictionary:
	if not _channels.has(channel):
		return {}
	var state: Dictionary = _channels[channel].duplicate(true)
	state["resolved_bus"] = _resolve_bus(state["bus"])
	state["volume_db"] = volume_to_db(0.0 if state["muted"] else state["volume"])
	return state


func dispatch_event(event_id: StringName) -> Dictionary:
	if not EVENT_SOUNDS.has(event_id):
		return {}
	return play_sound(EVENT_SOUNDS[event_id], event_id)


func play_sound(sound_id: StringName, event_id: StringName = &"") -> Dictionary:
	if not _sounds.has(sound_id):
		return {}
	var sound: Dictionary = _sounds[sound_id]
	var state := get_channel_state(sound["channel"])
	var path: String = sound["path"]
	# Check first: absent production assets must never produce load errors.
	var exists := not path.is_empty() and ResourceLoader.exists(path)
	var record := {"sound_id": sound_id, "event_id": event_id, "channel": sound["channel"],
		"bus": state["resolved_bus"], "volume_db": state["volume_db"],
		"muted": state["muted"], "asset_missing": not exists, "played": false}
	if exists and playback_enabled and is_inside_tree():
		var stream := load(path) as AudioStream
		if stream != null:
			if sound["channel"] == &"bgm":
				stop_channel(&"bgm")
			var player := AudioStreamPlayer.new()
			player.stream = stream
			add_child(player)
			_players[player] = sound["channel"]
			player.finished.connect(_release_player.bind(player))
			player.play()
			_apply_state(player, state)
			record["played"] = true
	_history.append(record.duplicate(true))
	if _history.size() > HISTORY_LIMIT:
		_history.pop_front()
	sound_dispatched.emit(record.duplicate(true))
	return record


func get_dispatch_history() -> Array[Dictionary]:
	return _history.duplicate(true)


func clear_dispatch_history() -> void:
	_history.clear()


func stop_channel(channel: StringName) -> void:
	for player: AudioStreamPlayer in _players.keys():
		if _players[player] == channel:
			_release_player(player)


## Optional existing GameEvent hooks; attack/hit/loot/level/UI dispatch explicitly.
func connect_game_events(source: Node) -> void:
	disconnect_game_events()
	for entry: Dictionary in source.get_signal_list():
		var event_id := StringName(entry["name"])
		if EVENT_SOUNDS.has(event_id):
			var callback := dispatch_event.bind(event_id)
			if not entry["args"].is_empty():
				callback = callback.unbind(entry["args"].size())
			source.connect(event_id, callback)
			_bindings.append({"source": weakref(source), "signal": event_id, "callback": callback})


func disconnect_game_events() -> void:
	for binding: Dictionary in _bindings:
		var source: Node = binding["source"].get_ref()
		if is_instance_valid(source) and source.is_connected(binding["signal"], binding["callback"]):
			source.disconnect(binding["signal"], binding["callback"])
	_bindings.clear()


func _exit_tree() -> void:
	disconnect_game_events()


func _resolve_bus(bus: StringName) -> StringName:
	return bus if AudioServer.get_bus_index(bus) >= 0 else &"Master"


func _apply_state(player: AudioStreamPlayer, state: Dictionary) -> void:
	player.bus = state["resolved_bus"]
	player.volume_db = state["volume_db"]
	# -80dB alone is not absolute silence.
	player.stream_paused = state["muted"] or state["volume"] <= 0.0


func _refresh_players(channel: StringName) -> void:
	for player: AudioStreamPlayer in _players:
		if _players[player] == channel:
			_apply_state(player, get_channel_state(channel))


func _release_player(player: AudioStreamPlayer) -> void:
	_players.erase(player)
	player.stop()
	player.stream = null
	player.queue_free()
