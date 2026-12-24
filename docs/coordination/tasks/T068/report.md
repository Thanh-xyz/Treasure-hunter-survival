# T068 — Fast save/integration sweeps and strict 45-check registration

## Stage and authorization

IMPLEMENT → TEST → self-REVIEW under the owner's T068 contract, on
`worker/meta/base` in the meta worktree. Scope is exactly the five authorized
paths. No runtime, data, save schema, protocol, project settings, transport or UI
changes. Existing unrelated untracked files were present before this task and
are not included. No push or PR is authorized.

## Investigation and implementation

- Registered `ThsGuardDigActionTests`, `ThsLanSyncEnvelopeTests` and
  `ThsLanHostSessionBridgeTests`: 44 scenes plus the data validator = 45 checks.
- Retained all pre-existing save/integration groups and their order. The only
  existing helper change separates root JSON comparison from recursive scalar,
  numeric, null, shape and key checks. StringName dictionary keys normalize to
  JSON string keys; their names and values must still survive.
- Recursive `_json_nodes` never serializes children. Every new API probe makes
  one root result comparison, linear deep-copy/mutation checks, per-call primary
  and backup byte checks, and live v8 schema/payload checks. One final disk
  save/load round-trip covers the new group rather than one per nested node.
- Explicit save probes exercise every public API of the three requested
  services, including bridge factories (validated through detached summaries),
  successful transitions, completed dig metadata, unknown zone rejection,
  envelope encode/decode, host/client convergence and replay rejection.
- Added integration groups M16–M18: guard/runtime/schedule parity; all world
  zones and dig metadata source parity; codec/runtime snapshot and command
  interoperability; independent host plus two replicas; replay atomicity,
  detached outputs, bridge roles and complete save non-interference.

## Validation evidence

Godot `4.6.stable.official.89cea1439`; isolated XDG storage under
`/tmp/opencode/T068/direct/{data,cfg}`. A headless import refreshed the stale
local global-class cache before final validation; this is generated local state,
not a project change. Initial exploratory failures were fixed before final runs.

- `timeout 15s ... res://tests/ThsSaveCompatibilityTests.tscn`:
  **8.89 seconds**, exit 0; **266 public API probes, 724 round-trips,
  469648 assertions, 0 failures**.
- `timeout 15s ... res://tests/ThsMetaIntegrationTests.tscn`:
  **9.84 seconds**, exit 0; **18 groups, 519 mutation cases,
  13761 assertions, 0 failures**.
- Final direct logs: `/tmp/opencode/T068/direct/ThsSaveCompatibilityTests.log`
  and `/tmp/opencode/T068/direct/ThsMetaIntegrationTests.log`.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T068/gate`:
  **45 passed, 0 failed**, exit 0. Summary retained in
  `/tmp/opencode/T068/gate-output.log`; validator: **0 Errors, 2 Warnings**.
- Recursive diagnostic scan of final gate logs and both direct scene logs:
  **0 `SCRIPT ERROR:`, 0 `Parse Error:`**. `git diff --check`: clean.

## Review and known limitation

No unpublished combat/reward/balance values were added. Synthetic seed, peer IDs
and nested sentinels are test fixtures; guard timing remains explicitly local
provisional policy. SAVE_VERSION and PROTOCOL_VERSION remain 8.

Cross-service exploration found an existing, out-of-scope gap: `start_dig`
introduces StringName keys in its transient result, while the envelope codec
accepts only String keys. The host commits dig revision 3 but broadcast packing
returns `invalid_payload`; replicas stay at revision 2. M18 explicitly asserts
this documented post-commit broadcast-failure behavior and replay consumption;
it does **not** claim dig replication succeeds. Runtime repair requires a
separate authorized task (normalizing dictionary keys at the runtime/codec
boundary and adding a successful dig replication regression).

Harness diagnostics are retained, not suppressed: intentional malformed-JSON,
invalid/ambiguous catalog IDs, invalid reward fixtures, unknown shop item,
corrupt-save recovery/refused writes, missing HUD, seven ObjectDB leak warnings,
one four-resources-at-exit error, and a typed-array Dictionary-to-String
push_back rejection. These are outside the strict script/parse-error patterns;
the gate reports all suites passing. Resource/typed-array diagnostic logs are
`AudioServiceTests`, `BossTests`, `CombatTests`, `InventoryTransactionTests`,
`LegacySystemTests`, `SurvivalTests`, `ThsLogicTests`, and
`ThsSaveCompatibilityTests` under the gate log directory. No claim is made that
these unrelated engine diagnostics were repaired by this QA-only task.

Next stage: coordinator review/integration; separately authorize the dig-key
normalization repair. No transport authentication or real-network coverage is
claimed by these pure, same-process checks.
