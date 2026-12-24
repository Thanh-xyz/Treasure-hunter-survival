extends Node
const Codec = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const GuardDig = preload("res://sense/systems/combat/ths_guard_dig_action_service.gd")
var failures := 0
var assertions := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _only_string_keys(value: Variant) -> bool:
	if value is Dictionary:
		for key in value:
			if not key is String or not _only_string_keys(value[key]): return false
	elif value is Array:
		for item in value:
			if not _only_string_keys(item): return false
	return true

func _normalization() -> void:
	var named := {&"outer": [{&"zone_id": "greenwood", &"count": 2}], &"empty": {}}
	var strings := {"outer": [{"zone_id": "greenwood", "count": 2}], "empty": {}}
	var before := named.duplicate(true)
	var packed := Codec.pack_snapshot_envelope(named, 4)
	check(packed.ok, "nested StringName keys pack")
	if not packed.ok: return
	check(packed.wire_json == Codec.pack_snapshot_envelope(strings, 4).wire_json, "normalized key canonical wire identical")
	var decoded := Codec.unpack_snapshot_envelope(packed.wire_json)
	check(decoded.ok and decoded.snapshot == strings and _only_string_keys(decoded.snapshot), "all decoded keys are String")
	check(named == before and named.keys()[0] is StringName, "normalization preserves caller keys")
	decoded.snapshot.outer[0].clear()
	check(named == before, "normalized nested output detached")
	var intent := Codec.pack_intent_envelope({&"type": "start_dig", &"zone_id": "greenwood"}, 0, 2)
	check(intent.ok and Codec.unpack_intent_envelope(intent.wire_json, 2).intent == {"type": "start_dig", "zone_id": "greenwood"}, "intent StringName normalization")
	for reverse in [false, true]:
		var collision := {}
		collision[&"foo" if reverse else "foo"] = 1
		collision["foo" if reverse else &"foo"] = 2
		for payload: Dictionary in [collision, {"nested": [collision]}]:
			if collision.size() == 2:
				check(Codec.pack_snapshot_envelope(payload, 0).get("reason") == "invalid_payload", "snapshot rejects normalized collision")
				check(Codec.pack_intent_envelope(payload, 0, 2).get("reason") == "invalid_payload", "intent rejects normalized collision")
			else:
				# Godot 4.6 treats String and StringName as equal Dictionary keys;
				# insertion already overwrites, so no codec-visible collision exists.
				check(collision.size() == 1 and collision["foo"] == 2, "engine coalesces equal mixed key types before packing")
				check(Codec.pack_snapshot_envelope(payload, 0).ok and Codec.pack_intent_envelope(payload, 0, 2).ok, "coalesced mixed keys remain valid")
	check(not Codec.pack_snapshot_envelope({&"bad": &"value"}, 0).ok, "StringName values still rejected")
	var dig := GuardDig.start_dig(GuardDig.create_dig_state(), "greenwood")
	for state: Dictionary in [dig, GuardDig.tick_dig(dig, dig.duration_sec, 71), GuardDig.activate_guard(GuardDig.create_guard_state())]:
		var wire := Codec.pack_snapshot_envelope(state, 0)
		check(wire.ok, "real guard/dig service state packs")
		if wire.ok:
			var restored := Codec.unpack_snapshot_envelope(wire.wire_json)
			check(restored.ok and restored.snapshot == Runtime._numbers(JSON.parse_string(JSON.stringify(state, "", true, true))), "real guard/dig state roundtrip")

