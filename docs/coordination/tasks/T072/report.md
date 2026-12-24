# T072 — Pure live player-stat aggregation bridge

## Scope and workflow evidence

- Worker8 / ths_core_logic, `worker/logic/base`. The supplied T072 task is explicit implementation and commit approval; no on-disk T072 brief existed.
- SCOUT: read worker contract, coordination guide, role/skill, then the required runtime controller, gear transaction service, companions service and enums before implementation. Also inspected gear progression, companion catalogs, existing bridge/tests, live HUD and strict runner.
- BRAINSTORM / PLAN: a static adapter consumes existing summaries, exposes separate contributions, and formats only the specified display rows. Do not access GameState, roll catalog ranges, convert units, infer synergy, or invent power. User-approved architecture and five-path scope retained.
- IMPLEMENT: one pure RefCounted service, one headless scene/script, and this report/result. No UI, runner, data, save, protocol or shared contracts modified.
- TEST / REVIEW: targeted numeric/shape/copy/integration tests, full strict gate, log scan and scope/whitespace review below. Review is worker self-review; coordinator integration review remains next. No push or PR.

## Public contracts / handoff to ths_adb_art

`ThsPlayerStatsBridge` has two public static APIs and no signals:

1. `compute_effective_stats(base_stats: Dictionary, runtime_summary: Dictionary) -> Dictionary`
   - Input summary is `ThsMetaRuntimeController.get_state_summary()`, not the outer LAN facade envelope. Callers with `meta_summary` must unwrap it.
   - Returns `{base_stats, gear_bonus, companion_bonus, effective_stats, shield_timer, power_formula_status}`. Each of the four dictionaries independently contains exactly `max_hp, hp, atk, speed, def, dodge, crit, lifesteal`.
   - Base numeric values are finite, nonnegative, default zero. Signed finite bonuses remain visible in their breakdowns; effective totals are nonnegative. HP is capped by effective max_hp, not healed when capacity increases. Base HP remains auditable before the effective capacity clamp.
   - Mapping: HEALTH=0 -> max_hp; DAMAGE=1 -> atk; MOVE_SPEED=9 -> speed; DEFENSE=5 -> def; DODGE=10 -> dodge; CRITICAL=2 -> crit; LIFE_STEAL=11 -> lifesteal. No HEALTH -> current-HP grant, ATTACK_SPEED alias, accuracy mapping or hidden conversion.
   - Gear: only nested `gear_stats.stats`, with integer enum or exact canonical decimal-string keys. Ambiguous int/string aliases reject that stat rather than double-count. Unknown/noncanonical keys and malformed/nonfinite values contribute zero independently of valid siblings.
   - Companions: only `companions.stats` array rows with supported numeric enum and explicit numeric `statDataType=0`, `statValueType=0`, finite `value`. Sum `value` only, never minValue/maxValue, owned IDs, upgrade rates, or guessed modifiers. Source integral-float enum fields are accepted. Other modifier types fail closed.
   - Preserve nonempty String `guard.formatted_timer`; absent/malformed/empty timer defaults to `00:00:00`.
   - `power_formula_status` is always `unpublished_on_wiki`; there is no numeric power field.
   - Integer sums preserve precision; signed integer and float overflow saturate to finite type boundaries. This is defensive normalization, not a gameplay balance cap. No probability cap, percent conversion, speed conversion or rounding is introduced.
2. `format_hud_stat_rows(effective_bundle: Dictionary) -> Array[Dictionary]`
   - Ordered keys: `hp, atk, speed, def, dodge, crit, lifesteal, shield_timer`.
   - Row schema: `{key: String, label: String, value: number|String, text: String}`; HP additionally has numeric `max_value`, and text `hp/max_hp`. Other numeric text uses `str(value)` in unchanged source units; timer text/value is the preserved string.
   - Exactly eight rows match the eight keys explicitly requested. The existing HUD's ninth, top power row remains caller-owned; adding it here would fabricate an unpublished formula. English semantic labels are provided; localization/visual formatting belongs to UI.
   - Formatter handles malformed bundles safely and does not mutate the bundle. All returned dictionaries/arrays are detached from inputs, siblings, and subsequent calls.

