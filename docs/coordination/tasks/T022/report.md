# T022 — Economy, Boxes, Quests & Titles

## Scope / stages
- SCOUT: read worker contract, role, coordination guide, system-port skill, content/box/quest/title databases, existing service tests, unified runner; confirmed `worker/logic/base`.
- BRAINSTORM / PLAN: reuse shared content facade and box resolver, preserve raw fields and source order, inspect rather than roll/grant rewards. Enumerate quest IDs from the existing synchronized quest source because the shared facade lacks an all-IDs API; fetch definitions/indexes through that facade.
- HUMAN APPROVAL: supplied T022 implement task, allowed paths and `commit: true`; no on-disk brief or source hashes were supplied.
- IMPLEMENT / TEST / SELF-REVIEW: pure static service, deterministic tests, suite registration; no save/LAN/data/UI changes. External coordinator review remains next. No push or PR.

## Evidence and fidelity
- Read `data/{items,currencies,boxes,quests,titles}/ths_*.json`, authorized `configs/{Item,Currency,Box,Quest,CharacterTitle}.json`, and `docs/wiki_cache/items.md`. Synchronized JSON is the service's schema contract; no unpublished formulas or wiki values were invented.
- Exact catalogs: 121 items; 57 currency rows / 56 IDs; 835 boxes / 834 IDs; 567 quests / 13 categories / 39 types; 149 titles. Tests compare every row/lookup, all item type partitions, all explicit box variants/packs, every milestone, category/type partitions and cumulative title ranges.
- Focused isolated Godot 4.6 scene: exit 0, **6,165 assertions, 0 failures** (`economy-tests.log`). No warnings or errors in this focused run.
- `./tools/run_all_tests.sh`: exit 0, **26 passed, 0 failed** (`all-tests.log`), including source/provenance validator. Harness prints only pass/fail and deletes per-suite logs; no additional full-suite warning audit claimed.
- `git diff --check`: exit 0, no whitespace errors. Tests assert `SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8`; both source files untouched.
- Mutation tests cover nested item costs, currency lists/variants, box packs, loot summaries, quest levels/rewards/index summaries, title stats and caller arrays/wallets. Invalid IDs, ambiguity, missing balances, wrong types, fractions, booleans, NaN/infinity and excessive IDs fail closed.

## Public handoff — Worker 7
`sense/systems/economy/ths_economy_boxes_service.gd`, class `ThsEconomyBoxesService`; all methods static, no signals or persisted state:
- Items: `get_item(item_id) -> Dictionary`, `get_all_items() -> Array`, `get_items_by_type(item_type) -> Array`, `can_afford_item(item_id, wallet_balances: Dictionary) -> bool`. Wallet keys must be integer currency IDs; required balances finite, numeric, nonnegative. Every cost component is required, duplicate components accumulate. Empty/absent costs are not a free-purchase offer. Cost-only check is **not** stock/VIP eligibility or real-money purchase authorization; never charges wallets.
- Currencies: `get_all_currencies() -> Array`, `get_currencies_by_id(currency_id) -> Array`, `get_currency(currency_id, discriminator_name: String = "") -> Dictionary`. ID 22 requires full `TeamBattle Kill Point` or `Announcement` (case/outer whitespace insensitive). Partial/fuzzy names rejected; explicit mismatching name rejected even for unique IDs.
- Boxes: `get_all_boxes() -> Array`, `get_boxes_by_id(box_id) -> Array`, `get_box(box_id, rare_type = -1) -> Dictionary`, `get_box_loot_summary(box_id, rare_type = -1) -> Dictionary`. ID 38 requires 0 or 1. Rarity identifies the first pack, consistent with resolver; does not filter individual packs. Summary: `{box_id, name, box_type, random_type, pack_count, total_chance, packs}`. Raw chance sum is not a normalized probability (box 7 sums to 150); no RNG, nested box opening or grants.
- Quests: `get_quest(quest_id) -> Dictionary`, `get_all_quests() -> Array`, `get_quests_by_category(category) -> Array`, `get_quests_by_type(quest_type) -> Array`, `get_quest_summary() -> Dictionary`, `get_quest_milestone(quest_id, milestone_index) -> Dictionary`. Summary `{quest_count, categories, types}`, enum-keyed buckets `{count, quest_ids, milestone_count}`. Milestone index is **zero-based**, returns raw `levels[index]`; empty levels have no fabricated milestone. Placeholders retained. No progress/claim/next-quest mutation.
- Titles: `get_title(title_id) -> Dictionary`, `get_all_titles() -> Array`, `summarize_unlocked_titles(title_ids: Array) -> Dictionary`. Summary `{title_ids, count, stats}` with unique IDs in source order. Stats grouped by `(stat_type, stat_value_type)`, summing `min_value` and `max_value` independently. Ranges are not rolled/applied player stats. Empty input returns zero-count summary; any malformed/unknown ID fails entire summary with `{}`.
- All ID/type/index inputs accept nonnegative integers or finite integral JSON floats, not strings/bools/fractions. Unspecified box rarity alone allows -1. Failure returns `{}` / `[]` / `false`. Every returned nested container is isolated from source caches and future calls. No existing shared API changed.

## Remaining boundaries
- No purchase execution, reward grants, quest-state changes, title equip/roll or persistence/UI integration is added or claimed.
- Pre-existing worktree state: 14 deleted tracked `.import` files and unrelated untracked T002/VFX/UID files. Left untouched and excluded from commit; whole checkout is not clean, task-owned files are committed cleanly.
- Next: coordinator review and integrate; Worker 7 may wire read-only panels against the documented contracts.
