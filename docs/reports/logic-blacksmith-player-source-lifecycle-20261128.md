# Blacksmith Player Source Lifecycle

Date: 2026-11-28
Stage: REVIEW complete; PR ready after target reconciliation
Branch: `fix/th-logic-blacksmith-player-lifecycle`

## Problem and evidence

The blacksmith popup kept its first `InventoryData` for the gold label and only
sent non-null inventory references to its crafting children. A Godot 4.6 probe
instantiated the real `SmithShopPopup` scene, removed its player, then added a
replacement. Five baseline checks failed: the CraftingPanel and embedded panel
retained the removed inventory, its item icon stayed visible, the gold label
did not follow the replacement, and the retired inventory could still change
the label.

## Change

`SmithShopPopup` now tracks the current player and inventory locally. It
refreshes on popup setup/open/tab changes, defers refresh after a player-like
node enters the tree so `Player._ready()` can add the player group, and defers
refresh after the tracked player exits. Rebinding detaches stale gold/player
listeners, refreshes both crafting views (including null), and displays `0 G`
without a player. Existing first-player group selection and public signals stay
unchanged.

`EmbeddedInventoryPanel` now keeps a single inventory connection and clears its
slot icons and quantities when the source becomes null. `CraftingPanel` already
supports null and was not changed.

The regression in `tests/inventory_transaction_tests.gd` covers initial bind,
player removal and clearing, retired-source isolation, replacement bind and
updates, and repeated tab switches without duplicate subscriptions.

## Scope and ownership

Changed Agent B files:

- `sense/entities/npcs/blacksmith/smith_shop_popup.gd`
- `sense/ui/crafting/embedded_inventory_panel.gd`
- `tests/inventory_transaction_tests.gd`
- This report

No Agent A file, scene/layout, art, gameplay ID, save format, LAN contract, or
shared player API changed. The owner-supplied `AGENTS.md` edit and loop skill
remain uncommitted and outside the feature diff.

## Validation

- Baseline scene probe: five failures before implementation.
- Godot `4.6.stable.official.89cea1439` editor import:
  `godot --headless --path . --editor --import --quit`, exit 0.
- `tests/InventoryTransactionTests.tscn`, `tests/SurvivalTests.tscn`, and
  `tests/LegacySystemTests.tscn`: each exits 0 and reports `ALL PASSED`.
  Legacy includes phases 1–7 and embedded Survival.
- The popup regression stub joins the `player` group from `_ready()` and uses
  `queue_free()` for source exit, matching the runtime lifecycle order.
- `git diff --check` passes. No script, parse, or compile error appears in the
  logs. Existing negative fixtures still print their expected missing-item,
  corrupt-save and invalid-map diagnostics; the inventory suite also prints
  shutdown RID/resource warnings. Logs: `/tmp/th-blacksmith-lifecycle-data/`
  (`import-final.log`, `inventory-final.log`, `survival-final.log`,
  `legacy-final.log`).

No renderer, LAN, physical-input, or source-game parity claim is made. The only
visible change clears stale embedded inventory contents when there is no source.

## Review and next stage

Player join/exit ordering is covered by the real popup with stub player nodes;
the regression and full gameplay suites pass. Review found no high/medium issue,
ownership overlap, or scope drift. The shared integration-target register still
conflicts with current PR history, so do not publish a PR until that gate is
reconciled. `main` remains excluded.

## 2026-11-28 continuation verification

Resumed the existing reviewed feature without restarting its completed stages.
The previous temporary logs were unavailable, so the exact current working diff
was verified again with Godot 4.6: headless import, InventoryTransaction, Survival,
and Legacy 1–7 plus embedded Survival all exited 0; all three suites reported
`ALL PASSED`, with no SCRIPT ERROR / Parse Error / Compile Error. Fresh logs and
exit-code summary: `/tmp/th-logic-loop-20261128/blacksmith/`.

Scoped GitHub authentication verifies `Thanh-xyz`; PRs #155–164 all target
`develop` and remote `develop` is `5c7ffed083d48ab6b7a3ca494b38490a4478d381`.
The shared conflict register still explicitly leaves the integration strategy
unconfirmed. Agent B records the evidence in its own handoff and preserves the
publication gate rather than editing the shared register. Save this four-file
reviewed feature in a local commit; push/PR/integration and MAIN remain pending.

ADB briefly listed SM-A047F and the reference app's foreground activity. The
subsequent screenshot command found no device and produced no valid capture;
no new runtime reference, physical-input or visual-parity result is claimed.
Agent A has active BackSlot presentation changes in its separate art worktree;
these and its stat-cell changes are disjoint and untouched.

## Publication-target reconciliation

The earlier provisional target block is resolved by the existing recorded
`develop` PR/INTEGRATION approval and verified current remote/PR history.
Reconciliation is recorded in Agent B-owned status/handoff and
`/tmp/th-logic-loop-20261128/target-reconciliation.json`; no new target strategy
or shared-contract change is introduced. Continue PR/INTEGRATION into develop;
MAIN remains excluded. Pre-publication full-branch whitespace validation caught
Markdown hard-break trailing spaces in this report; these are removed in a
documentation-only follow-up, with tested gameplay code unchanged.
