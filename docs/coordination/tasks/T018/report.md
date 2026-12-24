# T018 — Independent meta-service integration QA

## Scope and workflow

- Branch/worktree: `worker/meta/base`, `treasure-hunter/meta`.
- SCOUT: inspected the worker contract, coordination guide, system-port skill,
  all six service implementations, `ThsContentDatabase`, source JSON tables,
  existing Arena harness, unified test runner, save version and LAN session.
- BRAINSTORM/PLAN: use one runtime scene with explicit preloads **and** global
  class resolution, synthetic authority fixtures, source/DB/service equality,
  recursive mutation probes and a read-only network audit. No service changes.
- HUMAN APPROVAL: implement/commit authorization is the supplied T018 contract.
- IMPLEMENT/TEST/REVIEW: new standalone scene and script only; evidence below.
  No push, PR, migration, balance changes or networking implementation.

## Coverage and findings

Six executable groups cover:

1. Unique global registration/path for all six services plus the database;
   fourteen simultaneously live instances; global-name calls and preload calls;
   exact `SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8` before/after exercise.
2. Clan/Arena registration parity for five roles and six balances (-1/0/9/10/11/100),
   exact clan-wallet debit of 10, unchanged personal wallet, and no second debit
   on replay. **An explicit adapter is required:** wiki-facing Clan roles are
   `Leader`/`Co-leader`; Arena IDs are `leader`/`co_leader`. Raw labels are not
   interchangeable. This is an interface distinction, not a changed role rule.
3. All daily source fields survive decoration. Explicit aliases link `PvP 1-1`
   to `PvP Arena`, and six daily names to Clan trophy-event keys. Arena UTC
   windows and first start days agree. The daily from-day gate is broader than
   Arena's phase calendar: day 18 is deliberately tested as an Arena gap.
   **Final War is absent from the daily table** and has no published event-date
   calendar; `War Faction` is not a Final War alias. Tests preserve this absence
   and check only Final War's independently published UTC phase boundaries.
4. Full raw-JSON/DB/service equality and pinned counts: 103 artifacts,
   2,159 collections, 44 leaderboards, 98 game events and 8 season events.
   Skins: body 112, eyes 146, face_hair 128, hair 250 (636 total).
   Cosmetics: avatar_frames 65, emojis 16 (81 total). Every collection and every
   skin/cosmetic has a matching single-ID lookup; progress includes all 2,159
   collection rows, not only currently available records.
5. Recursive poisoning changes scalar slots, nested Dictionaries and Arrays,
   and appends keys/elements. Existing sibling results and fresh calls must
   remain unchanged. Sweeps cover complete catalogs, section/filter/single
   lookups, every daily row, all Viking rosters/entities and Clan entities,
   VIP data and rules. Thirteen shared database snapshots remain unchanged
   after interleaved service calls; derived Clan/War supplements do not leak.
6. Successful Arena registration/replay, match, settlement/replay, phase/season
   reset, PvP/Clan resolution and rule/window/division outputs are isolated.
   Clan royalty transitions, Final War capture and collection summaries preserve
   caller inputs, including nested fixture metadata. Unknown Viking/VIP values
   remain null rather than acquiring invented numbers.

These are deterministic regression checks, not a mathematical proof of every
possible input or an end-to-end multiplayer test. Fixture actor IDs, HP, balances
and clans are synthetic and do not introduce gameplay constants.

## LAN Host Authority integration checklist (read-only audit)

Audited `sense/network/lan_session.gd` (1,208 lines). Current v8 transport has
**no references to any of the six meta services**, no meta RPCs, registry or
late-join meta snapshot. Existing patterns are useful, not completed integration:
`_request_join` (237–255) checks version and sends enemy/loot/player registries;
`_request_consumable_use` (478–508) binds requests to sender and caches receipts;
loot pickup/ack (755–867) validates sender, zone, distance and pending transaction;
boss rewards (800–814) use authority-only delivery and encounter receipts.

- [ ] All six: run shared pure services under **host authority**, deriving actor
  identity from an accepted sender. Never accept client clan role, balance,
  ownership, rank, eligibility, reward amount or UTC clock as authority.
  Validate payload types, size, IDs and revision; use String actor keys (not
  StringName keys) for Arena's strict state schema.
- [ ] Arena: map Clan wiki roles to internal IDs at a single explicit boundary;
  derive clan membership, vitals, zone and calendar admission on host. Commit
  `expected_revision`, `next_state`, wallet debits, coin credits and receipts
  atomically once. A preview is not a wallet charge. Matchmaking similarity,
  registration cutoff, timeout Totem comparison, points basis and outstanding
  ticket/reset disposition need explicit approved policy where required.
