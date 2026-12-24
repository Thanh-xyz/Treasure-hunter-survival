# T026 — Global audio integration

## Scope and stage evidence
- SCOUT: inspected worker contract, role/skill, coordination rules, project autoloads, AudioService, GameEvent, audio tests, and unified runner. Coordinator task authorizes the shared project change and commit on `worker/logic/base`.
- BRAINSTORM / PLAN / APPROVAL: use root-node identity rather than a name-only check; reuse existing event mappings and disconnection lifecycle. Approved scope is T026; no balance, save, protocol, or gameplay changes.
- IMPLEMENT: added `ThsAudioService` after the 14 existing autoloads; retained `class_name AudioService` and `config/name="emberfield"`. `_ready()` binds only the actual root singleton to an existing GameEvent. Standalone instances never auto-bind, even when given the singleton name. Missing audio assets retain silent logical dispatch with playback enabled.
- TEST / REVIEW: reviewed the scoped diff; no additional public methods, signals, or persisted fields. No visual claim or PR/push.

## Validation
- `./tools/run_all_tests.sh`: exit 0; **27 passed, 0 failed** (`test-output.log`).
- Isolated headless `AudioServiceTests.tscn`: exit 0; **91 checks, 0 failures** (`audio-output.log`). Covers singleton type/existence, two GameEvent mappings (zero/multiple arguments), standalone isolation on re-entry, missing audio assets, and save/protocol constants remaining 8.
- `git diff --check`: exit 0.
- Initial run encountered stale Godot class-cache failures (including pre-existing integration-test class resolution); stopped the hung processes. An isolated editor import refreshed class discovery but hit its 120-second timeout during asset scanning. Subsequent audio and full-suite runs above passed. No source fixes outside scope were needed.
- Known harness warning: isolated audio suite reports `ObjectDB instances leaked at exit`; no script errors or audio load errors. Existing physical-player test cleanup queues a node for deletion; this task does not claim leak remediation.

## Handoff and remaining risks
- `/root/ThsAudioService` is the global `AudioService` instance, auto-bound to supported `GameEvent` signals. Do not add a second presentation-layer hook for the same event.
- Existing APIs remain unchanged: `register_sound`, `dispatch_event`, `play_sound`, channel controls, `sound_dispatched(event: Dictionary)`, and defensive `get_dispatch_history()`.
- Standalone `AudioService.new()` remains opt-in through `connect_game_events(source)`.
- Production sound paths are still empty pending licensed audio assignment; logical dispatch is tested, audible production assets are not supplied here.
- Pre-existing unrelated deleted `.import` files and untracked task/UID files were left out of the commit. Next stage: coordinator review/integration.
