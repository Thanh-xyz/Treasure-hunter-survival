# T014 — Final War pure service

## Stage / approval
SCOUT → implementation under the supplied T014 implement/commit authorization → TEST → self-REVIEW. Ready for coordinator review/integration; no push or PR performed. Branch: `worker/logic/base`.

## Source fidelity / implementation
- Read worker contract, coordination guide, role, system-port skill, exact `data/final_war/ths_final_war.json` and `docs/wiki_cache/final-war.md`; inspected adjacent Clan service/tests and content getter.
- New `ThsFinalWarService` uses the existing deep-copy content getter. All source sections are preserved, including equipment handling, server-switch ticket warning, victory/next-season Defender rule, 100% capture recovery and 60-second protection.
- Exposes Obnit / Rex Fang, 20 buildings, 200,000 Clan Diamond budget and initial Main Building level 15 without UI balance constants.
- UTC resolver reads the three source windows; Siege owns overlapping 19:00, Rewards starts 22:00. Before 17:00 is `inactive`; malformed hour/minute is `invalid`. No claim that the event runs daily.
- Exact raw reward IDs: Top 1 seven, Top 2–12 six; explicit `_xN` suffixes preserved. No inferred box contents, probabilities or quantities for unsuffixed IDs.
- Wiki-only supplements: every ranked-clan member eligible on Final War servers; previous Defender eliminated and cannot recapture. Pure capture result and end-owner ranking enforce published outcomes; no combat simulation added.
- Unknown calendar, ticket debit quantity, minimum level, building costs/stats and random box rules are `null` with `unpublished_on_wiki` status. Possession check is not an inventory debit; supplied-cost budget guard is not a price quote.

## Stable handoff to Worker 7
File: `sense/systems/final_war/ths_final_war_service.gd`, class `ThsFinalWarService`; static APIs, no signals.

| API | Contract |
| --- | --- |
| `get_rules() -> Dictionary` | Deep copy of complete JSON plus `reward_eligibility`, `capture_rules`, `unpublished` sections. `UNKNOWN` is `unpublished_on_wiki`. |
| `resolve_phase(utc_hour:int, utc_minute:int) -> String` | `Preparation`, `Siege`, `Rewards`, `inactive`, `invalid`; host supplies UTC and event calendar separately. |
| `can_enter(npc:String, ticket_item:String, has_ticket:bool) -> bool` | Published NPC/item possession prerequisite only; does not consume inventory. |
| `can_spend_defender_budget(spent:int, cost:int, is_defender:bool) -> bool` | Nonnegative values; cumulative spend including cost <= data budget; overflow-safe; caller supplies verified cost. |
| `can_add_buildings(current:int, additional:int=1) -> bool` | Nonnegative counts; result <= data cap, overflow-safe. Zero addition is a valid no-op. |
| `can_rebuild_defense(phase:String, destroyed_in_siege:bool, is_defender:bool, seconds_since_capture:float=-1.0) -> bool` | Preparation or permitted Siege rebuild; destroyed Siege defense prohibited except explicit capture protection [0,60). -1 means no capture; rejects nonfinite times. Combine with cost/cap guards. |
| `capture_fortress(previous_defender:String, last_hit_faction:String, eliminated:Array, phase:String) -> Dictionary` | Success: `ok`, `defender`, copied `eliminated`, integer `main_building_hp_recovery_pct`, integer `rebuild_protection_seconds`. Invalid: `{ok:false, reason:"capture_guard"}`. Caller verifies actual fatal hit and commits once. |
| `final_rank(faction:String, end_owner:String) -> Variant` | 1 for end owner, 2 for others; null if either ID empty. Call at authoritative battle end. |
| `can_receive_rewards(rank:int, is_clan_member:bool, is_final_war_server:bool) -> bool` | Ranks 1–12, clan member, Final War server. No automatic award or duplicate-claim persistence. |
| `get_rewards(rank:int) -> Array` | Fresh array of exact source reward IDs; empty outside 1–12. Not a grant operation. |

## Executed evidence
- First unified run: 18 passed, 1 failed; exact capture dictionary test caught JSON float vs integer result. Corrected integer normalization; no source numbers changed.
- Isolated direct `ThsFinalWarTests.tscn`: **1578 checks, 0 failures**, exit 0 (Godot 4.6.stable.official.89cea1439). All 1,440 UTC minutes, invalid clock inputs, caps, negative/overflow budget inputs, exact reward arrays, eligibility, unknown markers, capture/rebuild boundaries, repeated capture, eliminated factions, copy isolation and determinism covered.
- Final `./tools/run_all_tests.sh`: **19 passed, 0 failed**, exit 0, including data validator and new registered suite. Full output copied to `gate.log`.
- `git diff --check`: exit 0, no output.
- Direct new-suite log has no engine warnings/errors. Unified runner suppresses passing-suite logs; no claim that legacy suites are warning-free.
- Save/network files untouched; verified `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` remain.

## Review / remaining limits
Self-review checked allowed paths, source-driven balance, copied returns, no wall-clock/RNG/save writes, half-open capture protection, 19:00 precedence and overflow-safe guards. No UI, persistence or LAN integration claimed; host/caller owns scheduling, elapsed time, identities, verified prices, actual hit validation and idempotent commits/grants. Initial worktree already contained unrelated deleted image `.import` files and untracked artifacts; left untouched and excluded from this commit.
