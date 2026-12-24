# T077 — GameState meta-command audio dispatch

## Scope and workflow
- SCOUT: read worker contract, coordination guide, role/skill, GameState, audio bridge/service, runtime and existing tests. No on-disk T077 brief exists; the supplied user Task Contract is the implementation/commit authorization on `worker/logic/base`.
- BRAINSTORM / PLAN: reuse the stateless bridge, not UI-specific playback; gate on successful revision growth and attach only detached post-tick dig context. No new public API, balance rules, save fields or LAN contracts.
- HUMAN APPROVAL: explicit implement-mode user contract, limited to four files.
- IMPLEMENT: explicit bridge preload; deep-copy reply, attach deep-copy dig summary only for ticks, resolve and dispatch through optional `/root/ThsAudioService`. Dispatch before the existing summary signal so its listeners cannot alter completion context. Return the original runtime reply unchanged.
- TEST / REVIEW: evidence below. PR / MAIN remain coordinator-owned; no push or PR requested.

## Coverage
All original 87 assertions retained; expanded suite has 263 assertions. Tests use real AudioService logical dispatch history with playback disabled. Covers all ten mapped commands, dig progress versus completion, replay suppression, invalid-command failures, guard cooldown rejection, client rejection of all ten commands, and a successful mutation while the audio autoload path is absent. Every audio-command helper invocation checks input immutability and exact profile/full normalized save snapshot bytes. Existing quest command coverage also remains.

Arena fixture is isolated with a fresh controller before importing its trusted battle facts. An empty-slot unequip is correctly tested as `empty_or_unknown_slot`, not a successful unchanged command. No production runtime behavior was changed to accommodate test expectations.

## Serialization audit
Compared pre-task HEAD against working file: `to_dict()` and `from_dict()` function sections byte-for-byte identical.
- `to_dict` section SHA-256: `b5a1c4bd6d7fd3ded7bf688202c0922398e4ff492f8c6845b1e8fcd9eb686ca6`
- `from_dict` section SHA-256: `be92ecd47dc54809eb09d79cdca335f8f94e77e7ca1d1c71b22691207c63f0cb`
- Tests assert `SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8`; neither owning file modified.

## Validation
- Isolated target: `XDG_DATA_HOME=/tmp/opencode/T077-target/data XDG_CONFIG_HOME=/tmp/opencode/T077-target/cfg godot --headless --path . tests/ThsGameStateMetaBridgeTests.tscn` → 263 assertions, 0 failures; log `/tmp/opencode/T077-target/target.log`.
- Full strict gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T077-tests` → exit 0, **46 passed, 0 failed**; driver log `/tmp/opencode/T077-full-gate.log`.
- Scanned 47 target/full-suite logs: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**. Target log contains no warnings/errors.
- Existing full-suite diagnostics remain visible: content ambiguity/invalid-row/duplicate-ID/parallel-season/invalid-root negative fixtures; unmatched box/currency discriminators; intentional TypedArray Dictionary→String rejection; corrupt JSON/backup and invalid-save fixtures; missing HUD fallback and missing shop-item fixture. Shutdown diagnostics: ObjectDB leaks in Combat, ThsLogic, Survival, Boss, LegacySystem, InventoryTransaction and AudioService suites; four resources in use in InventoryTransaction. No diagnostic was suppressed or treated as a new audio failure.
- `git diff --check`: exit 0 before report creation; rechecked at closeout.

## Handoff and risks
- Existing `GameState.dispatch_meta_command(command: Dictionary) -> Dictionary` now dispatches mapped logical SFX once per successful revision increase. UI callers must not duplicate these cues. No new public methods/signals.
- `tick_dig` gets local completion context; returned reply, serialized profile and LAN contracts are unchanged.
- Logical cue dispatch tested only; licensed audible streams and visual UI not in scope.
- Pre-existing unrelated deleted import sidecars and untracked files were left untouched and excluded from the task commit.