- [ ] Clan: host supplies elapsed hours, score, shields, ownership and roles;
  serialize royalty/trap/protection transitions and once-per-UTC-boundary trophy
  effects. Do not infer unpublished shield price, combat stats or costs.
- [ ] Final War: host supplies the **actual scheduled date**, faction ownership,
  eliminations and last hit; time-of-day phase alone does not open the event.
  Serialize capture/budget/building-cap/rebuild updates; scope rank rewards to
  Final War server and clan membership. Published reward icon strings are not
  ItemDatabase grant IDs; quantities and item mapping need validation.
- [ ] Viking: replicate only verified host encounter/roster/level state.
  Catalog membership is not build/summon/admission permission; unpublished
  costs, raid sequence and combat stats remain unavailable.
- [ ] Events/VIP: host owns UTC/calendar/server/season context. Daily labels
  are display/eligibility metadata, not exact Arena admission. Keep event
  claims and VIP purchases/rewards disabled without verified ownership,
  quantity and idempotent receipt contracts; VIP tier amounts are unpublished.
- [ ] Collections/artifacts: compute progress from the host-verified unlocked
  card-ID set. Catalog availability is not ownership or permission to craft,
  equip, unlock or award. Do not let client summaries or leaderboard ranks
  become authoritative inventory/stat changes.
- [ ] Add reliable authority-only revisioned snapshots/deltas and late-join
  resync for approved meta state. Test duplicate/conflicting/stale requests,
  unauthorized peer IDs/roles, reconnect, calendar boundaries and simultaneous
  wallet spend. Current loot transaction IDs/consumable caches are session-local
  and do not establish durable meta idempotency across restart/reconnect.
- [ ] Preserve save/protocol **8**: no fields, RPCs or wire-shape changes in this
  task. Obtain coordinator approval for any future shared save/network contract
  extension and migration/version decision; do not silently introduce a v9.

## Validation evidence

Final standalone run: Godot `4.6.stable.official.89cea1439`, isolated
`XDG_DATA_HOME=/tmp/opencode/T018/data` and
`XDG_CONFIG_HOME=/tmp/opencode/T018/config`:

```text
godot --headless --path . res://tests/ThsMetaIntegrationTests.tscn
M01 PASS
M02 PASS
M03 PASS
M04 PASS
M05 PASS
M06 PASS
Meta integration: 6 groups, 139 mutation cases, 3708 assertions, 0 failures
```

Exit 0; no warning, script-error or error output in the final standalone run.
An initial attempt exposed stale Godot global-class cache; a headless editor
import refreshed it. Initial compile/fixture issues were corrected before the
final run (a StringName actor key was replaced with the required String key).
Each test group must explicitly return success at its end: script errors cannot
silently skip assertions and still print a passing group.

Additional executed gates:

| Command | Result | Retained evidence |
| --- | --- | --- |
| Standalone integration scene above | exit 0; 3,708 assertions, 0 failures | `integration.log` |
| `./tools/run_all_tests.sh` | exit 0; **21 passed, 0 failed** (validator + 20 scenes) | `all-tests.log` |
| `python3 tools/validate_ths_data.py` | exit 0; **0 Errors, 2 Warnings** | `data-validation.log` |
| Isolated `godot --headless --path . res://tests/ThsCollectionsArtifactsTests.tscn` | exit 0; **3,253 assertions, 0 failures** | `collections-artifacts.log` |

The two validator warnings are tracked upstream duplicate IDs: box ID 38
(rarities 0/1) and currency ID 22 (TeamBattle Kill Point/Announcement), not new
failures. The unified runner only retains/prints pass summaries and removes its
per-scene logs; its success is not a claim that every legacy scene is warning-free.
The supplemental Collections/Artifacts run has no warning/error output. This
existing scene, like the new integration scene, is absent from this checkout's
runner and was therefore exercised explicitly.

An interrupted first unified invocation stopped after the first five passing
entries; it is **not** used as gate evidence. The retained log is the subsequent
complete successful invocation. `git diff --check` and `git diff --cached --check`
passed before the scoped commit on `worker/meta/base`.

## Boundaries and next step

`lan_session.gd`, `tools/run_all_tests.sh`, services, data and shared coordination
files are unchanged. The new integration scene is intentionally **not** registered
in the unified runner because T018 forbids editing that file. Coordinator should
register it in a separately authorized change; run it explicitly until then.
Pre-existing untracked T003 artifacts and unrelated UID files are excluded from
the commit. No live LAN session, socket test or user save was used.
