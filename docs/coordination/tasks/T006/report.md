# T006 — Arena pure kernel and deterministic QA

## Scope and stages

T003 SCOUT/BRAINSTORM/PLAN is the approved design; T006 is explicit implementation
approval on `worker/meta/base`. Implemented pure `ThsArenaService` and A01–A17
headless scene. No UI, autoload, data, save, protocol, wallet adapter or runner edits.
TEST/REVIEW evidence is recorded below before commit; no push/PR authorized.

## Contracts / Worker 7 handoff

- Explicit preload: `res://sense/systems/arena/ths_arena_service.gd`.
- Caller obtains `ThsContentDatabase.get_arena_rules()`, assigns its
  `event_schedules = ThsContentDatabase.get_arena_event_schedules()`, and supplies
  `ThsArenaService.wiki_rules()` (structured, cited wiki-only supplement).
- All public rules operations return `{ok, code, value}`. Failure has no effects.
  Mutations are **plans**, not commits: `{expected_revision, next_state,
  wallet_debits, coin_credits, achievement_intents, events}`. Replay has empty
  effect/event arrays and detached current state. UI never applies a plan itself.
- Public APIs: `validate_rules`, `division`, `event_window`, `registration_plan`,
  `match_plan`, `resolve_pvp`, `resolve_clan`, `settlement_plan`,
  `phase_reset_plan`, `season_reset_plan`, `unavailable`. See signatures in source.
- Admission requires trusted `{scheduled_open, phase_id, registration_open}`;
  match creation requires `{start_allowed, matchmaking_approved}`. These are
  caller policy decisions, not invented cutoffs/widening parameters. Alive/zone
  and Clan membership are checked again at match creation. Two paid tickets
  consumed once; fighters frozen in match sides. Clan minimum remains 5.
- Mode IDs `pvp|clan`; division IDs `arena_1|arena_2`; semantic currencies
  `diamond|clan_diamond|arena_coin` are **not new catalog item IDs**.
- `event_window` accepts caller UTC calendar/time; inclusive phase days and
  explicitly labeled engineering `half_open` windows, registration `unknown`.
  `division(0,...)` is unregistered, not eliminated. No UI first-match countdown.
- Win settlement requires `coin_points_basis: pre_result|post_result`.
  Clan timeout requires `totem_hp_comparison: authoritative_comparison` and
  integer `comparison: -1|0|1` from an approved external comparator. The kernel
  never chooses sum vs percent, or fabricates Totem max HP. Simultaneous wins
  return `policy_required`.
- Match resolvers return `pending|resolved`; resolved value contains
  `{match_id, mode, winner_id, defeated_ids}`, empty winner means draw. Caller
  must retain defeated IDs between Clan observations to prevent re-entry.
- Returned event descriptors (not Godot signals):
  `arena_registration_resolved` with receipt; `arena_match_changed` with match ID;
  `arena_match_settled` with per-fighter receipt; `arena_phase_changed` with
  `points_reset_applied`. Controller may publish future UI signals **after commit**.
  Settlement receipt includes actor/match/settlement IDs, result, before/after
  points, clamped delta, coin delta, season count and achievement eligibility.
- Achievement intents contain only actor and published `reward_type: Legendary Pet`;
  no pet ID/image/pool or grant. Ranking payouts/shop/pet item are `unavailable`.
  Refunds/disconnects/queue timings are `policy_required`. Active ticket
  disposition at phase reset is also guarded instead of guessing refunds.

## Safety and remaining boundaries

No FileAccess, clock, RNG, scene tree, RPC or external singleton access in kernel.
All caller dictionaries remain immutable; outputs deep-copy. Save/protocol remain
8, with no new serialized fields. Trusted authority must supply observations,
membership, role, HP, time and paid reward receipts. Kernel is not authentication.
Expected-revision and wallet transaction enforcement belongs to future controller;
tests simulate it, not real ENet. Ledger is ephemeral, not crash-safe persistence.
Do not use with live debits until durable transaction/persistence integration is
approved. LAN capacity still cannot fit 5-per-Clan; no transport changes here.
Caller validates chronology of a distinct next season, transitions phase IDs and
retains/resolves historical matches; no Clan reset policy is inferred.

### DTO details for a future controller

State is explicitly supplied with string `season_id`, `phase_id`, integer
`revision`, dictionaries `players`, `clans`, `tickets`, `matches`,
`registration_receipts`, `settlement_receipts`, `phase_reward_receipts`.
Each player supplies nonnegative integer `player_points`, `arena_coin`,
`season_matches`, `diamonds`, `power`, booleans `alive`, `in_zone`,
`achievement_eligible`, `achievement_claimed`; Clan fighters additionally
`clan_id`, registrant `clan_role: leader|co_leader`. Clan state supplies
`clan_points`, `clan_diamonds`; unrelated fields (e.g. Trophy) are preserved.
No implicit Clan starting points are provided.

