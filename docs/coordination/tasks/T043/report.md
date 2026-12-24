# T043 — Unified meta session runtime

## Authorization and stages

- Worker 8, `ths_core_logic`; worktree `logic`, branch `worker/logic/base`.
- Task Contract T043 is explicit implementation and commit approval for the six listed paths. No save/network/UI/data schema changes are authorized or made.
- SCOUT: read worker contract, coordination guide, worker role, system-port skill, all seven named service APIs, existing authority/integration tests, appearance and VIP data, and unified runner.
- BRAINSTORM / PLAN: use a detached transient dictionary with copy-before-commit transitions; reuse existing services, reject unpublished selections rather than invent catalogs; delegate arena settlement to the authority adapter and arena kernel. No new transport or persistence architecture.
- IMPLEMENT: runtime + standalone headless suite + runner registration.
- TEST / REVIEW: see final evidence below. No push or PR authorized.

## Runtime contract (for `ths_adb_art` and host integration)

`res://sense/systems/runtime/ths_meta_runtime_controller.gd`, `class_name ThsMetaRuntimeController extends RefCounted`. No signals, autoload registration, clock, RNG, direct file access, or SceneTree use. Construction only calls stateless default/layer functions. Existing catalog services retain their existing lazy data access when commands/import validation need catalogs.

- `static create_default_state(role: String = "offline") -> Dictionary`: detached transient defaults. Roles `offline`, `host`, `client`; invalid role fails closed to `client`.
- `export_snapshot() -> Dictionary`: detached full **trusted internal** session state including role, revision, authority receipts and arena facts. NOT a public LAN projection or SaveService payload.
- `import_snapshot(snapshot: Dictionary) -> Dictionary`: `{ok, reason}`, atomic validation/replacement; accepts ordinary JSON parsed numbers and normalizes bounded integral floats. Validates section shape, selected catalog IDs, derived layers/stats/evaluations, authority and arena structure, receipts, JSON safety and round-trip stability. **Trusted restoration only**; never allow remote clients to import/promote their own role or seed host facts.
- `get_state_summary() -> Dictionary`: detached `{role, revision, active_loadout, layers, companions, quest_progress_counts: {tracked, ready}, arena, clan, vip}`. Arena summary includes full host arena facts; host must use a separate allowlisted public projection for networking.
- `dispatch_command(command: Dictionary) -> Dictionary`: `{ok, reason, revision}`. Successful semantic changes increment session revision exactly once; accepted no-ops/exact settlement replay return `unchanged` without revision changes. All failures are atomic. Client dispatch always fails with `authority_required`. The API accepts **trusted host facts**, not RPC payloads.

### Command dictionaries

All commands use `type`; unexpected fields are rejected.

| type | Fields / behavior |
|---|---|
| `equip_appearance` | `slots: Dictionary`, replacement loadout. Catalog-backed `body`, `eyes`, `face_hair`, `hair` numeric card IDs or null; absent slots unequipped. Resolve/stash service paperdoll layers. Unknown slots/IDs fail. Non-null helmet/boots fail because this facade publishes no corresponding catalog. |
| `equip_companions` | Required `mount_id`, `pet_id`, each catalog numeric ID or null. Combined stats use `compute_companion_stats` exactly; ranges remain ranges. No unpublished synergy multiplier or roll is introduced. |
| `record_quest_progress` | `quest_id`, `progress: {count, level_index?, target_count?}`. **Absolute verified counter**, not a delta/event matcher. Replaces that quest's progress, stores service evaluation. Missing assignment/level/stat objectives fail closed; no claim or reward grants. |
| `record_arena_result` | `actor_id`, `request_id`, `result: {match_id, mode, winner_id, ...}`, optional `policy`. Arena state must already be seeded via trusted snapshot from an existing host match lifecycle. Arena service validates settlement/conflicts and host coin basis; `ThsLanMetaAuthority.dispatch_intent` performs new settlement mutation. PvP non-draw policy requires `coin_points_basis: pre_result/post_result`. No new registration/matchmaking policy. Service arena balances are transient, not external wallet effects. |
| `set_clan_selection` | `selection: {entity_name, role}` or `{}` to clear. Entity validated through `ThsClanService.get_entity`; role must be canonical `Leader`, `Co-leader`, `Member` via authority normalization. This is a **catalog entity/UI selection**, not clan creation/membership/ownership. No clan-instance catalog exists in this service. |
| `set_vip_tier` | Required `tier`. Only null (unknown/unset) can currently be validated; non-null tiers fail with service status `unpublished_on_wiki`. No tier IDs, thresholds or daily tier quantities are published by `ThsEventsVipService`; no invented tier maximum, purchase or grant. |

