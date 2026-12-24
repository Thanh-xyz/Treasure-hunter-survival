# T033 — GemPanel script resolution fix

## Scope and stage
- Worker 8, `worker/logic/base`; implementation authorized by the T033 task contract.
- SCOUT → options/PLAN → approved IMPLEMENT → TEST → self-REVIEW complete; coordinator review/integration next. No push or PR.

## Root cause and minimal fix
`GemPanel.tscn` declared the correct script path, but also supplied script UID
`uid://cq2j144uiiqqn`. The existing Godot UID cache still contained the obsolete
`res://sense/ui/augment/augment_panel.gd` reference. Loading this scene resolved
the UID to that missing script rather than using its correct explicit path.
The resulting unscripted PanelContainer then failed assignment to `GemPanel`.

Removed only the external script resource's UID hint, retaining its explicit
`res://sense/ui/gems/gem_panel.gd` path and resource ID. This avoids stale UID
resolution without deleting/rebuilding caches, inventing a replacement AugmentPanel,
or changing the test gate. Preferred over changing script identity or gameplay code.
The script's `.uid` file, scene UID, inventory callers, all socket rules and both
`GemPanel.apply_panel_chrome()` / `apply_slot_chrome()` remain unchanged.
No new public API, signal, data contract, layout or visual styling.

## Executed evidence
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T033-before`: exit **1**, **25 passed, 5 failed**. Across the 30 checks: **1 `SCRIPT ERROR:`**, **5 `Parse Error:`**.
- Affected logs: `ThsLogicTests`, `OverworldTests`, `SurvivalTests`, `LegacySystemTests`, `AppearanceTests`; each reported `GemPanel.tscn:24` referencing missing `augment_panel.gd`. `LegacySystemTests.log:18` additionally reported the PanelContainer/GemPanel assignment error.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T033-after`: exit **0**, **30 passed, 0 failed**; retained logs contain **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**.
- Existing `LegacySystemTests` instantiate typed GemPanel, call `setup`, verify combat-lock default, socket into slot 2, fuse six stones, unsocket, and verify GameEvent emissions. These now execute successfully; no new test file was needed or authorized.
- `git diff --check`: exit **0**.
- Verified unchanged `sense/globals/save_service.gd:12`: `SAVE_VERSION := 8`; `sense/network/lan_session.gd:12`: `PROTOCOL_VERSION := 8`.

## Review and residual diagnostics
Self-review confirms the runtime diff is one resource-declaration line only. No
gameplay or visual change; deterministic visual comparison is not applicable to
this script-resolution repair. Existing fixture diagnostics remain: ambiguous or
invalid catalog IDs, missing shop fixture item, corrupt-save JSON/backup and invalid
snapshot warnings. Logs also retain HUD fallback warnings, six ObjectDB leak warnings
and one four-resources-in-use exit diagnostic. These do not match script/parse
errors and were not hidden or suppressed. No claim of warning-free execution.

The worktree already contained unrelated deleted `.import` files and untracked UID/
coordination files before implementation; they are untouched and excluded from this
task's commit. No cache files were edited. Coordinator should preserve the explicit
script-path reference if a later editor save reintroduces the stale UID hint.
