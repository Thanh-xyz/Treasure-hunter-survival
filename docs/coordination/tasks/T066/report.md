# T066 — Pure LAN host/client session bridge

## Scope and stages

- Worker: `worker8` / `ths_core_logic`; implement mode on `worker/logic/base`.
- SCOUT: read worker contract, lane coordination, role instructions, T066 task,
  envelope codec, runtime controller, existing tests and unified gate.
- BRAINSTORM / PLAN: compose existing codec and controller without transport,
  persistence, content, autoload or shared-file changes. Keep bridge identity
  separate from replicated runtime facts and store session-local watermarks.
- HUMAN APPROVAL: supplied T066 implement contract authorizes these five files
  and the named commit. No additional architecture or migration requested.
- IMPLEMENT: pure `RefCounted` bridge and dedicated deterministic scene/script.
- TEST / REVIEW: validation evidence below; coordinator cross-review/integration
  remains the next stage. No push or PR performed.

## Stable handoff contracts

File: `sense/systems/lan/ths_lan_host_session_bridge.gd`.
Class: `ThsLanHostSessionBridge extends RefCounted`; no public signals.

| API | Contract |
| --- | --- |
| `create_host(host_peer_id: int = 1)` | New isolated host bridge/controller; runtime role `host`. |
| `create_client(local_peer_id: int)` | New isolated client bridge/controller; runtime initially role `client`. |
| `build_snapshot_broadcast() -> Dictionary` | Host only; codec pack result containing `wire_json` and `envelope` on success. |
| `receive_client_intent_wire(authenticated_sender_peer_id: int, wire_json: String) -> Dictionary` | Host only; verifies sender/sequence/checksum through codec then dispatches runtime command. Mutation returns `{ok: true, reason: "", revision, broadcast}` with packed broadcast; no-op has `broadcast: {}`. |
| `build_intent_wire(command: Dictionary) -> Dictionary` | Client only; codec pack result. Schema/authority validation occurs at receiving runtime, not during pack. |
| `receive_host_snapshot_wire(wire_json: String) -> Dictionary` | Client only; decode followed by atomic runtime import. Returns `{ok: true, reason: "", revision}` only after both succeed. |
| `get_summary() -> Dictionary` | Deep-detached `{role, peer_id, revision, outbound_seq, last_applied_seq, meta_summary}`. |

- `outbound_seq` is the last successfully packed sequence, initially `-1`;
  the first packet is sequence `0`. Failed pack never consumes it.
- Sender watermarks are independent and start at `-1`; successful unpack
  consumes the sequence even when runtime rejects the command. Unpack failure
  does not consume it. They are private session state, not persisted data.
- Client `last_applied_seq` starts at `-1` and advances only after successful
  unpack **and** import. Invalid higher-sequence snapshots leave facts and
  watermark unchanged, allowing repair at the same sequence.
- Imported facts are unchanged, including runtime `role: host`; consequently
  all peers have identical `meta_summary`. Bridge `role` stays `client` and
  prevents client dispatch/broadcast regardless of imported runtime role.
- Role errors use `host_required` / `client_required`; codec/runtime rejection
  reasons are forwarded. Host dispatch errors include runtime revision.
- If mutation commits but broadcast packing fails, result is `ok: false` with
  codec reason, committed revision and failed `broadcast`. Caller can retry
  `build_snapshot_broadcast()`; command is not silently replayed/rolled back.
- Factories do not throw for invalid peer IDs; codec rejects those IDs at pack.
- No `LanSession`, save schema, or protocol integration was changed;
  `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` remain untouched.

## Trust boundary / integration risks

This is not an untrusted-network RPC endpoint. Transport must authenticate the
host before passing snapshots, derive sender ID from the authenticated client
connection, and authorize client command types/host-fact payloads before calling
the bridge. Codec SHA-256 is corruption detection, not authentication. Runtime
validation is not per-player authorization; the bridge represents one shared
controller, not per-player inventories. Existing full snapshots can contain
private host receipts; only send to appropriately trusted peers. Recreate the
bridge on a new session so sequence numbers restart in a fresh namespace.

## Validation evidence

- Targeted scene, Godot 4.6, isolated storage:
  `XDG_DATA_HOME=/tmp/opencode/T066-targeted/data XDG_CONFIG_HOME=/tmp/opencode/T066-targeted/cfg godot --headless --path . res://tests/ThsLanHostSessionBridgeTests.tscn`
  — **66 assertions, 0 failures**, exit 0; final log
  `/tmp/opencode/T066-targeted/test.log` has no script/parse errors.
- Covers host + two clients, equipment and guard replication, identical meta
  summaries, per-peer intent sequences, intent/snapshot replay, spoofed sender,
  checksum corruption, command rejection, no-op behavior, failed-pack sequence
  preservation, role guards, detached summaries and same-sequence snapshot repair.
- Initial run exposed a stale Godot global class cache for the newly added
  `class_name`; refreshed using isolated `--editor --import --quit`, then reran
  successfully. The import logged 14 pre-existing missing-UID cache warnings.
  Generated UID/cache artifacts are not included in the task commit.
- Additional T065 codec regression scene: **55 assertions, 0 failures**, exit 0;
  `/tmp/opencode/T066-targeted/codec.log`. Both targeted logs contain
  **0 `SCRIPT ERROR:` and 0 `Parse Error:`**.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T066-tests`:
  **exit 0, 42 passed, 0 failed**. Inspection of all 42 retained logs found
  **0 `SCRIPT ERROR:` and 0 `Parse Error:`**. As directed, this script does not
  register T065/T066 yet; their scenes were executed separately above.
- Existing harness diagnostics are retained, not suppressed: ambiguous/invalid
  content and box fixture messages (`ThsLogicTests`); corrupt JSON/save backup
  fixtures (save, LAN simulation, survival and legacy suites); TypedArray
  rejection diagnostics (`ThsSaveCompatibilityTests`); missing HUD warnings
  (`OverworldTests`, `AppearanceTests`); missing shop item/invalid snapshot and
  resource-in-use diagnostics (`InventoryTransactionTests`); ObjectDB leak
  warnings (`CombatTests`, `BossTests`, `InventoryTransactionTests`,
  `AudioServiceTests`). These did not fail the strict unified gate.
- `git diff --check` and `git diff --cached --check`: exit 0.
- Verified existing save/protocol constants are both `8` in their original
  files. Static inspection found no transport/autoload/storage calls in bridge.
- Authorized commit message:
  `feat(lan): add pure ThsLanHostSessionBridge for host/client wire replication (T066)`.
  The commit includes exactly the five task paths; identify it through branch
  history (the result file cannot embed its own enclosing commit hash).

## Workspace notes

The checkout already contained unrelated deleted image `.import` files and
untracked UID/T002 artifacts before this task. Those are not task changes and
will not be staged. Only the five authorized paths belong in this commit.
Coordinator will register the T065 and T066 suites together later; the unified
gate script is intentionally unchanged.
