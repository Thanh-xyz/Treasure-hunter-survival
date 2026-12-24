# T036 — Status, spawn and boss rule queries

## Stage and scope
SCOUT → BRAINSTORM → PLAN performed against the four authorized tables and
existing pure combat-drop API. Task contract supplies implementation approval.
IMPLEMENT → TEST → self-REVIEW complete; coordinator review/integration pending.
Branch: `worker/meta/base`. No save, protocol, data, UI or runner changes.

## Source findings and decisions
- `statuses.json`: 4 **provisional** legacy status records; expose verbatim,
  without deriving damage/duration that the source does not supply.
- `spawn_rules.json`: **provisional global** elite/mini-boss rules only; **no
  zone IDs or per-zone entries**. `get_zone_spawn_rule()` returns `{}` for all
  current inputs rather than fabricating mappings or applying unsafe fallback.
- `bosses.json`: 10 **provisional legacy** definitions, phase thresholds and
  world schedule. Preserve exact data and mark definition/phase metadata.
- `ths_bosses.json`: authentic synchronized 15 major records / 51 cards;
  **no schedule or phase thresholds**. Numeric config ID lookups select major
  records first, then card-only records, without merging the schemas.

## Stable API
`ThsStatusCombatRulesService` is a static RefCounted service at
`sense/systems/combat/ths_status_combat_rules_service.gd`.
- `get_all_statuses() -> Dictionary`, `get_status(String) -> Dictionary`,
  `get_status_ids() -> Array` (sorted exact case-sensitive IDs).
- `get_spawn_rules() -> Dictionary` (complete source root),
  `get_zone_spawn_rule(String) -> Dictionary` (absent = empty).
- `get_boss_schedules() -> Dictionary`: `{legacy, ths, metadata}`; legacy is
  the exact world_schedule, ths is empty, explicitly not inferred.
- `get_boss_definition(Variant) -> Dictionary`: exact legacy string ID or
  authentic integer/integral-float config ID; adds `_metadata` with path,
  section and provisional flag. Numeric strings/names/aliases are not IDs.
- `resolve_boss_phase(Variant, float) -> Dictionary`: `{index, phase,
  _metadata}`, index zero-based, HP <= threshold inclusive, zero HP last
  authored phase. Unknown/no-phase IDs, NaN/infinities and ratios outside
  [0,1] return `{}`. No clamping or invented death phase.
- `get_source_metadata() -> Dictionary` explicitly labels provisional and
  absent source fields. Every container result is independently deep copied;
  no cache, clock, RNG, autoload dependency, persisted fields or RPC changes.

## Executed validation
- Isolated `/tmp/opencode/t036-xdg-*` XDG data/config:
  `godot --headless --path . res://tests/ThsStatusCombatRulesTests.tscn`
  → exit 0, **251 checks, 0 failures, 0 SCRIPT ERROR, 0 Parse Error**.
  See `targeted.log`.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/t036-regression`
  → exit 0, **30 passed, 0 failed**, no script/parse diagnostics.
  See `regression.log`; full suite logs remain at the specified /tmp path.
- Validator (within gate): **0 Errors, 2 Warnings**, documented upstream
  duplicate box 38 and currency 22; no data edits.
- `git diff --check` → exit 0.
- Read-verified unchanged `SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8`.

Existing gate diagnostics remain: negative-fixture JSON parse/corrupt-save
fallback and rejected snapshots, content ambiguity/invalid-ID fixtures,
missing-item fixture, missing HUD warnings, ObjectDB leaks in older suites,
and four resources still in use in InventoryTransactionTests. These are not
GDScript Parse Errors or SCRIPT ERRORs. Targeted suite has none of these.

## Review, limitations and handoff
Self-review checked exact source equality, all legacy phase boundaries and
adjacent ratios, HP endpoints, all authentic major/card-only records, bad
IDs/nonfinite values, and nested mutation isolation. Existing unrelated
untracked files were left untouched and excluded from commit.
The new suite is deliberately standalone: worker8 owns runner edits during
T035. Coordinator should register it in the unified runner in a separately
authorized change (which will increase the gate count). No new authoritative
THS phase/schedule or zone data is claimed. Next stage: coordinator review.
