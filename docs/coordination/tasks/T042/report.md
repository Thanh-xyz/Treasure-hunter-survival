# T042 — Save compatibility across all 16 merged THS services

## Scope and workflow

- Worker: `worker9` / `ths_meta_qa`; mode: implement.
- Worktree: `meta`; branch: `worker/meta/base`.
- SCOUT: read worker contract, coordination rules, system-port skill, existing T031 suite, unified harness, and the exact four new service implementations. Inspected existing crafting/appearance tests to verify source record schemas.
- BRAINSTORM / PLAN: retain every T031 assertion and helper unchanged; add a separate reflective static-API sweep, source-derived success fixtures, recursive JSON comparison and nested output-mutation probes.
- HUMAN APPROVAL: the supplied T042 implementation contract authorizes this specific scope and commit.
- IMPLEMENT → TEST → REVIEW: complete. Coordinator review/integration is the proposed next stage; no push or PR performed.

Only the test and the two authorized task artifacts are changed. No production rules, data, save version, protocol version, autoload, scene or harness edits. Existing unrelated untracked files were left untouched.

## Implementation and inspected APIs

| Service | Public static APIs swept |
| --- | --- |
| `ThsWorldProgressionService` | 12: `get_overworld`, `get_dig_tiles`, `get_loot_tables`, `get_objects`, `get_dig_tile`, `get_loot_table`, `get_square_block`, `list_zones`, `zone_at`, `is_danger_zone`, `is_danger_at`, `get_death_penalty` |
| `ThsCraftingUpgradeService` | 11: `get_equipment_balance`, `get_all_equipment_templates`, `get_equipment_template`, `get_gem`, `get_all_gems`, `can_fuse_gems`, `preview_upgrade_cost`, `preview_upgrade_multiplier`, `get_all_ingredients`, `get_ingredient`, `get_ingredients_by_tier` |
| `ThsStatusCombatRulesService` | 9: `get_all_statuses`, `get_status`, `get_status_ids`, `get_spawn_rules`, `get_zone_spawn_rule`, `get_boss_schedules`, `get_source_metadata`, `get_boss_definition`, `resolve_boss_phase` |
| `ThsCharacterAppearanceService` | 6: `get_appearance_config`, `get_skins_by_section`, `get_skin`, `get_cosmetics_by_section`, `get_cosmetic`, `resolve_paperdoll_layers` |

The original 207-API sweep remains unchanged; 38 additional public static APIs produce **245 APIs across 16 services**. Reflection also discovers future public methods and fails explicitly when a new argument type needs a fixture.

Each new API probe uses the original save/load verification before and after invocation, checks both v8 constants, serializes its returned payload, recursively checks parsed shape/keys/values and canonical `JSON.stringify` → `JSON.parse_string` stability, mutates every nested returned array/dictionary, and compares a fresh service call with the original output. Caller arguments, live save snapshot, primary bytes and backup bytes must remain intact; another full save/load round-trip follows mutation.

Success fixtures additionally cover world records and zone penalties; equipment, gems and fusion; unresolved upgrade costs and null ingredient tiers; status definitions, legacy boss phase thresholds and authentic boss metadata; every skin/cosmetic section; and nested paperdoll descriptors with nulls, integers, fractions, helmet hair flags and default body/eyes. Paperdoll input mutation is checked in the reverse direction as well. Source IDs and rules are read from service catalogs/data; the arbitrary `qa-visual` descriptor is not a balance number or a production asset claim.

The existing legacy-v6 fixture is migrated once by the unchanged seed group, then remains the canonical v8 baseline throughout all 16 services. Equipment/sockets, companions, inventory, quests, profile, claims, migration log and lost-and-found are checked throughout. Only the intentionally volatile `saved_at` field is omitted from structural baseline comparisons; its presence/type is still asserted. This is non-interference testing, not a new persistence contract for transient service outputs.

## Executed validation

1. Targeted Godot 4.6 suite, isolated storage:

   ```sh
   XDG_DATA_HOME=/tmp/opencode/T042/targeted/data \
   XDG_CONFIG_HOME=/tmp/opencode/T042/targeted/cfg \
   godot --headless --path . res://tests/ThsSaveCompatibilityTests.tscn
   ```

   Final log: `/tmp/opencode/T042/targeted.log` — exit **0**; **245 APIs, 708 round-trips, 675,725 assertions, 0 failures**; **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**.

2. Full strict gate:

   ```sh
   ./tools/run_all_tests.sh --keep-logs /tmp/opencode/T042/gate
   ```

   Summary: `/tmp/opencode/T042/gate-summary.log` — exit **0**; **33 passed, 0 failed** (validator plus 32 configured scenes). The save suite repeats exactly the targeted counts. Scan of all retained gate logs: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**, **0 `FAIL:`**. Validator: **0 errors, 2 warnings**.

3. `git diff --check` — exit **0**. Review of the test diff confirms **154 added lines, 0 removed lines**; all original T031 test groups/assertions are retained unchanged.

During initial validation, a new success fixture incorrectly addressed ingredient `id` rather than `card_id`; it was corrected in test code. Both final runs above were executed after that correction and are clean of script diagnostics.

## Known diagnostics and limitations

- Expected negative fixtures still print `ERROR: Parse JSON failed` and corrupt-save/invalid-snapshot warnings, including six corrupt-save warnings in this suite. These are not GDScript `Parse Error:` diagnostics; rejection, recovery and byte-preservation assertions pass.
- Other existing suites emit intentional catalog ambiguity/invalid-row/invalid-root/season-reward and missing-shop-item diagnostics, plus HUD fallback warnings. Full logs are retained rather than filtered.
- Six existing suites (`BossTests`, `CombatTests`, `InventoryTransactionTests`, `LegacySystemTests`, `SurvivalTests`, `ThsLogicTests`) emit ObjectDB leak warnings; one resource-in-use exit diagnostic is also present. No harness or unrelated suite fixes are in scope.
- JSON normalizes integer numbers to floats on parse; tests require equal numeric values, not impossible preservation of GDScript integer type identity. Null/boolean/string types and array/dictionary structures are checked explicitly.
- Coverage guarantees all declared public APIs, not every possible input combination or catalog ID. The complete collection-returning APIs are recursively checked; successful single-record paths use representative source IDs.
- No unresolved scope or shared-contract questions. No save migration, LAN change or UI handoff is needed.

## Handoff

Commit only the three authorized files using:

`test(save): expand save compatibility checks to all 16 THS services (T042)`

Next: coordinator review and integration into `develop`, preserving `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8`.
