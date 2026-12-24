# T063 — Runtime Dig commands and read-only encounter/death queries

## Scope and workflow

- Worker: worker8 / ths_core_logic; implement mode; branch `worker/logic/base`.
- Approval: explicit T063 task contract in the user request, including four-file scope and commit authorization. No on-disk T063 brief existed at task start.
- SCOUT: read worker contract, coordination guide, role, runtime controller, action service, encounter bridge, existing tests, and unified test harness.
- BRAINSTORM / PLAN: reuse the existing pure action/bridge services; add a detached session-only Dig field with optional legacy import; preserve authority, atomicity, revision, and JSON fidelity checks. No alternative balance, rewards, save schema, or transport implementation introduced.
- IMPLEMENT: three validated Dig commands; service-derived canonical snapshot validation; two read-only query methods; deterministic regression coverage.
- TEST / REVIEW: evidence below; self-review checked allowed-file scope, delegation, detached values, authority, compatibility, and no grants. Coordinator integration review remains the next stage. No push or PR authorized or performed.

## Implementation and handoff contracts

- `dispatch_command({type: "start_dig", zone_id: String, duration_sec?: float})`: offline/host only, delegates to `ThsGuardDigActionService.start_dig`. Omitted duration uses the service default, not a controller balance constant.
- `dispatch_command({type: "tick_dig", delta_sec: float, rng_seed?: int})`: offline/host only; omitted seed is 1. Completion contains provisional metadata, **not grants**.
- `dispatch_command({type: "interrupt_dig", reason?: String})`: offline/host only; omitted reason is `damaged`.
- These commands retain `{ok, reason, revision}` replies. Failures are atomic; unchanged states do not increment revision. Extra fields and invalid argument types are rejected. Timing, zone aliases, transitions, and metadata come from the service.
- `create_default_state()`, `export_snapshot()`, and `get_state_summary()` add `dig`. Snapshot/summary values are detached. Its base shape is `{channeling, elapsed_sec, duration_sec, zone_id, completed}`. Service transitions add `policy_source`, optional `interrupt_reason`, or completion `dig_metadata`. Transition envelopes (`ok`/`error`) are not stored. Imported Dig facts must reconstruct exactly from the service, including completion metadata; arbitrary fields and forged metadata are rejected.
- `import_snapshot()` accepts pre-T063 snapshots without `dig` and supplies the idle default, preserving all existing fields/revision and existing pre-T061 defaults.
- `evaluate_encounter(zone_id: String, entity_id: Variant, hp_ratio: float = 1.0, rng_seed: int = 1) -> Dictionary`: returns `{context: resolve_encounter_context(...), drops: resolve_encounter_drops(...)}` unchanged from `ThsEncounterDropBridge`. Unknown/unpublished/provisional statuses remain visible. Query outputs are detached; no controller state/revision or global RNG mutation.
- `evaluate_death_penalty(zone_id: String, current_gold: int) -> Dictionary`: returns `ThsEncounterDropBridge.resolve_player_death_outcome(zone_id, current_gold, gear_loadout.size())` unchanged, including errors and unspecified rounding/item eligibility. It does not deduct gold or select equipment.
- Queries are permitted for offline, host, and client roles. No signals added. No UI, GameState, persistence, network schema, balance/data, `SAVE_VERSION := 8`, or `PROTOCOL_VERSION := 8` changes.

## Validation evidence

- Isolated XDG targeted suites, logs `/tmp/opencode/T063-targeted/`:
  - `ThsMetaRuntimeControllerTests`: exit 0; 611 assertions, 0 failures.
  - `ThsGameStateMetaBridgeTests`: exit 0; 87 assertions, 0 failures.
  - `ThsLanTwoPeerSimulationTests`: exit 0; 43 assertions, 0 failures.
- Targeted logs have no `SCRIPT ERROR:` or `Parse Error:`. LAN negative fixtures emit three expected `ERROR: Parse JSON failed. Error at line 0: Expected '}'` diagnostics; these are not GDScript parse errors.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T063-tests`: exit 0, **42 passed, 0 failed**, Godot `4.6.stable.official.89cea1439`. Includes data validation and all existing suites.
- Explicit scan of all targeted/full logs: **0 `SCRIPT ERROR:`, 0 `Parse Error:`** in both directories.
- Passing full harness diagnostics retained honestly: 6 ObjectDB-leak warnings and one 4-resources-in-use error at exit; 8 missing-HUD warnings; currency/box ambiguous-ID and discriminator fixtures; duplicate/invalid catalog ID, malformed season-reward and invalid-root fixtures; one TypedArray Dictionary-to-String rejection and associated validation error; corrupt/truncated JSON save fixtures (including backup warnings and 4 refused invalid writes); and the missing shop-item fixture. These are not hidden or counted as script errors. None occur in the targeted runtime/bridge tests; targeted LAN emits only the expected malformed JSON diagnostics noted above.
- `git diff --check`: passed after implementation; repeated before commit.

## Risks and boundaries

- Existing action timings and Dig region metadata remain explicitly local/provisional; queries only preview candidates/penalties, never grant or settle rewards.
- Existing unrelated deleted `.import` files and untracked files were present at entry; left untouched and excluded from the commit.
- Session-only extension, not an RPC endpoint. Transport must continue authorizing commands before dispatch. No live UI/ADB validation required or claimed for this core-only change.

## Proposed next stage

Coordinator review and integration; sibling UI may bind the documented Dig state/commands and read-only query envelope without persisting or directly applying candidate grants.
