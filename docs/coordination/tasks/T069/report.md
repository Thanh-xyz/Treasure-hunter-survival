# T069 — Opt-in LanSession meta bridge

## Stage and authorization

IMPLEMENT → TEST → local REVIEW, under the user's explicit T069 implementation/commit authorization on `worker/logic/base`. Scout inspected the worker contract, role, coordination rules, LAN session, pure session bridge, codec, existing bridge tests and unified harness. Design choice: additive manual facade only; no RPC or automatic lifecycle wiring. No balance, data, save, UI or transport changes.

## Implementation

- Explicit preload of `ths_lan_host_session_bridge.gd`; nullable `RefCounted` bridge defaults disabled.
- Six public methods initialize/access/reset, deliver intents/snapshots, and obtain detached summaries.
- `meta_snapshot_synced(summary: Dictionary)` emits on host revision change (including a committed command whose broadcast failed), or every successful client snapshot import.
- Role restrictions and envelope/runtime validation delegate to the existing bridge. Disabled delivery returns `{ok: false, reason: "meta_bridge_not_initialized", revision: 0}`; disabled summary is `{}`. Invalid initialization roles return null without replacing the current bridge.
- Existing 86 method bodies and 23 RPC declarations/signatures verified unchanged by comparison against HEAD. `PROTOCOL_VERSION := 8` and `SAVE_VERSION := 8` remain unchanged.

## Contracts and safety

- `init_meta_bridge_for_role(role: String, peer_id: int = 1) -> RefCounted`: exact `host` / `client`; replaces with fresh bridge; does not change ENet mode.
- `get_meta_session_bridge() -> RefCounted`: borrowed live bridge or null; callers may use `build_intent_wire` / `build_snapshot_broadcast`.
- `reset_meta_session_bridge() -> void`: idempotent disable; emits no signal.
- `handle_meta_intent_wire(authenticated_sender_peer_id: int, wire_json: String) -> Dictionary`: host-only bridge delegation, returns original bridge result including optional broadcast.
- `handle_meta_snapshot_wire(wire_json: String) -> Dictionary`: client-only bridge delegation; returns original result.
- `get_meta_bridge_summary() -> Dictionary`: detached bridge summary containing role, peer_id, revision, outbound_seq, last_applied_seq, meta_summary; empty when disabled.
- `meta_snapshot_synced(summary: Dictionary)`: same detached summary shape; not a transport event.
- Caller must authenticate connection/host and authorize commands before delivery. Checksums are corruption detection, not authentication. This facade introduces no RPCs and intentionally neither starts networking nor couples to legacy start/join/stop. The opting-in owner MUST initialize/reset at its session boundaries. Live bridge operations performed directly bypass facade signals.

## Validation

- Target: isolated `XDG_DATA_HOME=/tmp/opencode/T069-target/data`, `XDG_CONFIG_HOME=/tmp/opencode/T069-target/cfg`; `godot --headless --path . res://tests/ThsLanSessionBridgeTests.tscn`: exit 0, **37 assertions, 0 failures**. Log: `/tmp/opencode/T069-target/target.log`; no script/parse errors or warnings.
- Tests cover disabled/invalid initialization, identity, roles, full round-trip, initial unchanged-revision client signal, signal payload detachment/counts, replay, corrupted payloads, spoofed sender, no-op, unknown command, reset, post-commit broadcast failure, and legacy offline isolation/version constants.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T069-tests` exited 0: **42 passed, 0 failed** (41 registered scenes plus data validation). The new scene ran separately as required; harness untouched.
- Scan of all retained full-suite logs and target log: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- Existing-suite diagnostics retained rather than hidden: ambiguity/invalid fixture diagnostics in ThsLogicTests; intentional corrupt JSON/save fallback diagnostics in SaveFixtureTests, SurvivalTests, LegacySystemTests, ThsSaveCompatibilityTests and ThsLanTwoPeerSimulationTests; typed-array Dictionary/String rejection in ThsSaveCompatibilityTests; missing shop-item diagnostic in InventoryTransactionTests; missing HUD warnings in player-instantiating suites; ObjectDB leak warnings in CombatTests, ThsLogicTests, SurvivalTests, BossTests, LegacySystemTests, InventoryTransactionTests and AudioServiceTests; four resources still in use in InventoryTransactionTests. These registered suites passed the strict harness; the targeted suite emitted none of these diagnostics. Logs remain at the paths above for coordinator assessment.
- `git diff --check`: passed before closeout.

## Scope and remaining work

Only the five authorized paths are included. Pre-existing unrelated deleted `.import` files and untracked `.uid`/T002 files were left untouched. No harness registration: coordinator owns registering `ThsLanSessionBridgeTests` after T068 integration. Local validation is not a two-process ENet test; manual facade delivery is the intended scope. Next stage: coordinator review/integration and suite registration.
