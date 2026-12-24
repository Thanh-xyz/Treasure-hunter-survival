# T030 — Character Details / World Map polish

## Stage and scope
- SCOUT → targeted chrome/fit strategy → PLAN/HUMAN APPROVAL: supplied T030 implement contract → IMPLEMENT → TEST → local REVIEW. Ready for coordinator review; no push/PR.
- Branch: `worker/art/base`. Runtime change: only `sense/ui/mobile/game_menu.gd`. Save, network, balance, meta panel and route IDs unchanged.

## Inspection and changes
- Before renders: `character-before.png`, `map-before.png`, both 720×1600. The map's 650 px minimum canvas forced the outer page from x34 to x714 instead of the intended x686; long bilingual filters and inline land badges competed for width.
- Updated map fits the same pin coordinate system inside the inset panel (outer right edge x686), uses compact Vietnamese filters with licensed sprite icons, stacks land name/badge, and shortens action captions without changing callbacks. Water tiles now explicitly ignore native texture minimum sizes.
- Character: licensed inset chrome on stage, power and attributes; centered title banner; transparent paperdoll frame instead of the opaque nested rectangle; integer 4× paperdoll scale; flexible two-column stat widths with protected values and tooltip/ellipsis support. All twelve attributes remain visible.
- `GemPanel.apply_panel_chrome()` is local to Character/Map and their cards; leaving these pages restores the prior page theme. Seven legacy tabs, eleven meta routes and `ThsMetaPanelScript` preload are intact.
- Existing verified manifest assets reused: `th.ui.buttons.button_0_7104`, `th.ui.buttons.button1_0_6916`, `th.animations.general.main_village`, `th.map.rocks.rock0_7122`, `th.bosses.icons.green_dragon_icon`. No new production assets or manifest edits.

## Reference limitations (partial fidelity, not pixel-exact)
- `adb_state: online`; `tools/adb_inspect.sh status` reported SM_A047F, 720×1600. Fresh capture showed a login dialog, not an authenticated character/map page. No login, purchase or account mutation attempted. `live-screen.png` is account-identifier-redacted evidence.
- The brief's `docs/original-captures/original-character-tab-2.png` is absent. Its supplied comparison actually shows a VIP page beside a loading screen. Existing T013 character-labelled captures also show the world HUD, not the Character Details page. Thus this pass verifies concrete fit/chrome/readability improvements, not exact reference geometry. Current design drafts predate the authorized synchronization decisions; no design/rules expansion made.
- World-map continent/decoration and paperdoll equipment/pedestal remain existing approximations. Request authenticated, correctly labelled reference screens for the next fidelity pass.

## Reproduction and results
The original render fixtures have stale HUD lookup/startup-gate handling and hard-coded out-of-scope output paths. Task-local `render.gd` instantiates their original `.tscn` fixtures, reuses their equipment/title setup, and adapts only gate dismissal, HUD lookup and output paths in memory. Original fixture files are untouched. Their printed screenshot paths remain upstream text; actual output paths are supplied below.

```sh
export XDG_DATA_HOME=/tmp/opencode/T030/data
export XDG_CONFIG_HOME=/tmp/opencode/T030/config
export LIBGL_ALWAYS_SOFTWARE=1
xvfb-run -a godot --path . --rendering-method gl_compatibility --resolution 720x1600 --script docs/coordination/tasks/T030/render.gd -- character_menu docs/coordination/tasks/T030/character-details.png
xvfb-run -a godot --path . --rendering-method gl_compatibility --resolution 720x1600 --script docs/coordination/tasks/T030/render.gd -- map_view docs/coordination/tasks/T030/world-map.png
xvfb-run -a godot --path . --rendering-method gl_compatibility --resolution 720x1600 res://docs/coordination/tasks/T030/MenuProbe.tscn
./tools/run_all_tests.sh
git diff --check
```

- Final renders: 720×1600 each, Godot 4.6 / Mesa llvmpipe OpenGL compatibility; visually inspected after changes. Logs beside images.
- `tools/adb_inspect.sh compare` combined final views into `docs/reports/visual-diffs/T030_character_map.png` (1456×1636, nonempty); header relabelled accurately as two updated renders, **not** an original-versus-recreation claim.
- Task-local MenuProbe: **30 checks, 0 failures**, covering 7+11 routes, drawer, invalid route rejection, close and portrait frame/content bounds. Original T013 MenuProbe remains untouched; its fixed sixteen-row assumption predates the current twenty-row drawer.
- Unified gate rerun with pipefail: **exit 0, 28 passed, 0 failed**, including ThsLogicTests World Map assertions. `git diff --check`: exit 0.
- Harness warnings: XCreateIC, unavailable VSync mode, and pre-existing `Player: HUD not found, adding inventory panel to self`. No final render/probe script errors. Initial dummy/headless screenshot attempt cannot provide viewport pixels and was stopped; final visual proofs use Xvfb OpenGL. Initial probe without portrait window sizing was superseded by the passing explicitly sized run.

## Review / handoff
- Explicit staging excludes existing untracked T001 files and unrelated `.gd.uid` files.
- Runtime APIs, callbacks, target land data, combat-power calculation and meta routes preserved. No changes to `ths_meta_panel.gd` or forbidden paths.
- Next: coordinator review of final proofs, then obtain authenticated Character/Map references before claiming high/exact parity.
