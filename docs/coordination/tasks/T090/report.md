# T090 — Public host dispatch and Final War regression sweep

## Workflow and scope

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL: supplied T090 implement contract
authorizes the existing bridge architecture, six-file scope and commit on
`worker/meta/base`. IMPLEMENT → TEST → REVIEW complete. PR/MAIN integration is
reserved for the coordinator; this task authorizes a local commit only.
Inspected worker contract, lane coordination, host bridge/controller contracts,
Final War presentation bridge, existing save/integration probes and unified runner.
No source data, save schema, protocol, autoload or transport changes are required.

## Implementation

- Added `ThsLanHostSessionBridge.dispatch_host_command(command: Dictionary) -> Dictionary`.
  Non-hosts fail with `host_required`; authorized client intents delegate to the
  same atomic runtime reducer and immediate snapshot-broadcast path.
- Successful replies contain `ok`, empty `reason`, `revision`, `broadcast`.
  No-op commands return an empty broadcast and preserve the outbound watermark.
  Invalid commands do not mutate facts. A packing failure preserves the already
  committed revision and reports the failed broadcast; callers may retry packing.
  Host-local commands do not consume inbound client intent sequences.
- Removed the private `_controller` test seam from two-peer Arena settlement.
  The integration test now applies the broadcast returned by public dispatch and
  verifies settlement replay produces no new revision or broadcast.
- Added exact three-method Final War public API discovery in both QA suites.
  Reused existing root-only JSON probes with fixed-count serialization passes and
  typed-safe linear nested mutation. Save compatibility performs one final group
  save/load, not a save/load per API or child.
- Verified source rules/provenance, published phase windows/descriptions and reward
  IDs/order, unknown calendar/points/formula status, complete icon coverage and
  v8 non-interference. These presentation records never grant rewards.

## Validation

- Isolated targeted suites, all exit 0:
  - `ThsLanHostSessionBridgeTests`: 77 assertions, 0 failures.
  - `ThsSaveCompatibilityTests`: 304 public APIs, 728 round-trips,
    470186 assertions, 0 failures.
  - `ThsMetaIntegrationTests`: 25 groups, 545 mutation cases,
    14131 assertions, 0 failures.
- Targeted logs have 0 `TypedArray`, 0 `SCRIPT ERROR:`, 0 `Parse Error:`.
- `git diff --check`: exit 0; no private `._controller` references remain in the
  two updated host/integration test scripts.
- Initial test launch exposed a reflective GDScript call needing an explicit
  `Script`-typed local. Corrected both new discovery loops, stopped the initial
  hung parse-error runs and reran all three suites successfully. Initial logs
  retained separately at `/tmp/opencode/T090/initial-attempt/` (not passing evidence).
- Known harness diagnostics: save-corruption fixtures intentionally emit
  `Parse JSON failed` errors and `[SaveService] Corrupt save ... trying backup`
  warnings. These are not GDScript parse/script errors.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T090/gate`: exit 0,
  **52 passed, 0 failed**, including data validation. All 52 retained log files
  contain 0 `SCRIPT ERROR:`, 0 `Parse Error:` and 0 `TypedArray` diagnostics.
- Unified harness also emits existing negative-fixture diagnostics for malformed
  JSON, invalid/ambiguous catalog IDs, unmatched discriminators, invalid rows/root/
  parallel rewards, missing shop item and invalid save writes. Existing headless
  warnings include HUD fallback and ObjectDB/resource-in-use exit diagnostics.
  These are disclosed, not suppressed; all mandatory error scans pass.
- Final logs: `/tmp/opencode/T090/targeted/`, `/tmp/opencode/T090/gate/` and
  `/tmp/opencode/T090/gate-output.log`.

## Risks and handoff

- Trusted host-local entry point is not a new client authorization mechanism.
- This task tests in-process wire delivery, not real sockets or UI rendering.
- Save/protocol versions remain 8. No new persisted fields or migrations.
- Pre-existing untracked task folders and `.gd.uid` files are not part of this task.
- No edits to the runner owned by T089. No push or PR authorized/performed.

Next stage: coordinator review/integration of the authorized six-file local commit.
