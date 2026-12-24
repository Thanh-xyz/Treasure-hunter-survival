# T075 — Pure audio event bridge

## Stage and authorization

SCOUT → BRAINSTORM → PLAN → HUMAN APPROVAL → IMPLEMENT → TEST → REVIEW completed within the user-supplied T075 implement contract on `worker/logic/base`. The contract authorizes the five paths below and the requested local commit; no push/PR or integration is performed. Design choice: reuse only existing AudioService cues, suppress failed/unchanged outcomes, and require explicit evidence before announcing dig completion. No balance, persisted state, protocol, autoload, UI, or harness changes.

## Inspected evidence

- `.opencode/worker-contract.md`, `.opencode/agents/ths_core_logic.md`, `docs/architecture/MULTI_WORKER_COORDINATION.md`, and `ths-system-port` skill.
- `sense/globals/audio_service.gd`: actual dispatch API is `play_sound(StringName) -> Dictionary`, not `play_sfx`. Registered cues include `upgrade`, `attack`, `loot_pickup`, `button_click`, and `chest_open`; no equipment, shield, or digging-specific cue exists.
- `sense/systems/runtime/ths_meta_runtime_controller.gd`: commands use `type`; successful replies distinguish `applied` from `unchanged`. Tick replies contain no completion state.
- `sense/systems/combat/ths_guard_dig_action_service.gd`: completion is `completed == true` and `channeling == false`.
- `sense/maps/world/world_chest.gd`: the signal receipt nests granted currency/items under `applied`. Unsupported/unapplied candidates must not trigger reward feedback.
- Existing runtime and audio tests; strict runner currently contains 45 Godot suites plus the data validator.

## Implemented APIs / integration contract

`sense/systems/audio/ths_audio_event_bridge.gd`, class `ThsAudioEventBridge`, is stateless and has no signals or implicit hooks.

1. `resolve_cue_for_command(command: Dictionary, result: Dictionary) -> Dictionary` returns fresh `{should_play: bool, cue_id: String, reason: String}`.
2. `resolve_cue_for_chest_receipt(receipt: Dictionary) -> Dictionary` returns the same shape, considering only `receipt.applied`.
3. `dispatch_sfx(audio_service: Object, resolution: Dictionary) -> Dictionary` returns fresh `{dispatched: bool, cue_id: String, reason: String}`. Validates built-in cue IDs, suppresses disabled resolutions, tolerates null/unavailable/wrong-interface objects, and uses AudioService's public `play_sound`. `dispatched` means logical dispatch, not audible playback; missing assets remain safe.
4. `dispatch_sfx_for_event(audio_service: Object, event_name: String) -> Dictionary` is the optional established-event alias resolver/dispatcher. Unknown events do not dispatch.

| Applied command | Cue | Reason |
| --- | --- | --- |
| equip_gear_card, unequip_gear_slot, equip_companions, equip_appearance | upgrade | equipment_changed |
| activate_guard | upgrade | guard_activated |
| start_dig | attack | dig_started |
| tick_dig with explicit completed post-state | loot_pickup | dig_completed |
| interrupt_dig | button_click | dig_interrupted |
| set_clan_selection | button_click | clan_selection_changed |
| record_arena_result | loot_pickup | arena_result_recorded |
| Chest with positive applied gold/diamonds or applied item dictionaries | chest_open | rewards_applied |

Failed or malformed success flags return exactly `{should_play: false, cue_id: "", reason: "command_failed"}`. Unchanged/replayed commands and unsupported commands remain silent. All dictionaries contain only newly allocated scalar fields; inputs are not retained or mutated.

### Completion-context limitation (requires coordinator acknowledgment)

Raw `tick_dig` replies expose only `{ok, reason, revision}` for both progress and completion. A pure function cannot distinguish these outcomes. The bridge therefore fails closed with `completion_context_required` if `result.dig` is absent. A caller can pass a detached local presentation envelope without changing the controller or wire/save contracts:

```gdscript
var result := controller.dispatch_command(command)
var audio_result := result.duplicate(true)
audio_result["dig"] = controller.get_state_summary()["dig"]
var cue := ThsAudioEventBridge.resolve_cue_for_command(command, audio_result)
ThsAudioEventBridge.dispatch_sfx(get_node_or_null("/root/ThsAudioService"), cue)
```

Only applied completed ticks play; partial ticks and unchanged completion replays remain silent. An interactive clarification was attempted but the question tool reported this run is non-interactive. This optional local context assumption is explicitly reported rather than silently claiming raw replies contain completion data. No producer contract or sibling-owned file was modified.

## Validation executed

- Isolated targeted suite: `XDG_DATA_HOME=/tmp/opencode/T075-target/data XDG_CONFIG_HOME=/tmp/opencode/T075-target/cfg godot --headless --path . res://tests/ThsAudioEventBridgeTests.tscn` → exit 0, **117 checks, 0 failures**, no script/parse diagnostics. Log: `/tmp/opencode/T075-target/target.log`.
- Cases cover all ten command mappings with happy/failure/unchanged paths, immutable inputs/fresh outputs, real AudioService acceptance of every mapped cue, real runtime dig progress/completion/replay, partial/empty/malformed chest receipts, null/wrong audio object safety, invalid cues, alias helper, and real `/root/ThsAudioService` logical dispatch.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T075-tests` → exit 0, **46 passed, 0 failed**. Summary: `/tmp/opencode/T075-full-gate.log`.
- Grep of full and targeted logs → **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- `git diff --check` → exit 0.
- Save and protocol constants remain 8, asserted by targeted suite.

### Existing full-suite diagnostics (not hidden)

The passing strict gate still logs expected negative-fixture errors for corrupt JSON, invalid catalog rows, ambiguous IDs, and missing shop items; corrupt-save/fallback and invalid snapshot warnings; missing-HUD warnings; seven ObjectDB leak warnings; one four-resource shutdown error; and TypedArray rejection diagnostics in `ThsSaveCompatibilityTests`. Logs are retained under `/tmp/opencode/T075-tests`. Targeted bridge suite has none of these warnings/errors. These unrelated diagnostics were not changed in this scope.

## Review / risks / handoff

- WARN pending coordinator acknowledgment of optional `result.dig` presentation context; raw controller replies alone cannot satisfy completion detection.
- Cue selection is an explicit presentation fallback policy, not a claim that new licensed equip/shield/dig audio exists. No audible asset validation claimed.
- No UI is wired by this task. Coordinator registers `ThsAudioEventBridgeTests` after T074; existing 46-pass runner intentionally unchanged.
- Avoid duplicate chest playback: WorldChest already emits `GameEvent.chest_opened`, automatically bound by the audio autoload. Do not dispatch a second receipt cue for the same opening without choosing a single integration path in an authorized follow-up.
- Stateless resolution is not an idempotency store: callers must not redispatch the same `applied` reply twice. Controller `unchanged` outcomes are suppressed.
- Pre-existing deleted `.import` files and untracked UID/other-worker artifacts were left untouched and excluded from the commit.

Next stage: coordinator review/acknowledgment of the completion envelope, followed by harness registration and UI wiring in separately authorized scope.
