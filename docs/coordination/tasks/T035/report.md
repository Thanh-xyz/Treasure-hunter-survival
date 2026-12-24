# T035 — Crafting, enhancement and socket previews

## Stages and scope
- SCOUT: read worker contract, role, coordination guide, four authorized JSON sources, existing GemCatalog/ingredient facade and test runner. Branch `worker/logic/base` confirmed. Existing unrelated deletions/untracked files were present before work and are left untouched.
- BRAINSTORM/PLAN: source-only inspection and deterministic previews; delegate synchronized ingredient lookup to ThsContentDatabase; reject malformed inputs rather than clamp/coerce strings or booleans. No shared state/save/network changes.
- HUMAN APPROVAL: user T035 implement contract authorizes these files and commit.
- IMPLEMENT/TEST/REVIEW: completed within allowed paths. No push/PR performed; coordinator review/integration remains next.

## Fidelity decisions
- Equipment balance has level range 1–10 and linear growth 0.12, but **no enhancement cost formula or costs**. Valid nonterminal cost requests return `{resolved:false, reason:"missing_upgrade_cost_config", cost:null, current_level, next_level, rarity, source}`. Invalid/max-level requests return `{}`. Never treats missing costs as free or borrows unrelated ItemData upgrade numbers.
- Multiplier is total equipment **budget** growth `1 + growth_per_level * (level - min)`, not uniform multiplication of each stat (growth shares differ). Invalid level returns 0.0.
- Gem records expand 11 types × 4 tiers into 44 canonical GemCatalog-compatible IDs; raw type and tier definitions preserved. Fusion checks one same-ID fusion using source `fuse_cost`, rejecting terminal tiers. This is not transaction authorization.
- All 30 ingredients preserved verbatim, including five null-tier config-only/unresolved entries. Tier queries include tier 5 and never classify null-tier entries. Legacy provisional gems/equipment remain distinct from synchronized ingredients.

## Public handoff to ths_adb_art
Service: `sense/systems/crafting/ths_crafting_upgrade_service.gd`, class `ThsCraftingUpgradeService`, static APIs; no signals or persistence fields.
- `get_equipment_balance() -> Dictionary`: raw deep copy.
- `get_equipment_template(template_id: Variant) -> Dictionary`: exact string ID; unknown/invalid `{}`.
- `get_all_equipment_templates() -> Array`: raw rows in source order.
- `get_gem(gem_id: Variant) -> Dictionary`: exact canonical `<type>_<tier>` string only; raw type fields plus `id`, `type`, integer `tier`, raw `tier_definition`, computed `value`; invalid `{}`.
- `get_all_gems() -> Array`: sorted type ID then source tier order.
- `can_fuse_gems(gem_id: Variant, count: Variant) -> bool`: one fusion eligibility by count only; false for malformed/insufficient/max tier.
- `preview_upgrade_cost(current_level: Variant, rarity: Variant) -> Dictionary`: unresolved contract above. UI must not enable upgrade spending without `resolved == true`.
- `preview_upgrade_multiplier(level: Variant) -> float`: budget scaling above; 0.0 invalid.
- `get_all_ingredients() -> Array`, `get_ingredient(card_id: Variant) -> Dictionary`, `get_ingredients_by_tier(tier: Variant) -> Array`: raw facade-delegated deep copies; unknown/invalid empty. Null tiers retained only in all/ID queries.
- Numeric inputs accept finite integral int/float values, reject bool/string/fraction/nonfinite/out-of-range. Returned nested containers are caller-owned.
- Source constants: `BALANCE_PATH`, `TEMPLATES_PATH`, `GEMS_PATH` identify the authorized resource paths; no new mutable public state.

## Executed evidence
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T035-logs`: exit 0; **31 passed, 0 failed** on Godot 4.6.stable.official.89cea1439.
- New suite: **792 assertions, 0 failures**. Tests source equality, all IDs, GemCatalog interoperability, exact growth/cost absence, fusion boundaries, malformed values, deep-copy mutation isolation, ingredients and v8 constants.
- All retained logs: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**.
- `git diff --check`: exit 0.
- `SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8` unchanged and asserted.

### Existing harness diagnostics (not hidden)
New suite has no warnings/errors. Other passing suites emit expected negative-fixture errors (ambiguous/missing IDs, invalid source rows/season rewards, malformed save JSON, unknown shop item), corrupt-save backup/refused-snapshot warnings, HUD fallback warnings, ObjectDB leaks, and InventoryTransactionTests' four resources still in use at exit. Raw output is retained in `/tmp/opencode/T035-logs/*.log`.

## Remaining risk / next stage
No cost can be resolved from the approved balance source. Coordinator must obtain approved cost data before enabling actual enhancement transactions. This task supplies inspection/previews only, not inventory mutations, recipes, success rolls or persisted upgrades. Next: cross-review and integrate the scoped commit.
