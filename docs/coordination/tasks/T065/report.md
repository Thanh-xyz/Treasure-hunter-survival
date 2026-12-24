# T065 — Pure LAN sync envelope codec

## Stage and scope

Approved implement-mode task supplied in the user contract (no on-disk T065 brief
was present). SCOUT inspected the worker contract, coordination rules, runtime
controller, LAN authority, protocol declaration and current test harness.
Implementation preserves SAVE_VERSION 8 / PROTOCOL_VERSION 8 and does not wire
the service into transport, saves or UI. Only the five authorized files belong
to this task; pre-existing worktree changes are left untouched.

## Implementation / review

- Added pure static snapshot and intent pack/unpack APIs with v8 tagging,
  recursively sorted full-precision JSON, SHA-256 payload digest, peer metadata,
  sequence validation and strict monotonic watermark checks.
- Both pack and unpack cap **entire UTF-8 wire packets** at 65,536 bytes, including
  envelope overhead and escaping. Oversize returns `payload_too_large`.
- Rejects malformed or non-object JSON, missing/extra envelope fields, wrong
  kind/version, nonintegral/negative/unsafe sequences, invalid peer IDs, digest
  mismatch, non-JSON payloads, nonfinite numbers and nesting deeper than 24.
- Sequence and peer IDs use JSON-safe integers (0..9,007,199,254,740,991;
  peer IDs start at 1). Payload numbers outside the safe magnitude fail closed.
  Decoding restores integral numbers to GDScript ints for strict authority APIs.
- No shared mutable state: wire strings/envelopes and decoded payload trees are
  detached. No new signals, autoload reads, transport calls or save fields.

## Stable handoff

`sense/systems/lan/ths_lan_sync_envelope_service.gd` exposes
`class_name ThsLanSyncEnvelopeService`:

- `MAX_WIRE_BYTES := 65536`, `EXPECTED_PROTOCOL_VERSION := 8`.
- `pack_snapshot_envelope(snapshot: Dictionary, seq: int, host_peer_id: int = 1)`.
- `unpack_snapshot_envelope(wire_json: String, last_applied_seq: int = -1)`.
- `pack_intent_envelope(intent: Dictionary, seq: int, sender_peer_id: int)`.
- `unpack_intent_envelope(wire_json: String, expected_sender_peer_id: int, last_sender_seq: int = -1)`.

All return Dictionaries. Pack success: `{ok:true, reason:"", wire_json,
envelope}`. Envelope fields: `protocol_version`, `kind` (`meta_snapshot` or
`meta_intent`), `seq`, `host_peer_id` or `sender_peer_id`, `payload_sha256`,
`payload_json`. Unpack success: `{ok:true, reason:"", seq, host_peer_id,
snapshot}` or `{ok:true, reason:"", seq, sender_peer_id, intent}`. Failures:
`{ok:false, reason}`; reason codes include `invalid_seq`, `invalid_last_seq`,
`invalid_peer_id`, `invalid_payload`, `payload_too_large`, `invalid_json`,
`wrong_protocol_version`, `wrong_kind`, `stale_seq`, `invalid_envelope`,
`checksum_mismatch`, `sender_mismatch`.

## Security and integration limits

SHA-256 here is an **unkeyed corruption checksum**, not authentication. It does
not prevent a malicious peer from replacing payload and digest or editing
sequence/header metadata. The transport must authenticate connections, derive
the expected sender from the connection and verify snapshot host authority.
Watermarks are caller-owned, per session/peer: advance only after successful
application. This service alone offers no cross-restart replay protection.
Runtime/authority schema and authorization checks remain required. Do not send
full host snapshots containing private receipts/facts to untrusted peers.

## Validation

- Isolated targeted Godot 4.6 suite: **55 assertions, 0 failures**, exit 0,
  zero `SCRIPT ERROR:` and `Parse Error:` diagnostics. Log:
  `/tmp/opencode/T065-targeted/targeted.log`.
- Coverage: real runtime export/import, intent roundtrip, detached trees,
  spoofed sender, modified payload/hash, stale/replayed sequences, protocol/kind
  rejection, malformed/missing fields, unsafe numeric metadata, unsupported
  JSON types, Unicode byte counts, recursive deterministic encoding, exact
  65,536-byte acceptance and one-byte-over rejection.
- Full strict gate `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T065-tests`:
  **exit 0, 42 passed, 0 failed**; all 42 retained logs have zero
  `SCRIPT ERROR:` and `Parse Error:` diagnostics. Summary:
  `/tmp/opencode/T065-full-gate.log`.
- `git diff --check`: exit 0 after implementation.
- Static purity review: all methods static; no transport, file I/O, scene-tree
  or autoload access.
- Existing harness diagnostics remain visible: content ambiguity/invalid-row
  fixtures in ThsLogicTests; deliberate malformed-save JSON and backup warnings
  in save/survival/legacy/two-peer suites; TypedArray validation messages in
  ThsSaveCompatibilityTests; missing-item fixture in InventoryTransactionTests;
  HUD fallback warnings; ObjectDB leaks in Combat, ThsLogic, Survival, Boss,
  LegacySystem, InventoryTransaction and AudioService suites; four resources
  still in use in InventoryTransactionTests. None are script/parse diagnostics
  or failures under the mandated strict harness. Targeted T065 log is clean.

## Next stage

Coordinator review/integration; register `ThsLanSyncEnvelopeTests` in the shared
test harness after T062 merges. Harness edits are deliberately excluded.
