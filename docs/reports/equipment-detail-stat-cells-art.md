# Equipment Detail Stat Cells — Art Scout

Date: 2026-11-21
Branch: `feature/th-art-detail-stat-cells` at `origin/develop@1434eb48`
Stage: REVIEW complete; PR target develop confirmed 2026-11-28

## Scope

Investigate whether the stat rows in the existing equipped-item detail panel
need a source-backed cell treatment. The branch name suggests this slice, but
there is no task-specific plan, commit, or working-tree diff yet.

## SCOUT

- The branch is a clean checkout created from
  `feature/th-art-detail-sell-button` at `1434eb48`. Existing panel history
  contains only the detail panel and the recent dismissal, Remove, and Sell
  presentation changes.
- `sense/ui/inventory/equipment_detail_panel.gd` currently builds each stat as
  an icon/value `HBoxContainer`; the renderer adds no row background or cell
  texture. The cumulative equipment-detail report verifies panel composition
  and actions, but not stat-cell geometry or styling.
- The supplied Unity scene inventory contains
  `MyCharacterInfoView/ItemView/ItemInfoUI/Stats/StatPanel/StatUI` nodes with
  `Image`, `StatUI`, and `Button` components, plus icon and text children.
  This confirms a stat-panel hierarchy, but the inventory does not expose the
  Image sprite pointer, cell dimensions, or spacing.
- Historical equipment-detail captures are recorded in
  `docs/reports/reference-screen-inventory.md`, but their `/tmp` files are no
  longer present. The connected reference device was launched for observation
  and reached its login screen. No login was submitted and no account state or
  gameplay action was changed; the app was force-stopped afterward.
- A retained direct capture is available at
  `/home/thanh/Documents/1.Projects/emberfield/docs/original-captures/inventory-pants-detail.png`.
  It is `720x1600`, SHA-256
  `f66bd24540b51c4ca8360c74ce2df9557789eff07a53abe32532a7196cc1b689`, and
  shows the selected pants item detail with two side-by-side stat cells. The
  matching `inventory-pants-equipped.png` state shows three separate stat cells
  in the same character view. These captures remain reference-only and are not
  copied into the art worktree.
- Source scene inventory places `ItemInfoUI/Stats/StatPanel` under
  `MyCharacterInfoView/ItemView`. `StatPanel` has `GridLayoutGroup` and
  `ContentSizeFitter`; each `StatUI` has an Image and stat behavior, with Icon
  and Text children. The screenshot shows a flat dark cell fill sampled as
  `#322F3C`; no border or rounded corners are visible. The capture records the
  bag-item button state, but the shared `ItemView/StatPanel/StatUI` structure
  supplies the stat-cell visual target for the equipped detail presentation.
- `BG_Stat__6284.png`, `Panel_Stats__5844.png`, and `Line__6099.png` exist in the
  supplied Unity export. `Panel_Stats` and `Line` are already tied by evidence
  to fixed HUD rows, not this item detail. `BG_Stat` has no verified
  `StatUI` pointer. The implementation will use the directly sampled cell fill
  and will not select an unverified texture.
- The Agent B worktree is clean and recent history has no overlapping edit to
  `equipment_detail_panel.gd` or `EquipmentDetailPanel.tscn`.
- No repository implementation changed and no render or gameplay test was run.

## BRAINSTORM

1. Keep the current single-column icon/value rows and add one full-width panel
   behind each row. This preserves the existing layout but does not match the
   two-column `StatPanel` grid in the direct capture.
2. Rebuild only the stat container as a two-column grid of flat dark cells,
   with one icon/value pair per cell. This matches the observed `GridLayoutGroup`,
   cell fill, and side-by-side item stats while leaving stat order, values,
   descriptions, actions, and inventory authority unchanged.
3. Reuse `Panel_Stats` or `BG_Stat` as a nine-slice cell. This could preserve a
   source texture, but the available scene inventory does not tie either sprite
   to `StatUI` and the direct capture shows no visible frame requiring it.

Recommendation: implement option 2. The local item-detail renderer already
builds icon/value pairs; wrapping them in fixed-size flat cells gives a small,
reversible visual change and agrees with the direct screenshot and grid
hierarchy. No asset or manifest entry is required.

## PLAN

- Files: change `sense/ui/inventory/equipment_detail_panel.gd` and
  `tests/render_equipment_detail.gd`; update this report, `docs/reports/game-art-progress.md`,
  `docs/handoffs/art-to-logic.md`, and `../shared/status/agent-a.md`.
- Use a two-column `GridContainer` and one flat `PanelContainer` per stat.
  Set the cell fill to sampled `#322F3C`, with square corners and no border.
  Use approximately `42` logical units of cell height and `8` logical units of
  horizontal/vertical separation. Keep existing icons, labels, value format,
  row order, empty-stat text, position, and overall stats-region bounds.
- Preserve the existing scaled values and all `InventoryData`, upgrade,
  remove, sell-disabled, signal, save, and LAN behavior. Do not add assets,
  manifest entries, IDs, or gameplay fields.
- COOK validation: extend the existing Godot 4.6 `RenderEquipmentDetail.tscn`
  harness for the two-cell source state and four-cell maximum; run the action
  suite; inspect deterministic 360x800 renders and screenshot crop against the direct
  720x1600 reference after 2x viewport scaling; `git diff --check`; exact file
  scope review.
