# T015 — Events & VIP pure service

## Stages / authorized scope
- SCOUT: read worker contract, role, multi-worker coordination, system-port skill, all four authorized JSON datasets, VIP wiki, content database getters and existing service/test patterns. Confirmed branch `worker/logic/base`.
- BRAINSTORM / PLAN: static read-only facade; parse published daily start/range/calendar wording rather than invent times or season lengths; return verbatim event configs and VIP rules. Missing calendar context is explicitly unresolved, not an assumed inactive schedule.
- HUMAN APPROVAL: supplied T015 implement contract authorizes these files, test registration and commit. No on-disk T015 brief existed; user-supplied contract is the scope source.
- IMPLEMENT / TEST / REVIEW: completed; local source/diff review checked schema fidelity, isolation, invalid inputs, determinism and integer boundaries. Independent coordinator review is next; no push or PR.

## Result / fidelity
- Added `ThsEventsVipService` (`RefCounted`, static methods) and deterministic scene suite. No clock, RNG, scene state, save writes, claim ledger, network messages or reward grants.
- All 21 daily activities retain original fields/order. From-Day metadata has exact one-based `day_start_display` and zero-based `day_start_index`; entries with no single start retain nulls. Shard ranges are inclusive days 16–17 and 21–22. Saturday/Sunday and last-day-of-month require caller-owned UTC calendar context. Day eligibility is NOT within-day time-window eligibility.
- All 98 game events and 8 season events preserve exact camelCase/nested schema and source order; lookup and exact AND filters return independent deep copies. No undocumented interpretation of dayEnd, server ages, reward IDs or event time types.
- VIP exposes exact Special VIP once-per-season and Daily VIP daily categories, Legendary skin/mount/pet rule, three-season pool refresh, and non-resetting points. Unpublished daily amounts remain null with `unpublished_on_wiki` status.
- Rotation is explicitly an abstract cadence indexed from season 1, NOT a historical reward-pool ID. Wiki headings include the anomalous four-season `SEASON 24/25/26/27`; preserved verbatim, not silently corrected or used to infer pool identity.
- `SAVE_VERSION := 8` / `PROTOCOL_VERSION := 8` verified unchanged; no edits to data, globals, UI or LAN code.

## Worker 7 handoff — public static APIs
Script: `res://sense/systems/events/ths_events_vip_service.gd`; class `ThsEventsVipService`. All returned collections are detached; no new signals or asset contracts.

| Method | Contract |
| --- | --- |
| `day_display_to_index(day_start_display: int) -> Variant` | n−1 for n>=1; otherwise null. |
| `day_index_to_display(day_start_index: int) -> Variant` | n+1 for n>=0; invalid or int64-overflow input returns null. |
| `get_daily_activity(name: String) -> Dictionary` | Trimmed/case-insensitive name; unknown returns {}. Original wiki fields plus `schedule_kind` (`from_day`, `day_ranges`, `weekday`, `month_end`), nullable `day_start_display`/`day_start_index`, inclusive `day_ranges_display`, nullable `weekday_utc`. |
| `get_all_daily_activities() -> Array` | All 21 described rows, original order. |
| `is_daily_activity_active_on_day(name: String, season_day: int, weekday_utc: int = -1, is_last_day_of_month: Variant = null) -> Variant` | true/false eligibility; null if required calendar context is absent. Unknown activity, season_day<1, weekday outside −1..6, or non-bool/non-null month flag returns false. Sunday=0, Saturday=6; −1 unknown. No season-length cap. |
| `get_daily_activities_active_on_day(season_day: int, weekday_utc: int = -1, is_last_day_of_month: Variant = null) -> Array` | Confirmed-true described rows only; unresolved calendar rows omitted. |
| `get_game_event(event_id: int) -> Dictionary` | Exact config row by `id` (not gameEventId); missing returns {}. |
| `get_all_game_events() -> Array` | All 98 verbatim rows. |
| `filter_game_events(fields: Dictionary = {}) -> Array` | Exact top-level equality AND; nested values may be compared whole; {} selects all; unknown key selects none. E.g. `{"gameEventId": 1, "isAvailable": true}`. |
| `get_season_event(event_id: int) -> Dictionary` | Exact config row by `id`; missing returns {}. |
| `get_all_season_events() -> Array` | All 8 verbatim rows. |
| `filter_season_events(fields: Dictionary = {}) -> Array` | Same exact equality AND semantics; e.g. `{"seasonEventType": 6}`. |
| `get_vip_data() -> Dictionary` | Entire authorized VIP JSON, including documented season headings/provenance. |
| `get_vip_rules() -> Dictionary` | Exact `rules` block. |
| `get_vip_reward_categories() -> Array` | Exact `reward_categories`, including published claim method. |
| `get_daily_vip_tier_rewards() -> Dictionary` | Original tier status/note plus `amounts: null`; never render as zero or grant a reward. |
| `get_pool_cycle_index(season_number: int) -> Variant` | Integer floor((n−1)/3), seasons 1..3→0, 4..6→1, etc.; invalid n<1 returns null. Does not wrap through `seasons_documented`. |

## Executed validation
- `./tools/run_all_tests.sh` → exit **0**, **20 passed, 0 failed** (19 Godot scenes + data validator). Godot `4.6.stable.official.89cea1439`. Transcript `/tmp/opencode/t015/all-tests.log`.
- Isolated direct `ThsEventsVipTests.tscn` run → exit **0**, **12,352 checks, 0 failures**, no warnings/errors in focused output. Transcript `/tmp/opencode/t015/focused.log`.
- `git diff --check` → exit **0**, no output.
- Tests compare every event row with JSON, every daily original field, all start conversions, eligibility days 1..400, UTC calendar guards, unknown names/IDs, nested filters/isolation, all published VIP rules/categories, unknown amounts and rotation boundaries through 1,200 seasons plus exact int64 limit.
- Successful legacy suite logs are suppressed by the existing harness; its summary does not prove absence of legacy warnings.

## Workspace / remaining limits
Pre-existing unrelated deleted `.import` files and untracked artifacts were present before this task. Left untouched and excluded from the task commit; the entire worktree is consequently not clean. Only allowed T015 paths are committed.

No claim execution or historical pool selection is implemented or inferred. The UI/host must supply UTC calendar context; it must not treat day eligibility as an open time window. Daily numeric tier amounts are not published. Next: coordinator review/integration, then Worker 7 can bind these read-only APIs.
