# T060 — Register bridge suites and expand QA sweeps

## Scope and stages

- SCOUT: read worker contract, lane coordination, role, system-port skill, existing runner and both sweep suites; inspected T055/T056/T058 implementations and dedicated tests.
- BRAINSTORM / PLAN: append two registered scenes and additive compatibility/integration groups; use synthetic rolled instances only for arithmetic and catalog-derived identities for presentation. No runtime, data, save schema or networking changes.
- HUMAN APPROVAL: implement/commit authorization is the supplied T060 task contract on `worker/meta/base`.
- IMPLEMENT: runner now has 41 Godot scenes plus the data validator (42 checks). All original test groups/helpers remain unchanged.
- TEST: final strict gate passed; exact evidence below.
- REVIEW: local diff review confirms writes limited to the five authorized paths, existing groups retained, no production logic changes. Coordinator cross-review/integration remains next; no push/PR requested.

## Coverage added

- Save compatibility: encounter context, seeded drop candidates and fractional death output JSON round-trip/deep-copy isolation; gear transaction JSON with numeric stat keys and re-computation from parsed loadout; facade reply/summary JSON, bidirectional caller/output isolation, untouched save/backup bytes, exact v8 snapshot invariance and transient revision reset on load.
- Integration M13: equip/swap, complete stat deltas, aggregate parity, catalog-backed presentation label/icon and unequip.
- Integration M14: four legacy zone aliases, canonical world penalties, danger/PvP parity, status-service legacy phase boundary, THS unpublished phase semantics and no inferred reward grants.
- Integration M15: real GameState facade dispatch, exactly one signal for mutation, listener mutation isolation, silent no-op/rejection, immutable persisted profile and complete v8 snapshot.

## Validation notes

- Final `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T060/gate`: exit 0, **42 passed, 0 failed** on Godot 4.6.stable.official.89cea1439.
- All retained `.log` files: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**.
- Data validator: **0 Errors, 2 Warnings** (existing source-validation warnings).
- `ThsSaveCompatibilityTests`: **245 public APIs, 723 round-trips, 677424 assertions, 0 failures**.
- `ThsMetaIntegrationTests`: **15 groups, 514 mutation cases, 13650 assertions, 0 failures**.
- Registered suites: encounter bridge **153 checks, 0 failures**; GameState bridge **87 assertions, 0 failures**.
- `bash -n tools/run_all_tests.sh` and `git diff --check`: exit 0.
- First gate: 41 passed, 1 failed. M15 compared normalized runtime integer IDs to catalog float IDs using type-sensitive dictionary equality. Corrected the test expectation with the existing runtime number normalizer; no production fix required.
- Pre-existing diagnostics retained because original groups must remain unchanged: save corruption/invalid snapshot fixtures, ambiguous/invalid catalog and box fixtures, missing-item fixture, missing HUD warnings, ObjectDB/resource exit warnings, and T049 poison helper attempting to insert a Dictionary into a typed String array. These are not `SCRIPT ERROR:` or `Parse Error:` diagnostics. The strict runner does not claim zero generic engine ERROR lines.
- No visual result claimed; icons are checked for valid presentation metadata and file existence only.

## Risks / handoff

- SAVE_VERSION and PROTOCOL_VERSION remain 8; no persistence or protocol migration.
- Runtime facade is transient; these tests intentionally do not propose persisting its state.
- Source-unknown phase, reward probability, item selection and gold rounding remain unknown/null.
- Unrelated pre-existing untracked task directories and `.gd.uid` files were not staged or modified intentionally.
- Next: coordinator review and integration; follow up existing harness diagnostics in a separately authorized task.
