# T079 — Pure overworld zone bridge

## Stage and approval

SCOUT → BRAINSTORM → PLAN: inspected the existing progression service, overworld
table, Dialog source and test conventions. Selected nominal inclusive square
classification over the existing wobbled `zone_at` implementation, as explicitly
requested by the task. HUMAN APPROVAL: the supplied T079 implement contract
authorizes this implementation, five paths and a commit on `worker/logic/base`.
IMPLEMENT and targeted TEST complete; full gate and final REVIEW recorded below.

## Implementation and source evidence

- `ThsOverworldZoneBridge` is a stateless RefCounted static service; no scene,
  inventory, save, network or HUD mutation, no persistent fields or signals.
- Extents come from `ThsWorldProgressionService.get_overworld()`:
  Village 14, Meadow 100, Ash 200, Snow 300. Chebyshev distance, inclusive bounds.
- PvP, danger and the complete death descriptor come from the progression
  service's public APIs; no balance constants duplicated. Dialog.json#10 remains
  the upstream descriptor source. Its English entry was read directly: safe
  disables PK with 10% gold/no items, neutral enables PK with 20% gold/no items,
  danger enables PK with 30% gold/one item including ingredients. Ring names and
  extents are the task's existing overworld contract, not new claims about the
  reference map's exact terrain geometry.
- Nominal geometry is explicitly tagged `nominal_square_half_extent`; this is
  intentionally not a replacement for wobbled WorldLayout/admission geometry.
- Out-of-world coordinates (including 400) return a full snapshot with empty
  zone/display, extent 0, empty penalty and false PvP/danger flags. These flags
  do not authorize safety. No out-of-world banner or entering_safe notification.
- Previous legacy IDs canonicalize via `get_death_penalty`; unknown previous IDs
  canonicalize to empty (first observation). Changed known destinations emit a
  banner. Every changed danger destination, including Ash → Snow, warns.
  `entering_safe` means Village only, not neutral Meadow.
- Fresh dictionaries, including nested penalties/current_zone, are detached.

## Stable UI/LAN handoff

1. `resolve_zone_at_tile(tile_x: int, tile_y: int) -> Dictionary` returns
   `{zone_id, display_name, tile_x, tile_y, ring_distance, outer_half_extent,
   pvp_enabled, danger_zone, death_penalty, geometry_status}`.
2. `evaluate_zone_transition(previous_zone_id: String, tile_x: int, tile_y: int)
   -> Dictionary` returns `{changed, from_zone, to_zone, entering_danger,
   entering_safe, banner_text, current_zone}`. Callers retain the previous
   canonical zone ID; no hidden state. Unchanged destinations have empty banners.
3. MobileHud may consume `banner_text` when nonempty, e.g.
   `Entered Ash — PvP Danger Zone (30% Gold drop)`. No UI wiring was changed.

## Validation

- Isolated targeted scene: Godot 4.6, XDG data/config under
  `/tmp/opencode/T079-targeted/`; final log `targeted.log`:
  **441 assertions, 0 failures**, exit 0, no SCRIPT ERROR or Parse Error.
- Covers center, inclusive 14/15, 100/101, 200/201, 300/400, negative quadrants,
  corners (non-Euclidean geometry), safe/neutral/danger transitions, danger to
  danger, aliases, unknown previous IDs, same-zone no-op, invalid destinations,
  full upstream penalties and nested mutation isolation.
- Initial targeted compilation caught an inferred Variant boolean; corrected
  with an explicit bool annotation and reran successfully. Final log is clean.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs
  /tmp/opencode/T079-tests` → exit 0, **47 passed, 0 failed**. Logs retained at
  that path; summary `/tmp/opencode/T079-full-gate.log`. Scanned all 48 logs
  (47 full-gate logs plus targeted): **0 SCRIPT ERROR:, 0 Parse Error:**.
- Existing harness diagnostics remain visible: six ObjectDB leak warnings,
  one four-resources-in-use exit error, eight missing-HUD warnings; deliberate
  catalog ambiguity/invalid-row/discriminator diagnostics, typed-array rejection,
  corrupt/truncated JSON fixture and backup warnings, four refused-invalid-save
  warnings, and one missing-shop-item error. None occur in the targeted suite;
  the strict gate accepts these existing fixture/harness diagnostics. No claim
  that the full gate is free of every generic ERROR/WARNING line.
- Final REVIEW: `git diff --check` passed. Static review confirms two public
  static methods, no scene/state mutation and all required test groups. Protected
  paths including the runner and data have zero diff. Save/protocol constants
  verified as 8. Only the five task-authorized paths are included in the commit;
  pre-existing worktree dirt is excluded.

## Risks and next stage

Nominal square boundaries can differ from live wobbled terrain by several tiles;
this bridge must not become authoritative admission/combat geometry implicitly.
Scene registration in `tools/run_all_tests.sh` is coordinator-owned after T078;
the new suite is tested separately here. Save/protocol remain v8, with no shared
contract/data changes. Pre-existing unrelated deleted import files and untracked
UIDs were observed and left untouched. No render/ADB claims: pure service only.

Next stage: coordinator review/integration and suite registration; then wire
the ticker using the documented detached transition snapshot.