Registration request is `{request_id, actor_id, mode, clan_id?}`. Match creation
request is `{match_id, mode, sides:[{id, participants:[actor_id], ticket_id}, ...]}`,
exactly two sides; PvP side ID is player ID, Clan side ID is Clan ID. Successful
creation stores season/phase/request/frozen roster and `defeated_ids` in matches.
PvP observation is `{elapsed_ms, defeated_ids, hp:{actor:integer},
max_hp:{actor:positive_integer}}`; zero HP must agree with defeated membership.
HP operands are bounded at INT32_MAX to protect integer ratio cross-products.
Clan observation is `{elapsed_ms, defeated_ids, totems:{clan:[hp0,hp1]}}` with
nonnegative absolute HP; no combat stats are invented. Caller retains cumulative
defeated membership. Only trusted resolver results are passed to settlement.
Paid phase receipt is `{receipt_id, paid:true, season_id, phase_id}`.

### Review

Self-review checked known-rule fidelity against the JSON/cache, detached copies,
receipt request/result conflict handling, no double debit/ticket consumption,
side-wise Clan points vs per-fighter coin/count, floor-clamped points, exact coin
thresholds with explicit basis, cumulative defeats, HP overflow bounds, calendar
leap rules and all 16 UTC windows. Tests include state corruption, missing rules,
duplicate rosters, contradictory defeat observations and revision rejection.
Future controller simulation is explicitly not real networking/security coverage.

## Validation evidence

- Initial direct scene attempt: missing local Godot imported resources (font and
  textures) plus one test-script inferred-type parse error; terminated with143.
  Corrected explicit Dictionary type and prepared normal editor import cache.
- `python3 tools/validate_ths_data.py`: exit0, **0 Errors, 2 Warnings**;
  tracked upstream duplicate box38 and currency22 informational notices retained.
- Final direct suite, unified gate, diff/scope checks: recorded after execution below.
- First imported-cache direct run: exit0, **17 groups / 352 assertions / 0
  failures**. Existing invalid scene UID fallback warnings and not-yet-imported
  item icon atlas produced resource warnings/errors; no Arena script errors.
- First unified gate: exit1, **13 passed / 3 failed** (THS logic, Companion,
  Appearance), all failures reference missing local imported icon/pack textures.
  The editor import was still preparing this fresh worktree cache; rerun after
  completion required. No source assets or production data changed to mask it.
- Scope checker sees pre-existing untracked T003 and editor-generated `.gd.uid`
  sidecars outside the brief; these are excluded from commit and not edited.
  Only arena service UID is included within authorized directory. Test script
  UID is likewise excluded because the allowed path names the `.gd` only.
- Final Arena direct invocation with isolated `/tmp/opencode/t006/{data,cfg}`:
  exit0, **17 groups / 369 assertions / 0 failures**, log
  `/tmp/opencode/t006/arena-final.log`. Added explicit Gregorian century/date
  rejection, authenticated-identity allowlist adapter, claimed/retroactive reward
  guards and outstanding-ticket phase-policy tests during self-review.
- Source hashes rechecked unchanged: arena
  `5e317d005fc0f5ba3870616df97d42705e87c3130f8b852cee7980c33ea183a8`,
  wiki `1d45ebd5428baa9626be6be32abe393bd02d688a9c40a967a3f3bf2f751fef8f`.
- `git diff --check` and `git diff --cached --check`: exit0. Staged-path-only
  scope check: **STAGED_SCOPE_OK: 5 authorized files**. Shared files unchanged.
- Final `./tools/run_all_tests.sh`: **exit0, 16 passed / 0 failed** (validator
  plus all 15 existing Godot suites, including SaveFixtureTests). Log:
  `/tmp/opencode/t006/all-tests-final.log`. Runner itself was not edited;
  Worker 8 must add Arena to unified runner in T011.
- Final Arena log has no ERROR/SCRIPT ERROR; four known invalid-UID fallback
  warnings remain in `interaction_manager.tscn` (font/script),
  `WhirlwindVFX.tscn` and `game_item.tscn`. Source files left untouched.
  Full editor import initially lost its tool handle (`Shell.NotFoundError`)
  after populating required cache. Resumed importer was intentionally terminated
  with143 after both mandatory gates passed; no background importer left running.
  Import log includes upstream UTF-8 parsing notices; not a source-code change.

## Closeout

IMPLEMENT, TEST and self-REVIEW complete; ready for coordinator cross-review and
integration. PASS covers the pure kernel and simulated authority only, not live
economy/save/LAN/UI enablement. No PR/push. Commit contains only the five scoped
files listed above; pre-existing T003 and out-of-scope generated UIDs remain
untracked and excluded.
