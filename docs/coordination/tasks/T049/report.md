# T049 — Save Compatibility & Integration Sweep Gaps

## Outcome

Added T049 assertions to the two existing suites while retaining their previous test groups and behavior. Coverage now includes gear card/bounds/copy/JSON behavior; leaderboards, titles, quests, rank entries and quest evaluation; runtime snapshot JSON import and client fail-closed behavior; sprite rarity/presentation/path verification; gear-to-sprite presentation; and end-to-end runtime commands across appearance, companions, quest progression, clan selection and Arena rejection rollback.

No production/runtime data, save schema, LAN protocol, or test harness files were changed. `SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8` are asserted.

## Validation evidence

- `XDG_DATA_HOME=/tmp/opencode/T049/data-final XDG_CONFIG_HOME=/tmp/opencode/T049/config-final godot --headless --path . res://tests/ThsSaveCompatibilityTests.tscn` — exit 0; 245 public APIs, 709 round-trips, 675956 assertions, 0 failures.
- Same isolated Godot invocation for `res://tests/ThsMetaIntegrationTests.tscn` — exit 0; 12 groups, 514 mutation cases, 13594 assertions, 0 failures.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T049/gate-final` — exit 0; 37 passed, 0 failed.
- Scan of `/tmp/opencode/T049/gate-final` for `SCRIPT ERROR:` and `Parse Error:` — 0 matches.
- `git diff --check` — exit 0.

## Scope and risks

Only the two authorized test scripts and the T049 report/result artifacts are in the task change. Existing unrelated untracked UID/task files were left untouched. Runtime coverage verifies trusted pure-controller behavior, not LAN transport or persistence of transient state.

## Next step

Coordinator may review and integrate the committed test-only change.
