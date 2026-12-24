# T076 — Live session stats presentation

## Stage and authorization

IMPLEMENT → TEST → REVIEW. The owner-provided T076 task is the scoped implementation approval. Branch: `worker/art/base`; only the two authorized UI scripts and T076 evidence are included. No save, LAN, gameplay, data, asset, or shared-contract edits.

## Investigation / implementation

- Read the worker contract, role, parity skill, coordination rules, bridge implementation and tests, HUD/menu signal wiring, and runtime gear command surface.
- `MobileHud` now refreshes its eight published rows through `compute_effective_stats` and `format_hud_stat_rows` on runtime updates, normal refreshes, and HP changes. Capacity bonuses never heal current HP.
- `GameMenu.session_base_stats(player)` is a presentation-only native-unit adapter shared by both views. Speed uses native `CharacterStats.move_speed`, without the old HUD-only `/60` conversion; chance units are unchanged.
- Character Details subscribes to the runtime signal, marks only its existing `hero` view dirty, and shows supported effective values plus a conditional `Session Stat Bonus` block. Each nonzero contributing stat shows Base + Gear Bonus = Effective; Companion Bonus is explicitly named and added when present, including contributions that cancel one another.
- Power continues using the existing caller-owned `compute_combat_power` path, unmodified. No session power formula is introduced.
- All 15 meta routes, seven legacy tabs, existing signals and entry points remain intact. No new production assets.

## Validation and visual review

- ADB online; 720×1600 SM-A047F. Read-only live capture saved as `adb_live.png`. Fresh device parity is not required for this additive session-only arithmetic UI.
- `RenderLiveStats.tscn` under Xvfb, Godot 4.6 compatibility renderer, isolated `XDG_DATA_HOME`/`XDG_CONFIG_HOME`: **21 checks, 0 failures**, exit 0; **0 SCRIPT ERROR / 0 Parse Error** on the final render.
- Real `GameState.dispatch_meta_command` equips card 1 with explicit arithmetic fixture rolls HP +100 / ATK +25 / DEF +40. Verified HUD 150/150 → 150/250, ATK 12 → 37, DEF 0 → 40, unchanged Power 114, and an already-open Character view adding all three equations reactively. Unequip restores the base rows and removes the summary.
- Four 720×1600 captures: boosted/base HUD and boosted/base Character. Images were visually opened and reviewed; initial startup overlay was corrected in the harness before final proof generation.
- `tools/adb_inspect.sh compare` joins `hud_boosted.png` + `character_boosted.png` into `docs/reports/visual-diffs/T076_live_stats_hud_character.png` (1456×1636 including tool border/header).
- Unified gate command: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T076/gate`: exit 0, **46 passed, 0 failed**. Final evidence is copied into `gate.log`; per-suite retained logs remain in the specified directory. Scan of every retained suite log: **0 SCRIPT ERROR / 0 Parse Error**.
- Additional isolated headless `tests/ThsPlayerStatsBridgeTests.tscn`: **176 assertions, 0 failures**, exit 0, no script/parse errors (`bridge.log`). This newly merged suite is not yet listed in the 46-suite runner; the runner was not modified.
- `git diff --check`: exit 0. Reviewed scoped diff and two-panel proof before committing.

## Warnings / limitations

- Xvfb reports XCreateIC and unsupported V-Sync warnings; Main scene startup reports the existing Player HUD fallback warning. No script/parse errors in final render.
- Early development render failed because the newly merged bridge was absent from the local global-class cache. Explicit preloads remove that cache dependency. The failed run was stopped and rerun successfully; only final logs are committed.
- Session bonuses remain presentation-only, as requested. Save version 8 and protocol version 8 are untouched. No claim that equipment now changes combat simulation.
- Direct companion fixtures are covered by the separately executed bridge suite rather than this three-roll visual harness.
- Pre-existing untracked T001 and UID files were left untouched and excluded from the commit.

## Handoff / next stage

Review and integrate the scoped commit. Stable surfaces: `GameState.meta_runtime_updated`, `get_meta_runtime_summary()`, existing `MobileHud.bind_player`, `GameMenu.open/open_tab`, and the added presentation helper `GameMenu.session_base_stats`. Evidence node name: `SessionStatBonus/Values`. Do not reuse the presentation helper as an authoritative combat/save adapter.