## Fidelity and boundaries

- Direct service results drive appearance, companions, quests and arena scoring; no new THS balance numbers.
- No persistence integration, client transport binding, ownership/acquisition enforcement, public snapshot projection, external wallet application, or UI wiring is claimed.
- `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` remain untouched.
- Existing unrelated tracked deletions and untracked UID files were present before work; they are not part of this commit.

## Validation evidence

- Initial targeted run exposed numeric type normalization/replay issues; fixed before final validation.
- Initial full gate: **35 passed, 1 failed**. Existing `ThsMetaIntegrationTests` M07 found missing global class registrations for five already-merged services in stale `.godot/global_script_class_cache.cfg`; no script errors. Refreshing editor import/cache is an environment preparation step, not a source contract change.
- Final targeted command: `XDG_DATA_HOME=/tmp/opencode/T043-target/data XDG_CONFIG_HOME=/tmp/opencode/T043-target/config godot --headless --path . res://tests/ThsMetaRuntimeControllerTests.tscn` -> **161 assertions, 0 failures**, no script/parse errors. Log: `/tmp/opencode/T043-target/target.log`.
- Final full strict command: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T043-tests` -> **exit 0; 36 passed, 0 failed**. A preceding rerun was interrupted by the user after SaveFixtureTests; final uninterrupted rerun passed every suite on the final source.
- `grep -REn 'SCRIPT ERROR:|Parse Error:' /tmp/opencode/T043-tests /tmp/opencode/T043-target/target.log` -> **zero matches**.
- Known full-gate fixture diagnostics (not hidden): corrupt-save/backup warnings (fixture, test, compatibility profiles), four invalid-snapshot write refusals; intentionally malformed JSON parse diagnostics (12), missing shop item (1), ambiguous box/catalog/currency fixture errors and warnings, invalid catalog/reward fixture messages; eight HUD-not-found warnings, six ObjectDB leak warnings and one four-resources-in-use-at-exit message. None occur in the targeted runtime log. These existing harness diagnostics do not contain `SCRIPT ERROR:` or `Parse Error:`.
- `git diff --check` -> exit 0. Read-only checks confirm `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8`. Only the six authorized files are staged/committed with the requested T043 commit message; unrelated pre-existing changes remain uncommitted.
- Editor refresh generated missing `.gd.uid` sidecars; only newly generated sidecars were removed after validation, preserving pre-existing untracked sidecars. The class cache remains ignored environment state.

## Review notes / remaining risks

- Copy-before-commit, schema guards, returned deep copies, JSON stability, all command error paths, role guards, revision ceiling, settlement replay/conflicts and imported malformed receipts are covered by the headless suite.
- Numeric VIP tiers, non-null helmet/boots and a distinct companion synergy formula remain unavailable from the inspected APIs and deliberately fail closed rather than fabricate rules.
- Full snapshots are privileged transient state. Integrators must bind LAN sender identity and derive observations/policy before calling; do not expose import or trusted command facts directly over RPC.
- Next stage: coordinator review/integration; then worker7 can wire local/host UI using the documented API without modifying save or protocol version.
