# T028 — THS Gear & Card Progression

## Scope and stages
- SCOUT: inspected worker/coordination contracts, both card databases, equipment enums, card/config sources, companion-service/test conventions and unified runner. The task contract supplied in chat is the implementation approval; no local T028 brief was present.
- BRAINSTORM / PLAN: keep card lookup/schema delegated to `ThsContentDatabase` → `ThsCardDatabase`; enumerate IDs from its declared cards path. Use source bounds rather than infer missing fields. Provide read-only queries and deterministic numeric-slot summaries, without rolling, equipping, upgrading or writing player state.
- IMPLEMENT: added the pure `ThsGearProgressionService`, deterministic scene/tests and runner registration. No save/protocol/data/shared-state changes.
- TEST / REVIEW: evidence below; coordinator integration review remains required. No push/PR requested or performed.

## Fidelity findings
- Derived card table: exactly **3,752** unique cards; its stats omit `statDataType` and `value`.
- Authorized `Card.json`: also 3,752 unique cards, with **3,860** six-field stat entries. All source `statDataType` fields are zero, but **663** source `value` entries are nonzero. Substituting zero for omitted values would be incorrect (card 31 health has value=min=max=100).
- Bounds therefore read the exact six camelCase fields from the authorized config; card queries retain the unmodified snake_case derived-table schema. No inferred rolls, midpoints, upgrades, rounding or extra balance numbers.
- Catalog filters include source types absent from the current enum. Slot validation deliberately rejects those unnamed types, non-equippable cards, wrong slots and malformed IDs.

## Public handoff contracts
All methods are static, synchronous, read-only and return independent deep copies. No signals, persisted fields or network payloads added.
- `get_card(card_id: Variant) -> Dictionary`: full derived row; invalid/unknown → `{}`.
- `get_all_cards() -> Array`: all 3,752 rows in source order.
- `get_cards_by_equipment_type(eq_type: Variant) -> Array`, `get_cards_by_rarity(rare_type: Variant) -> Array`: full rows, exact matching, invalid → `[]`.
- `filter_cards(eq_type: Variant = -1, rare_type: Variant = -1) -> Array`: intersection; only numeric `-1` is wildcard. Source order retained.
- `get_card_stat_bounds(card_id: Variant) -> Array`: exact `statType`, `statDataType`, `statValueType`, `minValue`, `maxValue`, `value`; invalid/unknown or statless → `[]`.
- `validate_card_slot(card_id: Variant, target_eq_type: Variant) -> bool`: existing card, `can_equip`, known `ThsEnums.EquipmentType`, exact type match required.
- `summarize_loadout_bounds(equipped_card_ids: Dictionary) -> Dictionary`: numeric equipment-enum slot → card ID; omit empty slots. Any invalid entry rejects the whole request as `{}`; empty loadout → `{"stats": []}`. Groups by all three stat enums, independently sums min/max/value in ascending numeric slot order and preserves first-seen stat order. No string slot coercion or null empty-slot sentinel.
- Inputs accept finite nonnegative integral numbers, including JSON floats; reject booleans, strings, null, fractions, negative/overflow/nonfinite values.

## Validation evidence
- Targeted isolated Godot 4.6 run: **13,905 assertions, 0 failures**, exit 0; no warnings/errors in its log (`/tmp/opencode/t028/targeted.log`).
- Tests compare every card and every stat against their respective sources; check all source equipment/rarity partitions and intersections, every slot candidate and every valid single-card summary; independently aggregate a multi-slot loadout; cover statless/empty inputs, fixed/nonzero/fractional values, invalid inputs and nested copy isolation.
- `./tools/run_all_tests.sh`: exit **0**, **29 passed, 0 failed**, including source validator and new suite (`/tmp/opencode/t028/all-tests.log`). The runner suppresses passing-suite internal logs, so this does not assert absence of historical harness warnings in other suites.
- Repeated isolated targeted run: exit 0, byte-identical output to the first targeted run (`/tmp/opencode/t028/targeted-repeat.log`).
- `git diff --check`: exit **0**, no whitespace errors. Implementation self-review checked allowed paths, stat grouping, defensive inputs, deep copies and no state mutation; external coordinator review pending.

## Source fingerprints
- `data/cards/ths_cards.json`: `addc7b3ae759d5aaf2a0ab26c926102f08b9701cde782a1b7d8f16d271aa9a56`.
- `assets/assets-ths/code-analysis/configs/Card.json`: `2a4bd7ef507ead297670fd0f796f2abab713f3e9d48b6ab04f80fc530b8c9a76`.

## Risks / integration notes
- Bounds require `assets/assets-ths/code-analysis/configs/Card.json` at runtime. Current export include filter only explicitly includes `data/*.json`; packaging this config must be verified before a production export (export changes are outside T028 scope).
- Existing unrelated deleted image `.import` files and untracked UID/task artifacts were present at start; left untouched and excluded from the task commit.
- No UI/render, LAN mutation or release-export claim; this is a pure query service only. Save/protocol constants remain 8 and are asserted in the new suite.
