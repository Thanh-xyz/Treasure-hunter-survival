# T025 — Economy / Codex read-only catalog

## Stage and scope
- SCOUT: inspected worker contract, coordination rules, existing meta/menu UI and merged economy service. Branch `worker/art/base`; pre-existing T001 files and unrelated `.gd.uid` files left untouched/uncommitted.
- BRAINSTORM / PLAN: reuse the existing 8-record pager, dataset selector, chrome and service facade instead of introducing wallet/save adapters. Category and type are alternative filter options (not an intersection).
- HUMAN APPROVAL: T025 implement contract authorizes these two views, scoped artifacts and commit.
- IMPLEMENT / TEST / REVIEW: completed; ready for coordinator review/integration. No push or PR.

## Changes and contracts
- Appended `economy` and `codex` to the original nine `ThsMetaPanel.VIEWS`. Added both drawer destinations/title mappings; all seven `GameMenu.TABS`, `view_changed`, and `GemPanel.apply_panel_chrome()` remain intact.
- Direct `ThsEconomyBoxesService` browsing: Items **121**, Currencies **57**, Boxes **835**, Quests **567**, Titles **149**. All five lists paginate by eight, retaining source order, placeholder records and duplicate IDs.
- Economy always names Currency 22 **TeamBattle Kill Point / Announcement**. Boxes show pinned Box 38 summaries for `rare_type 0` and `1` (each five packs, raw chance sum 100, explicitly not probability); each box renders its discriminator-aware `get_box_loot_summary` and raw packs.
- Quests filter by category or type, with counts from `get_quest_summary()` and rows from the corresponding service getter. Each quest previews the first zero-indexed milestone only, with total milestone count; no progress/claim logic.
- Each title uses `summarize_unlocked_titles([source_id])` for hypothetical single-definition stat ranges, not ownership/rolled/applied stats. No wallet spending, grants or player-state writes were added.
- Existing art only; no new production assets or provenance changes required. Artifact runner lives under this task because `tests/**` is outside allowed writes.

## Executed evidence
- `tools/adb_inspect.sh status`: **ADB_STATUS=online**, device SM_A047F, **720x1600**. A read-only capture showed the login screen, not an authenticated economy/codex screen. Capture discarded to avoid retaining account-identifying login UI. No login, purchases, or binary/protection operations performed. These new catalog views are not claimed as original-game screen parity.
- Software OpenGL render command (isolated storage):
  ```sh
  XDG_DATA_HOME=/tmp/opencode/T025/data XDG_CONFIG_HOME=/tmp/opencode/T025/cfg \
  LIBGL_ALWAYS_SOFTWARE=1 timeout 120 xvfb-run -a godot --path . \
    --rendering-method gl_compatibility \
    res://docs/coordination/tasks/T025/RenderEconomyCodex.tscn
  ```
  Exit **0**, Mesa **llvmpipe**; `render.log`: **431 passed, 0 failed**. Checks cover all 11 routes, both drawer buttons within the viewport, all pages of all five datasets, page clamps, every quest filter/count, selector resets and `view_changed` title/navigation synchronization.
- Screenshots `economy.png`, `codex.png`, `currencies.png`, `boxes.png`, `titles.png`: each **720x1600**; reviewed default views plus box/title details for readable wrapping and retained chrome. Combined labeled proof: `docs/reports/visual-diffs/T025_economy_codex.png`, **1456x1636**, non-empty. It compares two recreation views, not original vs recreation.
- `./tools/run_all_tests.sh`: exit **0**, **27 passed, 0 failed**, including data validation and economy tests (`tests.log`). This standard gate suppresses passing-suite internals; no claim that every suite is warning-free.
- `git diff --check`: exit **0**. Scope review: only the two allowed UI scripts and T025/visual proof artifacts staged.

## Warnings / limitations / handoff
- Xvfb emits `XCreateIC couldn't create wd.xic` and unsupported V-Sync warnings; no script/render errors in the successful final run.
- Quest category/type labels retain source numeric enum values. Missing/placeholder content remains source-faithful. Long pack/record details use the existing scroll area.
- No authenticated live reference comparison or physical-device interaction test of the Godot build; requested Xvfb proofs and automated UI checks pass. Saves/network formats/services/data unchanged.
- Next: coordinator review the scoped commit and five proof images, then integrate if approved.