No autoload access, catalog reads, filesystem reads, scene/resource loads, persistence, RPCs, new signals or GameState mutation in the service. SAVE_VERSION and PROTOCOL_VERSION remain 8.

## Source fidelity

- `data/companions/ths_mounts.json`: 253 stat rows; `data/companions/ths_pets.json`: 346 rows. All source modifier pairs are `(0, 0)`, all published `value` fields are zero. Equipped live companions therefore honestly contribute zero today; range bounds must not be displayed as rolled stats.
- Nonzero companion test fixtures exercise additive transport facts only, not claimed catalog rewards or newly invented balance. Rolled gear fixtures similarly exercise the existing gear transaction contract.
- Enum identities and runtime nested shapes are taken directly from the required source services; only already published HUD stat families are recognized.

## Validation evidence

- Target: isolated `XDG_DATA_HOME=/tmp/opencode/T072-target/data`, `XDG_CONFIG_HOME=/tmp/opencode/T072-target/cfg`, Godot `4.6.stable.official.89cea1439`, scene `res://tests/ThsPlayerStatsBridgeTests.tscn` -> **exit 0, 176 assertions, 0 failures**. Log: `/tmp/opencode/T072-target/target.log`.
- Covers empty summaries; all canonical stats; real gear-service integer summaries; real runtime string-key rolled gear equip/unequip, companions equip and guard; unchanged HP on capacity gain; live zero-valued companion ranges; explicit additive companion fixtures; all enum mappings; signed/clamped totals; integer precision and positive/negative overflow; NaN/Inf/bool/string/object rejection; malformed containers/rows/enums; alias collision; copy isolation and deterministic ordered display rows.
- Initial target run exposed test-fixture mistakes: runtime accepts JSON-object string keys, not integer roll keys; source/runtime dictionaries differ in numeric representation. Corrected fixtures to real wire-compatible keys and tested companion shape plus explicit values. No runtime changes were needed. Final target is clean.
- Full strict command: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T072-tests` -> **exit 0, 45 passed, 0 failed** (44 registered suites plus data validator). Console log: `/tmp/opencode/T072-full-gate.log`.
- Combined full-suite and final targeted logs: **0 `SCRIPT ERROR:`; 0 `Parse Error:`**.
- Passing existing suites still emit fixture diagnostics: ambiguous/invalid/duplicate catalog entries (`ThsLogicTests`); corrupt JSON/backup fixtures (`SaveFixtureTests`, `ThsSaveCompatibilityTests`, `ThsLanTwoPeerSimulationTests`, `SurvivalTests`, `LegacySystemTests`); intentional typed-array rejection (`ThsSaveCompatibilityTests`); missing HUD (`ThsLogicTests`, `OverworldTests`, `SurvivalTests`, `LegacySystemTests`, `AppearanceTests`); missing shop item/invalid snapshots (`InventoryTransactionTests`, `SurvivalTests`, `LegacySystemTests`); ObjectDB leaks (`ThsLogicTests`, `CombatTests`, `BossTests`, `SurvivalTests`, `LegacySystemTests`, `InventoryTransactionTests`); four retained resources (`InventoryTransactionTests`). These are not hidden or claimed fixed. Targeted bridge emits none of these warnings/errors.
- `git diff --check` and staged whitespace/scope review pass. Only the five authorized paths are committed with the requested message; pre-existing deleted imports and untracked UID/task files are left untouched.

## Remaining work / next stage

- Coordinator registers ThsPlayerAppearanceBridgeTests and ThsPlayerStatsBridgeTests after T071, as explicitly requested; runner unchanged here.
- Coordinator reviews and wires MobileHud/Character Details using this stat breakdown and existing base-stat unit contract. No visual or live UI integration is claimed.
- Catalog companions remain zero until actual published rolled contributions exist in the runtime contract. Unknown modifier types are intentionally unsupported; no synergy/power formula inferred.
