# T013 — Right-side menu drawer and character/menu tabs

## Stage / approval

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL → IMPLEMENT → TEST → REVIEW.
The T013 implement contract approves this bounded approach: replace the hamburger's
full-page entry with the measured drawer, reuse verified chrome, retain the seven
local page routes, and explicitly disable unsupported account/service destinations.
Self-review completed; coordinator integration review remains. Local commit only
on `worker/art/base`; no push or PR.

## Evidence / safety

- `./tools/adb_inspect.sh status`: **online**, serial `R58W70GXK6J`, model
  `SM_A047F`, **720×1600**, Treasure Hunter foreground activity.
- Primary visual source remains T010:
  `docs/original-captures/live/t010_live_menu_20261223-160449.png`.
- Fresh menu: `t013_live_menu_20261223-162014.png` in that same local capture
  directory. Opened with `(659,53)`, returned with Back.
- An attempted character inspection `(58,1004)` remained on the HUD, including
  the settled capture `t013_character_settled_20261223-162028.png`; no claim of
  fresh Character Details parity is made.
- Read-only automation inspection: hamburger, then `(572,740)`; captured
  `t013_live_automation_20261223-162258.png`. This is an auto-sale configuration
  page, **not** the existing local Auto Attack/Dig feature. No checkbox, save,
  remove, purchase or currency button was pressed. Back restored the HUD.
- Final device screen `t013_final_device_20261223-163623.png` confirms HUD restored.
  No live account inventory/currency/settings changes, binary access or protections
  bypass. All live captures excluded from commit.

## Implementation / measured geometry

Only production file changed: `sense/ui/mobile/game_menu.gd`.

- Hamburger keeps calling `open("system")` but now displays the right drawer;
  `open()` also displays it. Settings is reached by `open_tab("system")` or its
  enabled drawer row. Explicit Character/Map/etc. opens remain page opens.
- Drawer origin **(456,126)**, extent **252×1044**, **16 rows**, **65.25px pitch**,
  each button **252×65**. Gold captions, dark pixel chrome and undimmed backdrop.
- The reference's 16 labels/order are retained. **Quests and Settings** lead to
  existing implementations. The other **14** rows are disabled and have explicit
  unavailable tooltips; they never dispatch unrelated actions. No fabricated
  online/account functionality or notification badges.
- Seven existing local routes remain in a compact, one-row icon/caption tab bar:
  Character, Pets, Mounts, Quests, World Map, Homestead, System. Selected tint,
  nearest filtering, sprite close/back chrome and textured page shell added.
- Back from a local page returns to the drawer; Back from the drawer closes it.
  Outside-click/tap closes; `closed` and save-on-close retained. Quest's existing
  specialized tabs/back behavior retained. Profile paperdoll, stat builders,
  equipment/title interactions, map content and all gameplay handlers untouched.
- Auto Attack/Dig remain in the existing portrait menu in `mobile_hud.gd`, which
  was **not edited**. No saves, globals, network or gameplay schemas changed.

## Asset provenance

Existing manifest IDs, all `provenance.status: verified`, creator Mega Combat,
commercial use/modification allowed by the stored license agreement:

| ID | Existing production path | Use |
|---|---|---|
| `th.ui.buttons.button_0_7104` | `assets/treasure_hunter/ui/buttons/button_0_7104.png` | 48px dark sprite, 3px 9-slice drawer/page/tab chrome |
| `th.ui.buttons.button_back_6069` | `assets/treasure_hunter/ui/buttons/button_back_6069.png` | page back button |
| `th.ui.buttons.button_close_6576` | `assets/treasure_hunter/ui/buttons/button_close_6576.png` | page close button |
| `th.ui.buttons.button_menu_6002` | `assets/treasure_hunter/ui/buttons/button_menu_6002.png` | System tab icon |

Remaining tab glyphs reuse already-preloaded profile/map textures. No new asset,
conversion or manifest edit required. Font remains the existing project font.

## Validation

All render commands used Godot **4.6.stable.official.89cea1439**, isolated storage:

```sh
XDG_DATA_HOME=/tmp/opencode/t013/data \
XDG_CONFIG_HOME=/tmp/opencode/t013/cfg LIBGL_ALWAYS_SOFTWARE=1 \
xvfb-run -a godot --path . --rendering-method gl_compatibility \
  --resolution 720x1600 res://docs/coordination/tasks/T013/MenuProbe.tscn
```

- Final task-local render/probe: exit **0**, **22 checks, 0 failures**. Checks
  exact drawer bounds, count, enabled/disabled rows, backdrop, seven routes,
  drawer button signal dispatch, unknown route guard and close visibility.
  Saved `T013_render_drawer.png`, `T013_render_character.png`,
  `T013_render_map.png` under `docs/reports/visual-diffs/` (720×1600 each).
- Required `res://tests/RenderGameMenu.tscn` with the same Xvfb environment:
  exit **0**, all four quest captures saved under `/tmp/emberfield-quest-menu-*.png`.
- `./tools/adb_inspect.sh compare` with T010 original and task drawer render:
  **`docs/reports/visual-diffs/T013_game_menu.png`**, non-empty **1456×1636**;
  neither source resized. Visually reviewed drawer/profile outputs: measured
  drawer placement, row boundaries and grey chrome match; profile/tab labels and
  attribute rows remain readable, without clipped equipment/stat cells.
- Final `./tools/run_all_tests.sh`: exit **0**, **17 passed, 0 failed** (validator
  plus all 16 Godot suites, including ThsLogicTests/AppearanceTests).
- `git diff --check`: exit **0** before commit; only allowlisted files staged.
  T001, live captures and generated `.gd.uid` files excluded.

Harness issues disclosed: initial task probe assumed `Main/MobileHUD`, but the
HUD is nested under its CanvasLayer; corrected to `main.mobile_hud`. A first
successful structural run still captured StartupGate; the probe now explicitly
hides that overlay and unpauses its isolated render, and images were regenerated.
Final run has no script errors. Driver warnings: XCreateIC failure, unsupported
V-Sync change; existing startup warning: `Player: HUD not found, adding inventory
panel to self`. The unified gate removes individual suite logs, so this report
does not assert every suite was warning-free.

## Fidelity limits / next stage

**Partial overall parity**, not pixel-exact Character Details or full live HUD.
Drawer geometry/chrome and order are evidence-backed. Reference font differs;
14 reference destinations lack local routes. Existing MobileHUD hides action
controls/hotbar while GameMenu is visible, unlike the live drawer; changing that
requires authorization outside this task's write scope. World/account art and
values differ; render world includes variable timers/toasts, so no whole-image
similarity percentage or byte determinism is claimed. RenderGameMenu provides
fixed quest states; task probe provides fixed geometry/route assertions.

Coordinator: review the comparison and local commit, especially the documented
`open("system")` drawer entry versus `open_tab("system")` settings destination.
Separately scope HUD-behind-drawer visibility and any additional real routes.
