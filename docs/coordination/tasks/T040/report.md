# T040 — Pure leaderboards / progression facade

## Stage and authorization

IMPLEMENT → TEST → self-REVIEW complete; ready for coordinator review/integration.
The supplied T040 implement contract is the standing plan/approval and explicitly
authorizes the six paths and commit on `worker/logic/base`. No PR/push performed.
Read-only source scout preceded implementation: all three requested JSON datasets,
ThsContentDatabase, ThsQuestDatabase, ThsTitleDatabase, worker contract, role and
multi-worker coordination guide. Scope/architecture did not expand.

## Findings and implementation

- Source counts: **44 leaderboard items, 149 titles, 567 quests** (including
  placeholders). Enumeration preserves complete JSON records and source order.
- Leaderboards and titles delegate to existing databases. Quest lookup delegates
  to ThsQuestDatabase; enumeration reads the JSON because that database has no
  public all-quests API. Every collection/lookup result is deeply detached,
  including the otherwise mutable ThsTitleDatabase outputs.
- Titles have **no category field**: `get_titles_by_category` explicitly groups
  by source `rare_type` (all current 149 records have rarity 0). No inferred labels.
- Local ranking is **ordinal 1,2,3**, descending finite numeric score, ascending
  numeric ID then lexical string ID, then missing/unsupported IDs; equal keys
  preserve input order. Invalid rows/scores are omitted, not coerced to zero.
  This is a documented application ordering, not an asserted THS reward formula.
- Localization uses requested `languageItem[index].Name`, English index 0, then
  source `name`, then empty string; malformed values are safe.
- Quest evaluation consumes a **host-verified objective count**, not raw events.
  Input: `count`, optional zero-based `level_index` (required for multi-level
  definitions), `target_count` (required for ranged counts, within source bounds).
  A single level is selected automatically. Fixed targets use their exact source
  count. Below / equal / above threshold yields false / true / true. `ready` and
  `complete` are identical threshold predicates, not claimed/persisted state.
- Missing quest/requirements, invalid inputs, unresolved assigned targets and
  stat objectives return null readiness with an explicit reason. Stat ranges do
  not specify assigned rolls; no interpolation or invented completion formula.
  Result preserves detached requirement and source reward box references, never
  rolls/grants rewards. Caller must verify mob/equipment/type applicability before
  supplying counts. Manifest includes source paths and null formula/cutoff flags.

## Files

1. `sense/systems/progression/ths_leaderboards_progression_service.gd`
2. `tests/ThsLeaderboardsProgressionTests.tscn`
3. `tests/ths_leaderboards_progression_tests.gd`
4. `tools/run_all_tests.sh` — registers status combat rules and progression suites.
5. `docs/coordination/tasks/T040/report.md`
6. `docs/coordination/tasks/T040/result.json`

## Executed validation

- Targeted isolated Godot 4.6 suite: **5924 checks, 0 failures**, exit 0;
  `/tmp/opencode/T040-targeted/targeted.log`. No SCRIPT ERROR or Parse Error.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T040-tests`:
  **35 passed, 0 failed**, exit 0 (34 scene suites + data validator).
  Includes both newly registered suites. Across retained logs: **0 SCRIPT ERROR:**,
  **0 Parse Error:**. New progression suite has no warning/error diagnostics.
- `git diff --check`: passed. Self-review checked six-file ownership, pure static
  architecture, deep-copy boundaries, invalid numeric IDs and no balance synthesis.
- SAVE_VERSION and PROTOCOL_VERSION remain 8; no save/network/shared data edits.

### Existing harness diagnostics (not hidden)

Full passing gate still emits fixture/harness diagnostics in other suites:
ThsLogicTests intentionally checks ambiguous currencies/boxes, invalid/duplicate
catalog rows and invalid season arrays; save compatibility/fixture/survival/legacy
suites emit corrupt JSON, backup and invalid snapshot warnings; inventory suite
emits missing_item and invalid snapshot diagnostics. Missing HUD warnings appear
in appearance/overworld/legacy/survival/logic suites. ObjectDB exit leaks appear in
combat, boss, logic, survival, legacy, inventory and audio suites; inventory also
reports 4 resources still in use. These are not new progression diagnostics and
were not repaired outside the authorized scope.

## Risks / handoff

No signals/autoload/persistence/LAN/UI integration added. Host/UI may use static
APIs immediately via preload. Unknown readiness must not be converted to completed.
Exact source data is exposed, but this task does not independently establish a
repository-wide 26-dataset coverage metric. Existing unrelated deleted import
sidecars/untracked files were present before execution and remain untouched and
excluded from the task commit. Proposed next stage: coordinator cross-review and
integration; stat-objective roll/event matching requires a separately approved task.
