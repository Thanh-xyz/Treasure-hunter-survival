# T082 — Live MobileHud overworld zone adapter

## Scope and workflow

- Worker: worker8 / ths_core_logic; branch: `worker/logic/base`.
- Task contract supplied in the request is explicit implementation and commit approval. Read the worker contract, role, system-port skill, coordination rules, HUD, bridge, existing bridge tests, and unified runner before implementation.
- SCOUT → bounded plan: register T079; reuse its pure bridge from the existing HUD coordinate path, evaluate on changed tiles each frame, resolve Dig at click time, retain the ticker/layout and all existing public methods/signals. Implementation and headless testing follow that approved scope.
- Only the five authorized paths belong to this change. Pre-existing deleted `.import` files and untracked artifacts are excluded and left untouched.

## Implementation

- Registered `ThsOverworldZoneBridgeTests` in the strict runner (49 Godot suites plus the data validator = 50 gates).
- MobileHud samples the player's existing 16 px, nearest-tile coordinate convention every frame. It calls the pure bridge only when the tile changes; world-info refreshes share that same adapter.
- The helper stores the bridge's canonical destination separately from `GameState.current_zone`. Changed, non-empty bridge banners use the existing top-center `WorldTicker` via `show_toast`; no new layout, signal, rule, or balance number is introduced.
- Dig re-samples the player at click time, submits the resolved live zone, and falls back to `village` only for an empty resolution (including missing player/out-of-world). The authoritative GameState zone is never mutated.
- Added 43 HUD assertions to the existing 441 bridge assertions: live zone/coordinates, exact banner text and tooltip, bounded visible ticker, repeated/same-ring silence, negative coordinates, nearest-tile boundaries, stale GameState zone, click-time updates, and empty/out-of-world fallback.
- `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` remain untouched.

## Validation

- Targeted isolated-XDG run: `res://tests/ThsOverworldZoneBridgeTests.tscn` → exit 0, **484 assertions, 0 failures**. Log: `/tmp/opencode/T082-target/target.log`.
- An initial development run exposed an inferred-Variant parse error in the new test's `expected` variable; an explicit String annotation fixed it. The stalled initial process was terminated; the final targeted run above is clean.
- Full mandatory gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T082-tests` → exit 0, **50 passed, 0 failed**; summary: `/tmp/opencode/T082-gate.log`.
- Scanned all 50 gate logs plus the final targeted log: **0 SCRIPT ERROR:, 0 Parse Error:**. The targeted suite has no other diagnostics.
- Existing full-gate fixture/harness diagnostics remain: 7 ObjectDB exit-leak warnings, 1 resource-in-use exit error, 8 missing-HUD fallback warnings; currency/box ambiguity errors (2/3) and discriminator warnings (1 each); duplicate-ID warning (1), invalid-row errors (3), ambiguous-ID/invalid-season/invalid-root errors (1 each); TypedArray rejection errors (2); corrupt-save JSON parse errors (15), corrupt-save fallback warnings (40), invalid-snapshot warnings (4); missing shop fixture item error (1). These are not script/parse diagnostics or failed assertions. Full detail is retained in the suite logs; none occurs in the final zone suite.
- `bash -n tools/run_all_tests.sh` → exit 0.
- `git diff --check` → exit 0 after the full gate. Scoped self-review confirmed existing HUD public APIs/signals/layout and protected files unchanged.

## Handoff contracts

- No public APIs/signals changed. Internal testable adapter `_update_overworld_zone(tile_x: int, tile_y: int) -> Dictionary` returns the unchanged bridge transition shape and updates `_last_overworld_zone_id` / displayed coordinates; only changed non-empty banners reach the ticker.
- `_refresh_overworld_zone() -> void` samples live Node2D coordinates, caches tile observations, and clears stale state when no player exists.
- `_resolve_dig_zone() -> String` refreshes at click time and returns the canonical live zone or `village` for empty resolution; `_start_dig()` dispatches the existing `{type: start_dig, zone_id: String}` contract.
- Worker7 can retain the current ticker styling, two-message cap, timeout, full-text tooltip and ellipsis policy. No layout work is required.

## Risks and next stage

- The bridge intentionally represents nominal square rings, not WorldLayout's wobbled admission rules; it remains presentation/Dig-zone resolution only, not PvP authorization.
- No Android capture or visual render was performed; this is a wiring-only change preserving the existing layout and ticker behavior. Long banners retain the existing ellipsis/full-tooltip presentation.
- Next stage: coordinator review/integration after the strict gate and scoped commit; no push or PR requested.
