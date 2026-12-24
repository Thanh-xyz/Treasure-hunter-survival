# T029 — Legacy-suite script diagnostic remediation

## Outcome and root cause

**PASS, with no test/runtime source changes needed.** All four requested scenes
now exit 0 with **0 `SCRIPT ERROR` and 0 `Parse Error`**, retaining their original
assertions. The reproduced T027 diagnostics were cascading failures from a stale
Godot global-class cache, **not an independent fixture lifecycle defect**.
Normal editor import resolved the root cause; adding null guards, skipping UI
fixtures, or suppressing diagnostics would have hidden the actual problem.

Stage evidence: SCOUT reproduced and inspected all diagnostic lines; PLAN chose
normal import/retest rather than changing protected UI sources; IMPLEMENT was
limited to local generated cache recovery; TEST and self-REVIEW checked logs,
scope, and unchanged v8 contracts. The supplied T029 contract authorizes this
remediation and commit. No UI source or runner changes were made.

Environment: branch `worker/meta/base`, Godot
`4.6.stable.official.89cea1439`. Each process used a fresh directory beneath
`/tmp/opencode/T029/` for both XDG data and config, never real player saves.

## Individual before/after evidence

| Scene | Before exit / SCRIPT ERROR / Parse Error | After exit / SCRIPT ERROR / Parse Error |
| --- | --- | --- |
| `tests/OverworldTests.tscn` | 0 / 81 / 5 | **0 / 0 / 0** |
| `tests/SurvivalTests.tscn` | 0 / 9 / 5 | **0 / 0 / 0** |
| `tests/LegacySystemTests.tscn` | 0 / 9 / 5 | **0 / 0 / 0** |
| `tests/AppearanceTests.tscn` | 0 / 9 / 5 | **0 / 0 / 0** |

`Parse Error` counts overlap `SCRIPT ERROR` counts. Full stdout/stderr is retained
in this directory as `before-<Suite>.log` and `after-<Suite>.log`.

Every initial script diagnostic was inspected. Shared root diagnostics:
`game_menu.gd:10,351` cannot resolve `ThsMetaPanel`, producing five parse errors;
dependent scripts fail compilation. Cascades include nonexistent `new` and
`hero_portrait` calls in the menu/inventory/appearance paths. Overworld additionally
reports dependent Main/HUD compilation failures, nil `max_value` and repeated nil
`visible` accesses because HUD initialization aborted. All disappear after import,
without changing those runtime paths or test expectations.

Reproduction/remediation commands (each `root` is a fresh `mktemp -d` directory):

```bash
root=$(mktemp -d /tmp/opencode/T029/run-XXXX)
XDG_DATA_HOME="$root/data" XDG_CONFIG_HOME="$root/config" \
  godot --headless --path . tests/OverworldTests.tscn
# Repeat individually for SurvivalTests, LegacySystemTests, AppearanceTests.

root=$(mktemp -d /tmp/opencode/T029/import-XXXX)
XDG_DATA_HOME="$root/data" XDG_CONFIG_HOME="$root/config" \
  godot --headless --editor --path . --import
# Import: exit 0; then repeat all four individual commands with fresh XDG roots.
```

The import updates ignored `.godot` metadata. Newly generated untracked UID
sidecars were removed afterwards; all pre-existing untracked files were preserved.
The cache itself is intentionally not committed. A checkout with stale/unbuilt
class metadata must perform the normal editor import before running scenes;
this report does **not** claim a source-level fix for arbitrary stale caches.

## Additional gates and disclosed diagnostics

- `./tools/run_all_tests.sh`: **exit 0, 28 passed / 0 failed**.
  Full output: `/tmp/opencode/T029/all-tests.log`.
- `git diff --check`: **exit 0**.
- `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` verified unchanged; no save,
  networking, data, project, protected UI, runner, or coordination-board edits.
- Survival and LegacySystem each intentionally emit **three**
  `ERROR: Parse JSON failed ... Expected key` messages from malformed save fixtures.
  These are JSON data errors, **not** GDScript `Parse Error` or `SCRIPT ERROR`.
  Existing corrupt-backup and invalid-snapshot warnings remain expected.
- Existing missing-HUD fallback warnings remain in all four suites. Survival and
  LegacySystem also report ObjectDB instances leaked at exit. After import the
  individual Overworld/Appearance runs do not report CanvasItem/ObjectDB leaks.
  These warnings are not claimed fixed by this task.

## Review and handoff

Only this report and captured evidence are committed. No speculative fixture
rewrite was made: unmodified harnesses already pass once their UI dependency can
compile. T025 retains ownership of explicit UI dependency hardening, and T028
retains ownership of fail-on-script-error runner hardening. Both remain useful
to prevent recurrence/false greens; neither was silently implemented here.

Next stage: coordinator review of evidence and integration of the documentation
commit alongside the separately owned dependency/runner fixes.
