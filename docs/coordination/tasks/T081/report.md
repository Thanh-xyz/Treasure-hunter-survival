# T081 — TypedArray poison cleanup and live-session integration

## Scope, workflow and review

- Worker: worker9 / ths_meta_qa; implement mode on `worker/meta/base`.
- Approval: user-supplied T081 Task Contract (no on-disk `brief.md` supplied).
- SCOUT: read worker contract, coordination rules, role/port skill, both test suites, GameState dispatch, audio service/bridge, appearance bridge, runtime summary and unified gate. Existing unrelated untracked task directories and `.uid` files were left untouched.
- BRAINSTORM / PLAN: retain recursive child mutation before root replacement; select compatible poison using the array's declared builtin type; add a separate real-facade integration group rather than mock a runtime or manually dispatch audio. This is within the user's explicit implementation approval.
- IMPLEMENT / TEST / REVIEW: changed only the two authorized test scripts; executed all required gates; self-reviewed diff for scope, mutation strength, signal teardown and v8 invariance. Independent coordinator review remains next; no push/PR requested or performed.

## Changes

### Save compatibility helper

`_poison` now checks `is_typed()` / `get_typed_builtin()` and appends compatible String, StringName, int, float, bool, Dictionary, Array or nullable Object poison. Untyped arrays still receive a sentinel Dictionary. Other builtin element types are recursively visited and cleared without an incompatible insertion. No exceptions/errors are suppressed. Nested containers are still mutated **before** root clearing, preserving shallow-alias detection.

Added nine helper fixtures covering empty/nonempty typed arrays, typed Node nullability, untyped arrays, preserved element contracts and a retained nested alias. Existing API sweeps, save/load round trips, full payload comparisons and mutation assertions remain intact.

### M22: full-chain live session

`_t081_live_session_chain` uses the real `GameState` and `/root/ThsAudioService` autoload. Six applied commands equip a catalog gear card with explicit synthetic rolls, equip a catalog hair skin, activate guard, start dig, tick partial dig, then complete dig with a deterministic seed.

At every applied transition the group verifies one revision and summary signal, exact effective HP/attack/speed without healing, guard timer and unpublished-power provenance, logical audio history versus actual audio signals, and the complete v8 save/profile payload (only `saved_at` excluded). Equipped appearance feeds the real render-plan bridge and nonempty texture verification. Expected audio is `upgrade, upgrade, upgrade, attack, loot_pickup`; partial tick is silent. Repeated appearance, post-completion tick and invalid command leave state/revisions/signals/audio unchanged. Dig completion grants no invented rewards. Connections are removed, logical history cleared, playback restored and transient runtime reset.

An initial integration run exposed an incorrect test expectation comparing a raw catalog-ID plan to a runtime-normalized-ID plan (five appearance assertions failed). Corrected the test to assert source hair identity separately and compare the live normalized loadout to the bridge. No production change was needed. Final standalone and unified runs pass.

## Executed evidence

- Godot: `4.6.stable.official.89cea1439`.
- Standalone save scene: isolated `XDG_DATA_HOME=/tmp/opencode/T081/save/data`, `XDG_CONFIG_HOME=/tmp/opencode/T081/save/config`; `godot --headless --path . tests/ThsSaveCompatibilityTests.tscn` -> exit 0, **8.90 seconds**, **290 public APIs, 726 round-trips, 469923 assertions, 0 failures**. `/tmp/opencode/T081/save.log`, `/tmp/opencode/T081/save/time.txt`.
- Standalone integration scene: isolated `/tmp/opencode/T081/meta/{data,config}`; `godot --headless --path . tests/ThsMetaIntegrationTests.tscn` -> exit 0, **22 groups, 533 mutation cases, 14042 assertions, 0 failures**, M22 PASS. `/tmp/opencode/T081/meta.log`.
- Both standalone logs: **0 `TypedArray`, 0 `SCRIPT ERROR:`, 0 `Parse Error:`** matches.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T081/gate` -> **exit 0; 49 passed, 0 failed**; data validator PASS. Console `/tmp/opencode/T081/gate-output.log`; individual logs in requested gate directory.
- Recursive scan of retained gate logs: **0 `TypedArray`, 0 `SCRIPT ERROR:`, 0 `Parse Error:`** matches. Unified save/integration counters equal standalone counters.
- `git diff --check` -> exit 0. Only the four authorized paths are included in the task commit, using the exact requested message.

## Known diagnostics and limits

No claim of universally error-free engine output: negative fixtures intentionally log malformed JSON, ambiguous/missing/invalid catalog data and missing shop-item errors; save rejection/backup recovery and HUD fallback warnings remain. Seven suites log ObjectDB shutdown leaks (`AudioServiceTests`, `BossTests`, `CombatTests`, `InventoryTransactionTests`, `LegacySystemTests`, `SurvivalTests`, `ThsLogicTests`); the gate also reports one four-resources-still-in-use shutdown error. These are outside the authorized fix; full logs are retained, not filtered or suppressed. Neither modified suite emits a TypedArray/script/parse diagnostic.

This is headless logical SFX and texture-path verification, not audible playback, a rendered screenshot, socket/LAN testing or a new save contract. No source balance, production system, SAVE_VERSION, PROTOCOL_VERSION or harness change was made. Unsupported exotic typed-array builtins use recursive mutation plus clearing rather than sentinel insertion.

## Next stage

Coordinator independently reviews the four-file commit and integrates it through the normal branch workflow.
