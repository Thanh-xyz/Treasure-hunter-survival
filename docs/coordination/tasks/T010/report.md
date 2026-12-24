# T010 — Live Mobile HUD geometry/chrome pass

## Stage and approval

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL → IMPLEMENT → TEST → REVIEW.
The owner's T010 implement contract authorizes this bounded pass on
`worker/art/base`, including a local commit. Selected approach: correct measured
HUD geometry/chrome using existing verified textures, preserve current gameplay
bindings, and document unsupported reference-account rows rather than fabricate
them. Self-review completed; coordinator integration review remains next. No
push or PR performed.

## Live evidence and safety

- `./tools/adb_inspect.sh status`: `ADB_STATUS=online`, device `R58W70GXK6J`,
  model `SM_A047F`, screen `720x1600`, foreground
  `com.megacombat.treasurehunter/com.google.firebase.MessagingUnityPlayerActivity`.
- Initial capture:
  `docs/original-captures/live/t010_live_hud_20261223-160410.png`.
- Tapped **only** `(659,53)` to open the menu, captured
  `t010_live_menu_20261223-160449.png`, then `back` and captured
  `t010_return_hud_20261223-160526.png` (main HUD restored).
- Tapped portrait `(65,65)` and captured
  `t010_live_portrait_20261223-160630.png`; it remained the main HUD, not a
  character overlay. No further navigation was necessary.
- No currency, items, clan membership, account settings or binaries were
  modified. Captures stay local and are deliberately excluded from the commit.

## Measurements and changes

Coordinates are screenshot pixels at 720×1600. Rectangles below are layout
bounds; transparent sprite padding means visible ink can start inside them.

| Element | Live observation | Previous recreation | Updated recreation |
|---|---|---|---|
| Compact control button | `(540,18)`, 72×72 | same origin, 48×48 | 72×72 |
| Menu button | `(622,18)`, 72×72 | same origin, 48×48 | 72×72 |
| Ping | under top-right buttons, around y=96 | left of buttons at y=26 | label box `(608,90)`, 72×26 |
| Left stat stack | `(8,154)`, width 180, 51px row pitch | `(18,126)`, 48px rows + 1px gap | `(8,154)`, 51px rows, no gap |
| Right resource stack | `(532,154)`, width 180, 51px pitch | `(532,126)`, 48px rows + 1px gap | `(532,154)`, 51px rows, no gap |
| Stat glyphs | approximately 45px art area, icon/value division near x=63 | 36px glyph area, wide purple divider | 45px art area; thin grey divider |
| HP cell | text `226/406` initially; **no red HUD bar** | text over red fill | text only; hidden backing ProgressBar retained |
| Chat | `(12,866)`, 72×72 | `(12,856)`, 90×90 | `(12,866)`, 72×72 |
| Equipment rails | left x=12, right x=618; y=958,1060,1162,1264; 90px squares | already matched | retained |
| Hotbar tray | approx. `(4,1404)`, 712×110 | `(8,1492)`, 704×88; no enclosing frame | `(4,1404)`, 712×110; framed |
| Eight hotbar slots | `(28+84*i,1420)`, 76×76; 8px gutters | 88px contiguous slots | 76×76 with 8px gutters |

The initial reference HP fraction was 226/406 = 55.67%; this is an observation,
not a value copied into player state. The recreation still renders its own
player's current/max health. Nearest-neighbour texture filtering is preserved.
The black region below approximately y=1516 is Android OS navigation chrome;
no fake OS buttons were added to Emberfield.

## Asset provenance

Reused existing `docs/architecture/asset-manifest.json` entries, all marked
`provenance.status: verified`, creator Mega Combat, commercial use/modification
permitted under the stored Mega Combat Asset Usage License Agreement:

- `th.ui.icons.panel_stats_5844` →
  `assets/treasure_hunter/ui/icons/panel_stats_5844.png` (48×48). New HUD usage:
  zero-content-margin 9-slice, 2px texture margins, translucent black stat and
  resource panels; enclosing hotbar frame. Sampled center RGBA `(0,0,0,164)`;
  edge `(173,175,184,255)`.
