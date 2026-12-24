# T055 — Pure encounter/drop/death bridge

## Stage and approval

IMPLEMENT → TEST → self-REVIEW complete; ready for coordinator review/integration.
The owner's T055 implement contract is the approval and fixed implementation plan.
Read-only scout confirmed the four existing service interfaces, worker rules,
coordination guide, source tables and existing test conventions before writing.
No shared contract, persistence format, UI or LAN integration was expanded.

## Sources and findings

- `sense/systems/combat/ths_combat_drop_service.gd`: detached mob, major-boss and boss-card records; overlapping Camp Fire IDs must retain both schemas.
- `sense/systems/combat/ths_status_combat_rules_service.gd`: authentic bosses have no published phases; legacy phases are provisional and remain explicitly identified.
- `sense/systems/world/ths_world_progression_service.gd` and `data/world/overworld.json`: canonical/legacy ring IDs, PK and Dialog 10 penalties.
- `assets/assets-ths/code-analysis/configs/Dialog.json`, record 10: 10/20/30% gold, 0/0/1 items, ingredients included in danger; no integer rounding or slot eligibility.
- `data/monsters/ths_mobs.json`, `data/bosses/ths_bosses.json`, `docs/wiki_cache/mobs.md`, `docs/wiki_cache/boss.md`: reward descriptions and entitlement groups. White Wolf explicitly publishes `30% receive Epic Ingredient`.
- `sense/systems/economy/ths_economy_boxes_service.gd`, `sense/items/ths_box_resolver.gd`, `data/boxes/ths_boxes.json`: pack chances exist but these encounter records publish **no entity-to-box association**. Equal IDs, similar names and rare types are not links.

## Implementation / stable handoff contracts

File: `sense/systems/combat/ths_encounter_drop_bridge.gd`, class `ThsEncounterDropBridge`.
All three public methods are static, return detached records, and do not grant rewards,
select inventory, call autoloads or change SceneTree/GameState/global RNG.
The existing economy facade may lazily initialize its read-only box catalog cache.

1. `resolve_encounter_context(zone_id: String, entity_id: Variant, hp_ratio: float = 1.0) -> Dictionary`
   - Returns `zone`, `entity`, nullable `boss_phase`, nullable `pvp_enabled`/`danger_zone`, `source_status`.
   - Zone contains canonical ID, raw detached ring tuple (null for village), village extent and source path. Unknown zone is `{}`, flags null, never a safe-zone fallback.
   - Entity keeps `mob`, `major_boss`, `boss_card`, `boss_definition`, `boss_id` separate. Names/wiki aliases and integral numeric card IDs supported; numeric strings are not coerced.
   - Legacy phases retain provisional metadata; authentic missing phases are null / `unpublished_on_wiki`; invalid HP ratios are explicit.
2. `resolve_encounter_drops(entity_id: Variant, rng_seed: int = 1) -> Dictionary`
   - Returns `ok`, `rng_seed`, `candidates`, `box_candidates`, `grants`, `unpublished_drop_rates`, source/link/eligibility metadata, catalog definition count.
   - Candidate fields: `description`, `entitlement`, nullable `probability`, nullable `selected`, `source_status`. Source order is stable.
   - A local seeded RNG rolls only explicit `% receive` clauses; missing probabilities stay null. Boss last-hit/participation/tiny-kill groups are retained, not auto-awarded.
   - `box_candidates` and `grants` remain empty: no published encounter-to-box link or concrete eligible reward grant exists. Raw box weights are not interpreted as encounter drop probabilities.
3. `resolve_player_death_outcome(zone_id: String, current_gold: int, equipped_item_count: int = 0) -> Dictionary`
   - Negative counts / unknown zones return `ok: false` and an error code.
   - Returns source penalty, mathematical `gold_drop_amount`, rate, item count and ingredient flag. Integer `gold_dropped` / `gold_remaining` are populated only for exact integer settlements; otherwise null with `gold_rounding: unspecified_in_source`.
   - Exact integer detection uses overflow-safe quotient/remainder arithmetic, including int64-max input. The floating mathematical preview has normal float precision limits.
   - `item_eligibility: unspecified_in_source`, `selected_item_slots: null`; equipped count is context, not an inferred ingredient eligibility cap.

No new signals. UI/offline/LAN callers must treat these as evaluations, not authoritative inventory grants.

## Executed validation

- Targeted isolated run: `XDG_DATA_HOME=/tmp/opencode/T055-target/data XDG_CONFIG_HOME=/tmp/opencode/T055-target/config godot --headless --path . res://tests/ThsEncounterDropBridgeTests.tscn` → exit 0, **153 checks, 0 failures**. Log: `/tmp/opencode/T055-target/target.log`; zero script/parse diagnostics.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T055-tests` → exit 0, **38 passed, 0 failed** including data validation. Console transcript: `/tmp/opencode/T055-gate.log`.
- Diagnostic scan of retained full-gate and targeted logs → **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- `git diff --check` → exit 0.
- SAVE_VERSION and PROTOCOL_VERSION remain 8; neither defining file changed.

The new suite is intentionally not registered in the unified runner (T054/coordinator ownership); it was executed separately. Tests cover canonical/legacy zones, unknown/invalid IDs, authentic missing phases, exact legacy thresholds, overlapping mob/boss IDs, reward entitlement groups, White Wolf's published probability, 40 seed replays with both outcomes, global RNG preservation, death rounding uncertainty, int64 edge, negative inputs and nested-copy isolation.

### Existing harness diagnostics (not hidden)

Full gate includes malformed JSON/invalid catalog/currency/box/shop negative-fixture diagnostics and save corruption/refusal warnings. `ThsSaveCompatibilityTests.log` includes TypedArray validation errors. Seven suites report ObjectDB leak warnings (AudioService, Boss, Combat, InventoryTransaction, LegacySystem, Survival, ThsLogic); InventoryTransaction also reports four resources still in use at exit. Eight HUD fallback warnings occur. These did not produce script/parse errors or fail the existing strict runner. The targeted new suite has none of these warnings/errors. No out-of-scope harness changes attempted.

## Scope, review and remaining risks

Only the five T055-authorized paths are included in the task commit. Existing unrelated deleted `.import` files and untracked UID/task files were present at scout and left untouched. Self-review checked source honesty, pure boundary, stable ordering and arithmetic safety; independent coordinator review remains pending.

Missing box associations, boss phases, item-slot eligibility and rounding policy are deliberate source gaps, not filled with fabricated rules. Concrete box opening / reward granting requires new authorized source evidence and a separate approved integration task. Canonical ring-to-penalty categories are inherited from the existing world service, not asserted as wiki geometry.

Next stage: coordinator review, register the standalone suite after T054 integration, then merge when approved. No push or PR performed.
