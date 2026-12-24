class_name ThsLanSyncEnvelopeService
extends RefCounted
## Opt-in codec only: no transport, authentication, authorization or stored state.
## SHA-256 detects payload corruption, NOT malicious replacement with a new hash.
## Caller authenticates the connection (including snapshot host), stores sequence
## watermarks per session/sender, and advances them only after successful apply.
## Do not send private host facts/receipts to untrusted peers. Decoded dictionaries
## still require runtime/authority schema validation before application.
const MAX_WIRE_BYTES := 65536
const EXPECTED_PROTOCOL_VERSION := 8
# JSON numbers are doubles on decode; reject ambiguous integer identities.
const _MAX_SAFE_INTEGER := 9007199254740991

static func pack_snapshot_envelope(snapshot: Dictionary, seq: int, host_peer_id: int = 1) -> Dictionary:
	return _pack(snapshot, seq, host_peer_id, "meta_snapshot", "host_peer_id")

static func unpack_snapshot_envelope(wire_json: String, last_applied_seq: int = -1) -> Dictionary:
	return _unpack(wire_json, last_applied_seq, "meta_snapshot", "host_peer_id", "snapshot")

static func pack_intent_envelope(intent: Dictionary, seq: int, sender_peer_id: int) -> Dictionary:
	return _pack(intent, seq, sender_peer_id, "meta_intent", "sender_peer_id")

## expected_sender_peer_id MUST come from authenticated transport, never payload.
static func unpack_intent_envelope(wire_json: String, expected_sender_peer_id: int, last_sender_seq: int = -1) -> Dictionary:
	if not _integer(expected_sender_peer_id, 1): return _fail("invalid_peer_id")
	var result := _unpack(wire_json, last_sender_seq, "meta_intent", "sender_peer_id", "intent")
	if result.ok and result.sender_peer_id != expected_sender_peer_id:
		return _fail("sender_mismatch")
	return result

static func _fail(reason: String) -> Dictionary:
	return {"ok": false, "reason": reason}

static func _integer(value: Variant, minimum: int = 0) -> bool:
	return (value is int or value is float) and is_finite(float(value)) \
		and value >= minimum and value <= _MAX_SAFE_INTEGER and value == floor(value)

static func _json_safe(value: Variant, depth: int = 0) -> bool:
	if depth > 24: return false
	if value == null or value is bool or value is String: return true
	if value is int: return value >= -_MAX_SAFE_INTEGER and value <= _MAX_SAFE_INTEGER
	if value is float: return is_finite(value) and abs(value) <= _MAX_SAFE_INTEGER
	if value is Array:
		for item in value:
			if not _json_safe(item, depth + 1): return false
		return true
	if value is Dictionary:
		var seen := {}
		for key in value:
			if not (key is String or key is StringName): return false
			var normalized := String(key)
			if seen.has(normalized): return false
			seen[normalized] = true
			if not _json_safe(value[key], depth + 1): return false
		return true
	return false

# Called only after bounded validation, including per-object collision checks.
# Build detached containers: dot-assigned StringName keys must not leak to JSON
# or mutate the runtime's caller-owned dictionaries. Values remain strict JSON.
static func _string_keys(value: Variant) -> Variant:
	if value is Dictionary:
		var result := {}
		for key in value: result[String(key)] = _string_keys(value[key])
		return result
	if value is Array:
		var result := []
		for item in value: result.append(_string_keys(item))
		return result
	return value

static func _pack(payload: Dictionary, seq: int, peer: int, kind: String, peer_key: String) -> Dictionary:
	if not _integer(seq): return _fail("invalid_seq")
	if not _integer(peer, 1): return _fail("invalid_peer_id")
	if not _json_safe(payload): return _fail("invalid_payload")
	# Godot recursively sorts object keys; full precision avoids rounding facts.
	var payload_json := JSON.stringify(_string_keys(payload), "", true, true)
	if payload_json.to_utf8_buffer().size() > MAX_WIRE_BYTES: return _fail("payload_too_large")
	var envelope := {"protocol_version": EXPECTED_PROTOCOL_VERSION, "kind": kind,
		"seq": seq, peer_key: peer, "payload_sha256": payload_json.sha256_text(), "payload_json": payload_json}
	var wire := JSON.stringify(envelope, "", true, true)
	# Limit the entire wire, including JSON escaping and envelope overhead.
	if wire.to_utf8_buffer().size() > MAX_WIRE_BYTES: return _fail("payload_too_large")
	return {"ok": true, "reason": "", "wire_json": wire, "envelope": envelope}

# Restore integral JSON numbers for strict pure-service intent validators.
static func _numbers(value: Variant) -> Variant:
	if value is float and value == floor(value): return int(value)
	if value is Dictionary:
		var result := {}
		for key in value: result[key] = _numbers(value[key])
		return result
	if value is Array:
		var result := []
		for item in value: result.append(_numbers(item))
		return result
	return value

static func _unpack(wire: String, last_seq: int, kind: String, peer_key: String, payload_key: String) -> Dictionary:
	if wire.to_utf8_buffer().size() > MAX_WIRE_BYTES: return _fail("payload_too_large")
	if not _integer(last_seq, -1): return _fail("invalid_last_seq")
	var parser := JSON.new()
	if parser.parse(wire) != OK or not parser.data is Dictionary: return _fail("invalid_json")
	var e: Dictionary = parser.data
	if not _integer(e.get("protocol_version")) or e.protocol_version != EXPECTED_PROTOCOL_VERSION:
		return _fail("wrong_protocol_version")
	if e.get("kind") != kind: return _fail("wrong_kind")
	if not _integer(e.get("seq")): return _fail("invalid_seq")
	if e.seq <= last_seq: return _fail("stale_seq")
	if not _integer(e.get(peer_key), 1): return _fail("invalid_peer_id")
	if e.size() != 6 or not e.get("payload_json") is String or not e.get("payload_sha256") is String:
		return _fail("invalid_envelope")
	if e.payload_sha256 != e.payload_json.sha256_text(): return _fail("checksum_mismatch")
	if parser.parse(e.payload_json) != OK or not parser.data is Dictionary or not _json_safe(parser.data):
		return _fail("invalid_payload")
	return {"ok": true, "reason": "", "seq": int(e.seq), peer_key: int(e[peer_key]), payload_key: _numbers(parser.data)}
