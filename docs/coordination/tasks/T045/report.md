# T045 — Authentic in-game HUD overhaul

## Stage / approval

IMPLEMENT → TEST → self-REVIEW, under the owner's explicit T045 task contract.
Worktree: `art`; branch: `worker/art/base`. No save, LAN, data, project,
paperdoll, system, or menu implementation changes. No push or PR.

## Evidence and implementation

- ADB online, Samsung SM_A047F, 720×1600, reference game in foreground.
  Fresh read-only capture: `live_hud_20261223-180411.png` in this directory.
- Visual baseline is the **raw**
  `docs/original-captures/live/t010_live_hud_20261223-160410.png`, not the
  previously composed comparison. No reference-account numbers were copied.
- Left stack: nine 180×51 rows at (8,154): power, HP, attack, speed,
  defense, dodge, critical chance, lifesteal, protection timer. Power uses
  existing `GameMenu.compute_combat_power`; other values use CharacterStats,
  player combat modifiers and respawn protection. Real zero stats display `0`.
- Right stack: seven 180×51 rows at (532,154): server/clock, coordinates,
  gold, cyan diamonds, arena, boss, chest. World-boss events now update a
  framed `HH:MM:SS` cell rather than floating yellow text.
- Existing colored legacy status squares are hidden, not moved below the stack.
- Five inner 72×72 icon buttons: settings opens the actual system page;
  bag calls the existing inventory handler; gift opens the existing events
  view; dig toggles the existing auto-dig handler; shield opens character info.
  All five follow overlay, collapse and death visibility.
- Quest box moved below the complete right stack. Boss health bar moved into
  the upper center, with clipped/ellipsized title, avoiding both stat stacks.
- Bottom tray fills x=0..720, y=1490..1600. The **eight existing hotbar action
  bindings** remain intact; the task says seven but the reference image has
  eight slots and the existing public/test/input contract requires eight.
- Nearest filtering inherited across the HUD; explicit nearest icon filtering
  preserved; existing Pixellari font and outlined labels retained.

## Assets / provenance

No new production assets, conversions or manifest edits. Reused existing
manifested licensed sprites under `assets/treasure_hunter/`; stable IDs include:
`th.ui.icons.icon_defense`, `th.ui.icons.stat_stat_dodge`,
`th.ui.icons.icon_critical`, `th.ui.icons.icon_life_steal`,
`th.ui.icons.icon_protected_6565`, `th.items.materials.icon_diamond`,
`th.ui.icons.icon_arena_survival`, `th.bosses.icons.boss_icon`,
`th.map.chests.icon_chest_0_6130`,
`th.ui.badges_rarity.icon_slot_setting_nomal_5823`,
`th.ui.icons.icon_bag`, `th.ui.icons.icon_send_gift_6040`.
The manifest remains the provenance authority. `icon_audit.png` is a local
contact sheet of existing licensed sprites, not a new production asset.

## Visual verification

`RenderHud.tscn` instantiates the real Main scene and binds the real player,
with saves disabled and isolated XDG directories. RNG is seeded; simulation
is frozen and display clock fixed only for capture. World boot-time events
and map decoration are not a pixel-deterministic fixture.

```sh
XDG_DATA_HOME=/tmp/opencode/T045/data \
XDG_CONFIG_HOME=/tmp/opencode/T045/config LIBGL_ALWAYS_SOFTWARE=1 \
xvfb-run -a godot --path . --rendering-method gl_compatibility \
  --resolution 720x1600 res://docs/coordination/tasks/T045/RenderHud.tscn
tools/adb_inspect.sh compare \
  docs/original-captures/live/t010_live_hud_20261223-160410.png \
  docs/coordination/tasks/T045/render_hud.png \
  docs/reports/visual-diffs/T045_hud_overhaul.png
```

Render: Mesa llvmpipe, Godot 4.6 compatibility renderer, 720×1600.
`render.log`: **17 checks, 0 failures**, including real bindings, nine/seven
rows, no legacy squares, flush tray, countdown formatting, zero fallback,
settings/events/character routes and menu occlusion. Comparison: 1456×1636,
original on left, new HUD on right. Visually inspected the rendered PNG:
complete stat/info stacks, legible compact rows, no overlapping quest or
boss labels, inner columns present, no green pixels **below** the bottom bar.

Known render warnings: XCreateIC unsupported by Xvfb; V-Sync mode unsupported
by software driver; existing Player HUD lookup fallback when Main is nested
under this render harness. No script/parse errors in the render log.

## Deliberate limitations / handoff

- There is no active local arena/chest countdown provider attached to this HUD.
  Their cells show `--:--:--` with explanatory tooltips rather than invented
  schedules or timers. The boss timer uses the existing live signal.
- There is no player guard/shield activation handler. The shield shortcut opens
  the existing character/protection view; it does **not** claim to activate a
  shield. A functional guard requires a separately approved gameplay contract.
- Accuracy has no exposed runtime stat here. The brief's four named secondary
  stats cannot all fit its three secondary rows; preserved the nine-row target
  with dodge, crit and lifesteal rather than fabricating accuracy.
- Dig reuses the existing licensed sword/action icon (also used by quest dig),
  not an unverified or fabricated pickaxe. Gift uses Events, not a fictitious
  shop purchase flow. These are visual/functional fidelity gaps, not exact parity.
- Reference account, environment, equipped items, OS navigation strip, and
  seasonal decorations intentionally differ. This is a HUD overhaul, not a
  claim of whole-screen pixel equivalence.
- Unrelated pre-existing untracked task/UID files are not staged or committed.

Final unified-gate evidence is recorded in `result.json` and `gate-summary.log`.

## Unified gate and self-review

`./tools/run_all_tests.sh --keep-logs /tmp/opencode/T045/gate` → **exit 0,
35 passed, 0 failed; 0 SCRIPT ERROR, 0 Parse Error**. Initial run was 34/1
because the pre-existing Godot class cache lacked eight merged service
registrations (M07). A normal isolated `godot --headless --editor --import
--quit` regenerated the ignored class cache; the unchanged full gate then
passed. No source workaround, test modification, or service edit was needed.

Known suite warnings: 7 ObjectDB leak warnings at exit, 8 existing nested Player
HUD lookup fallbacks; expected save fixtures report 40 corrupt-save/backup
warnings and 4 invalid-snapshot refusals; 3 expected discriminator/duplicate-ID
fixture warnings. These are retained in `/tmp/opencode/T045/gate`; the final
summary and meta-integration result are copied alongside this report.

`git diff --check` → exit 0. Self-review checked write scope, public methods,
eight hotbar input bindings, nine stat rows, seven resource rows, reused asset
manifest entries, no save/network changes, and explicit unsupported-provider
disclosures. Recommendation: accept the visual improvement with WARN for the
documented timer/guard/pickaxe gaps; request a separate gameplay-provider task
instead of inventing state inside presentation code.
