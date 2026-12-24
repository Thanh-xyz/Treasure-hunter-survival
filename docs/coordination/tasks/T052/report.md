# T052 — Card text/icons and world notification ticker

## Changes
- Catalog cards suppress `id` and resource-location fields from generic card summaries; equipment templates use concise `Slot · Rarity · Line` text. Existing `res://` icon files are loaded into the nearest-neighbor 48×48 slot, with catalog resolution fallback.
- HUD toasts now occupy a dark, framed top-center ticker at y=174. Notices are shortened, ellipsized and capped at two lines; the original message remains available as tooltip and the ticker hides when lines expire.
- Render harness iterates all 15 views and each dataset, enforcing card width >=480 px, no `res://` labels and valid nearest-filter textures; also checks ticker bounds, capacity and expiry.

## Evidence
- ADB status: online, device 720×1600; captured `live_reference_20261223-192325.png` (no interactive reference changes).
- `xvfb-run -a godot --path . res://docs/coordination/tasks/T052/RenderPolish.tscn` -> 15 views/all datasets; 513 cards; 0 failures. Render log checked for `SCRIPT ERROR:` and `Parse Error:` (none).
- `crafting.png`, `companions.png`, `hud.png` -> 720×1600 each; stitched proof `docs/reports/visual-diffs/T052_ui_polish.png` -> 720×4890.
- Unified test gate output is recorded in `gate.log`; expected 37 passed, 0 failed. Xvfb emits benign XIC/VSync warnings; render includes a pre-existing non-fatal player HUD warning in isolated Main setup.
- `git diff --check` -> pass.

## Risk
The ticker is deliberately compact; long untranslated alerts truncate visually but remain available in each label tooltip.
