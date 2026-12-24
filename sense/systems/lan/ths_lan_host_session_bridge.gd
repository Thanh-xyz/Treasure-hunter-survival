class_name ThsLanHostSessionBridge
extends RefCounted
## Pure, session-scoped coordinator; never accesses transport, saves or autoloads.
## Caller MUST authenticate the host before delivering snapshots and authorize
## client commands before delivery. A valid checksum is NOT authentication or
## gameplay authorization (commands can contain trusted host facts).
## Snapshot facts, including their runtime role, are replicated unchanged. The
## bridge role is separate and cannot be changed by an imported snapshot.
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const Codec = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")

var _role := "client"
var _peer_id := 0
var _controller := Runtime.new()
var _outbound_seq := -1
var _last_applied_seq := -1
var _peer_sequences: Dictionary = {}

static func create_host(host_peer_id: int = 1) -> ThsLanHostSessionBridge:
	var bridge := ThsLanHostSessionBridge.new()
	bridge._role = "host"
	bridge._peer_id = host_peer_id
	bridge._controller.import_snapshot(Runtime.create_default_state("host"))
	return bridge

static func create_client(local_peer_id: int) -> ThsLanHostSessionBridge:
	var bridge := ThsLanHostSessionBridge.new()
	bridge._peer_id = local_peer_id
	bridge._controller.import_snapshot(Runtime.create_default_state("client"))
	return bridge

func _failure(reason: String) -> Dictionary:
	return {"ok": false, "reason": reason, "revision": _controller.get_state_summary().revision}

## outbound_seq is the last successfully packed sequence (initially -1).
func build_snapshot_broadcast() -> Dictionary:
	if _role != "host": return _failure("host_required")
	var packed := Codec.pack_snapshot_envelope(_controller.export_snapshot(), _outbound_seq + 1, _peer_id)
	if packed.ok: _outbound_seq += 1
	return packed

## Authenticated sender ID must come from the connection, not from JSON.
## Valid envelopes consume their sequence even if command validation fails.
## A failed broadcast does not roll back an already committed command; caller
## can retry build_snapshot_broadcast(). No-change replies have broadcast = {}.
func receive_client_intent_wire(authenticated_sender_peer_id: int, wire_json: String) -> Dictionary:
	if _role != "host": return _failure("host_required")
	var unpacked := Codec.unpack_intent_envelope(wire_json, authenticated_sender_peer_id,
		_peer_sequences.get(authenticated_sender_peer_id, -1))
	if not unpacked.ok: return _failure(unpacked.reason)
	_peer_sequences[authenticated_sender_peer_id] = unpacked.seq
	return dispatch_host_command(unpacked.intent)

## Trusted host-local actions use the same atomic reducer and broadcast path as
## authorized client intents, without consuming any inbound peer sequence.
## No-change replies have broadcast = {}; a packing failure preserves the commit
## and can be retried with build_snapshot_broadcast().
func dispatch_host_command(command: Dictionary) -> Dictionary:
	if _role != "host": return _failure("host_required")
	var previous_revision: int = _controller.get_state_summary().revision
	var applied := _controller.dispatch_command(command)
	if not applied.ok: return applied
	var broadcast := {}
	if applied.revision != previous_revision:
		broadcast = build_snapshot_broadcast()
		if not broadcast.ok:
			return {"ok": false, "reason": broadcast.reason, "revision": applied.revision, "broadcast": broadcast}
	return {"ok": true, "reason": "", "revision": applied.revision, "broadcast": broadcast}

func build_intent_wire(command: Dictionary) -> Dictionary:
	if _role != "client": return _failure("client_required")
	var packed := Codec.pack_intent_envelope(command, _outbound_seq + 1, _peer_id)
	if packed.ok: _outbound_seq += 1
	return packed

## Runtime import validates into a detached candidate before replacing state.
func receive_host_snapshot_wire(wire_json: String) -> Dictionary:
	if _role != "client": return _failure("client_required")
	var unpacked := Codec.unpack_snapshot_envelope(wire_json, _last_applied_seq)
	if not unpacked.ok: return _failure(unpacked.reason)
	var imported := _controller.import_snapshot(unpacked.snapshot)
	if not imported.ok: return _failure(imported.reason)
	_last_applied_seq = unpacked.seq
	return {"ok": true, "reason": "", "revision": _controller.get_state_summary().revision}

func get_summary() -> Dictionary:
	var meta := _controller.get_state_summary()
	return {"role": _role, "peer_id": _peer_id, "revision": meta.revision,
		"outbound_seq": _outbound_seq, "last_applied_seq": _last_applied_seq,
		"meta_summary": meta}.duplicate(true)
