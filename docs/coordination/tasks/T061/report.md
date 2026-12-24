# T061 — Gear transactions and guard commands

## Scope and workflow

- Worker: worker8 / ths_core_logic; branch: `worker/logic/base`.
- SCOUT: read worker contract, role, coordination guide, system-port skill, runtime controller, gear transaction service, guard action service, existing runtime tests and test harness.
- BRAINSTORM / PLAN: reuse the two pure services; keep optional additive session fields, canonical string stat keys, and the existing atomic candidate-state commit boundary. No gameplay formulas or balance tables added.
- HUMAN APPROVAL: the supplied T061 implement task authorizes exactly these four files and the requested commit.
- IMPLEMENT / TEST / REVIEW: completed within that scope. No push, PR, shared-global changes, save migration or protocol change.

## Implementation

Added `equip_gear_card`, `unequip_gear_slot`, `activate_guard`, and `tick_guard` dispatch cases. Gear transactions provide detached `returned_card` and `stat_deltas`; service failures retain state and revision. Guard defaults come from the guard service rather than copied balance constants. The service's transient `ok` field is stripped before committing guard state so idle and zero ticks remain true no-ops. Existing client rejection, revision cap, existing command behavior and candidate-state validation remain intact.

Snapshots and summaries now include `gear_loadout`, `gear_stats`, and `guard`. Summary stat dictionaries use canonical decimal string keys because the service uses transient integer keys that cannot survive JSON object roundtrips unchanged. Default guard integral timers are normalized consistently with imported JSON. Missing additive fields receive safe defaults during import, while corrupt/unknown fields, mismatched derived stats, inconsistent guard timers and non-roundtrip-safe results fail closed.

Preserved all original test statements (161 original assertions); the expanded default-field loop and new tests produce **353 assertions**. Coverage includes offline/host success, all four client rejections, replacement and unequip receipts/deltas, detached input/output, invalid cards/slots/times, repeat activation/cooldown failures, fractional and overshoot timers, no-op revision stability, populated JSON fidelity, legacy imports and corrupt additive state rejection.

## Validation evidence

- Isolated `XDG_DATA_HOME` / `XDG_CONFIG_HOME` under `/tmp/opencode/T061-targeted`; explicit headless runs:
  - `ThsMetaRuntimeControllerTests.tscn`: exit 0, **353 assertions, 0 failures**.
  - `ThsGameStateMetaBridgeTests.tscn`: exit 0, **87 assertions, 0 failures**.
  - `ThsLanTwoPeerSimulationTests.tscn`: exit 0, **43 assertions, 0 failures**.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T061-tests`: exit 0, **40 passed, 0 failed**. Console transcript: `/tmp/opencode/T061-full.log`.
- Recursive diagnostic scan of targeted/full `*.log`: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- `git diff --check`: exit 0.
- Review: original commands/tests retained; only service delegation and additive transient fields; save/protocol files untouched. Strictly scoped commit requested by task; unrelated baseline working-tree changes excluded.

An initial targeted run exposed a default guard numeric-type normalization mismatch (7 assertions); normalized the default state and reran all mandatory gates successfully. Final evidence above is from the corrected implementation.

### Harness diagnostics (not concealed)

The full passing gate still emits fixture diagnostics: malformed JSON/corrupt-save fallback and invalid-save rejection, invalid/ambiguous content rows, missing shop item, a TypedArray rejection, missing-HUD fallback, seven ObjectDB leak warnings and one four-resource exit warning. These are not `SCRIPT ERROR:`/`Parse Error:` diagnostics; the harness accepted all 40 suites. Logs are retained for coordinator inspection. They were not changed outside this task's scope.

## Handoff contracts

- `ThsMetaRuntimeController.dispatch_command({type: "equip_gear_card", card: Dictionary})` and `{type: "unequip_gear_slot", slot: String}` use T056 validation. Success responses retain `ok`, `reason`, `revision` and add detached `returned_card` (Dictionary/null), `stat_deltas: {stats: {"<statType>": number}, stat_types: [int]}`. Identical equip follows the existing `unchanged` no-op convention.
- `dispatch_command({type: "activate_guard", duration_sec?: number, cooldown_sec?: number})` uses T059 defaults/policy. `dispatch_command({type: "tick_guard", delta_sec: number})` commits only when timer state changes. All commands require offline/host role and finite JSON-safe inputs.
- `create_default_state`, `get_state_summary`, and `export_snapshot` expose additive `gear_loadout`, `gear_stats`, `guard`. Loadout uses lowercase equipment slots and caller-owned card dictionaries with JSON-string rolled-stat keys. `gear_stats` uses the same string-keyed summary shape as deltas. `guard` contains `active`, `remaining_sec`, `cooldown_sec`, `formatted_timer`, `policy_source` (no transient service `ok/error`).
- `import_snapshot` accepts pre-T061 snapshots without those optional fields, normalizes integral JSON numbers, derives/validates current stats and guard facts, and stays atomic on rejection. Existing fields and interfaces are unchanged. No signals added.

## Limitations / next stage

Guard remains the service's provisional local timer policy, not damage mitigation. These are trusted transient runtime commands, not ownership-checked inventory operations or new save/wire fields. UI/transport integration is outside this task. Existing unrelated deleted import sidecars and untracked files were present before implementation and were not staged. Next: coordinator review and integration; no push or PR performed.
