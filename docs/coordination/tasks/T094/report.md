# T094 — Pure economy/shop presentation bridge

## Stage and approval

SCOUT → BRAINSTORM → PLAN: inspected existing economy, content and sprite facades, source JSON/configs, wiki cache, provenance manifest and adjacent bridge/test conventions. Chosen approach: compose existing read-only facades, retain every source record, resolve icons exclusively through the established sprite catalog, and expose no transaction authority. HUMAN APPROVAL: the supplied T094 implement contract authorizes the four APIs, six write paths, test registration and commit on `worker/logic/base`. IMPLEMENT, TEST and self-REVIEW completed; unified TEST evidence follows below. No UI/render changes or claims. No push or PR is authorized or performed.

## Implementation and source fidelity

- Added `class_name ThsEconomyShopBridge`, a pure static `RefCounted` presentation adapter with fresh, detached nested containers on every call.
- Overview counts source definitions, not unique IDs: **835 boxes, 57 currencies, 30 ingredients, 121 items**. Includes exact matching manifest entries with their nested provenance. Pricing metadata reports **120** config-cost items and **1** empty-cost item; empty is explicitly not a free offer. Ingredients/items are summarized by this API; no additional ingredient/item-card API was authorized by the four-method contract.
- Paginated box cards are source-ordered and preserve both ID 38 variants. No prices are inferred by joining unrelated box/item IDs. No chance sums, normalized probabilities, currency conversion rates, or purchases are produced.
- Currency cards retain both ID 22 records and preserve source names, codes and availability flags without interpreting them as live shop eligibility.
- Every icon comes from `ThsSpriteCatalogService`; unmatched or ambiguous art uses its verified question-mark fallback. Icon verification checks unique resolved paths across **all 892** box/currency cards using actual disk PNG existence, not just page one or `ResourceLoader` success. Current fixture: **6 unique paths**, none missing. Verified existence does not assert matching art fidelity.
- `SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8`, gameplay data, UI, save and LAN files are untouched.

### Sources inspected (read-only)

`sense/systems/economy/ths_economy_boxes_service.gd`, `sense/systems/assets/ths_sprite_catalog_service.gd`, `sense/globals/ths_content_database.gd`, `sense/items/ths_box_resolver.gd`; `data/{boxes,currencies,ingredients,items}/ths_*.json`; `data/manifest/ths_source_manifest.json`; authorized `configs/{Box,Currency,Item}.json`; `docs/wiki_cache/{ingredient,items}.md`; worker contract, role and coordination rules; adjacent Viking bridge and economy tests.

## UI handoff contracts

All APIs are static, read-only, and return detached dictionaries/arrays; no signals or persistence/network contracts are introduced.

1. `get_economy_overview() -> Dictionary`: `{box_count, currency_count, ingredient_count, item_count, provenance: Array[Dictionary], pricing_status: Dictionary}`. `provenance` contains exact source-manifest entries for the four datasets. `pricing_status` includes `item_costs=config_only`, cost coverage counts, `empty_cost=not_a_free_offer`, `box_prices=not_provided_by_bridge`, `currency_conversion_rates=unpublished_on_wiki`, `drop_probabilities=not_inferred_from_raw_config_chances`, `purchase_authority=false`.
2. `get_box_cards_page(page: int=1, page_size: int=12, query: String="") -> Dictionary`: `{page, page_size, total_items, total_pages, items: Array[Dictionary]}`. One-based page, page size clamped to **1..100**; page clamped to valid range before calculating offset. Empty results return `page=1`, `total_pages=0`. Query is trimmed case-insensitive substring search on source name or decimal source ID; source order is preserved. Default fixture: **70 pages**, 12 entries on the first, 7 on the last.
3. `get_currency_cards() -> Array[Dictionary]`: all **57** source records in source order, including non-wallet-style point/announcement definitions.
4. Both card APIs return exactly `{id: String, title: String, subtitle: String, icon_path: String, details: Array[String], source_status: String}`. IDs are presentation keys, **not numeric gameplay IDs**: boxes `box:<source ID>:<first-pack rare_type>` (`-1` for no packs); currencies `currency:<source ID>:<exact source name>`. Both 38 and 22 variants remain distinct. `source_status=config_only` describes gameplay data, not an assertion of matching icon artwork. `icon_path` may be the verified question-mark fallback. UI must not treat cards as offers.
5. `verify_economy_icons() -> Dictionary`: `{ok: bool, checked: int, missing: Array[String]}`; `checked` counts unique resolved paths including fallback, `missing` is sorted. On this source snapshot: `{ok: true, checked: 6, missing: []}`.

## Validation

- Targeted isolated XDG run: `XDG_DATA_HOME=/tmp/opencode/T094-targeted/data XDG_CONFIG_HOME=/tmp/opencode/T094-targeted/cfg godot --headless --path . res://tests/ThsEconomyShopBridgeTests.tscn` → **13,292 assertions, 0 failures**, exit 0. Log: `/tmp/opencode/T094-targeted/targeted.log`.
- Coverage: all source-ordered cards, exact counts and provenance, honest pricing metadata, duplicate IDs, typed card fields, every disk icon, pagination bounds/extreme integers/last page, empty and normalized searches, unique full-catalog verification, and nested mutation isolation.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T094-tests` → exit **0**, **55 passed, 0 failed** (54 Godot suites + data validator). Console log: `/tmp/opencode/T094-gate.log`; retained suite logs: `/tmp/opencode/T094-tests/`. New suite again reports **13,292 assertions, 0 failures**.
- Scanned all 55 retained gate logs and the targeted log: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**. Both runs of the new suite have no warnings or engine errors.
- Existing full-harness diagnostics are not hidden: 7 ObjectDB leak warnings, 8 HUD-not-found fallback warnings, 40 corrupt-save/backup fixture warnings, 4 invalid-snapshot refusal warnings, and one each for duplicate-box discriminator mismatch, duplicate-currency discriminator mismatch and duplicate-ID fixture. Other engine error lines: 5 ambiguous box/currency lookups, 3 invalid-row-ID fixtures, 1 ambiguous-catalog fixture, 1 invalid parallel season-reward fixture, 1 invalid-root fixture, 15 intentional corrupt JSON parse fixtures, 1 missing-shop-item fixture, and 1 resources-still-in-use-at-exit diagnostic. These did not fail the strict existing suites; no claim is made that the entire harness is warning-free.
- `bash -n tools/run_all_tests.sh`, `git diff --check`, checks on new files and `git diff --cached --check` → clean. Staged path-set inspection → exactly the six authorized files; branch verified as `worker/logic/base`. Worker Result JSON keys/enums and Vietnamese length limits checked.
- Self-review: four and only four public static methods, no SceneTree/GameState/save/LAN mutation or RNG references, exact source order and duplicate preservation, and no purchase/price/probability fabrication. Task commit uses `feat(economy): add pure ThsEconomyShopBridge and register in 55/55 gate (T094)`; coordinator performs independent integration review.

## Scope and remaining limitations

Only the six authorized paths are included in the task commit. Pre-existing deleted `.import` files and untracked UID/task artifacts were observed before implementation and are excluded; no cleanup/reset performed. No visual comparison, live economy/shop integration or matching-art coverage claim is made. No new prices/rates/drop probabilities are available through this bridge. Next stage: coordinator review/integration, then Worker 7 may consume these read-only contracts separately from any purchase flow.
