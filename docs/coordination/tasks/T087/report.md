# T087 — Save and integration sweeps

## Scope and workflow

SCOUT: Read worker contract, lane coordination rules, existing compatibility and
integration groups, both new bridges, Arena runtime transitions, LAN host bridge,
LanSession facade and envelope codec. No task directory/brief existed on disk;
the supplied task contract is the implementation approval and scope authority.

BRAINSTORM / PLAN / APPROVAL: Follow the existing fast probe approach, adding
groups rather than rewriting older groups. The user explicitly approved this
test-only implementation and commit on `worker/meta/base`.

IMPLEMENT: Only the two authorized test scripts and this task's report/result.
No runtime, data, save schema, transport protocol or runner changes.

## Coverage

- Save compatibility discovers the exact 2 ZoneBridge and 3 VikingBridge public
  APIs. Source-derived ring endpoints exercise resolution and transitions;
  Village resolution and return-to-safety are included. Viking overview, typed
  presentation cards and icon audit are checked against the underlying service.
- New sweeps reuse root-only canonical JSON helpers: a constant number of full
  payload passes, O(N) mutation traversal, no child serialization. Typed arrays
  are cleared without appending incompatible elements. Fresh calls must match
  captured output after nested mutation. Primary/backup bytes remain identical;
  one disk round-trip closes the entire new save group.
- Integration adds two groups: zone/progression and Viking/service joins, plus
  two independent LanSession nodes. Client packs `start_arena_match`, host accepts
  through its public intent handler, and client imports the active broadcast.
  Host settles a win locally and builds a checksummed protocol-v8 broadcast;
  client imports it and sees exact score **12**, wins **1**, inactive match and
  complete host-summary equality. Initial/start/settled client signals, client
  role retention, replay rejection/idempotence and output isolation are covered.
- Save/profile snapshots and SAVE_VERSION / PROTOCOL_VERSION remain v8.
  Unpublished Viking requirements and costs remain null.
  The exact win assertion uses the synchronized Arena rule: starting points 10
  plus published `points_win` 2, not a synthetic score rule.

## Validation

- Isolated direct Godot runs using `/tmp/opencode/T087/xdg/{data,cfg}`:
  - `ThsSaveCompatibilityTests`: exit 0, **8.90s**, 301 public API probes,
    727 round-trips, 470100 assertions, **0 failures**.
  - `ThsMetaIntegrationTests`: exit 0, **9.93s**, 24 groups,
    542 mutation cases, 14099 assertions, **0 failures**.
  - Both logs: **0 TypedArray**, **0 SCRIPT ERROR:**, **0 Parse Error:**.
- Direct logs/time records: `/tmp/opencode/T087/Ths*Tests.{log,time}`.
- Independent `python3 tools/validate_ths_data.py`: exit 0, 0 Errors,
  2 Warnings (tracked upstream duplicate box ID 38 and currency ID 22).
  Log: `/tmp/opencode/T087/data-validation.log`.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T087/gate`: exit 0,
  **51 passed, 0 failed**. All 51 retained logs scanned: **0 SCRIPT ERROR:**,
  **0 Parse Error:**, **0 TypedArray**. Summary:
  `/tmp/opencode/T087/gate-output.log`.
- `git diff --check`: passed before closeout.

## Review and limitations

Existing groups/helpers are unchanged except additive registration/preloads.
An automated comparison against HEAD confirmed zero changed existing function
bodies outside `_ready` (which only registers the additional groups).
This is deterministic in-process delivery, **not** an ENet/socket test. The
public LAN facade has no host-local command dispatch method; the test explicitly
uses the existing host bridge's `_controller.dispatch_command` to settle its
actual live match, never a replacement fixture or a client-trusted win request.
This deliberate test dependency is the only internal runtime seam exercised.

Known intentional diagnostics in save-corruption fixtures: `Parse JSON failed`
engine errors and SaveService corrupt-primary/backup warnings. They are not
GDScript parse errors; no new harness warning is suppressed.
Full gate also reports existing ObjectDB leak-at-exit warnings in legacy combat,
boss, survival, transaction, logic and audio suites; missing-HUD fallback warnings;
intentional duplicate-ID/discriminator fixtures; invalid-snapshot write refusal;
and corrupt-save backup recovery warnings. Logs are retained without filtering.

Next stage: coordinator review and integration; no push or PR authorized.

Authorized closeout commit message:
`test(qa): add O(N) sweeps for ZoneBridge, VikingBridge, and two-peer Arena LAN sync (T087)`.
Pre-existing untracked task directories and generated `.gd.uid` files are excluded
from staging and from this task's commit.
