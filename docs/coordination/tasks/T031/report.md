# T031 — Save v8 compatibility / non-interference

## Scope and stage evidence

- Worker: `worker9` / `ths_meta_qa`; branch: `worker/meta/base`.
- Task contract supplied in the coordinator message authorizes implementation and commit of the two test files and this report. No on-disk T031 brief was present.
- SCOUT: read worker contract, role, system-port skill, coordination rules, SaveService snapshot/load/backup implementation, existing save fixtures and THS/audio integration tests; inspected all twelve requested service API surfaces and the unified runner.
- PLAN/approval: implement the dedicated additive regression scene specified by T031; no runtime, schema, protocol, data, architecture or runner changes. The task contract is the explicit implementation approval.
- IMPLEMENT → TEST → self-REVIEW complete. Independent coordinator review/integration remains next; no push or PR.

## Implementation

- `tests/ThsSaveCompatibilityTests.tscn`
- `tests/ths_save_compatibility_tests.gd`

The suite uses a stub player and `user://saves/ths_compatibility_t031.json`. It starts from the existing equipment/quest migration fixture, settles migration and companion defaults once, then captures a full v8 baseline. The fixture includes a socketed equipped weapon, bag contents, currencies, quests, pets, an active mount, and migration history.

Every declared non-private method on all twelve requested scripts is discovered by script reflection and invoked. Typed empty/boundary arguments exercise rejection/no-op paths and default arguments. Additional success probes cover source-backed lookups, Viking roster, Clan recovery, Final War capture, Arena division with validated rules, successful LAN authority planning/replay, every mapped audio event, and a real GameEvent → audio autoload signal. Functional/balance coverage remains the responsibility of the existing subsystem suites; this suite checks persistence non-interference.

For each invocation, complete save/reset/load cycles run both before and after. Assertions pin versions to 8, pin the exact top-level save keys, compare the entire canonical JSON payload plus inventory/equipment/socket, quest, profile/companion and journal subtrees, and verify primary/backup bytes do not change during service calls. Reset sentinels prevent no-op loads from passing. Each save verifies exact previous-good backup rotation and no leftover `.tmp`. Only `saved_at` is excluded from payload equivalence; its key and numeric type remain checked. JSON number normalization handles Godot's parsed float versus live integer representation without dropping any payload fields.

Corruption cases: truncated JSON, future version 9, and mistyped inventory gold. Each is rejected without a backup without changing live data or the primary bytes, then recovers the exact v8 payload from `.bak` while the audio autoload dispatches events. Repair saves preserve the good backup byte-for-byte and round-trip again.

### Executed API coverage

| Script | Public methods swept |
| --- | ---: |
| ThsContentDatabase (all loaders, including Wave 2) | 63 |
| ThsVikingService | 5 |
| ThsClanService | 22 |
| ThsFinalWarService | 10 |
| ThsArenaService | 12 |
| ThsEventsVipService | 17 |
| ThsCollectionsArtifactsService | 14 |
| ThsCombatDropService | 18 |
| ThsCompanionsService | 8 |
| ThsEconomyBoxesService | 20 |
| ThsLanMetaAuthority | 5 |
| ThsAudioService / audio_service.gd | 13 |
| **Total** | **207** |

## Validation (Godot 4.6.stable.official.89cea1439)

Dedicated command (exit **0**):

```sh
mkdir -p /tmp/opencode/t031/data /tmp/opencode/t031/cfg
XDG_DATA_HOME=/tmp/opencode/t031/data XDG_CONFIG_HOME=/tmp/opencode/t031/cfg \
  godot --headless --path . res://tests/ThsSaveCompatibilityTests.tscn
```

Exact summary: `ThsSaveCompatibilityTests: 207 public APIs, 473 round-trips, 25202 assertions, 0 failures`.

- Dedicated log: `/tmp/opencode/t031/dedicated.log`.
- Explicit log scan: **0 `SCRIPT ERROR`, 0 `Parse Error`, 0 `FAIL:`**.
- Expected negative-test diagnostics, not suppressed: **3** `ERROR: Parse JSON failed. Error at line 0: Expected '}'` (truncated JSON rejection, backup fallback, and repair validation) and **6** SaveService corrupt-primary/trying-backup warnings. These are JSON input diagnostics, not GDScript parse/script errors.
- `./tools/run_all_tests.sh`: exit **0**, exact summary **`28 passed, 0 failed`**. Executed again after final test changes. Log: `/tmp/opencode/t031/all_tests.log`.
- `python3 tools/validate_ths_data.py`: exit **0**, **0 Errors, 2 Warnings**. Existing tracked upstream duplicate box ID 38 (rare_type 0 versus 1) and currency ID 22 (TeamBattle Kill Point versus Announcement); no data edited. Log: `/tmp/opencode/t031/validation.log`.
- `git diff --check` and staged diff check: exit **0**.

## Review / handoff / limits

- Only the three allowed files are committed. Pre-existing unrelated untracked task directories and `.uid` files are left untouched.
- No changes to SaveService, LanSession, autoload configuration, runner, or balance data; `SAVE_VERSION == 8`, `PROTOCOL_VERSION == 8` throughout.
- `tools/run_all_tests.sh` was intentionally not edited (T028/worker8 ownership). Its current **28** passing gates do **not** include this new standalone scene; coordinator/runner owner should decide subsequent registration. The dedicated scene was executed separately and passed.
- This is a single-process headless compatibility/non-interference test, not a filesystem power-loss simulation, live LAN transport test, proof of all possible API inputs, or new persistence support for transient THS state. Audio dispatch works logically with the existing missing-asset fallback; no playback fidelity claim.
- Proposed next stage: independent review and coordinator integration; retain isolated XDG storage when invoking the scene.
