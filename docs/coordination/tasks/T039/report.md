# T039 — All-service integration regression gate

## Scope and stages
- Branch/worktree: `worker/meta/base`, `treasure-hunter/meta`; implementation and commit authorized by T039.
- SCOUT: read worker contract, coordination guide, role/port skill, existing integration scene/test, all nine added service APIs and test runner. Baseline executed: **6 groups, 139 mutation cases, 3,708 assertions, 0 failures**.
- BRAINSTORM/PLAN: retain the six original group bodies verbatim; append four groups using existing recursive mutation probes plus dedicated typed-audio-history probes. No runtime, balance, save, network or runner changes. T039 supplies approval for this bounded test expansion.
- IMPLEMENT: M07 checks simultaneous service/DB instantiation, unique class registration, 3,752 complete card records against DB/source, every 84 mount/124 pet source bound and card membership, all 30 ingredient memberships/lookups, all nine square blocks and economy/DB parity. M08 probes merged-service catalogs and nested outputs. M09 exercises role normalization through actual LAN registration against Clan/Arena, exact resulting state/debits, retry receipts and input/output isolation. M10 checks the real audio autoload, every logical event mapping, signal/history/channel isolation, unknown-event handling and real GameEvent bridge. Final v8 save/protocol pin remains asserted.
- TEST/SELF-REVIEW: all six original integration group bodies verified unchanged by comparison with HEAD. No gameplay APIs or persisted fields added. Next stage: coordinator review/integration; no push or PR performed.

## Executed evidence
Godot: `4.6.stable.official.89cea1439`.

| Check | Result | Log |
| --- | --- | --- |
| Baseline isolated integration scene | Exit 0; 3,708 assertions, 0 failures | `/tmp/opencode/T039/baseline.log` |
| `godot --headless --path . --editor --import --quit` with isolated XDG | Exit 0; refreshed stale merged-class cache | `/tmp/opencode/T039/import.log` |
| `XDG_DATA_HOME=/tmp/opencode/T039/xdg-data XDG_CONFIG_HOME=/tmp/opencode/T039/xdg-config godot --headless --path . res://tests/ThsMetaIntegrationTests.tscn` | **Exit 0; 10 groups, 514 mutation cases, 13,530 assertions, 0 failures; 0 SCRIPT ERROR, 0 Parse Error** | `/tmp/opencode/T039/integration.log` |
| `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T039/all-tests` | **Exit 0; 32 passed, 0 failed**; every suite log scanned: 0 SCRIPT ERROR, 0 Parse Error | `/tmp/opencode/T039/all-tests-summary.log`, individual logs in `/tmp/opencode/T039/all-tests/` |
| Validator (within unified gate) | **0 Errors, 2 Warnings**; tracked source duplicate box ID 38 and currency ID 22 retained | `/tmp/opencode/T039/all-tests/validate_ths_data.log` |
| `git diff --check` | Exit 0, no output | Executed after implementation and before commit |

Net coverage: **+4 groups, +375 mutation cases, +9,822 assertions**. `tools/run_all_tests.sh` unchanged.

## Warnings and limits
- Final integration run has no warnings/errors. Full gate retains other suites' existing negative-fixture diagnostics: corrupt JSON/save fallback and invalid-save rejection, ambiguous/malformed catalog rows, missing shop item; HUD-not-found warnings, ObjectDB leak warnings (AudioService, Boss, Combat, InventoryTransaction, LegacySystem, Survival, ThsLogic), and InventoryTransaction's four resources still in use at exit. These are not hidden or asserted fixed here.
- Initial expanded run identified a stale global-class cache and mismatched synthetic request IDs in the new comparison. Import refresh and aligning fixture IDs resolved both; final checks above are reruns, not the initial failed attempt.
- Import reports recreated UID sidecars. Existing untracked T003/T027 files and UID files were not staged; generated UID/cache artifacts are excluded from this scoped commit. No tracked forbidden path changed.
- Logical audio only: playback disabled during probes and restored afterward; no licensed audio asset or audible playback claim. No sockets, actual multiplayer transport, persistence or reward grants tested. This is cross-service integration coverage, not exhaustive new unit coverage of every API.
- Handoff: existing scene path remains `res://tests/ThsMetaIntegrationTests.tscn`; no new runtime contracts. Unpublished/provisional data semantics remain intact.
