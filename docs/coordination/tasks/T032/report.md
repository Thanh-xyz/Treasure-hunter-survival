# T032 — Fail-closed headless test runner

## Result: BLOCKED on the mandatory project gate

Runner hardening is implemented, but **29 passed / 0 failed cannot be confirmed**
without changes outside this task's allowed paths. Both actual runs now correctly
return **exit 1, 24 passed / 5 failed**, rather than falsely accepting Godot's
zero exit statuses. No diagnostics were suppressed or assertions bypassed.

## Changes and contract

- A missing `.godot/global_script_class_cache.cfg` triggers one isolated
  `godot --headless --path "$DIR" --import --quit` before suites. Bootstrap
  nonzero exit, script diagnostics, or failure to create the cache abort the run.
- Suite success now also requires absence of `SCRIPT ERROR:` and `Parse Error:`.
  Expected `Parse JSON failed` fixtures remain accepted.
- `./tools/run_all_tests.sh --keep-logs <dir>` retains validator, individual suite,
  and (when needed) `bootstrap.log` output. Relative paths resolve against the
  caller's directory. Reusing a directory overwrites same-named logs; use a fresh
  CI directory per run. Without the flag, temporary logs are deleted on exit.
  XDG data/config remain temporary and cleaned even when logs are retained.
- No gameplay, save-v8, protocol-v8, test, or protected coordination files changed.

## Executed validation

Environment: `worker/logic/base`, Godot `4.6.stable.official.89cea1439`.

| Command / check | Actual result |
| --- | --- |
| `bash -n tools/run_all_tests.sh` | exit 0 |
| `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T032/full-logs` | exit 1; **24 passed, 5 failed** |
| `./tools/run_all_tests.sh` | exit 1; **24 passed, 5 failed** |
| Scan retained suite logs | **1 `SCRIPT ERROR:`, 5 `Parse Error:`** |
| `git diff --check` | exit 0 |

Full output: `/tmp/opencode/T032/all-tests.log` and
`/tmp/opencode/T032/default-run.log`; full individual logs:
`/tmp/opencode/T032/full-logs/`.

Failing suites: ThsLogicTests, OverworldTests, SurvivalTests, LegacySystemTests,
AppearanceTests. Each reports:

```text
ERROR: res://sense/ui/gems/GemPanel.tscn:24 - Parse Error: [ext_resource] referenced non-existent resource at: res://sense/ui/augment/augment_panel.gd.
```

LegacySystemTests additionally reports:

```text
SCRIPT ERROR: Trying to assign value of type 'PanelContainer' to a variable of type 'gem_panel.gd'.
```

Expected malformed-JSON fixtures and existing ObjectDB/RID/resource-leak warnings
remain visible, not fixed here. The real checkout already had a class cache, so
real-suite runs skipped bootstrap as specified; bootstrap behavior was validated
using a disposable mock project, not by deleting project cache or editing scenes.

Disposable regression checks in
`/tmp/opencode/T032/runner-regression-ef547wvc/` passed: bootstrap once when cache
is absent; skip when present; isolated XDG cleanup; retained logs; accept expected
JSON errors; reject runtime/parse diagnostics despite exit 0; reject `FAIL:`,
`tests failed`, and nonzero suite status; reject bootstrap nonzero/script/parse
errors; reject missing/empty log arguments and unknown flags (exit 2). Mock clean
runs returned 29/0; they are **not** claimed as real project gate passes.

## Workflow, scope, and handoff

SCOUT read worker rules, runner, and T029 evidence (T027 report not present in
this worktree). The supplied T032 contract approved the scoped implementation
plan: bootstrap, exact diagnostic rejection, retained logs, then tests/review.
IMPLEMENT and TEST completed; self-REVIEW confirmed only authorized changes.
Pre-existing deleted `.import` files and untracked UID/task artifacts were left
untouched and excluded from the task commit. No push or PR performed.

Next: coordinator routes the missing GemPanel dependency repair to its owning
worker, then reruns this hardened gate. Do not weaken the predicate to obtain a
green result. Formal integration remains blocked until the actual 29/0 gate passes.
