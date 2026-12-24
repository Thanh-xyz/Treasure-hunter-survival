# T024 — Companions / Bestiary reference browsers

## Stage and scope
IMPLEMENT → TEST → local REVIEW completed under the approved T024 contract on
`worker/art/base`. No shared service, data, save, protocol or asset changes.
The contract supplies the implementation plan and human approval; no PR/push.

## Implementation
- Added `companions` and `bestiary` after the seven existing meta routes; preserved
  all seven legacy `GameMenu.TABS`, signals and `GemPanel.apply_panel_chrome()`.
- Added both drawer destinations and matching meta navigation buttons/titles.
  Drawer height accounts for its additional rows (18 × 65.25 px).
- Companions: 84 mounts / 124 pets, 8-record pagination, rarity selectors with
  per-rarity counts and visible filtered/total badges. Each card calls
  `compute_companion_stats()` with the other slot explicitly null. Shows all
  three stat enum fields, min/max ranges and the separate source value; no roll,
  midpoint or upgrade is inferred.
- Collection progress calls `collection_progress([])` and explicitly labels the
  empty-ID preview as **not your save**. Legacy ownership IDs have no approved
  THS card-ID mapping; none is invented. Browsing never equips/spends/grants/saves.
- Bestiary: 15 mobs with service-backed exact-zone filters/counts; 15 major
  bosses, 51 separate boss cards, 9 square blocks, 30 ingredients. Blocks show
  approximate HP and the source boolean prominently; unnamed blocks use the
  service's zero-based lookup label. Ingredients show source scope/conflict
  (`config_only` / `unresolved` retained), nullable fields use
  `unpublished_on_wiki`. Raw source schemas remain separate.

## Executed validation
- `tools/adb_inspect.sh status`: `ADB_STATUS=online`, SM_A047F, 720×1600.
  Context-only live capture: `reference_context_20261223-170356.png` in this
  directory. It is not claimed as a matching reference UI or pixel-parity target.
- Isolated `XDG_DATA_HOME` / `XDG_CONFIG_HOME` under `/tmp/opencode/T024`:
  `LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . --rendering-method
  gl_compatibility --resolution 720x1600
  res://docs/coordination/tasks/T024/RenderProof.tscn` → exit 0.
  OpenGL 4.5 Mesa llvmpipe; Godot 4.6 stable.
- Runner: `T024 smoke PASS: 9 routes, 7 legacy tabs, catalog totals,
  rarity/zone partitions, last pages`. It visits every old/new service route,
  verifies each required catalog count, sums rarity and zone partitions and
  verifies last-page Next disabling for all seven new catalogs.
- Rendered and visually inspected `companions.png` and `bestiary.png`, each
  720×1600. Readable controls and cards remain within the menu; long records
  scroll. Combined labeled proof:
  `docs/reports/visual-diffs/T024_companions_bestiary.png` (1456×1636, nonempty).
- `./tools/run_all_tests.sh` → exit 0, **25 passed, 0 failed**.
- `git diff --check` → exit 0, no output.

## Review / limitations
Local diff review confirmed allowed writes only; no new production art or
provenance entries needed. Existing untracked T001 and out-of-scope `.gd.uid`
files are excluded from the commit and left untouched.

The first render exposed a stale global-class cache for newly merged services;
explicit script preloads fixed it. The successful render emitted only Xvfb
XCreateIC and unsupported V-Sync warnings, with no script/runtime errors.
The unified harness hides successful suite logs; no claim is made that every
successful suite is warning-free. Collection ownership integration and paired
loadout editing are deliberately outside this read-only catalog task.

Next stage: coordinator review/integration of this commit; no push requested.
