# T047 — Meta panel pixel UI redesign

Implemented a compact one-row horizontally scrollable view selector, warm active/inactive tab styling, condensed selectors and pager, framed nearest-neighbor feature icons, rarity-accent card chrome, player-facing zone/range labels, and red `!` drawer badges with left-aligned labels.

## Evidence
- Live device: ADB online, 720×1600 Samsung SM_A047F; read-only capture at `docs/coordination/tasks/T047/live_20261223-181410.png`.
- Deterministic Xvfb `gl_compatibility` before/after render harness at 720×1600. Screens rendered: gear, world, arena, crafting and drawer. Contact sheet: `docs/reports/visual-diffs/T047_meta_ui_redesign.png`.
- Scoped harness: 328 checks pass, covering 15 views, seven legacy tabs, datasets, filters, pagination and view routing signals; zero script/parse errors in successful render logs.
- Unified gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T047/gate2` → exit 0, 36 passed, 0 failed.
- `git diff --check` passes.

## Notes / risks
The view cards use licensed feature-level icons; they are not asserted to be exact per-item icons. Several verbose dataset previews on non-target views remain source-structured. Final integration review should inspect small-screen clipping and card naming for those catalogs. Untracked `.uid` files and `docs/coordination/tasks/T001/` pre-existed and were not included in the commit.
