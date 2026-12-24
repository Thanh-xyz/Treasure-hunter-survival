# T004 — Startup loading layout

## Scope and approval

Implemented on `worker/art/base` under the explicit T004 approval of T001's measured logo, track and status changes. Stages: SCOUT (T001 audit and live capture), BRAINSTORM/PLAN (T001 ranked recommendations), HUMAN APPROVAL (T004 brief), IMPLEMENT (startup presentation only), TEST and REVIEW (evidence below). No gameplay, save, LAN protocol, login geometry or new asset bindings changed.

## Changes

- Loading-only logo scale 2.2 → 2.78, top 120 → 110. For the existing 224×128 sprite's alpha bounds `(10,11,210,114)`, visible bounds become approximately `(76,141)–(632,427)`; T001 measured `(76,140)–(633,425)`. Login keeps scale 2.2 and its previous position.
- Track at `(123,1402)`, **474×12** with square dark border and pale inset fill `(2,2)`, maximum **470×8**. Removed simulated timed fill: completed local UI construction yields full progress, followed by the existing 1.2-second title dwell.
- Separate centered phase and task lines: rectangles `(40,1420,640,30)` and `(24,1457,672,30)`, centers y=1435 and y=1472. Text reports local work, not a fabricated manifest download or reference percentage. Long task text clips with ellipsis.
- Removed the unsupported tip overlay from local startup. A 72-logical-pixel minimum bottom reservation is retained without painting system navigation; Android's reported bottom inset increases it when larger. At default geometry the task ends at 1487, 41 px before the reserved area.
- Reuses existing textures and procedural controls; no asset/provenance additions. The blue reference illustration remains unidentified, so the existing seasonal background is deliberately unchanged and **global visual parity is not claimed**.

## Live device

`./tools/adb_inspect.sh status`: `ADB_STATUS=online`, Samsung `SM_A047F`, **720×1600**, reference Unity activity focused.

`./tools/adb_inspect.sh capture t004_live`: `docs/original-captures/live/t004_live_20261223-144829.png`. Viewed successfully: **Login screen, Asia8**, not Village/HUD. No credential submission, account creation or quick-login action was performed; reaching gameplay is not established. Raw live captures are excluded from the commit.

## Validation and limitations

- The requested headless render was attempted. Godot's dummy renderer cannot return a viewport image (`Parameter "t" is null`); initial runs also exposed a cold global-class/import cache. These failed attempts are retained in `render-headless.log` and `render.log`, not presented as successful evidence.
- Cache recovery uses a headless editor import, without modifying tracked project configuration. Software OpenGL via Xvfb is used for actual image output with isolated XDG storage.
- `verify_startup.gd` checks track location/size, empty/half/full inset fill containment, phase/task spacing, bottom reserve, unchanged login logo and half-size design scaling.
- `render_loading.gd` captures a fixed completed-local-work state without starting the auto-dismiss timer, ensuring reproducibility independent of scene initialization speed. Reference stays the T001 startup frame, not the newly reached login frame.

### Final outcomes

- Xvfb software-rendered `render_loading.gd`: **exit 0**, `startup-loading.png` **720×1600**, visually inspected. Only driver warnings: XCreateIC could not create `wd.xic`, V-Sync switching unsupported. No script/resource errors in `render-fixed.log`.
- `./tools/adb_inspect.sh compare docs/original-captures/live/wave1_live_20261223-143408.png docs/coordination/tasks/T004/startup-loading.png docs/reports/visual-diffs/T004_startup_gate.png`: **exit 0**, **1456×1636** comparison. Logo and track now meet measured geometry; background and font remain visibly different. Local full-progress and reference partial-download states are deliberately not presented as matching work states.
- Final isolated headless `verify_startup.gd`: **exit 0**, all assertions passed, no warnings/errors (`geometry.log`).
- `./tools/run_all_tests.sh`: **exit 0**, **16 passed, 0 failed** (data validator + 15 Godot suites), full unified output in `tests.log`. The gate suppresses passing-suite internals, so no claim is made that every suite is warning-free.
- `git diff --check`: passed. Self-review confirms only loading presentation and evidence changed; `_add_title_logo`'s default preserves menu geometry, local/LAN signals and save/network contracts unchanged. Real Android inset variation is not exercised by desktop geometry assertions.

Next: use the fresh Login capture for a separately approved login-art task; obtain an authorized already-in-game session before evaluating HUD. Identify the blue loading background from licensed assets before attempting full-frame parity. No push or PR requested/performed.
