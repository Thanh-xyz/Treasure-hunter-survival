# T084 — Runtime Arena session command

## Scope, stage and approval

- Worker: worker9 / ths_meta_qa; worktree: `meta`; branch: `worker/meta/base`.
- Stage: IMPLEMENT → TEST → self-REVIEW → authorized local commit. No push, PR or integration performed.
- Human approval: the supplied T084 implement contract authorizes the four changed paths and the exact local commit message. Its objective and payload are the scoped implementation plan.
- SCOUT: inspected the runtime controller, Arena service and LAN meta authority first, then the worker contract, coordination guide, worker role, tests, envelope codec, runner and synchronized Arena JSON.
- Strategy comparison: use the existing Arena match/settlement reducers rather than inventing a second scoring model or changing shared services. Keep the selected actor/match pointer additive inside the transient Arena dictionary; derive display counters from existing receipts instead of storing duplicate counters.

## Implementation

`dispatch_command({"type":"start_arena_match", "actor_id"?:String, "mode"?:String, "division"?:int})`

- Defaults: `local_player`, `pvp`, `1`; accepted modes `pvp`/`clan`, divisions `1`/`2`.
- Rejects client role, empty/oversized/non-string actor, invalid inputs/extra keys, active session, exhausted revisions, conflicting match identity, eliminated/ineligible actors and mismatched divisions without changing state.
- Deterministic match identity uses the next controller revision; no wall clock, RNG, save, autoload mutation or transport side effects.
- Initializes empty authority Arena state and missing session fighters using synchronized starting points, division thresholds and required Clan participant count. Retains existing actor facts, receipts, matches and other authority sections.
- Delegates actual match validation, paid-ticket consumption semantics and match construction to `Arena.match_plan`. This is trusted ephemeral session setup, **not** real paid-event registration or an online matchmaking implementation: synthetic tickets/fighters do not represent live wallets, membership or admission decisions.
- Existing `record_arena_result` remains unchanged and delegates settlement through `ThsLanMetaAuthority.dispatch_intent` / `Arena.settlement_plan`. The authority adapter has no match-start operation, so session setup commits its validated Arena next-state and authority revision locally inside the same controller transaction. No authority service API was changed.
- Each successful start increments controller, authority and Arena revisions once. A second start while active rejects. Replayed settlements remain successful `unchanged` responses without incrementing revisions or reapplying effects.
- Summary preserves existing Arena keys and adds detached `actor_id`, `match_id`, `score`, `wins`, `losses`, `draws`, `match_active`. Counters are cumulative for the selected actor, including across actor switches; draws display without changing the service's achievement count.
- `runtime_session: {actor_id, match_id}` is additive transient state, validated on import. No save or wire version changes; `SAVE_VERSION` and `PROTOCOL_VERSION` remain 8.

## T080 integration contract

1. Dispatch `{"type":"start_arena_match"}` on offline/host runtime only.
2. Read `get_state_summary().arena`; success also returns the seven display fields plus normal `ok`, `reason`, `revision`.
3. To settle, preserve the existing dictionary command: `{"type":"record_arena_result","actor_id":arena.actor_id,"request_id":"unique-host-request","result":{"match_id":arena.match_id,"mode":"pvp","winner_id":...},"policy":{"coin_points_basis":"pre_result"}}`.
4. `winner_id` is the actor for win, the opposing side ID from the retained match for loss, or `""` for draw. A bare result string is not a new API. The host must choose the existing coin-basis policy explicitly.
5. After settlement `match_active` is false. Dispatch start again for a fresh match, retaining cumulative results.
6. Use division 2 when existing points reach its published threshold. Explicitly mismatched divisions reject rather than silently rewriting score. A PvP actor at the elimination floor cannot restart by resetting its points.
7. Full snapshots contain trusted receipts/session facts; envelope round-trip tests do not authorize sending private snapshots to untrusted peers.

## Fidelity / floor clarification

The task mentions a score floor of 0. `data/arena/ths_arena.json` specifies **Clan floor 0**, but the existing Arena service explicitly enforces **PvP floor 1 / elimination at 1**. This implementation preserves those exact rules rather than fabricating a new PvP floor. Tests cover Clan losses clamping exactly to 0 and PvP losses clamping to 1 with atomic rejection of subsequent start. All scores are nonnegative. No balance data or service rules changed.

## Validation evidence

Final targeted runs used isolated `XDG_DATA_HOME=/tmp/opencode/T084/user/data` and `XDG_CONFIG_HOME=/tmp/opencode/T084/user/cfg`:

| Suite | Result |
| --- | --- |
| ThsMetaRuntimeControllerTests | exit 0; 918 assertions, 0 failures (all prior 611 preserved; 307 added) |
| ThsLanTwoPeerSimulationTests | exit 0; 43 assertions, 0 failures |
| ThsGameStateMetaBridgeTests | exit 0; 263 assertions, 0 failures |
| ThsSaveCompatibilityTests | exit 0; 290 public APIs, 726 round-trips, 469979 assertions, 0 failures |

- Targeted logs: `/tmp/opencode/T084/targeted/`.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T084/gate` → **exit 0; 49 passed, 0 failed**.
- Gate console: `/tmp/opencode/T084/gate-output.log`; retained suite logs: `/tmp/opencode/T084/gate/`.
- Data validator: **0 errors, 2 warnings** (existing ambiguous content IDs).
- Recursive diagnostic scan of targeted and gate logs: **0 `SCRIPT ERROR:`; 0 `Parse Error:`**.
- `git diff --check` → exit 0.
- Coverage includes offline/host win → loss → draw sessions, cumulative scoreboard, actor switching, existing actor facts, active-start rejection, invalid payload atomicity, authority cap, client rejection, old/current settlement replays, deterministic results, deep detached summaries, both floors, division 2, ordinary JSON and LAN envelope round-trips with all-string keys.

### Existing non-fatal harness diagnostics (not hidden)

The full gate retains expected malformed-JSON fixture errors; invalid catalog/root/reward-row fixture diagnostics; ambiguous currency/catalog/box IDs and unmatched discriminators; missing-shop-item fixture errors; corrupt-save backup and invalid-save refusal warnings; missing HUD fallback warnings; and ObjectDB/resource-at-exit warnings in legacy suites. These are not GDScript compilation/runtime diagnostics and did not fail any suite. Exact messages and backtraces remain in the retained logs. The targeted two-peer suite emits expected malformed-JSON errors; save compatibility emits expected corrupt-save/backup warnings.

## Review, risks and next stage

- Self-review verified existing command settlement path untouched, copy-before-commit atomicity, additive transient metadata, no unauthorized data/UI/save/network edits, and source-backed floors/thresholds.
- Strictly four authorized files are included in the local commit. Pre-existing untracked task directories and `.gd.uid` files were left untouched and excluded.
- Local commit message: `feat(runtime): add start_arena_match command and session summary to ThsMetaRuntimeController (T084)`.
- Remaining limitations: this API initializes trusted ephemeral matches, not production admission/economy/matchmaking; receipts and synthetic opponents accumulate during a session, so very long full snapshots can eventually hit the existing 64-KiB envelope limit. No automatic trimming is introduced because that would lose replay history.
- Next: coordinator review and T080 integration using the documented start/summary/existing settlement contract. No visual validation claimed or required for this runtime-only change.
