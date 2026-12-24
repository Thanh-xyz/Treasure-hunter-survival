# T023 — THS Meta LAN Authority Adapter

## Scope and stages

- Worktree/branch: `treasure-hunter/meta`, `worker/meta/base`.
- SCOUT: read worker contract, coordination rules, role/skill, T018 checklist,
  Arena/Clan/Final War services, integration fixtures and Final War source table.
- BRAINSTORM/PLAN: one pure, opt-in adapter with trusted host context, strict
  client-intent allowlist, revision CAS, actor-scoped receipts and public snapshots.
- HUMAN APPROVAL: supplied T023 implement contract, including scoped commit.
- IMPLEMENT/TEST/REVIEW: implemented the adapter and standalone test scene;
  reviewed deep-copy paths, unknown-role rejection, replay effects and v8 scope.
  No transport/save integration, push or PR. No gameplay data changes.

## Stable handoff API

`res://sense/systems/lan/ths_lan_meta_authority.gd`, class
`ThsLanMetaAuthority` (`RefCounted`, static/pure):

- `normalize_clan_role(Variant) -> String`: canonical wiki labels;
  `to_arena_role(Variant) -> String`: canonical Arena IDs. Only the three explicit
  label/ID pairs are accepted; unknown values return an empty string.
- `new_state(arena = {}) -> Dictionary`: transient envelope containing
  `revision`, `arena`, `clan`, `final_war`, `receipts`. Seed royalty state with
  `ThsClanService.new_royalty_state()` when a siege exists.
- `dispatch_intent(state, intent, host) -> Dictionary`: client intent permits
  only `operation`, `request_id`, `expected_revision`, optional Arena `mode`.
  IDs are bounded to 128 characters, payload to 2,048 characters; revisions must
  be nonnegative integers. Unknown fields/types fail closed.
- Host context must be constructed **only on the server**, after binding an
  accepted sender to `actor_id`; it requires `is_host: true`. Server-only Arena
  settlement, royalty recovery and fortress capture additionally require
  `system_authorized: true`. These flags are integration preconditions, not
  authentication of an arbitrary dictionary from the network.
- Operations: `arena_register`, `arena_settle`, `clan_create`, `clan_occupy`,
  `clan_hit`, `clan_recover`, `war_phase`, `war_enter`, `war_budget`,
  `war_building`, `war_capture`. Required host facts and strict types are
  declared in each dispatcher's schema. Arena state supplies membership/roles
  and wallets; `admission`, `result`, `policy` are trusted host-only inputs.
  Clan facts are in `host.clan`; War facts in `host.final_war`.
- Returns `{ok, code, value}`. Success `planned` contains `expected_revision`,
  deep-copied `next_state`, `effects`. Atomically CAS/commit state and effects
  once, including externally held wallets/membership/ownership. Clan creation
  and occupation authorize effects, not fabricated clan/village IDs. Host must
  refresh authoritative facts after committing. Exact retries return `replay`
  with **empty effects**, even with the original stale expected revision;
  conflicting reuse is denied, unrelated stale writes are denied. Arena's own
  settlement ledger also deduplicates across distinct adapter request IDs.
- Arena `policy_required` failures pass through unchanged. `war_enter` verifies
  published prerequisites but returns `policy_required` when they pass: ticket
  quantity/debit/admission policy is unpublished, so entry is not authorized.
  War requires host-verified `scheduled_today`; UTC phase alone cannot activate
  it. No rewards, combat stats, prices or event cadence are invented.
- `build_meta_snapshot(state) -> Dictionary`: sorted-key, allowlisted, deep-copy
  public projection of revision, Arena season/phase/revision, royalty/capture,
  War phase/owner/eliminations/count/budget. No wallets, players, receipt ledger
  or private metadata. Rejects non-JSON-safe/nonfinite state with `{}`. String
  dictionary keys are required; use bracket assignment for newly added fields
  (Godot dot insertion creates StringName keys). Arrays retain semantic order.

## Executed evidence

Godot `4.6.stable.official.89cea1439`; standalone storage isolated at
`/tmp/opencode/T023/{data,config}`. Final logs retained in `/tmp/opencode/T023/`.

| Command | Actual result |
| --- | --- |
| `XDG_DATA_HOME=/tmp/opencode/T023/data XDG_CONFIG_HOME=/tmp/opencode/T023/config godot --headless --path . res://tests/ThsLanMetaAuthorityTests.tscn` (45s safety timeout) | exit **0**; **6 groups, 194 assertions, 0 failures**; `standalone.log` |
| `./tools/run_all_tests.sh` | exit **0**; **25 passed, 0 failed**; `all-tests.log` |
| `python3 tools/validate_ths_data.py` | exit **0**; **0 Errors, 2 Warnings**; `data-validation.log` |
| `git diff --check` and scoped staged diff check | exit **0**, no whitespace errors |

Coverage includes all role pairs, malformed/spoofed intents, stale/concurrent
spend, receipt conflict/replay, Arena registration fees and settlement policies,
clan last-hit/shield/recovery guards, War calendar/phase/budget/building/capture
guards, JSON safety, canonical snapshot ordering and nested mutation isolation.
Groups must explicitly return true, so script errors cannot silently pass.
Initial local test runs exposed strict StringName key rejection and fixture
numeric typing; corrected fixtures precede the final passing evidence above.

Standalone final run has no script errors or warnings. Validator retains the
two existing duplicate-ID warnings (box 38, currency 22). Unified runner hides
successful scene logs; its success is not a claim that all legacy scenes are
warning-free. New scene is deliberately not added to the forbidden runner.

## Remaining integration boundaries

`SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8` are asserted before/after tests;
their defining files and `tools/run_all_tests.sh` are unchanged. This is not a
wire/save extension or an end-to-end socket test. Durable reconnect/restart
receipts, accepted-peer binding, late-join delivery, atomic external side effects
and verified scheduled-date derivation remain transport/coordinator work under
separate approval. Receipts are not pruned automatically. Existing unrelated
T003 artifacts and UID files remain untouched and excluded from the commit.

Next: coordinator review, then explicitly run this standalone scene in CI and
approve any subsequent v8 transport/save integration contract separately.
