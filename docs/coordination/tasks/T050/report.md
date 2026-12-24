# T050 — Meta card layout and sprite catalog

## Implementation
- Added horizontal expansion flags to the meta panel's view containers, the `ScrollContainer`/card-list chain, each card, inner row and text VBox; disabled horizontal scrolling on the vertical card list.
- Wired gear cards to `ThsSpriteCatalogService.get_card_presentation()` for verified catalog icon path, equipment label, rarity border/background/text colors and formatted stat lines.
- Added the render harness at `docs/coordination/tasks/T050/RenderMeta.tscn` and `render.gd`. It asserts each visible card width is at least 480 px and every label at least 350 px on the 720×1600 logical viewport.

## Evidence
- `xvfb-run -a godot --path . res://docs/coordination/tasks/T050/RenderMeta.tscn` -> exit 0; all four view/layout assertions passed; no script or parse errors. Xvfb emitted benign XIC and VSync warnings.
- `gear.png`, `world.png`, `arena.png`, `crafting.png` -> each 720×1600. Combined full-resolution 2×2 sheet: `docs/reports/visual-diffs/T050_meta_cards_fixed.png` (1440×3200).
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T050/gate-final` -> exit 0; 37 passed, 0 failed.
- `git diff --check` -> pass.
- ADB was online (720×1600 device); no fresh capture required for this fix.

## Remaining note
The render harness validates currently visible page cards. Filtered pages and later pages use the same card construction path but are not separately snapshotted. No unrelated untracked files were staged.
