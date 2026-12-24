# T034 — World progression query service

## Stage / scope
SCOUT → BRAINSTORM → PLAN: inspected the four authorized world tables,
`WorldLayout`, existing player death rules, Dialog config ID 10, and world design.
Selected a standalone read-only service rather than changing world generation,
inventory or shared content/save/LAN contracts. HUMAN APPROVAL: implement-mode
T034 contract, including commit on `worker/meta/base`. IMPLEMENT → TEST → REVIEW
completed locally; coordinator integration/review remains next. No push or PR.

## Implementation and fidelity
- `ThsWorldProgressionService` exposes static full-table inspection plus
  `get_dig_tile`, `get_loot_table`, `get_square_block`, `list_zones`, `zone_at`,
  `is_danger_zone`, `is_danger_at`, and `get_death_penalty`.
- Coordinates are integral **tiles**, not pixels. Uses inclusive village extent 14,
  outer extent 300, ring extents 100/200/300 and the existing sinusoidal wobble.
  Matches `WorldLayout`, including clamped Snow at the outer edge.
- Every container result is newly loaded/deep-copied. No mutable cache, RNG,
  scene, inventory, save, networking or autoload access in the service.
- Canonical IDs: village/meadow/ash/snow. Danger/penalty lookups also accept
  town/greenwood/cinderwaste/frostvale. Invalid IDs return empty descriptors;
  invalid coordinates return `""`. False danger flags do **not** authorize entry.
- Original dig/loot schemas and relative weights are preserved, not normalized.
  Their source explicitly marks balance provisional. Object HP/provenance remains
  approximate; no invented block-to-ring or legacy-tile mapping.
- Dialog.json ID 10 verifies safe/neutral/danger gold rates 10%/20%/30%, PK flags,
  and 0/0/1 item drops, including ingredients in danger zones. Category mapping
  follows existing `player.gd`; Ash/Snow danger designation also matches world
  design. Descriptor does not calculate loss or choose/drop an item.
- Recorded discrepancy: older WORLD_DESIGN §7 specifies a 25% equipped-or-bag
  roll, while authorized THS Dialog 10 specifies one danger-zone item; existing
  player code restricts selection to the bag. This task reports THS category rules,
  explicitly leaves eligibility unspecified and changes neither implementation
  nor old design. No rounding, killer ownership or respawn policy is invented.
- `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` unchanged; no persisted fields.

## Executed validation
- Godot `4.6.stable.official.89cea1439`:
  `XDG_DATA_HOME=/tmp/opencode/T034/data XDG_CONFIG_HOME=/tmp/opencode/T034/config godot --headless --path . res://tests/ThsWorldProgressionTests.tscn`
  → exit **0**, **7524 assertions, 0 failures**, **0 SCRIPT ERROR**, **0 Parse Error**,
  no warnings. Log: `/tmp/opencode/T034/headless.log`.
- Covers exact full schemas and all dig/loot/block rows, nested-copy isolation,
  every ring/alias, invalid types/nonfinite/fractional/out-of-world coordinates,
  and 3630 boundary samples against `WorldLayout`, with danger checks per sample.
- `./tools/run_all_tests.sh` and a repeat with
  `--keep-logs /tmp/opencode/T034/regression` → exit **0**, **30 passed, 0 failed**
  (29 existing scenes + data validator). Harness not edited; new scene executed
  separately. Summary: `/tmp/opencode/T034/regression.log`.
- Existing regression diagnostics remain: missing-HUD fixture warnings; ObjectDB
  exit leaks (AudioService, Boss, Combat, InventoryTransaction, LegacySystem);
  InventoryTransaction reports four resources in use and expected missing-item
  error; corrupt-JSON/backup and invalid-snapshot rejection fixture diagnostics
  in save/legacy/survival tests. These are not new-scene diagnostics.
- `git diff --check` and staged diff whitespace check → exit **0**.

## Review / handoff
Self-review: allowed-path-only diff; no data, shared contract, UI or harness edits;
no external dependencies or fabricated stats. Baseline unrelated untracked files
were left untouched and excluded from commit. Coordinator should run the new
scene separately until an independently approved harness update adds it.
The service is query-only and not automatically wired into player death handling.
Repeated JSON reads deliberately favor isolation over caching; profile before
using this inspection service inside per-tile rendering loops.