- Acceptance: each stat renders inside its own dark square-corner cell; one to
  four stats fit without overflow; empty-stat text remains readable; existing
  action assertions pass; changed render pixels remain inside the stats region.
- Rollback: restore the previous VBox row construction and remove the four
  report/status/handoff additions for this feature. No migration is required.
- Approval: the existing standing Art/UI approval and the current user request
  to continue cover this presentation-only plan. No shared contract expands.

Next stage: COOK.

## COOK

- Replaced the stat `VBoxContainer` with a two-column `GridContainer` while
  preserving the existing stats-region bounds and display order.
- Wrapped each icon/value pair in a borderless square `PanelContainer` with the
  sampled `#322F3C` fill, 42 logical-unit minimum height, and 8-unit grid gaps.
  The empty-stat state spans one column across the available region.
- Extended `tests/render_equipment_detail.gd` for the observed two-stat layout,
  four-stat wrapping, empty state, and return to the two-stat layout. Existing
  upgrade, remove, sell-disabled, inventory tap, and close assertions remain.
- Modified files: `sense/ui/inventory/equipment_detail_panel.gd`,
  `tests/render_equipment_detail.gd`, this report,
  `docs/reports/game-art-progress.md`, `docs/handoffs/art-to-logic.md`, and
  `../shared/status/agent-a.md`. No asset or manifest entry was added.

Next stage: TEST.

## TEST

- Godot `4.6.stable.official.89cea1439` editor import:
  `godot --headless --editor --path . --quit` — exit 0.
- Render/action suite:
  `xvfb-run -a godot --path . --resolution 360x800 tests/RenderEquipmentDetail.tscn`
  — exit 0. Verified the two-stat row, four cells wrapping within the stats
  region, readable empty-state label, return to the two-stat state, equipment
  tap routing, authoritative upgrade/Gold behavior, locked upgrade state,
  remove behavior, and close signal.
- Rendered outputs: `/tmp/th-stat-cells-after-two.png` and
  `/tmp/th-stat-cells-four.png`. Their SHA-256 hashes are respectively
  `7eda41425c4171d06710b5e83f885b06cfd3c175b7a11f953e940ffdcd274b14` and
  `52328075077605f7ba3d1510715a029f642310a4974402d08c135ea59226e42e`.
- Empty-state output `/tmp/th-stat-cells-empty.png` has SHA-256
  `a0dd83fe10f4403512bc6a2e518d91155cdeb5b65f49bb9f0a0bd06392459937`;
  visual inspection confirms its label remains readable within the stats area.
- Baseline screenshot from a clean `HEAD` archive and the updated screenshot
  are both 360x800. Pixel comparison reports 2,471 changed pixels, bounded by
  `(152,495)-(274,516)`; zero changed pixels fall outside the stats region
  `(150,490)-(280,525)`. Evidence: `/tmp/th-stat-cells-before.png`,
  `/tmp/th-stat-cells-after-two.png`, and `/tmp/th-stat-cells-compare.png`.
- The direct `720x1600` source capture has SHA-256
  `f66bd24540b51c4ca8360c74ce2df9557789eff07a53abe32532a7196cc1b689`.
  Its stat-cell crop was inspected against the updated render crop enlarged
  2x. The paired dark cells and sampled flat fill agree; the existing global
  modal position differs, so no full-screen parity claim is made.
- `git diff --check` — exit 0 after the render-harness update; rerun after
  closeout edits.

Risks and unresolved questions: none within this presentation-only scope. The
pre-existing modal placement difference remains outside the approved change.
The coordination register still has no confirmed remote integration target, so
PR remains blocked pending target strategy.

## REVIEW

Findings: none. The reviewed code, harness, and documentation match the
approved plan. No gameplay ID, asset manifest entry, gameplay behavior, save or
LAN contract changed. The Agent B worktree has no overlapping implementation
diff, and `origin/develop` has no newer commits touching the reviewed panel or
render harness.

The 360x800 render/action suite passes, including visual inspection of the
empty-state label. Baseline pixel changes remain inside the stats region, and
the direct capture crop supports the cell layout and fill. The global modal
placement differs from the reference and is outside this plan; full-screen
parity is not claimed.

PR readiness: local REVIEW is complete, but PR is blocked. The shared conflict
register does not confirm a remote integration target, and this feature branch
is 16 commits behind `origin/develop`. Do not publish or synchronize until the
target strategy is established.

Next stage: PR when target strategy is confirmed.


## 2026-11-28 — PR target reconciled; synchronization next

Agent B recovered the durable standing approval for PR/INTEGRATION to
`develop`, confirmed by current feature PR history and scoped Thanh-xyz
authentication. Its owned 2026-11-28 status/handoff supersedes the provisional
missing-target blocker above; the shared register's original condition is now
satisfied without changing its ownership. Agent A independently verified that
remote develop exists and recent feature PRs target it. MAIN remains excluded.

Continue this existing REVIEW-complete feature, commit only its five scoped
files, merge current develop into the feature, and revalidate the changed base
before publication. Keep owner AGENTS/skill and separate BackSlot preview WIP
out of the feature commit. Evidence: `/tmp/th-art-continue-20261128/`.
