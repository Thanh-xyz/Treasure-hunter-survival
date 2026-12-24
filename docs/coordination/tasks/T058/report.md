# T058 — Transient GameState meta facade

## Stage and approval

- Active workflow: SCOUT → bounded implementation → TEST → REVIEW under the explicit T058 implement contract on `worker/logic/base`.
- Inspection: worker contract, worker role, multi-worker coordination rules, `game_state.gd`, `ths_meta_runtime_controller.gd`, existing controller suite, `save_service.gd`, and unified runner.
- Scope: only the five authorized files; no data, save service, LAN, project configuration, runner, or UI changes.

## Implementation

- Added explicit script preload, private transient controller, lazy getter, role-aware reset, command dispatcher, detached summary, and mutation-only signal.
- `reset_profile()` recreates the offline controller; `from_dict()` already calls that reset, so loading never restores transient meta facts.
- Dispatch delegates rules unchanged and signals only on successful revision increase. Failed commands, successful no-ops, arena replays, and role/reset operations are silent.
- Tests exercise lazy construction/getter identity, all five command families (including trusted arena settlement and replay), signal counts/payload detachment, client and invalid-role rejection, host commands, profile/load resets, and exact serialization invariance.
- Catalog IDs and quest requirements are resolved from existing services, not invented balance values. Arena uses the existing controller suite's deterministic battle fixture.

## Constructor compatibility decision

The task describes `ThsMetaRuntimeControllerScript.new("offline")`, but the existing controller has **no `_init(role)`** and its tests use `.new()` plus `import_snapshot(create_default_state(role))`. Passing a role to `.new()` would fail. The facade therefore uses the existing zero-argument constructor (already offline), and initializes non-offline roles through the existing validated snapshot API. Unknown roles normalize to client. This preserves the five-file boundary and equivalent requested behavior without altering the controller API. An interactive clarification was attempted but the tool reported this run is non-interactive; this compatibility assumption is explicitly disclosed for coordinator review.

## Save and network invariance

- `to_dict()` and `from_dict()` function bodies match HEAD byte-for-byte; no serialized keys added or removed.
- `save_service.gd`, `lan_session.gd`, and `tools/run_all_tests.sh` match HEAD byte-for-byte. Versions remain 8.
- Tests assert exact legacy profile keys/order and byte-identical profile JSON before/after every command. Entire `SaveService.build_snapshot()` JSON also remains identical after normalizing only its intentionally variable `saved_at` timestamp.
- Non-default saved counters/claims/title data survive mutations and load. Injected meta save keys are ignored by the unchanged loader.
- This is a trusted local/session API, not an RPC endpoint. No LAN transport behavior or wire payload is introduced. Direct controller mutations/imports bypass the facade signal by design; UI consumers should dispatch through GameState.

## Validation

- Targeted Godot 4.6 headless scene, isolated XDG storage: **87 assertions, 0 failures**, exit 0. Log: `/tmp/opencode/T058-target/target.log`.
- Initial test comparison encountered JSON integral-float ID normalization; the assertion now compares canonical controller numbers. Final targeted rerun is clean.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T058-tests`: exit 0, **39 passed, 0 failed**. All retained logs contain **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**. Runner output: `/tmp/opencode/T058-gate.log`. The new bridge suite runs separately until coordinator registration, as required.
- Serializer and protected-file byte comparisons: passed.
- Existing harness diagnostics observed in full-suite logs (not hidden): invalid/ambiguous catalog and box fixtures, corrupt/truncated JSON backup fixtures, invalid-snapshot refusal, missing shop-item fixture, the save-compatibility `_poison` typed-array rejection, `Player: HUD not found` in headless scene tests, ObjectDB leak warnings, and `4 resources still in use at exit` in existing suites. The strict acceptance criteria distinguish these engine/fixture diagnostics from `SCRIPT ERROR:` and `Parse Error:`. Targeted suite has none of these warnings/errors.
- Final `git diff --check`: passed. Commit restricted to the five task files with the requested message; unrelated pre-existing changes excluded.

## Handoff contracts

- `GameState.meta_runtime_updated(summary: Dictionary)`: emitted exactly once by a successful `dispatch_meta_command` that increases revision; detached controller summary; not a reset notification.
- `GameState.get_meta_runtime_controller() -> RefCounted`: cached transient trusted controller, lazily created offline if absent; not persisted or replicated.
- `GameState.reset_meta_runtime_controller(role: String = "offline") -> void`: replace transient controller at revision 0; offline/host/client supported; invalid roles fail closed as client; no signal.
- `GameState.dispatch_meta_command(command: Dictionary) -> Dictionary`: unchanged controller command/reply schema (`ok`, `reason`, `revision`); supports equip_appearance, equip_companions, record_quest_progress, record_arena_result, set_clan_selection and existing controller commands.
- `GameState.get_meta_runtime_summary() -> Dictionary`: deeply detached existing summary schema: role, revision, active_loadout, layers, companions, quest_progress_counts, arena, clan, vip.
- `reset_profile()` / existing `from_dict()` load resets transient meta state to offline revision 0. Existing legacy pet/mount/title/profile state is intentionally separate.
- New suite: `res://tests/ThsGameStateMetaBridgeTests.tscn`. Coordinator must register it with the encounter bridge after T056; runner intentionally untouched.

## Risks and next stage

- Constructor spelling differs from the brief solely to match the actual existing controller API; coordinator review requested.
- Transient selections intentionally disappear on load/reset and do not modify legacy saved equipment, stats, companions, quests, or titles.
- Pre-existing unrelated deleted import metadata and untracked UID/task artifacts were left untouched and excluded from the task commit.
- Next: coordinator review and suite registration, then integration; no push or PR authorized.
