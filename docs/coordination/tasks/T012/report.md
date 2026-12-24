# T012 — Clan & Siege pure rules service

## Stage and scope
- Task contract supplied in the conversation authorizes IMPLEMENT, TEST, local REVIEW and commit on `worker/logic/base`; no on-disk T012 brief existed at start.
- Read-only SCOUT: worker contract, lane coordination, role/skill, content database API, Viking service/test conventions, runner, complete Clan JSON and cached wiki.
- Implementation remains inside the five authorized paths listed below. No UI, saves, networking, content tables, dependencies or assets changed. No push/PR performed.

## Delivered
- `sense/systems/clan/ths_clan_service.gd`: `ThsClanService`, static pure rule queries and detached state transitions.
- `tests/ThsClanTests.tscn`, `tests/ths_clan_tests.gd`: deterministic suite, **583 checks, 0 failures**.
- `tools/run_all_tests.sh`: registers Clan alongside existing suites.
- This report.

Exact JSON rules are exposed via `ThsContentDatabase.get_clan_rules()`; all 24 entity records come exclusively through `get_clan_entities()` (17 buildings, 5 traps, 2 siege units). Names, effects, descriptions, source metadata and reward text are retained. Combat HP/damage/range/cooldowns and crafting/upgrade costs are null, flagged `unpublished_on_wiki`. No combat statistics or build prices were invented.

Enforced: Day 7 / 10 Diamonds creation gate; 5000-score occupation and Leader/Co-leader final-hit gate; royalty 20 → 15 → 10 → 5 → 0; capped hourly recovery; terminal capture and replay rejection; Viking non-capture; bilateral active protection, level/role/village requirements and 6h preparation + 6h active timing; 10% defender loss / 5% attacker gain; trophy difference, ownership, daily-loss, self-destruction and daily-quest guards; every event reward bracket; Arena registration role/cost; trap repair cost/count/time/owner and placement guards; Balloon attacker restriction. Qualitative trap visibility/trigger and siege crafting/summoning/target behavior are published in the rule descriptor, not fabricated live-world simulation.

## Validation and review evidence
- Isolated direct run: `XDG_DATA_HOME=/tmp/opencode/t012/data XDG_CONFIG_HOME=/tmp/opencode/t012/cfg godot --headless --path . res://tests/ThsClanTests.tscn` → exit 0, `ThsClanTests: 583 checks, 0 failures`; log `/tmp/opencode/t012/clan.log`. No warnings in this direct run.
- `./tools/run_all_tests.sh` → exit 0, **18 passed, 0 failed**; includes data validator and all 17 Godot scenes. Transcript `/tmp/opencode/t012/all-tests.log`. Runner suppresses passing-suite logs; this summary is not a claim that all legacy suites are warning-free.
- `git diff --check` → exit 0.
- Inspected `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8`; their files are unchanged.
- Local code review: no clocks/RNG/global-save mutations, all nested returned data detached, invalid/NaN/negative inputs rejected, no repeated capture, unknown prices/stats remain unknown. Source equality checked for every JSON rule and every field of all 24 entities.

## Worker 7 API handoff
Path: `res://sense/systems/clan/ths_clan_service.gd`. Class: `ThsClanService`. No signals/autoloads/new persisted fields. All methods static:

| API | Contract |
| --- | --- |
| `get_rules() -> Dictionary` | Detached full JSON plus wiki `trap_rules`, `siege_rules`; protection price null/status unknown. |
| `get_entities(section="all_entities") -> Array`, `get_entity(name) -> Dictionary` | Sections `buildings`, `traps`, `siege_units`; unknown section/name empty. Lookup trims/case-folds. Each record adds section, null numeric/cost fields, stats/cost statuses. |
| `can_create_clan(day, diamonds) -> bool` | Day/currency eligibility only; does not debit. |
| `can_occupy_village(clan_score, role, is_viking=false) -> bool`, `can_land_final_hit(role) -> bool` | Canonical exact role labels `Leader`, `Co-leader`; no invented roles. |
| `new_royalty_state() -> Dictionary` | Transient `{royalty:20.0,captured:false}`; not a save schema. |
| `recover_royalty(state, elapsed_hours) -> Dictionary` | `{ok,reason,state}`; detached result, capped continuous recovery. Captured state terminal. |
| `hit_main_building(state, clan_score, role, is_viking=false, attacker_shield_active=false, defender_shield_active=false) -> Dictionary` | Same envelope. Rejected state unchanged. Score/role required on zero-reaching hit, not ordinary hits. Success reason `hit`; errors `invalid_input`, `already_captured`, `viking_not_capturable`, `shield_active`, `occupation_guard`. |
| `can_activate_protection(level, owns_village, role) -> bool`, `protection_phase(elapsed_hours) -> String`, `can_attack_buildings(attacker_shield_active, defender_shield_active) -> bool` | Phase `invalid/preparation/active/expired`; eligibility/timing only, NOT unknown-price purchase authorization. |
| `village_plunder(defender_diamonds) -> Dictionary` | `{defender_loss,attacker_gain,rounding_status}` floating exact percentage amounts; invalid input empty. Not rounded currency grants. |
| `main_building_trophies(attacker, defender, attacker_owns_village) -> Dictionary` | `{attacker_gain,defender_loss}` deltas. |
| `daily_trophy_loss(trophies, owns_village) -> int` | One UTC-midnight delta; caller deduplicates daily boundaries. |
| `self_destroy_trophies(trophies, role) -> Dictionary` | `{ok,trophies}` with Leader-only cap 120. |
| `daily_quest_trophies(all_three_milestones, owns_village) -> int` | Eligibility delta; caller prevents repeated daily claims. |
| `event_trophies(event, rank) -> int`, `can_register_clan_arena(role, clan_diamonds) -> bool` | Exact JSON event keys; 1-based ranks, out-of-range/unknown zero. No debit/grant. |
| `can_repair_trap(is_owner, repairs_used, hours_since_trigger, diamonds) -> bool`, `can_place_trap(location) -> bool` | Repair uses 0-based count; window inclusive through hour 6. Locations `center_land_gray`, `center_land_snow`, `own_clan_village`. |
| `siege_attack_permission(attacker_building, siege_name) -> Variant` | Balloon: true only Archer Tower, other buildings false. Catapult: null (unpublished capability). Invalid names false. Null must NOT be treated as combat permission. |

## Limits / integration risks
- Royalty recovery uses continuous fractional hours to avoid inventing a tick cadence; caller supplies elapsed time once. Exactly 6h is included in the trap repair window, since wiki says “within 6 hours” without subsecond boundary semantics.
- Pure output is not a transaction engine: host/offline caller owns permissions/context, authoritative timestamps, once-only grants, world targeting/visibility, destroyed Viking payout, shield purchase, and ownership reset. No global integration or UI rendering was requested or performed.
- Shield Diamond amount, percentage rounding, trap blast radius and entity combat/build/upgrade numbers remain unpublished; UI should show unknown, not zero. Main Building table reward prose says 10%; executable capture plunder follows the explicit wiki paragraph and JSON 10% loss / 5% gain.
- Pre-existing unrelated deleted `.import` files and untracked T002/art-generated UID files were present before work; left untouched and excluded from the commit.

Next stage: coordinator cross-review/integration; Worker 7 may consume these detached descriptors and guard results without introducing UI-side balance.
