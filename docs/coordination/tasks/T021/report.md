# T021 — THS Companions Service

## Scope and stages
- SCOUT: read worker contract, role, system-port skill, coordination rules, existing content database and collections service/test conventions. Verified the assigned branch is `worker/logic/base`.
- BRAINSTORM / PLAN: reuse the existing deep-copy content database; do not duplicate catalogs or infer equipped rolls. Sum matching source stat tuples and expose independent collection summaries.
- HUMAN APPROVAL: implement/commit authorization is the supplied T021 task contract (no on-disk brief supplied).
- IMPLEMENT: added pure `ThsCompanionsService`, deterministic scene/tests, and unified gate registration. No save, LAN, data, UI or shared contract edits.
- TEST / SELF-REVIEW: checks below passed; external coordinator review/integration remains next. No push or PR requested/performed.

## Source fidelity and public handoff (Worker 7)
Service: `sense/systems/companions/ths_companions_service.gd`, class `ThsCompanionsService`, static APIs only; no signals.

- `get_all_mounts() -> Array`, `get_mount(card_id) -> Dictionary`, `get_mounts_by_rarity(rare_type) -> Array`.
- `get_all_pets() -> Array`, `get_pet(card_id) -> Dictionary`, `get_pets_by_rarity(rare_type) -> Array`.
- Returned catalogs/records retain exact source schema and order, including nested stats/crafting outputs. Every return is isolated from the database and subsequent calls.
- `compute_companion_stats(mount_card_id, pet_card_id) -> Dictionary`: success is `{stats: Array[Dictionary]}`. `null` explicitly selects an empty slot; invalid/unknown/wrong-kind non-null IDs return `{}` for the entire request. Groups by `(statType, statDataType, statValueType)` in first-seen mount-then-pet order, independently adding `minValue`, `maxValue`, `value`. No missing stat entries are invented. Both slots null yields `{stats: []}`.
- `collection_progress(owned_card_ids) -> Dictionary`: `{mounts: summary, pets: summary}`. Each summary contains `total`, `owned_count`, `missing_count`, `owned_ids`, `missing_ids`, `fraction` (0..1), `complete`. Totals are 84 and 124. IDs follow source order, duplicates count once, unknown nonnegative IDs are ignored. Malformed ownership returns `{}` and never mutates input.
- ID/rarity validation accepts nonnegative integers and finite integral JSON floats only; strings, booleans, fractions, nonfinite and out-of-range values fail closed. Lookup failures return `{}`; filter failures return `[]`.

Exact sources: `data/companions/ths_mounts.json` (84), `data/companions/ths_pets.json` (124). All records currently have `rare_type: 0`; preserve this rather than infer rarity from names. All source stat `value` fields are zero: the service preserves these zero modifiers and separately sums the published min/max ranges. These ranges are **not** an equipped roll, base stat, or upgrade formula. For mount 43 + pet 38: stat 0 range 40..500, stat 1 range 2..15, stat 2 range 0.55..2.75; all values remain zero.

## Validation evidence
- `./tools/run_all_tests.sh` — exit 0, **25 passed, 0 failed**, Godot `4.6.stable.official.89cea1439`; source/provenance validator and all registered suites passed. Output: `all-tests.log`.
- Focused isolated headless `res://tests/ThsCompanionsTests.tscn` — exit 0, **58,231 assertions, 0 failures**. Output: `companions-tests.log`. No warnings/errors in this focused run; unified harness prints only pass/fail and removes its per-suite logs, so no additional warning audit is claimed.
- Coverage: exact source equality/schema/order and all 208 lookups, rarity filtering, every one-slot companion, all 10,416 mount/pet pairs against an independent per-tuple sum oracle, invalid IDs/types, empty/partial/full collections, duplicate/unknown ownership and nested deep-copy isolation.
- `git diff --check` — exit 0, no whitespace errors.
- `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` verified by test and unchanged source constants.

## Risks / exclusions
- No acquisition, equipment persistence, movement, pet AI, upgrades, roll generation or UI wiring is added or claimed.
- Worktree already contained 14 deleted tracked `.import` files plus unrelated untracked T002/VFX/UID files at task start. Left untouched and excluded from this task's commit; the whole worktree is not clean because of this pre-existing state.
- Coordinator should review the documented return shapes before Worker 7 wires collection/stat panels; no shared existing API was changed.
