# T074 — AppearanceBridge registration and fast cross-service QA

## Stage and authorization

SCOUT → PLAN → IMPLEMENT → TEST → REVIEW. The supplied implement-mode task
contract provides standing approval for this narrow test-only plan and the named
commit on `worker/meta/base`. No runtime, data, save schema, protocol, or project
configuration changes are authorized or made. Coordinator integration remains next.

## Implementation

- Registered `ThsPlayerAppearanceBridgeTests` alongside the existing appearance
  suite: 46 Godot scenes plus the data validator form the 47-check gate.
- Preserved every existing save-compatibility group/helper unchanged. Added a
  separate T074 probe with root-only canonical JSON comparisons, linear nested
  mutation, primary/backup byte checks, and one final full v8 save/load cycle.
  No recursive serialization or per-API save/load was introduced.
- Covered all 3 AppearanceBridge public methods and all 6 opt-in LanSession meta
  facade methods (not a claim to sweep every legacy networking method).
- Exercised source-derived hair equip through GameState, runtime summary, render
  plan, non-empty texture verification, root JSON round-trip, and v8 invariance.
- Added integration group M19: independent host/client LanSession nodes exchange
  an initial snapshot and appearance intent/broadcast; replicas converge and
  render the same plan as the offline GameState facade. Replay rejection, detached
  outputs, explicit reset, disabled-by-default behavior, and unchanged legacy
  transport state are checked. No sockets are opened.

## Verification notes

Initial local runs exposed GDScript inference/static-script reflection errors and
int/float JSON equality differences; these were corrected before final validation.
The new mutation probe clears typed arrays rather than inserting an incompatible
sentinel into `Array[String]`.

Final executed gate results and log paths are recorded in `result.json`.

Targeted isolated runs: save compatibility **9.58s**, 284 public API probes,
725 save round-trips, 469,792 assertions, 0 failures; integration **11.24s**,
19 groups, 519 mutation cases, 13,859 assertions, 0 failures. Both are below 15s.
Read-only function comparison against HEAD confirms `_ready` is the only modified
pre-existing function in each suite; every prior test group/helper is unchanged.
`bash -n tools/run_all_tests.sh` and `git diff --check` pass.
Final `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T074/gate`: exit 0,
**47 passed, 0 failed**. A combined grep over final targeted and gate logs finds
**0 `SCRIPT ERROR:` and 0 `Parse Error:`**. Full gate output:
`/tmp/opencode/T074/gate-output.log`; per-suite logs: `/tmp/opencode/T074/gate/`.

## Scope, risks, and handoff

Only the five task-authorized files belong to this change. Pre-existing untracked
task directories and `.gd.uid` files are unrelated and are not staged. Existing
corrupt-save fixture warnings / `Parse JSON failed` diagnostics are intentional;
they are distinct from forbidden GDScript `Parse Error:` diagnostics. No visual
parity or real-network validation is claimed: texture checks establish resource
existence, not rig compatibility. Save/protocol constants remain 8.

Known pre-existing harness diagnostic: the unchanged T049 `_poison` helper inserts
a Dictionary into SpriteCatalog's typed `Array[String]`, producing one
`Attempted to push_back` error and its companion validation-condition error.
The backtrace identifies `_t049_services`, not the new T074 helper. Per the task's
requirement to preserve existing groups unchanged, this is reported rather than
silently fixed. Corruption fixtures additionally produce 3 `Parse JSON failed`
errors and 6 expected backup warnings in the targeted save run. None is a
`SCRIPT ERROR:` or `Parse Error:`. New T074 mutation adds no typed-array errors.

Stable APIs used: `GameState.dispatch_meta_command`,
`GameState.get_meta_runtime_summary`, all three `ThsPlayerAppearanceBridge` public
methods, and the six opt-in LanSession meta facade methods. No API changes.

Next stage: coordinator review and integration; no push or PR was requested.
