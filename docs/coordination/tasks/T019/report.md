# T019 — Combat/drop query service

## Stage and scope
SCOUT → BRAINSTORM → PLAN covered source/schema inspection and the choice of
stateless source reads over shared mutable caches. The explicit T019 implement
contract authorizes implementation and commit on `worker/logic/base`.
IMPLEMENT → TEST → self-REVIEW complete; coordinator review/integration next.
No push or PR performed.

## Implementation and fidelity
- Added `ThsCombatDropService`, a pure static query layer: 15 mobs, 15 major
  bosses, 51 boss cards, nine blocks, 30 ingredients. Every returned record and
  nested collection is independent. No autoload access, cached global state,
  RNG consumption, reward grant, persisted field or protocol change.
- Read the four task JSON catalogs, authorized Card config structure, and cached
  `mobs.md`, `boss.md`, `object.md`, `ingredient.md` context. Preserve both boss
  schemas without merging mob zero-valued ranges with boss-card actual values.
- Names/wiki aliases are case-insensitive and ignore ordinary spaces. Zone
  filtering is exact after that normalization: Camp Fire remains separate.
- Blocks have **no source names**. `Square Block N` is explicitly a lookup-only
  UI label using the original **zero-based** block index, not a new source field.
  Original `hp_is_approximate`, booty text and probabilities remain untouched.
- Drop helper returns only a bool: sample in `[0,1)` and sample strictly below
  `drop_rate_prob`. Invalid/nonfinite samples or invalid IDs fail closed. Host
  supplies its seeded sample; this layer never rolls or advances an RNG itself.
- Ingredients keep five `config_only`/`unresolved` rows with null tiers and empty
  sources. Published tier counts 1..4 are 8/5/3/6. The source additionally has
  **three tier-5 rows**: retained and queryable as tier 5, never remapped to tier 4.

## Validation evidence
- Godot `4.6.stable.official.89cea1439` targeted isolated run:
  `ThsCombatDropTests: 458 checks, 0 failures`, exit 0.
- `./tools/run_all_tests.sh`: exit 0, **24 passed, 0 failed** (data validator
  plus 23 headless scenes). Final console log: `/tmp/opencode/T019/all-tests-final.log`.
- `git diff --check`: exit 0, no output.
- Version declarations inspected unchanged: `SAVE_VERSION := 8` and
  `PROTOCOL_VERSION := 8`. No data or shared save/network files edited.
- Tests cover all catalog round trips/aliases, zone counts, nested copy
  isolation, approximate HP, exact probability boundaries, seeded replay,
  unknown IDs/names, malformed/fractional IDs, null tiers and nonfinite samples.
- Initial development gate exposed a mixed-type comparison in the test itself;
  fixed with an explicit typed guard. Targeted rerun and full final gate pass.
  Targeted final log contains only engine/database startup and test summary;
  no warnings/errors. Unified runner suppresses passing-suite logs, so no claim
  is made that all legacy passing suites are warning-free.

## Public handoff contracts
Path: `sense/systems/combat/ths_combat_drop_service.gd`; class
`ThsCombatDropService`, extends `RefCounted`. No signals. All methods static:

- `get_all_mobs() -> Array`, `get_mob(name_or_alias: String) -> Dictionary`,
  `get_mob_by_card_id(card_id: Variant) -> Dictionary`,
  `get_mobs_by_zone(zone: String) -> Array`.
- `get_all_major_bosses() -> Array`,
  `get_major_boss(name_or_alias: String) -> Dictionary`,
  `get_major_boss_by_card_id(card_id: Variant) -> Dictionary`.
- `get_all_boss_cards() -> Array`,
  `get_boss_card(name_or_alias: String) -> Dictionary`,
  `get_boss_card_by_card_id(card_id: Variant) -> Dictionary`.
- `get_all_square_blocks() -> Array`,
  `get_square_block(block_index: Variant) -> Dictionary`,
  `get_square_block_by_name(name_or_alias: String) -> Dictionary`,
  `roll_square_block_drop(block_index: Variant, rng_value: float) -> bool`.
- `get_all_ingredients() -> Array`,
  `get_ingredient_by_card_id(card_id: Variant) -> Dictionary`,
  `get_ingredient_by_code_name(code_name: String) -> Dictionary`,
  `get_ingredients_by_tier(tier: Variant) -> Array`.
- ID/tier inputs accept only integral nonnegative numeric values (tiers >=1),
  not booleans/strings. Missing lookups return `{}`, empty filters `[]`.
  Catalog/filter ordering follows source ordering. Records preserve original
  field names, flags and nulls. Public path constants `MOBS_PATH`, `BOSSES_PATH`,
  `OBJECTS_PATH`, `INGREDIENTS_PATH` identify the four task JSON sources.

## Remaining risks / integration
Synchronous source parsing intentionally avoids any mutable global cache; this
is a catalog/query API, not intended for per-frame combat loops. Cache returned
copies at the caller when appropriate. Item weights/quantities are unpublished
in block booty descriptions and therefore not fabricated. Unrelated pre-existing
deleted `.import` files and untracked worker artifacts were left untouched and
excluded from the commit. Review and merge only the five scoped task files.
