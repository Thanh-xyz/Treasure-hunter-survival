# T037 — Gear / world reference browsers

## Scope and stages
- SCOUT: inspected worker contract, coordination guide, existing menu/panel, both merged pure service APIs and world dataset schemas. Branch: `worker/art/base`.
- BRAINSTORM / PLAN: extend the existing paginated browser rather than introduce a new UI/service architecture; independent equipment/rarity selectors; deterministic service-validated sample; separate world datasets with explicit provisional labels. Scroll the drawer so appended destinations remain reachable.
- HUMAN APPROVAL: T037 implement contract explicitly authorizes these two UI files, scoped evidence, render proof, gate and commit.
- IMPLEMENT / TEST / REVIEW: completed scoped implementation, executable UI assertions, software render inspection and diff review. No PR/push requested or performed.

## Delivered
- 13 views: all previous 11 retained, plus `gear` and `world`. Seven legacy tabs, `ThsMetaPanelScript` preload, `view_changed`, and `GemPanel.apply_panel_chrome()` preserved.
- Gear: 3,752 authentic cards, eight per page / 469 pages, equipmentType **and** rareType intersection filters from `filter_cards()`. Exact six source-bound fields from `get_card_stat_bounds()`, including nonzero `value`; no rolled/upgraded/owned-stat claims. `Sample loadout` dataset exposes IDs and `summarize_loadout_bounds()` for the first valid card in each supported slot.
- World: Village → Meadow → Ash → Snow from `list_zones()`, explicit `is_danger_zone()` badges, local nominal extents, Dialog 10 category/PK/gold/item/ingredients/cause descriptors from `get_death_penalty()`. Dedicated full descriptor, dig-tile and loot-table datasets. Dig/loot explicitly provisional; raw weights not percentages; unspecified eligibility remains unspecified.
- Drawer and in-panel navigation route both views; long drawer is vertically scrollable. No save/inventory/gameplay/service edits or new production assets.

## Evidence and reproduction
- `tools/adb_inspect.sh status`: **adb_state: online**, Samsung SM_A047F, 720×1600. Scoped live capture `T037_reference_20261223-174112.png` shows the reference login screen. No login, purchases or account actions performed; no live gear/world parity claim.
- Render/assertion command (isolated user storage):
  ```sh
  XDG_DATA_HOME=/tmp/opencode/T037/data XDG_CONFIG_HOME=/tmp/opencode/T037/config \
  LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . \
    --rendering-method gl_compatibility --resolution 720x1600 \
    res://docs/coordination/tasks/T037/RenderGearWorld.tscn
  ```
- `render.log`: exit 0; Mesa llvmpipe OpenGL compatibility. Both `gear.png` and `world.png` are 720×1600. Assertions cover all 13 views/all datasets, seven tabs, catalog count, last-page clamp, combined filters, sample-service equality, menu routes and view-change title synchronization.
- `docs/reports/visual-diffs/T037_gear_world.png`: non-empty 1456×1636 side-by-side **implementation proofs**, not an original-vs-recreation pixel diff. Reviewed at full size: readable source bounds, badges, wrapped text, retained chrome; lower content remains scrollable.
  Recombine with `python3 docs/coordination/tasks/T037/combine_proofs.py` (existing Pillow installation).
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T037/gate`: exit **0**, **30 passed, 0 failed**; `gate.log` retained. Full suite logs in the named temporary directory. **0 `SCRIPT ERROR:` and 0 `Parse Error:`**.
- `git diff --check`: exit **0**.

## Warnings / limits / handoff
- Xvfb renderer warns about XCreateIC and unsupported V-Sync; renders and assertions succeed.
- Existing gate diagnostics include corrupt-save/invalid-snapshot fixtures, JSON-negative fixtures, ambiguous/missing catalog IDs and shop items, HUD fallback, ObjectDB leak/resource-in-use exit notices. These are not GDScript parse/runtime errors; the hardened gate passes. No warnings hidden or fixed outside scope.
- This is a read-only service browser, not live reference-game account UI parity, an equipment editor, a loot simulator or a save migration. Full item eligibility remains unspecified by Dialog 10.
- Stable navigation IDs: `gear`, `world`; no changes to prior routes/signals, services, SAVE_VERSION or protocol. T001 files and unrelated `.gd.uid` files excluded from commit.
- Next: coordinator review and integration; no push or PR performed.
