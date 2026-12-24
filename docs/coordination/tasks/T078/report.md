# T078 — StatsBridge / AudioBridge registration and fast QA sweeps

## Authorization and stages

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL → IMPLEMENT → TEST → REVIEW.
The supplied implement-mode contract is standing approval for this narrow plan:
register the two merged suites, add independent additive QA groups, preserve all
existing groups, validate, and make the explicitly requested commit on
`worker/meta/base`. Chosen approach: reuse the typed-array-safe linear mutation
pattern rather than the older recursive JSON/disk probe. No runtime or shared
contract changes are required. Coordinator integration is the next stage; no push
or PR is authorized.

Read the worker contract, lane coordination rules, system-port skill, existing
harness/sweeps, both bridge implementations, and their dedicated tests. There is
no on-disk T078 brief; the supplied user contract defines the five-file scope.

## Changes and fidelity

- Register `ThsPlayerStatsBridgeTests` and `ThsAudioEventBridgeTests`: 48 Godot
  scenes plus the data validator make the 49-check strict gate. Existing diagnostic
  rejection logic is unchanged.
- Add save sweep with exact reflective public method name checks: StatsBridge
  **2/2** and AudioBridge **4/4** methods. Check root JSON round-trip, nested output
  mutation, fresh-read isolation, unchanged input payloads, primary/backup bytes,
  complete v8 live snapshot, and one final disk save/load for the whole group.
- Add integration groups M20/M21: real runtime gear/companions/guard summaries
  feed effective stats and eight HUD rows; real dig start/partial/completion/replay
  and rejected commands feed audio resolution and logical dispatch. Also test
  applied chest receipts, established event aliases, silent/unsupported paths,
  exact dispatch ordering, detached history, unchanged runtime revisions and
  complete v8 save snapshots. Playback is disabled on a local AudioService node.
- Synthetic roll values and receipt amounts are explicitly test arithmetic, not
  new published balance. Source companion values stay zero, ranges are not rolls,
  capacity bonuses do not heal, units are unchanged, and power remains unpublished.
- Every new JSON comparison serializes only full roots a fixed number of times.
  Mutation traverses each container once; no recursive subtree serialization and
  no per-API disk save/load is introduced. Existing groups/helpers are unchanged;
  only `_ready` orchestration in each existing suite is extended.

## Executed validation

Final targeted runs use independent isolated XDG directories and `timeout 15`:

| Scene | Exit | Wall time | Evidence |
| --- | --- | --- | --- |
| ThsSaveCompatibilityTests | 0 | 9.74s | 290 public API probes, 726 save round-trips, 469,903 assertions, 0 failures |
| ThsMetaIntegrationTests | 0 | 11.61s | 21 groups, 533 mutation cases, 13,968 assertions, 0 failures |

Logs/timing: `/tmp/opencode/T078/targeted/`. Final gate evidence is recorded in
`result.json`; console `/tmp/opencode/T078/gate-console.log`, per-check logs
`/tmp/opencode/T078/gate/`. `bash -n tools/run_all_tests.sh` and
`git diff --check` pass. Read-only function extraction against HEAD confirms
`_ready` is the only changed pre-existing function in either test suite.

Final unified gate exited **0: 49 passed, 0 failed**. The validator reports
**0 errors, 2 warnings** (tracked upstream duplicate box ID 38 and currency ID
22). All 49 gate logs plus both final targeted logs contain **0 `SCRIPT ERROR:`
and 0 `Parse Error:`**.

An initial integration run intentionally exposed an overstrict test expectation:
Godot's `str(int)` and `str(float)` differ after JSON numeric normalization.
The final test checks stable keys, labels, numeric values, HP capacity, timer,
and the documented engine formatting rather than inventing a new rounding rule.
The direct bundle/row JSON round-trip remains checked independently.

## Known diagnostics and limits

The unchanged T049 `_poison` helper inserts a Dictionary into SpriteCatalog's
typed `Array[String]`, causing one push_back error and its companion typed
validation-condition error. The backtrace identifies `_t049_services`, not T078.
The unchanged corruption group emits three expected `Parse JSON failed` errors
and six backup warnings. These are not `SCRIPT ERROR:` or `Parse Error:`. T078
uses typed-array-safe clearing, and existing groups are preserved as requested.

Other unified-gate diagnostics from existing suites remain visible: negative
catalog/root/row/reward fixtures and ambiguous ID/discriminator lookups; missing
shop-item fixture; corrupt-save parse/backup fixtures and invalid-snapshot
refusals; eight missing-HUD warnings. Seven suites report ObjectDB leaks at exit
(`AudioServiceTests`, `BossTests`, `CombatTests`, `InventoryTransactionTests`,
`LegacySystemTests`, `SurvivalTests`, `ThsLogicTests`); one also reports four
resources still in use. These are not hidden or claimed fixed by this task.

No streams, audible output, visual parity, live sockets, exhaustive malformed
input space, or universal coverage of every possible runtime path is claimed.
The 49-check gate covers the registered merged suites, not every conceivable
service branch. Save/protocol remain v8; no persisted fields or runtime APIs
change. Pre-existing untracked task folders and `.gd.uid` files are excluded
from the commit. Only the five authorized files may be staged.
