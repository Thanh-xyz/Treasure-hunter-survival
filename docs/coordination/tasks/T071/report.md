# T071 — StringName LAN envelope normalization

## Scope and workflow

- Worker: worker9 / ths_meta_qa; implement mode; branch `worker/meta/base`.
- SCOUT: read worker contract, role, system-port skill, coordination rules, codec,
  bridge/facade tests, integration tests, guard/dig service, and strict gate.
- BRAINSTORM / PLAN: preserve strict JSON values and existing validation; accept
  StringName **keys only**, reject normalized collisions per dictionary, then
  serialize detached recursively String-keyed dictionaries/arrays.
- HUMAN APPROVAL: the supplied T071 task contract authorizes these six files,
  implementation, validation and the exact commit message. No scope expansion.
- IMPLEMENT: normalization and regression coverage; registered T069 facade suite.
- TEST: final isolated targeted results below; full-gate evidence recorded at closeout.
- REVIEW: local diff review; no protocol/save/data/UI/shared-contract changes.
- PR / MAIN: not performed; coordinator integration remains separate.

## Implementation and regression coverage

`_json_safe` permits String or StringName dictionary keys and records String key
identities in a per-object set before serialization. A duplicate identity returns
`invalid_payload`; non-JSON keys/values, StringName values, number/depth/wire limits
remain restricted as before. `_string_keys` builds detached recursive containers
only after bounded validation. Existing String-key payloads retain canonical wire
representation and all public APIs remain unchanged.

Codec tests cover nested dictionaries inside arrays, canonical parity with String
keys, caller-key preservation, detached decode, intent normalization, real
guard/start-dig/completed-dig states, and mixed-key insertion in both orders.
**Godot 4.6 coalesces String and StringName equal keys on insertion**, retaining a
single key and the last value. It cannot construct a simultaneous two-key collision
through ordinary Dictionary assignment. Tests assert that observed engine behavior;
if an engine preserves both keys, the same fixtures require `invalid_payload` for
snapshot/intent payloads at root and nested levels. The defensive duplicate check
is implemented but its two-distinct-keys rejection branch is not reachable on this
engine; no claim of executing that branch is made.

Integration replaces T068's known-failure assertion with successful host/client/
sibling broadcasts for activate_guard, tick_guard, start_dig, partial tick_dig and
completed tick_dig. Every transition checks full facts plus explicit dig/guard
equality, replay rejection and detached outputs. A separate detached LanSession
host/client flow exercises public intent/snapshot handlers for the same dig/guard
transitions. Save snapshot invariance remains asserted. These are wire round trips
without sockets, not a live multiplayer-network test.

## Validation evidence

Final targeted commands used isolated XDG data/config directories under
`/tmp/opencode/T071/targeted-final/`, Godot 4.6, and a 90-second watchdog per scene:

| Scene | Exit | Assertions | Failures |
| --- | --- | --- | --- |
| ThsLanSyncEnvelopeTests | 0 | 76 | 0 |
| ThsLanHostSessionBridgeTests | 0 | 66 | 0 |
| ThsLanSessionBridgeTests | 0 | 37 | 0 |
| ThsMetaIntegrationTests | 0 | 13,838 | 0 |

Integration: 18 groups and 519 mutation cases. Final targeted logs contain zero
`SCRIPT ERROR:`, zero `Parse Error:`, and no warnings.

`./tools/run_all_tests.sh --keep-logs /tmp/opencode/T071/gate` exited **0**:
**46 passed, 0 failed** (45 Godot scenes plus data validator). Across all 46
retained logs: **0 SCRIPT ERROR:** and **0 Parse Error:**. Data validation reports
**0 Errors, 2 Warnings**. `git diff --check` passed.

The full gate is not warning-free: 62 `WARNING:` lines remain in unrelated
harness/negative-path scenes. Categories are corrupt-save backup/invalid-snapshot
fixtures; ambiguous/duplicate/missing content fixtures; detached Player HUD
fallback; and ObjectDB shutdown leaks. Existing negative fixtures also emit
generic `ERROR:` diagnostics for invalid typed-array insertion, malformed JSON,
ambiguous IDs, absent shop items, and resource shutdown. These are not GDScript
script/parse errors and did not fail the strict gate. See `ThsLogicTests`,
`ThsSaveCompatibilityTests`, `SaveFixtureTests`, `SurvivalTests`, `LegacySystemTests`,
`ThsLanTwoPeerSimulationTests`, `InventoryTransactionTests`, `OverworldTests`,
`AppearanceTests`, `CombatTests`, `BossTests`, and `AudioServiceTests` logs for the
exact diagnostics. No cleanup of unrelated harness warnings was authorized.

Earlier development run (`/tmp/opencode/T071/targeted/`) exposed the engine's
mixed-key coalescing, numeric JSON representation differences in a test comparison,
and an inferred-type parse error in the new facade fixture. Those test assumptions
were corrected; the hung parse-error scene was terminated and all four scenes
were rerun successfully. Earlier logs are retained, not presented as passing runs.

## Handoff and risks

- Public pack/unpack signatures, envelope layout, protocol v8 and save v8 unchanged.
- ThsLanHostSessionBridge and LanSession callers require no modifications.
- No game balance constants or source tables changed.
- Pre-existing untracked task directories and `.gd.uid` files are outside scope
  and will not be included in the commit.
- Collision branch limitation and lack of socket-level validation noted above.
