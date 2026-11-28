# Craft success event context

Date: 2026-11-28
Stage: REVIEW complete; PR blocked
Branch: `fix/th-logic-crafting-event-context`
Base: `origin/develop@5c7ffed083d48ab6b7a3ca494b38490a4478d381`

## SCOUT and decision

A valid Node-scene probe executes the existing CraftingPanel transaction.
Both inventory_changed and local item_crafted observers can change selection
before the global success event. The transaction creates flame_augment_t1 but
the global event reports frost_augment tier2: two baseline failures, exit1,
`/tmp/th-logic-loop-20261128/craft-probe-valid-before.log`.
The earlier SceneTree-script probe failed autoload compilation and timed out;
that log is a harness failure and is not product evidence.

BRAINSTORM selected immutable recipe ID/tier capture before transaction
notifications. Reordering success events would change observer semantics;
locking/deferred UI selection would widen scope. The exact three-file plan and
standing Agent B gameplay approval check are recorded in
`/tmp/th-logic-loop-20261128/craft-event-plan.md` and the owned handoff.

## Implementation and ownership

Capture primitive recipe ID/tier before transact_items and use them in the
existing global success event. Preserve transaction, local/global event order,
output identity, and observer-selected UI state. Regression covers observer
reselection, observer clearing to null, and failed transaction silence.

Only CraftingPanel controller, InventoryTransaction tests and this Agent B
report change. No Agent A file, shared API/event signature/order, data/asset ID,
scene/layout, save or LAN change. The reviewed blacksmith commit is isolated
on its own branch and is not included. Owner AGENTS.md and loop skill remain
untouched. Both Agent A stat-cell and BackSlot worktree diffs were inspected,
are disjoint, and remain untouched.

## Validation

Corrected baseline probe: exit1, two failures. After fix: exit0, zero failures
(`/tmp/th-logic-loop-20261128/craft-probe-after.log`). Godot
`4.6.stable.official.89cea1439`: headless editor import, InventoryTransaction,
Survival and Legacy1–7 plus embedded Survival all exit0; each suite prints
ALL PASSED. No SCRIPT ERROR, Parse Error or Compile Error. Commands use
`timeout 150 godot --headless --path .` plus `--editor --import --quit` or
the respective test .tscn, with isolated XDG_DATA_HOME. Full receipts:
`/tmp/th-logic-loop-20261128/craft-event/{import,inventory,survival,legacy}.log`
and results.json. Expected negative-fixture diagnostics and shutdown resource
warnings remain. `git diff --check` passes.
No renderer, visual/source parity, LAN or physical-input validation is claimed.
ADB disconnected before the attempted screenshot; no valid new capture exists.

## Publication gate

PR remains blocked on the unreconciled shared integration-target record.
Remote develop and PRs155–164 were verified, but the shared register was not
edited. MAIN remains excluded. Rollback is this isolated feature; no migration.

## REVIEW closeout

Full in-session review of the controller/test diff and this report found no
high/medium defect or scope/ownership drift. Primitive snapshots precede the
first transaction notification; failure returns still precede both success
events. The regression covers both notification boundaries, null selection,
current-selection preservation and failure controls. All executed gates above
pass. This was not an independent-agent review. Local checkpoint is ready;
push/PR/integration remain gated as described above.
