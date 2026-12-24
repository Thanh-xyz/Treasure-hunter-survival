# T086 — Final War presentation bridge

## Scope and workflow

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL: supplied implement-mode task contract authorizes this narrowly scoped static bridge, tests, gate registration and commit on `worker/logic/base`. No on-disk T086 brief existed; the supplied task contract is the scope of record.

IMPLEMENT → TEST → REVIEW: implemented a `RefCounted` static adapter using explicit preloads, preserving the existing project and data. No UI, persistence, network, clock, inventory, RNG or event-activation changes. No push or PR authorized/performed.

## Sources inspected

- `sense/systems/final_war/ths_final_war_service.gd` (inspected first).
- `sense/systems/assets/ths_sprite_catalog_service.gd` (inspected second).
- `data/final_war/ths_final_war.json` and `docs/wiki_cache/final-war.md`.
- Content database binding, existing Final War tests, Viking presentation bridge/tests, unified harness, worker contract, role and coordination instructions.

## Implementation and handoff

`sense/systems/final_war/ths_final_war_presentation_bridge.gd`, class `ThsFinalWarPresentationBridge`:

- `get_final_war_overview() -> Dictionary`: detached full service rules and provenance, three phases, two reward brackets/tiers. Counts refer to published reward groups, **not** participant counts. `schedule_status`, `points_status` and `reward_formula_status` are `unpublished_on_wiki`; `event_calendar` is null.
- `get_final_war_cards() -> Array[Dictionary]`: ten stable cards: `overview`, `entry`, `mechanics`, `phase_preparation`, `phase_siege`, `phase_rewards`, `capture`, `victory`, `rewards_top_1`, `rewards_top_2_12`. Each has `{id, title, subtitle, icon_path, details: Array[String], source_status}`. `source_status = published_wiki` denotes sourced sections, not publication of their explicitly unknown fields. All arrays/dictionaries are detached.
- `verify_final_war_icons() -> Dictionary`: `{ok: bool, total: int, missing: Array[String]}`, checking every returned card's `res://` PNG on disk. Total is card count, not unique icon count.
- All icons resolve through `ThsSpriteCatalogService`. Boss/currency markers and verified question fallback are explicitly presentation markers, never claimed to be exact reward art. Reward IDs retain original suffixes without inferring unsuffixed quantities. No reward grants or box probability calculations.
- Phase subtitles distinguish published UTC time-of-day windows from unpublished calendar dates. The source's season-34 example is not promoted to a current season or date.

## Review

Static review confirms only the six authorized files are selected for the task commit. Existing unrelated deleted `.import` files and untracked UID/other task files were present before work; they are left untouched and excluded. Save and protocol constants remain 8. No balance/data changes. No independent reviewer or visual claim; this is a pure service self-review.

## Validation

- Targeted isolated-XDG Godot 4.6 scene: **94 checks, 0 failures**, exit 0; no script/parse diagnostics. Initial local test caught decimal formatting from JSON numeric values; fixed integer rendering and reran successfully.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T086-tests`: exit 0, **52 passed, 0 failed** (51 Godot scenes plus data validator). Gate console: `/tmp/opencode/T086-gate.log`.
- Scan of all 52 retained gate logs plus targeted log: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- `git diff --check`: exit 0. Registration review: exactly 51 unique Godot suites, new suite registered once.
- Non-gating existing diagnostics remain visible in retained logs: ObjectDB leak warnings (AudioService, Boss, Combat, InventoryTransaction, LegacySystem, Survival, ThsLogic); four resources still in use (InventoryTransaction); HUD-not-found fallbacks (Appearance, LegacySystem, Overworld, Survival, ThsLogic); corrupt JSON/save backup and invalid-snapshot fixtures (SaveFixture, LegacySystem, Survival, ThsSaveCompatibility, ThsLanTwoPeerSimulation, InventoryTransaction); missing shop-item fixture; ambiguous IDs/invalid-root/invalid-ID/parallel-season/duplicate-ID and discriminator fixtures (ThsLogic). The targeted bridge suite has none of these warnings/errors. These are not GDScript parse/runtime diagnostics.

## Risks / next stage

Calendar, points, reward formulas, ticket quantities, entry level, building costs/stats and random-box contents/probabilities remain unpublished. Fallback/section art is intentionally generic. UI wiring remains outside this task; Agent 7 may consume these detached presentation contracts after coordinator review/integration. No save migration or protocol change is needed.