- `th.ui.buttons.button_menu_6002` → existing menu button texture, now sized to
  the measured 72px target.
- `th.ui.buttons.button_minimize_mode_1` → existing compact-control button,
  likewise sized to 72px.
- Existing avatar, equipment-slot and stat-icon textures were retained.

No new assets were imported or converted. Manifest changes were neither needed
nor authorized by this task's write allowlist.

## Validation and visual review

1. Baseline and updated renders used the existing
   `res://tests/RenderMobileHud.tscn` with isolated user storage:

   ```sh
   XDG_DATA_HOME=/tmp/opencode/t010/data \
   XDG_CONFIG_HOME=/tmp/opencode/t010/cfg \
   LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . \
     --rendering-method gl_compatibility --resolution 720x1600 \
     res://tests/RenderMobileHud.tscn
   ```

   Both exited 0, producing HUD/death captures. Renderer: Mesa llvmpipe,
   OpenGL compatibility. Updated HUD copied to
   `docs/reports/visual-diffs/T010_render_hud.png` (720×1600).

2. `./tools/adb_inspect.sh compare` produced the non-empty
   `docs/reports/visual-diffs/T010_live_hud.png` (1456×1636). Both source
   images are 720×1600, so the helper did not rescale either side. Visual
   inspection confirms corrected top-right button extents, stat/resource
   origins, text-only HP cell, chat extent, and raised/spaced hotbar.

3. `./tools/run_all_tests.sh`: exit 0, **16 passed, 0 failed** (data validator
   plus all 15 Godot suites).

4. Additional task-local construction/contract probe:

   ```sh
   XDG_DATA_HOME=/tmp/opencode/t010/data \
   XDG_CONFIG_HOME=/tmp/opencode/t010/cfg \
   godot --headless --path . \
     res://docs/coordination/tasks/T010/HudGeometryProbe.tscn
   ```

   Exit 0, **22 checks passed, 0 failures**: measured layout, eight hotbar
   actions, retained rail origins, health/gold bindings, menu hiding tray frame.
   Initial attempt to run this as a `--script` SceneTree hit Godot autoload
   compile-order errors and was terminated. It was replaced with the normal
   Node scene above, which passed; this is not an outstanding runtime failure.

5. `git diff --check`: exit 0. Only task-allowed files are staged for commit;
   pre-existing untracked T001 files, live captures and stray UIDs are excluded.

Warnings from the render harness (not hidden): Xvfb/driver cannot change V-Sync;
`Player: HUD not found, adding inventory panel to self` during startup. No
render-script errors occurred. The unified gate reports aggregate results and
deletes its per-suite logs, so no claim is made that every suite was warning-free.

## Fidelity limits / handoff

This is **partial overall parity**, not a complete copy of the live screen.
`game_menu.gd` is intentionally unchanged under the brief's “and/or” allowance.
The live menu is a right-hand drawer `(456,126)` about 250px wide, 16 rows at
roughly 65px pitch, rather than the recreation's full-screen system tabs. That
drawer is documented for a follow-up; unsupported account/online service actions
were not added or pretended to work.

Other remaining differences: the reference account has additional stat, buff,
diamond and event/timer rows; only the four existing bound HUD stat rows and
three resource rows are shown here. Existing power-stat binding, hard-coded ping,
server/map icon, world/map art, paperdoll, equipment content, joystick, quest
tracker and hotbar slot-border tint were not reworked. No pixel-similarity
percentage is claimed across different player states/maps. The standard render
scene fixes its setup but includes wall-clock labels, world timers and startup
toasts; these are not byte-deterministic screenshots.

Stable contracts: `MobileHUD.bind_player`, `_on_hp_changed`,
`_on_gold_changed`, `open_menu`, `GameMenu` routes, and all eight hotbar action
names remain unchanged. Save/network versions and globals were untouched.

Next stage: coordinator review of the local commit and visual diff, then
separately scope a read-only drawer parity pass with explicitly supported routes.
