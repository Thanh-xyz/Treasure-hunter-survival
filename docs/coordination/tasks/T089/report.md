# T089 — Pure Collections / Artifacts Presentation Bridge

## Workflow and authorization

- Stage: IMPLEMENT → TEST → self-REVIEW; coordinator integration review remains next.
- The supplied T089 implement contract is explicit approval for the six named files and the requested commit on `worker/logic/base`.
- SCOUT: read worker contract, coordination architecture, Worker 8 role/port skill, both prerequisite services, content database bindings, existing collection tests, sprite presentation adapter, source manifest, synchronized collection/artifact catalogs and cached artifact wiki.
- Design choice: use exact decimal `equipmentType` strings for section keys/filters rather than invent section identifiers or include unrelated skin/cosmetic tables. Keep all source rows, including unavailable ones; build only the requested page's cards.
- No shared runtime, UI, data, save, LAN, project settings or asset changes. `SAVE_VERSION` and `PROTOCOL_VERSION` remain 8. Pre-existing unrelated deletions/untracked files were left untouched and must not be committed with T089.

## Implementation / handoff contracts

Service: `res://sense/systems/collections/ths_collections_artifacts_bridge.gd`, `class_name ThsCollectionsArtifactsBridge`, extends `RefCounted`. All four APIs are static; there are no signals or scene/autoload dependencies. Returned nested containers are detached deep copies.

1. `get_collections_overview() -> Dictionary`
   - `collection_count=2159`, `artifact_count=103` from the catalog service.
   - `sections`: equipmentType decimal-string keys `23:413`, `24:236`, `25:176`, `33:661`, `34:661`, `35:12`.
   - `rarities`: source rareType decimal-string keys `0:2147`, `3:12`.
   - `artifact_categories`: exact source category strings and counts; `artifact_rarities={"0":103}`.
   - `source_status="config_only"`; `provenance` contains the complete two matching entries from `data/manifest/ths_source_manifest.json`, preserving nested sources/selectors/hash metadata.
2. `get_collection_cards_page(page: int=1, page_size: int=12, section_filter: String="") -> Dictionary`
   - Exact fields: `{page, page_size, total_items, total_pages, items: Array[Dictionary]}`.
   - Empty filter includes all 2159 rows in source order. Only exact section strings listed above match. Unknown filters return an empty page, never silently select all.
   - Nonpositive page/page_size normalize to 1; oversized page clamps to the last page. Empty results use page 1, total_pages 0. No arbitrary page-size cap; signed-64-bit extremes are tested without arithmetic overflow.
   - Default pagination: 180 pages, 12 cards per page, 11 on final page.
3. `get_artifact_cards() -> Array[Dictionary]`
   - All 103 published config artifacts in catalog order, with source category subtitles and stat lines formatted by the sprite service without scaling source magnitudes.
4. `verify_collection_icons() -> Dictionary`
   - `{ok: bool, checked: int, missing: Array[String]}` across both collection and artifact catalogs. `checked` counts unique resolved paths, not rows; `missing` is sorted.

Every card has exactly seven fields: `{id: int, title: String, subtitle: String, icon_path: String, rarity: Dictionary, details: Array[String], source_status: String}`. Rarity uses the sprite service's five-field style dictionary. Collection subtitle is `Collection section <equipmentType>`; artifact subtitle is the exact category. The sprite adapter supplies titles/icons/styles; PNG paths are disk-verified. Missing/ambiguous artwork uses the verified question-icon fallback and is explicitly disclosed in details. Source status is `config_only`, not a claim that every config entry is documented on the wiki. Details preserve published stat magnitudes and the first source-language description where present; no set bonus, activation cost, acquisition probability, ownership or progress is inferred.

## Tests and evidence

- New `tests/ThsCollectionsArtifactsBridgeTests.tscn` covers exact overview/manifest metadata; default, negative, zero, huge, filtered, unknown and final pages; complete source-order coverage of all 2159 collections; all 103 artifacts; source rarity/stats; actual disk existence; fallback disclosure; recursive mutation isolation/determinism and upstream catalog isolation.
- Targeted isolated command: `XDG_DATA_HOME=/tmp/opencode/T089-targeted/data XDG_CONFIG_HOME=/tmp/opencode/T089-targeted/config godot --headless --path . res://tests/ThsCollectionsArtifactsBridgeTests.tscn`.
- Targeted final log `/tmp/opencode/T089-targeted/targeted.log`: **17,996 assertions, 0 failures; 745 unique icon paths, 0 missing; exit 0**. No script/parse errors or warnings. Initial test authoring found an incorrect test expectation of eight card fields (the contract has seven); corrected before final targeted run.
- Registered `ThsCollectionsArtifactsBridgeTests` exactly once adjacent to the existing catalog suite: 52 Godot suites plus the data validator = 53 strict checks.
- Independent read-only comparison against licensed `assets/assets-ths/code-analysis/configs/Card.json`: collection equipment types `[23,24,25,33,34,35]` yield 2159 source rows; artifact type 14 yields 103. Ordered IDs match both synchronized tables exactly.
- Full strict command: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T089-tests` → **exit 0; 53 passed, 0 failed**. Console transcript: `/tmp/opencode/T089-gate.log`; all 53 individual check logs are retained under `/tmp/opencode/T089-tests`.
- Scan of the 53 full-gate logs plus targeted log (54 logs): **0 `SCRIPT ERROR:`, 0 `Parse Error:`**. Targeted full-gate suite also reports 17,996 assertions and 0 failures.
- Data validator: **0 Errors, 2 Warnings**, preserving existing source-ID ambiguities (box ID 38 and currency ID 22).
- Existing full-gate diagnostics retained: 61 `WARNING:` and 28 `ERROR:` occurrences, including negative catalog fixtures/discriminator errors, intentional corrupt-save JSON/backup/refused-snapshot fixtures, typed-array rejection, missing shop item, 8 HUD fallback warnings, 6 ObjectDB exit-leak warnings and one four-resources-in-use exit error. These are not script/parse errors or failing assertions; none occurs in the targeted bridge log. No diagnostics were suppressed or modified outside scope.
- `bash -n tools/run_all_tests.sh` and `git diff --check` → exit 0. Final staging additionally checks the exact six-file set and `git diff --cached --check` before the requested commit.
- Commit handoff: `feat(collections): add pure ThsCollectionsArtifactsBridge and register in 53/53 gate (T089)` on `worker/logic/base`; only the six authorized files are included. The commit ID is available in the final worker response / Git log (not embedded here to avoid self-referential commit metadata).

## Review / limitations

- Self-review: APIs are read-only, deterministic, source-order-preserving, nested-copy-safe, and do not persist or broadcast state. Page arithmetic bounds multiplication before slicing. All writes remain inside the authorized six paths.
- Verified existence does not prove exact per-entry artwork. The established sprite service intentionally substitutes question icons for unresolved/ambiguous source art; UI must retain the disclosed fallback status.
- No UI integration or visual render was requested or claimed. No export/PCK packaging test was performed; verification specifically checks PNG files on disk per contract.
- Coordinator should review the commit, integrate it, then let `ths_adb_art` consume these pure APIs without reimplementing catalog rules.
