# Preserve refreshed buffs during expiry callbacks

Date: 2026-11-28
Stage: synchronized TEST/REVIEW complete; PR ready
Branch: `fix/th-logic-buff-expiry-context`
Base: `origin/develop@5c7ffed083d48ab6b7a3ca494b38490a4478d381`

## SCOUT / BRAINSTORM / PLAN

The Node-scene probe finds four failures: when two buffs expire together, a
listener on the first expiry refreshes or removes/reapplies the second, but the
id-only pending batch deletes that fresh buff and emits stale/duplicate expiry.
Baseline log: `/tmp/th-logic-loop-20261128/buff-probe-before.log`, exit1.

The chosen fix snapshots original entry identity and due timer before expiry
notifications and applies stale work only to that unchanged current entry.
Removing an entire batch before notification would change listener-visible
state/order; queuing mutations/generations would widen architecture. The exact
three-file plan and standing approval scope are recorded in
`/tmp/th-logic-loop-20261128/buff-expiry-plan.md` and the owned handoff.

## Implementation / ownership

BuffComponent keeps reference and timer for each pending expiry. Its private
removal helper verifies identity and unchanged timer only when called with
expiry context. Public manual removal remains unconditional for a matching ID.
Normal per-buff event order and aggregate batch notification behavior remain.
No stacking or new zero-duration/generation policy is introduced.

The regression covers refresh, replacement with the same ID, refresh to a
permanent sentinel, ordinary simultaneous expiry, unrelated permanent stats,
local/global expiry counts, aggregate notification counts, full fresh duration
and the following tick. Only BuffComponent, InventoryTransaction tests and
this Agent B report change. No public/event signature, art/scene/asset/gameplay
ID, save/LAN, registry or shared-service change. Independent of both pending
blacksmith and craft-event branches; Agent A work is disjoint and untouched.

## Validation

Valid probe: baseline4 failures/exit1 -> after0 failures/exit0. Logs
`/tmp/th-logic-loop-20261128/buff-probe-{before,after}.log`. Godot
`4.6.stable.official.89cea1439` headless import, InventoryTransaction, Survival
and Legacy1–7+embedded Survival all exit0; suites report ALL PASSED. No
SCRIPT ERROR, Parse Error or Compile Error. Commands:
`timeout 150 godot --headless --path . --editor --import --quit` and the same
headless command with `tests/InventoryTransactionTests.tscn`,
`tests/SurvivalTests.tscn` or `tests/LegacySystemTests.tscn`; isolated
XDG_DATA_HOME. Full logs/exit-code summary:
`/tmp/th-logic-loop-20261128/buff-expiry/`. Expected negative-fixture and
shutdown-resource warnings remain. `git diff --check` passes. No renderer, LAN,
physical-device or source-parity validation claimed. ADB is disconnected.

## Initial publication gate

Publication was initially held by the stale integration-target record. The
existing approved develop strategy is now recovered and verified, as recorded
below and in Agent B-owned handoff. MAIN excluded; rollback needs no migration.

## REVIEW closeout

Full in-session review found no high/medium finding or unrelated scope. Pending
work verifies both original Dictionary identity and unchanged due timer; manual
removal defaults to the original path. Ordinary expiry event order and batch
notification behavior remain covered by passing new controls and Legacy tests.
New regression covers refresh, replacement, permanence and subsequent ticking
without changing source data. Agent A diffs/handoff were rechecked, disjoint.
This is not an independent-agent review. Local checkpoint is ready; publication
and integration were then held by the initial gate, now reconciled below.

## Existing target resolved; synchronized validation

Recovered standing develop approval and current remote evidence resolve the
initial provisional target block; Agent B-owned status/handoff records the
reconciliation. PR165 blacksmith and PR166 craft-event are now integrated.
This branch merged that develop base without conflicts or scope expansion.
Run fresh combined import/gameplay tests before PR, including all three new
regressions. Owner/Agent A work remains untouched; MAIN stays excluded.

On synchronized runtime commit `6cc7477776ab9f396250997bf3e3cf1b1941ac88`, all combined gates pass:
Godot4.6 import, InventoryTransaction (blacksmith, craft-event and buff-expiry
regressions), Survival and Legacy1–7+embedded Survival all exit0; suites
ALL PASSED with no script/parse/compile errors. Receipts:
`/tmp/th-logic-loop-20261128/buff-combined/`. Expected fixture/shutdown warnings
remain. Only report metadata changes after this runtime validation. Refresh
full synchronized-delta review before PR; no renderer/LAN/device/parity claim.

The full synchronized three-file delta was reviewed with no high/medium
finding, ownership conflict or unrelated change. The automatic test-file merge
preserves blacksmith and craft-event regressions; combined suites pass. Only
report metadata changes after the runtime validation above; PR is ready.

## Concurrent PR168 base adaptation

PR167 premerge first returned transient UNKNOWN, then CLEAN; the independent
live-base guard found Agent A stat-cell PR168 had advanced develop to
5d3f977d1f86e3622fb3bad54dcc08889ec6566c. No merge request was sent.
Its five-file art-owned delta/history/handoff was inspected and is disjoint.
This branch merged that approved base without conflicts; buff feature delta
remains exactly three files. Validate this new combined runtime before updating
the existing PR167. This is continuation of INTEGRATION after a base advance,
not a restart of completed feature stages. MAIN remains excluded.

Final combined runtime validation `50ad642c154df26626e09deaad71613ca16a2fea` includes approved Agent A PR168
base `5d3f977d1f86e3622fb3bad54dcc08889ec6566c` and all three logic fixes. Import, InventoryTransaction, Survival,
Legacy1–7+embedded Survival all exit0/ALL PASSED, no script/parse/compile errors;
logs `/tmp/th-logic-loop-20261128/buff-final-base/`. The runtime/test feature
delta is byte-identical to the previously reviewed delta; only base/art and
this report changed. Adaptation review and whitespace check pass. Update the
existing PR167 and verify live base/head before merge. No renderer/LAN/device
or source-parity claim. MAIN remains excluded.
