# T070 — Pure player appearance render-plan bridge

## Scope and workflow

- Worker: worker8 / ths_core_logic; branch: `worker/logic/base`.
- User's supplied T070 Task Contract is the implementation approval and scope; no on-disk `T070/brief.md` was present.
- SCOUT: inspected worker contract, coordination/role instructions, appearance resolver, sprite catalog, live paperdoll, meta runtime, gear transaction contract, existing tests, and strict runner.
- BRAINSTORM / PLAN: use the existing resolver as the sole visibility authority and catalog adapter as the sole texture-path authority. Retain semantic defaults rather than inventing starter asset IDs. No alternative architecture or balance work needed.
- HUMAN APPROVAL: explicit user `Mode: implement` and five-path scope, including requested commit.
- IMPLEMENT: three new service/test files only; no runner registration or live UI integration.
- TEST / REVIEW: targeted matrix, strict full gate, and whitespace/scope review recorded below. No push/PR or integration performed.

## Public contracts / handoff to ths_adb_art

`ThsPlayerAppearanceBridge` extends RefCounted; all APIs are static:

1. `build_render_plan(equipped_slots: Dictionary) -> Dictionary`
2. `build_render_plan_from_runtime_summary(summary: Dictionary) -> Dictionary`
3. `verify_plan_textures(plan: Dictionary) -> Dictionary`

Plan shape: `{layers: Dictionary, texture_paths: Dictionary, visibility: Dictionary, source_status: String}`. `layers` is the exact detached appearance-resolver output. `texture_paths` always contains body, eyes, face_hair, hair, helmet, boots; hidden/unequipped slots are empty strings. `visibility` contains the resolver's seven `*_visible` flags, including `bare_feet_visible`. Empty default body/eyes paths mean **retain the base rig defaults**, not hide them. No bare-feet texture is fabricated.

The runtime-summary adapter accepts `active_loadout` and supplies absent helmet/boots from optional `gear_loadout`; an explicit active key, even null, wins. Gear descriptors support the existing `card_id` alias. Other gear slots are ignored. Malformed containers degrade to empty dictionaries. Descriptors are copied before normalization.

`source_status`: `unequipped` when no visible equipped layer needs art; `verified` when all resolved art uses non-placeholder existing PNGs; `fallback` when at least one visible layer uses the catalog's verified question icon; `missing` if a required resolver result cannot be verified. Missing overrides fallback. Verification is of files, not cut-out rig dimensions or art identity.

Verifier shape: `{ok: bool, checked: int, missing: Array[String]}`. Checked counts every nonempty entry, including duplicate paths. Missing strings are sorted; invalid entries fail closed. Omitted texture_paths is empty; a malformed container fails with missing `texture_paths`.

No signals, nodes, SceneTree mutations, resource loading, saves, RPCs, or persisted fields added. Existing sprite catalog indexing is reused. `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` are unchanged.

## Validation

- Targeted isolated Godot 4.6: `/tmp/opencode/T070-target/target.log`: **247 assertions, 0 failures**, no `SCRIPT ERROR:` or `Parse Error:`. Covers starter defaults, 32 hair/helmet/boots/allow combinations, numeric skin catalogs, known sprite path, unknown-art fallback, malformed values, actual meta runtime command/summary, gear supplements and override precedence, verifier failures, deterministic results and nested copy isolation.
- Initial targeted run exposed an invalid test fixture: runtime commands require a catalog hair ID rather than a basename. Corrected test fixture to use the real hair catalog; no runtime changes were necessary.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T070-tests` -> exit 0, **42 passed, 0 failed**. Combined full and targeted logs contain **0 `SCRIPT ERROR:` and 0 `Parse Error:`**.
- Existing suite diagnostics remain visible in retained logs: ambiguous currency/box IDs and duplicate fixture ID warnings (`ThsLogicTests`); intentional corrupt-save JSON/backup diagnostics (`SaveFixtureTests`, `ThsSaveCompatibilityTests`, `ThsLanTwoPeerSimulationTests`, `SurvivalTests`, `LegacySystemTests`); typed-array rejection (`ThsSaveCompatibilityTests`); missing HUD (`OverworldTests`, `AppearanceTests`); missing shop item/invalid snapshots (`InventoryTransactionTests`); ObjectDB leaks (`CombatTests`, `BossTests`, `InventoryTransactionTests`) and four resources retained (`InventoryTransactionTests`). These are not GDScript parse/script errors; strict runner passes. No such diagnostics in the targeted bridge suite.
- `git diff --check`: exit 0 before closeout. Only the five authorized paths are staged/committed; unrelated starting changes are excluded.

## Review / limitations

- Scope review: only five authorized files are to be committed. Pre-existing deleted `.import` files and untracked UIDs/task files are unrelated and untouched.
- New suite deliberately not registered in runner: coordinator owns registration after T068; targeted scene executed separately.
- This is a pure plan only: live rig/UI wiring and visual validation are out of scope. Catalog fallback is visibly flagged, not presented as exact equipment art. Existing rig has no dedicated face-hair/body-plan API; consumer integration must respect its capabilities.
- Proposed next stage: coordinator review, register the suite after T068, then wire consumers using these contracts.
