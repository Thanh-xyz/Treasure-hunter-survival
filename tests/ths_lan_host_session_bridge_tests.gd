extends Node
const Bridge = preload("res://sense/systems/lan/ths_lan_host_session_bridge.gd")
const Codec = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")
const Runtime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
var failures := 0
var assertions := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: " + label)

func _ready() -> void:
	_roundtrip()
	_rejection_atomicity()
	_packing_and_roles()
	_host_local_commands()
	print("ThsLanHostSessionBridgeTests: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func _roundtrip() -> void:
	var host := Bridge.create_host()
	var client1 := Bridge.create_client(2)
	var client2 := Bridge.create_client(3)
	check(host.get_summary().role == "host" and host.get_summary().peer_id == 1, "default host identity")
	check(client1.get_summary().meta_summary.role == "client", "client runtime initialized")
	check(host.get_summary().outbound_seq == -1 and client1.get_summary().last_applied_seq == -1, "initial watermarks")
	var initial := host.build_snapshot_broadcast()
	check(initial.ok and initial.envelope.seq == 0, "initial broadcast sequence zero")
	for client in [client1, client2]:
		check(client.receive_host_snapshot_wire(initial.wire_json).ok, "initial import")
	var commands := [
		{"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20.5, "1": 8}, "metadata": {"tags": ["a"]}}},
		{"type": "activate_guard"}]
	var seq := 0
	for command: Dictionary in commands:
		var before := command.duplicate(true)
		var packed := client1.build_intent_wire(command)
		check(packed.ok and packed.envelope.seq == seq and command == before, "pack command detached and monotonic")
		var result := host.receive_client_intent_wire(2, packed.wire_json)
		check(result.ok and result.reason == "" and result.revision == seq + 1, "host dispatch revision")
		if not result.ok: continue
		check(result.broadcast.ok and result.broadcast.envelope.seq == seq + 1, "mutation broadcasts")
		for client in [client1, client2]:
			check(client.receive_host_snapshot_wire(result.broadcast.wire_json).ok, "apply broadcast")
			check(client.get_summary().meta_summary == host.get_summary().meta_summary, "identical replicated facts")
			var saved: Dictionary = client.get_summary()
			check(client.receive_host_snapshot_wire(result.broadcast.wire_json).reason == "stale_seq", "snapshot replay rejected")
			check(client.get_summary() == saved, "snapshot replay atomic")
		var saved := host.get_summary()
		check(host.receive_client_intent_wire(2, packed.wire_json).reason == "stale_seq", "intent replay rejected")
		check(host.get_summary() == saved, "intent replay atomic")
		seq += 1
	check(not client2.get_summary().meta_summary.gear_loadout.is_empty(), "gear replicated")
	check(client2.get_summary().meta_summary.guard.active, "guard replicated")
	# Independent peer starts at zero even after peer 2 sent sequence one.
	var peer2 := client2.build_intent_wire({"type": "tick_guard", "delta_sec": 1})
	check(peer2.envelope.seq == 0 and host.receive_client_intent_wire(3, peer2.wire_json).ok, "per-peer independent watermarks")
	var noop := client2.build_intent_wire({"type": "set_vip_tier", "tier": null})
	var outbound: int = host.get_summary().outbound_seq
	var unchanged := host.receive_client_intent_wire(3, noop.wire_json)
	check(unchanged.ok and unchanged.broadcast.is_empty() and host.get_summary().outbound_seq == outbound, "no-op does not broadcast")
	var detached := client1.get_summary()
	detached.meta_summary.guard.clear()
	detached.role = "host"
	check(client1.get_summary().role == "client" and not client1.get_summary().meta_summary.guard.is_empty(), "nested summary detached")

func _host_local_commands() -> void:
	var host := Bridge.create_host()
	var client := Bridge.create_client(2)
	var before := client.get_summary()
	var rejected := client.dispatch_host_command({"type": "activate_guard"})
	check(not rejected.ok and rejected.reason == "host_required" and client.get_summary() == before, "local dispatch requires host atomically")
	before = host.get_summary()
	rejected = host.dispatch_host_command({"type": "unknown"})
	check(not rejected.ok and rejected.reason == "unknown_command" and host.get_summary() == before, "invalid local command preserves facts and watermarks")
	var command := {"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20}, "metadata": {"tags": ["local"]}}}
	var input := command.duplicate(true)
	var applied := host.dispatch_host_command(command)
	check(applied.ok and applied.reason == "" and applied.revision == 1 and command == input, "host local command commits once without mutating input")
	check(applied.broadcast.ok and applied.broadcast.envelope.seq == 0, "local mutation immediately broadcasts at next sequence")
	check(client.receive_host_snapshot_wire(applied.broadcast.wire_json).ok and client.get_summary().meta_summary == host.get_summary().meta_summary, "local command replicates identical facts")
	before = host.get_summary()
	var noop := host.dispatch_host_command(command)
	check(noop.ok and noop.reason == "" and noop.broadcast.is_empty() and noop.revision == 1 and host.get_summary() == before, "local no-op preserves revision and outbound sequence")
	command.card.metadata.tags.clear()
	applied.broadcast.clear()
	check(host.get_summary() == before, "local input and broadcast deeply detached from host")
	var wire := client.build_intent_wire({"type": "activate_guard"})
	var remote := host.receive_client_intent_wire(2, wire.wire_json)
	check(remote.ok and remote.revision == 2 and remote.broadcast.envelope.seq == 1, "local dispatch does not consume inbound peer sequence")
	var invalid_host := Bridge.create_host(0)
	var committed := invalid_host.dispatch_host_command({"type": "activate_guard"})
	check(not committed.ok and committed.reason == "invalid_peer_id" and committed.revision == 1 and not committed.broadcast.ok, "local post-commit pack failure reported")
	check(invalid_host.get_summary().meta_summary.guard.active and invalid_host.get_summary().outbound_seq == -1, "local packing failure keeps committed facts and watermark")
	check(not invalid_host.build_snapshot_broadcast().ok and invalid_host.get_summary().revision == 1, "broadcast retry never reapplies local command")

func _rejection_atomicity() -> void:
	var host := Bridge.create_host(5)
	var client := Bridge.create_client(2)
	var packet := client.build_intent_wire({"type": "activate_guard"})
	var before := host.get_summary()
	check(host.receive_client_intent_wire(3, packet.wire_json).reason == "sender_mismatch", "spoof rejected")
	check(host.get_summary() == before, "spoof state unchanged")
	var tampered: Dictionary = JSON.parse_string(packet.wire_json)
	tampered.payload_json = "{}"
	check(host.receive_client_intent_wire(2, JSON.stringify(tampered)).reason == "checksum_mismatch", "intent checksum rejected")
	check(host.get_summary() == before, "bad checksum state unchanged")
	check(host.receive_client_intent_wire(2, packet.wire_json).ok, "failed unpack did not consume sender watermark")
	var bad_command := client.build_intent_wire({"type": "unknown"})
	before = host.get_summary()
	check(host.receive_client_intent_wire(2, bad_command.wire_json).reason == "unknown_command", "runtime rejects command")
	check(host.get_summary() == before, "failed dispatch no state mutation")
	check(host.receive_client_intent_wire(2, bad_command.wire_json).reason == "stale_seq", "valid envelope consumed even on failed dispatch")
	var broadcast := host.build_snapshot_broadcast()
	tampered = JSON.parse_string(broadcast.wire_json)
	tampered.payload_json = "{}"
	before = client.get_summary()
	check(client.receive_host_snapshot_wire(JSON.stringify(tampered)).reason == "checksum_mismatch", "snapshot checksum rejected")
	check(client.get_summary() == before, "checksum failure preserves watermark")
	check(client.receive_host_snapshot_wire(broadcast.wire_json).ok, "correct packet same seq recoverable")
	before = client.get_summary()
	var corrupt := Runtime.create_default_state("host")
	corrupt.guard = {}
	var valid_wire := Codec.pack_snapshot_envelope(corrupt, 9, 5)
	check(valid_wire.ok, "corrupt runtime snapshot has valid envelope")
	check(client.receive_host_snapshot_wire(valid_wire.wire_json).reason == "invalid_snapshot", "invalid runtime facts rejected")
	check(client.get_summary() == before, "atomic import: facts AND last_applied_seq unchanged")
	var repaired := Codec.pack_snapshot_envelope(Runtime.create_default_state("host"), 9, 5)
	check(client.receive_host_snapshot_wire(repaired.wire_json).ok and client.get_summary().last_applied_seq == 9, "same seq repair accepted")
	check(client.get_summary().role == "client", "imported host facts cannot change bridge role")

func _packing_and_roles() -> void:
	var host := Bridge.create_host()
	var client := Bridge.create_client(2)
	check(not host.build_intent_wire({}).ok, "host cannot build client intent")
	check(not host.receive_host_snapshot_wire("{}").ok, "host cannot import wire")
	check(not client.build_snapshot_broadcast().ok, "client cannot broadcast")
	check(not client.receive_client_intent_wire(2, "{}").ok, "client cannot dispatch intents")
	check(host.get_summary().outbound_seq == -1 and client.get_summary().outbound_seq == -1, "role failures do not consume sequence")
	for command in [{"bad": Vector2.ZERO}, {"text": "x".repeat(65536)}]:
		check(not client.build_intent_wire(command).ok and client.get_summary().outbound_seq == -1, "failed client pack preserves seq")
	check(client.build_intent_wire({"type": "activate_guard"}).envelope.seq == 0, "client recovers after pack rejection")
	var invalid_host := Bridge.create_host(0)
	check(not invalid_host.build_snapshot_broadcast().ok and invalid_host.get_summary().outbound_seq == -1, "failed host pack preserves seq")
	var packet := Codec.pack_intent_envelope({"type": "activate_guard"}, 0, 2)
	var committed := invalid_host.receive_client_intent_wire(2, packet.wire_json)
	check(not committed.ok and committed.reason == "invalid_peer_id" and committed.revision == 1, "post-commit broadcast failure reported")
	check(invalid_host.get_summary().meta_summary.guard.active and invalid_host.get_summary().outbound_seq == -1, "broadcast failure preserves commit and pack watermark")
	check(invalid_host.receive_client_intent_wire(2, packet.wire_json).reason == "stale_seq", "broadcast failure does not replay committed command")
	var invalid_client := Bridge.create_client(0)
	check(not invalid_client.build_intent_wire({}).ok and invalid_client.get_summary().outbound_seq == -1, "invalid client identity fails pack")
