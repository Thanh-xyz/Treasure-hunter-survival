# T092 — Events/VIP presentation bridge

## Scope and workflow

- Worker: `worker8` / `ths_core_logic`; branch `worker/logic/base`.
- Stages: SCOUT (upstream services, source JSON and existing presentation/test conventions inspected) → PLAN (one detached card per source entry/rule, no inferred calendar or VIP tables) → IMPLEMENT (task contract approval) → TEST → REVIEW.
- Only the six task-authorized files are included in the task commit. Pre-existing deleted `.import` files and untracked files are unrelated and left untouched.

## Implementation and fidelity

- Added pure static `ThsEventsVipPresentationBridge`, using Events/VIP, World Schedule and Sprite Catalog services without scene nodes, clocks, persistence, claims or networking.
- Overview counts: **21 daily activities, 98 game events, 8 season events, 3 VIP rules**. Caller timestamp is passed unchanged to schedule services; default `0` means Unix epoch.
- Daily reset remains a mathematical next UTC midnight, **not** a verified THS server reset. World countdown remains the upstream calendar-independent weekly/month-end projection, not a newly inferred schedule.
- Cards retain source order and exact source names/localizations, daily wiki text, and published VIP rule values. Daily IDs are source names; game/season IDs are config numeric IDs; VIP IDs are rule keys.
- `source_status` is `published_wiki` for daily/VIP and `config_only` for game/season. Config availability is explicitly not live eligibility. Season epochs and calendar dates are not inferred.
- VIP tier quantities, prices and tier tables remain unpublished; no fabricated purchase/claim/reward data is emitted.
- Icons resolve via the existing catalog; unavailable/ambiguous artwork uses its verified question PNG. Icons are presentation markers, not asserted reward artwork.
- Registered the new suite without changing gate behavior: 53 Godot scenes plus data validator = **54 gate checks**.
- Save/protocol code and data remain unchanged (`SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8`).

## Public handoff contracts

1. `get_events_vip_overview(unix_time_sec: int = 0) -> Dictionary`: detached `daily_count`, `game_event_count`, `season_event_count`, `vip_rule_count`, `daily_reset`, `next_world_event`, `vip_tiers_status: unpublished_on_wiki`. Countdown dictionaries preserve upstream fields/statuses.
2. `get_event_cards(category: String = "daily") -> Array[Dictionary]`: accepts exactly `daily`, `game`, `season`, `vip`; invalid category returns `[]`. Detached cards contain exactly `id`, `title`, `subtitle`, `icon_path`, `details: Array[String]`, `source_status`.
3. `verify_events_vip_icons() -> Dictionary`: detached `{ok: bool, checked: int, missing: Array[String]}`; `checked` counts all card icon references (including repeats), currently **130**. Every path must be an existing on-disk `res://` PNG.
4. No new signals, persisted fields, network messages, UI scripts or reward grants.

## Validation

- Targeted isolated XDG run: `godot --headless --path . res://tests/ThsEventsVipPresentationBridgeTests.tscn` → exit **0**, **1453 checks, 0 failures**, no `SCRIPT ERROR:` or `Parse Error:`. Log: `/tmp/opencode/T092-targeted/targeted.log`.
- Covers exact counts, deterministic default epoch, UTC reset boundaries, unsupported and int64 timestamps, delegated world timers, every card schema/type, stable IDs/order/localizations, daily prose, honest source statuses, VIP unknowns, all 130 on-disk PNG references, invalid categories and nested mutation isolation.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T092-tests` → exit **0**, **54 passed, 0 failed** on Godot `4.6.stable.official.89cea1439`. Summary: `/tmp/opencode/T092-gate.log`; individual logs: `/tmp/opencode/T092-tests/`.
- Scan of all retained full-gate logs plus targeted log: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**. New suite also passes in the full gate with **1453 checks, 0 failures**, without warnings.
- `bash -n tools/run_all_tests.sh`, `git diff --check` and `git diff --cached --check` pass. Scope review confirms only authorized task files staged.

### Existing harness diagnostics (not suppressed)

- Data validator: **0 Errors, 2 Warnings**; tracked duplicate box ID 38 and currency ID 22 are reported/verified as upstream duplicates.
- Six existing suites report ObjectDB instances leaked at exit: Boss, Combat, InventoryTransaction, LegacySystem, Survival and ThsLogic. InventoryTransaction also reports four resources still in use at exit.
- Existing fixture diagnostics include ambiguous/missing discriminators and intentionally invalid catalog rows, parallel rewards and root shapes, corrupt save/backup and invalid snapshot rejection, deliberate JSON parse failures and a missing shop item. Eight HUD-not-found warnings also occur in existing suites. These are not GDScript parse/script errors; all suites exit successfully under the strict gate.
- These unrelated diagnostics are retained in the logs and are not changed by this scoped task.

## Review and remaining limits

- Pure adapter only; no UI wiring or visual parity claim is part of this task.
- Unknown calendars and VIP tables intentionally remain unknown. Source text is preserved rather than translated or corrected.
- No ownership/shared-file expansion. Coordinator may wire the static APIs into presentation in a separate authorized task.
