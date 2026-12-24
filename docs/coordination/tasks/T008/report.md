# T008 — Inventory and equipment visual refinement

## Scope / workflow
- Branch: `worker/art/base`; implementation approved by the T008 task contract.
- SCOUT: inspected the four inventory presenters, existing render assertions, production manifest and authorized captures. BRAINSTORM / PLAN: reuse verified sliced chrome, retain all existing data/action contracts, render before closeout. IMPLEMENT → TEST → visual self-REVIEW completed. No push or PR.
- Only the four approved presentation files and task/visual evidence paths changed. No gameplay data, save/network contract, augment logic or new production assets were changed.

## Reference availability and measurements
- `./tools/adb_inspect.sh status`: **online**, SM_A047F, **720×1600**. Fresh local capture: `docs/original-captures/live/T008-status_20261223-152327.png`. Device was at the login form, not gameplay; no credentials, login, equip/sell/upgrade or account action was invoked. Live capture is deliberately excluded from the commit.
- The two requested files `docs/original-captures/inventory-open.png` and `inventory-pants-detail.png` **do not exist in this checkout**. Used authorized existing `docs/analysis/android-character-reference/screenshots/10_character_menu.png`, `11_tap_inventory_armor.png`, and `12_tap_armor_slot.png` instead. These are equivalent character/inventory and equipped-helmet detail states, **not a pants-detail capture**.
- At 720×1600, the reference inventory has eight columns, roughly 72 px square slots at an 80 px pitch, dark interiors and silver/black double rims. Its first visible slot begins near (44,1106). Occupied rarity fields retain the existing capture-derived RGB values: common **255/237/195**, rare **39/161/203**, epic **169/100/223**, legendary **225/195/33**; Uncommon remains the existing unverified-reference fallback.
- Reference detail modal is approximately (120,686)–(600,1110), with inset purple-gray header, two-column dark stat cells (HP/speed above attack), blue Remove and red Sell buttons. Retained the existing **480×470** modal size required by `RenderEquipmentDetail`, rather than claiming exact 480×424 geometry. New modal origin is (120,661), with 132×44 stat cells and 32 px stat icons.

## Implemented
- Existing manifest IDs resolve through a shared cached, verified-only production-UI lookup. `asset-map.json` records all **12** reused IDs, source paths, sizes and existing license records; no manifest additions were needed or authorized.
- Licensed gray sliced outer frame, cool inset header, blue Remove, orange Upgrade, red disabled Sell, actual close/filter sprites, square tab treatments, and nearest-neighbor UI textures.
- Eight-column inventory now uses **72×72** slots / **8 px** gaps. Added an explicit **336 px** grid minimum to prevent a zero-height panel centering slots over the filter header. Fixture geometry: header y=1038–1094, grid y=1102–1438, slots y=1114–1426; **32** slots retained.
- Item textures are held by slot/drag-preview nodes until rendering consumes them, fixing white equipment-icon rectangles seen during the first full-resolution proof.
- All existing signals, drag payload keys, equip/unequip commands, sell handling and augment/socket entry points are unchanged. Equipped Sell remains disabled; no unsupported sale was introduced. Existing original character portrait/preview and five-slot equipment arrangement are deliberately retained.

## Executed validation
All renders used isolated `XDG_DATA_HOME` / `XDG_CONFIG_HOME` under `/tmp/opencode/T008`, `LIBGL_ALWAYS_SOFTWARE=1`, `xvfb-run -a godot --path . --resolution 720x1600 --rendering-method gl_compatibility <scene>`. Logs identify **Mesa llvmpipe OpenGL 4.5**, not the headless dummy renderer.

| Check | Actual result |
|---|---|
| `tests/RenderInventoryRarity.tscn` | exit 0; all four verified rarity fields, Uncommon, empty/material and drop-target samples passed |
| `tests/RenderEquipmentDetail.tscn` | exit 0; layout, tap routing, authoritative cost/upgrade, insufficient gold, locked upgrade, unequip and single close emission passed |
| `docs/coordination/tasks/T008/RenderInventory.tscn` | exit 0; filter dimming, valid empty-slot drop, self-drop rejection and non-overlapping header checked |
| `./tools/run_all_tests.sh` | exit 0; **16 passed, 0 failed** (data validator + all 15 Godot suites); see `tests.log` |
| `git diff --check` | exit 0; no whitespace errors |
| `adb_inspect.sh compare` inventory | `docs/reports/visual-diffs/T008_inventory_panel.png`, **1456×1636**, non-empty |
| `adb_inspect.sh compare` detail | `docs/reports/visual-diffs/T008_equipment_detail.png`, **1456×1636**, non-empty |

Three raw **720×1600** rendered PNGs and final renderer logs are stored beside this report. Reviewed the raw renders and the detail comparison; no quantitative whole-screen pixel-match score is claimed.

## Warnings / remaining gaps
- Xvfb logs contain XCreateIC and unsupported V-Sync warnings. Inventory/detail renders also log a pre-existing stale UID mapping to missing `sense/ui/augment/augment_panel.gd` while loading `GemPanel.tscn`; the tracked scene actually references `gem_panel.gd`, while `.godot/uid_cache.bin` still contains the old augment path. Render assertions and mandatory suite nevertheless exit 0. No forbidden/shared file or cache was rewritten to hide this diagnostic. Coordinator should refresh the local resource UID cache and verify the augment/socket screen separately.
- Not exact whole-screen parity: current original portrait, equipment arrangement, four unlocked inventory rows, names/stats, font metrics and visible Upgrade differ from this particular reference account. Reference locked rows and class badges were not fabricated. No live gameplay interaction or augment regression test is claimed.
- Next: cross-review this bounded visual diff, then supply the missing pants capture / gameplay-ready device and approve any broader character/equipment layout changes separately. No push/PR performed.
