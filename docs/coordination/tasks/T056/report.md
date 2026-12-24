# T056 — Pure gear transactions

## Stages and scope
SCOUT → BRAINSTORM → PLAN: inspected worker contract, coordination guide,
system-port skill, gear progression service, enums, existing gear suite and gate.
Selected a pure transient instance layer rather than changing inventory/save/LAN.
HUMAN APPROVAL: T056 implement contract authorizes these six paths and commit.
IMPLEMENT → TEST → REVIEW complete; PR/MAIN remain coordinator-owned (no push).

## Implementation and stable contract
- `ThsGearTransactionService` exposes all five requested static APIs.
- Loadout keys are lowercase `ThsEnums.EquipmentType` names (e.g. `hair`,
  `helmet`, `face_hair`). Catalog lookup and progression slot validation are
  authoritative; unknown/non-equippable types fail closed. Both source
  `equipmentType` and catalog `equipment_type` are checked when supplied.
- Instance schema: `id` or `card_id` (both must agree), optional `rolled_stats`
  dictionary mapping nonnegative integer statType IDs or canonical decimal JSON
  strings to finite numbers. Duplicate normalized keys, bools, nested values,
  NaN/infinity and malformed instances are rejected. Other instance metadata is
  preserved in deep copies. Rolls are supplied values, not inferred bounds.
- Summaries and comparisons: `{stats: {integer_stat_type: numeric_total},
  stat_types: sorted_integer_keys}`. Slot accumulation and stat insertion order
  are canonical. Integer precision is retained, integer/float overflow rejects
  atomically, and floats use ordinary IEEE-754 arithmetic without extra rounding.
- Empty valid summary is `{stats: {}, stat_types: []}`; invalid summary or
  comparison is `{}`. Empty cards in comparisons mean no equipment; different
  slots reject comparison. Delta keys include the before/after union, including
  zero deltas. Equip/unequip results use the task's specified envelopes; failure
  has an unchanged detached loadout, null returned card, unchanged stats, and
  a machine-readable reason (`invalid_loadout`, `invalid_card`, `invalid_stats`,
  or `empty_or_unknown_slot`). Malformed loadouts have unavailable `{}` stats.
- No catalog ranges become rolls. No costs, power formula, upgrade rules,
  persistence, UI hooks or ownership validation were invented. Save and protocol
  files were untouched; both remain version 8.

## Validation evidence
- Targeted isolated-XDG Godot 4.6 suite:
  `/tmp/opencode/T056/targeted.log` → **10,979 assertions, 0 failures**;
  0 `SCRIPT ERROR:`, 0 `Parse Error:`.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T056/gate` → exit 0,
  **40 passed, 0 failed** (39 scenes plus validator).
- Retained gate logs contain 0 `SCRIPT ERROR:` and 0 `Parse Error:`.
- Validator: **0 Errors, 2 Warnings**. Full output at
  `/tmp/opencode/T056/gate/validate_ths_data.log`.
- `git diff --check` → exit 0.
- Tests exhaustively check all 3,752 catalog entries for slot resolution and
  valid entries for statless equip; synthetic explicit rolls test replacements,
  unequip, stat union/deltas, missing stats, determinism, nested detachment,
  invalid IDs/slots/rolls/loadouts, aliases and numeric overflow/large integers.
- During development, a type-inference parse diagnostic was fixed; seven test
  expectations were corrected to reflect preserved integers rather than float
  coercion. Final targeted and full logs above are clean of script diagnostics.

## Existing harness diagnostics (not hidden)
Other suites emit expected invalid-fixture diagnostics: corrupt JSON/save backup,
invalid snapshots, catalog duplicates/ambiguities/invalid rows, typed-array
rejection, and missing shop item. Existing warnings include HUD fallback,
ObjectDB leaks (7 occurrences), and resources still in use (1 occurrence).
These are retained in per-suite gate logs; the new gear suite has none.
The data validator's two warnings remain present; no data was modified.

## Review / risks / handoff
Self-review confirms changes only in the six authorized files, no shared-contract
changes, pure service dependencies and detached output dictionaries/arrays.
Unrelated pre-existing untracked task folders and UID files were left untouched.
This layer does not verify inventory ownership, consume inventory or persist
loadouts. Callers must supply actual authoritative rolled values and adapt their
instance schema; omitted rolls deliberately mean no contributed stats. Float
arithmetic has normal IEEE-754 precision limits. No visual claims are made.
Next stage: coordinator review of the transient schema, then integration; UI,
inventory and LAN wiring require separate authorization.
