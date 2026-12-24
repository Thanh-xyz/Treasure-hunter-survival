# T093 — Host-local LanSession facade and CollectionsBridge QA

## Stage / authorization

IMPLEMENT → TEST → worker self-REVIEW under the supplied implement contract,
on `worker/meta/base`. Scope is limited to the six authorized files. Existing
untracked task folders and generated UID files are unrelated and left alone.

## Implementation

- Added `LanSession.dispatch_host_meta_command(command: Dictionary) -> Dictionary`.
  Disabled calls fail closed; role checks and reducer/broadcast handling delegate
  to `ThsLanHostSessionBridge.dispatch_host_command`. Successful advancing
  revisions emit one detached `meta_snapshot_synced(get_meta_bridge_summary())`.
- Expanded detached two-node facade tests: disabled/client rejection, successful
  commit and snapshot import, current host/client signals, complete fact equality,
  no-op/rejection silence, replay rejection and command/reply/signal isolation.
- Explicitly tested broadcast packing failure: the reducer commit remains, but
  this new facade emits no success signal when `ok == false`, as requested.
  Existing wire-intent behavior (signals committed revisions even on packing
  failure) remains unchanged.
- Added exact 4/4 public-API discovery and save/integration sweeps for
  `ThsCollectionsArtifactsBridge`. Full-catalog presentation uses one page, not
  repeated per-item catalog scans. Existing root-only canonicalization and
  typed-safe linear mutation helpers are reused. No per-child serialization or
  per-API save/load is added; the save group closes with one round-trip.
- Sweeps check source counts/order/status/provenance, unknown mechanics text,
  unique icon-path verification, empty pagination boundaries, fresh-call output
  isolation, unchanged source catalogs and v8 save/profile invariance.

## Executed targeted validation

Isolated XDG data/config: `/tmp/opencode/T093/targeted/{data,cfg}`.

| Scene | Exit | Actual result |
| --- | --- | --- |
| `ThsLanSessionBridgeTests.tscn` | 0 | 49 assertions, 0 failures |
| `ThsSaveCompatibilityTests.tscn` | 0 | 309 public APIs, 729 round-trips, 470280 assertions, 0 failures |
| `ThsMetaIntegrationTests.tscn` | 0 | 26 groups, 550 mutation cases, 18678 assertions, 0 failures |

All three logs have zero `SCRIPT ERROR:`, `Parse Error:` and `TypedArray`.
Save corruption fixtures intentionally produce `ERROR: Parse JSON failed` and
corrupt-save/backup warnings; these are expected fixture diagnostics, not GDScript
parse errors. Other targeted scenes have no warning/error diagnostics.

## Compatibility / review

- Compared all 23 `@rpc` annotations and function signatures with HEAD: identical.
- `SAVE_VERSION` and `PROTOCOL_VERSION` remain 8; no data, save schema, transport,
  UI, autoload or runner changes.
- Self-review: public API is additive; returned dictionaries are delegated
  unchanged; failed/no-change calls are silent; callers still own authentication,
  authorization and broadcast delivery. No new sockets or RPCs.
- `git diff --check` passed before final documentation closeout.

## Unified gate / handoff

`./tools/run_all_tests.sh --keep-logs /tmp/opencode/T093/gate` completed with
exit **0**, **53 passed, 0 failed** (including `validate_ths_data.py`). Retained
gate logs contain zero `SCRIPT ERROR:`, `Parse Error:` and `TypedArray`.
All 92 existing LanSession method signatures are preserved; only the new
host-local method is added. Final `git diff --check` is required before commit.

Remaining harness diagnostics (not hidden): invalid/ambiguous catalog and box
fixtures in ThsLogicTests; intentional malformed-save JSON and backup recovery
in save, survival, legacy and two-peer suites; invalid-snapshot refusal warnings;
missing-item shop fixture in InventoryTransactionTests; HUD-not-found fallback
warnings; ObjectDB leaks in Combat, ThsLogic, Survival, Boss, Legacy,
InventoryTransaction and Audio suites; four resources still in use at exit in
InventoryTransactionTests. No such resource/HUD warnings occur in the three
targeted suites. These diagnostics were not changed or suppressed by this task.

Commit only the six authorized paths using the requested message. Coordinator
integration/review is the next stage; no push or PR is authorized. Functional
in-process delivery was tested, not live ENet sockets or visual parity.