func _ready() -> void:
	_normalization()
	var runtime := Runtime.new()
	var snapshot := runtime.export_snapshot()
	var packed := Codec.pack_snapshot_envelope(snapshot, 0)
	check(packed.ok, "real runtime snapshot packed")
	if not packed.ok:
		get_tree().quit(1)
		return
	var decoded := Codec.unpack_snapshot_envelope(packed.wire_json)
	check(decoded.ok and decoded.seq == 0 and decoded.host_peer_id == 1, "snapshot metadata")
	check(decoded.snapshot == snapshot and Runtime.new().import_snapshot(decoded.snapshot).ok, "runtime snapshot interoperable")
	decoded.snapshot.authority.receipts["test"] = {}
	check(runtime.export_snapshot() == snapshot, "unpack detached")
	packed.envelope.payload_json = "{}"
	check(Codec.unpack_snapshot_envelope(packed.wire_json).snapshot == snapshot, "envelope detached from wire")
	var intent := {"operation": "arena_register", "request_id": "req", "expected_revision": 0, "mode": "pvp"}
	var ip := Codec.pack_intent_envelope(intent, 9, 2)
	var unpacked := Codec.unpack_intent_envelope(ip.wire_json, 2, 8)
	check(unpacked.ok and unpacked.intent == intent and unpacked.sender_peer_id == 2, "intent roundtrip")
	check(Codec.unpack_intent_envelope(ip.wire_json, 3).reason == "sender_mismatch", "authenticated sender binding")
	check(Codec.unpack_intent_envelope(ip.wire_json, 0).reason == "invalid_peer_id", "invalid authenticated sender")
	for last in [9, 10]:
		check(Codec.unpack_intent_envelope(ip.wire_json, 2, last).reason == "stale_seq", "intent stale/replay")
	for last in [0, 1]:
		check(Codec.unpack_snapshot_envelope(packed.wire_json, last).reason == "stale_seq", "snapshot stale/replay")
	for field in ["payload_json", "payload_sha256", "protocol_version", "kind", "seq", "host_peer_id"]:
		var e: Dictionary = JSON.parse_string(packed.wire_json)
		match field:
			"payload_json": e[field] = "{}"
			"payload_sha256": e[field] = "0".repeat(64)
			"protocol_version": e[field] = 7
			"kind": e[field] = "meta_intent"
			"seq": e[field] = -1
			"host_peer_id": e[field] = 0
		check(not Codec.unpack_snapshot_envelope(JSON.stringify(e)).ok, "reject modified " + field)
	for field in ["payload_json", "payload_sha256", "protocol_version", "kind", "seq", "sender_peer_id"]:
		var e: Dictionary = JSON.parse_string(ip.wire_json)
		e.erase(field)
		check(not Codec.unpack_intent_envelope(JSON.stringify(e), 2).ok, "reject missing " + field)
	for bad in ["{", "[]", "null", "true", ""]:
		check(not Codec.unpack_snapshot_envelope(bad).ok, "invalid JSON/object")
	for bad in [true, "1", 1.5, -1, 9007199254740992]:
		var e: Dictionary = JSON.parse_string(ip.wire_json)
		e.seq = bad
		check(not Codec.unpack_intent_envelope(JSON.stringify(e), 2).ok, "strict numeric seq")
	check(not Codec.pack_snapshot_envelope({}, -1).ok, "negative pack seq")
	check(not Codec.pack_snapshot_envelope({}, 0, 0).ok, "invalid pack host")
	check(not Codec.pack_intent_envelope({}, 0, -1).ok, "invalid pack sender")
	check(not Codec.pack_snapshot_envelope({"bad": Vector2.ZERO}, 0).ok, "non JSON payload")
	check(not Codec.pack_snapshot_envelope({1: "bad"}, 0).ok, "non string keys")
	check(not Codec.pack_snapshot_envelope({"bad": NAN}, 0).ok, "nonfinite payload")
	var a := {"z": [{"b": 2, "a": 1}], "a": "Tiếng Việt"}
	var b := {"a": "Tiếng Việt", "z": [{"a": 1, "b": 2}]}
	check(Codec.pack_snapshot_envelope(a, 5).wire_json == Codec.pack_snapshot_envelope(b, 5).wire_json, "recursive canonical determinism")
	var small := Codec.pack_intent_envelope({"text": "é"}, 0, 2)
	check(Codec.unpack_intent_envelope(small.wire_json, 2).intent.text == "é", "UTF8 checksum roundtrip")
	var large := "é".repeat(32769)
	check(Codec.pack_snapshot_envelope({"text": large}, 0).reason == "payload_too_large", "pack UTF8 bytes limit")
	check(Codec.pack_intent_envelope({"text": "x".repeat(65500)}, 0, 2).reason == "payload_too_large", "wire overhead limit")
	check(Codec.unpack_snapshot_envelope(large).reason == "payload_too_large", "unpack snapshot byte limit")
	check(Codec.unpack_intent_envelope(large, 2).reason == "payload_too_large", "unpack intent byte limit")
	var base := Codec.pack_snapshot_envelope({"text": ""}, 0)
	var room: int = Codec.MAX_WIRE_BYTES - base.wire_json.to_utf8_buffer().size()
	var boundary := Codec.pack_snapshot_envelope({"text": "x".repeat(room)}, 0)
	check(boundary.ok and boundary.wire_json.to_utf8_buffer().size() == 65536, "exact wire limit accepted")
	check(Codec.unpack_snapshot_envelope(boundary.wire_json).ok, "exact limit decoded")
	check(Codec.pack_snapshot_envelope({"text": "x".repeat(room + 1)}, 0).reason == "payload_too_large", "one byte over pack rejected")
	check(Codec.unpack_snapshot_envelope(boundary.wire_json + " ").reason == "payload_too_large", "one byte over unpack rejected")
	var spoof: Dictionary = JSON.parse_string(ip.wire_json)
	spoof.sender_peer_id = 3
	check(Codec.unpack_intent_envelope(JSON.stringify(spoof), 2).reason == "sender_mismatch", "modified claimed sender rejected")
	for payload in ["[]", "null", "{"]:
		var e: Dictionary = JSON.parse_string(ip.wire_json)
		e.payload_json = payload
		e.payload_sha256 = payload.sha256_text()
		check(Codec.unpack_intent_envelope(JSON.stringify(e), 2).reason == "invalid_payload", "invalid payload despite consistent checksum")
	check(Codec.MAX_WIRE_BYTES == 65536 and Codec.EXPECTED_PROTOCOL_VERSION == 8, "constants unchanged")
	print("ThsLanSyncEnvelopeTests: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)
