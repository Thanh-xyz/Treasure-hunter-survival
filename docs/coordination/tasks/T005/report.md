# T005 — Wave 2 runtime content catalogs

## Scope and stage

Worker 8, `worker/logic/base`; T005 explicitly approves implementation of the T002 specification. Workflow evidence: T002 read-only inventory/specification -> coordinator T005 implementation approval -> implementation -> tests -> diff review. No UI, persistence, protocol, reward-grant, or manifest changes. Existing Box resolver and Currency duplicate discrimination remain unchanged.

## Implementation

- Added seven lazy gameplay loaders to `ThsContentDatabase.ensure_loaded()`: items (121), collections (2159), game events (98), season events (8), leaderboards (44), skins (636 across four sections), cosmetics (81 across two sections). Manifest deliberately remains tooling-only.
- Added all 35 static public methods specified in T002 sections 2.3/2.5, with exact signatures. Getters return recursive copies; missing/invalid sections return empty containers. Source field spellings, nested objects/nulls, unavailable rows, source order, and cosmetic count keys pass through unchanged.
- New indexes use integer-ID buckets; malformed/non-integral/negative IDs are rejected with diagnostics, duplicate rows remain in lists, ambiguous single lookups fail closed. Skin/cosmetic sections have separate ID namespaces. Season parallel reward arrays require matching lengths.
- Facades delegate existing card/quest/title/box databases rather than adding duplicate loaders. Named clan/viking lookups reject multiple matches; arena filtering does not interpret schedules.
- Added four deterministic test groups to `tests/ths_logic_tests.gd`: exhaustive row/source equality, exact list/filter results and counts, nested mutation isolation, missing IDs/sections, zero/sparse IDs, section separation, row helpers/facades, Box 38/Currency 22 guards, synthetic future duplicate/malformed rows, and parallel reward rejection. Expected diagnostics are explicitly labeled in output, not suppressed.

## Evidence

- `git diff --check`: exit 0.
- `python3 tools/validate_ths_data.py`: exit 0, **0 Errors, 2 Warnings** (known duplicate Box 38 and Currency 22); see `data-validation.log`.
- Initial `./tools/run_all_tests.sh`: exit 1, **12 passed, 4 failed**, see `test-gate.log`. Missing imported textures affected ThsLogicTests, CharacterPaperdollTest, CompanionTests, AppearanceTests. No Wave 2 parser error observed.
- Initial isolated ThsLogicTests diagnostic: **15 Passed, 4 Failed** overall; **all four new Wave 2 groups passed**. Existing UI/texture/import failures remain visible in `ths-logic.log`; no claim that this partial run satisfies the gate.
- Initialized missing Godot texture imports with isolated editor `--import` runs. First invocation was interrupted, retry reached the 120s timeout (exit 143), final long invocation returned `Shell.NotFoundError` after generating the required imports; importer completion is **not** claimed. No importer remains running. Generated metadata is excluded from the commit. No source repair was needed.
- Final isolated `godot --headless --path "$PWD" res://tests/ThsLogicTests.tscn`: exit **0**, **19 Passed, 0 Failed**, including all four Wave 2 groups; see `ths-logic-final.log`.
- Final `./tools/run_all_tests.sh`: exit **0**, **16 passed, 0 failed**; see `test-gate-final.log` (Godot `4.6.stable.official.89cea1439`). Earlier failed attempts are retained separately, not represented as passes.
- Known baseline diagnostic still visible in the successful THS log: `GemPanel.tscn` references missing `sense/ui/augment/augment_panel.gd` (resource/scene parse error). It does not prevent the suites passing and is outside T005's allowed writes. Known harness warnings: player HUD fallback and ObjectDB instances leaked at exit. Expected ambiguity/malformed-fixture diagnostics are intentionally emitted by negative tests. These are not new Wave 2 parser errors.
- Source checks confirm `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8`; neither file is modified. `resolve_box(38, rng)` continues to fail closed without granting rewards.

## Handoff contract

All methods are static on `ThsContentDatabase`; no signals. The exact method signatures are recorded in the final contract JSON and source. Return schemas are verbatim T002 section 2.4/2.5: new raw-card catalogs retain camelCase, item/box/card/quest/title facades retain existing normalized schemas. IDs are dataset-local; skin/cosmetic identity additionally includes exact section string. Lists return row dictionaries except explicitly named quest-ID lists. Whole cosmetics getters retain count keys. No asset path, eligibility, payout, time conversion, or localization mapping is introduced. Box 38 requires rare type 0/1; Currency 22 requires a discriminator name.

```gdscript
static func get_item(item_id: int) -> Dictionary
static func get_all_items() -> Array
static func get_items_by_type(item_type: int) -> Array
static func get_collection(collection_id: int) -> Dictionary
static func get_all_collections() -> Array
static func get_collections_by_equipment_type(equipment_type: int) -> Array
static func get_game_event(event_id: int) -> Dictionary
static func get_all_game_events() -> Array
static func get_game_events_by_game_event_id(game_event_id: int) -> Array
static func get_season_event(event_id: int) -> Dictionary
static func get_all_season_events() -> Array
static func get_season_events_by_type(season_event_type: int) -> Array
static func get_leaderboard(leaderboard_id: int) -> Dictionary
static func get_all_leaderboards() -> Array
static func get_leaderboards_by_type(leaderboard_type: int) -> Array
static func get_skins_data() -> Dictionary
static func get_skins(section: String) -> Array
static func get_skin(section: String, card_id: int) -> Dictionary
static func get_cosmetics_data() -> Dictionary
static func get_cosmetics(section: String) -> Array
static func get_cosmetic(section: String, card_id: int) -> Dictionary
static func get_box(box_id: int, discriminator_rare_type: int = -1) -> Dictionary
static func get_all_boxes() -> Array
static func get_card(card_id: int) -> Dictionary
static func get_quest(quest_id: int) -> Dictionary
static func get_quest_ids_by_category(category: int) -> Array
static func get_quest_ids_by_type(quest_type: int) -> Array
static func get_title(title_id: int) -> Dictionary
static func get_all_titles() -> Array
static func get_world_block(block_index: int) -> Dictionary
static func get_clan_entities(section: String) -> Array
static func get_clan_entity(section: String, name: String) -> Dictionary
static func get_viking_entities(section: String) -> Array
static func get_viking_entity(section: String, name: String) -> Dictionary
static func get_arena_event_schedules(event: String = "") -> Array
```

Filters compare exactly `item_type`, `equipmentType`, `gameEventId`, `seasonEventType`, `leaderboardType` respectively, after integer conversion. Skin sections: `body|eyes|face_hair|hair`; cosmetic sections: `avatar_frames|emojis`; clan sections: `buildings|siege_units|traps`; viking sections: `buildings|units|all_entities`. Named entity/schedule filters normalize trimmed case only, except existing Currency resolution retains its existing optional space-insensitive name matching. No new global ID namespace or source field aliases.

## Risks and next stage

Full gate is green. Import-cache initialization generated unrelated untracked `.gd.uid` and `.png.import` files; these and all T002 scratch files are excluded from the commit and left untouched. No unrelated source repairs are authorized. Review is limited to this diff, not independent cross-review. Coordinator owns cross-review/integration and the pre-existing missing augment resource; no push or PR is authorized.
