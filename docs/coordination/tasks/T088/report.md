# T088 — Interactive Arena and Viking bridge

## Stage and authorization

SCOUT → strategy comparison → scoped PLAN/owner task approval → IMPLEMENT → TEST → self-REVIEW → authorized local commit on `worker/art/base`. No push, PR, shared contracts, data or asset changes. The supplied implement contract is the approved plan and explicit commit authorization.

Inspected worker contract/role, coordination rules, T084 report, runtime controller, GameState command/signal bridge, Arena service, Viking presentation bridge, existing meta panel and unified runner. Chosen strategy: reuse the existing transactional command pipeline and presentation cards, not duplicate scoring rules or infer prices/art mappings.

## Implementation

- Cyan `SessionArena` panel displays runtime score, W/L/D, match activity and mode. T084 currently does not expose a top-level summary `mode`; the UI reads the retained match's mode as the compatible fallback, defaulting to PvP before the first match.
- Start dispatches exactly `{"type":"start_arena_match"}`. Settlements use current actor/match/mode and retained opposing side, explicit `coin_points_basis: pre_result`, and process-wide monotonically increasing serial IDs (`ui_arena_<next revision>_<serial>`). Draw winner is empty.
- Result buttons disable without a match; start disables during a match; client role disables all four. Rejections display feedback rather than fabricated local state.
- `meta_runtime_updated` updates the scoreboard/buttons in place: no card rebuild, scroll reset or focus destruction. Other session caches remain synchronized.
- Viking defaults to all 12 bridge presentation cards, paginated 8/4, rendering bridge titles/subtitles/details and exact icon paths. Explicit bridge fallback icons remain visible instead of being replaced with unrelated feature art. Generic question-mark art is a verified texture, not a claim of exact Viking sprite identity.
- Added bridge Overview dataset; original Rules, Units, Buildings and per-level rosters remain available. Unknown unlock requirements/prices remain unpublished; nothing is converted into a price or unlock level.
- All 15 view definitions, seven legacy navigation tabs and existing controls retained. No new production asset/provenance record required: only already-verified bridge/catalog paths consumed.

## Validation and reproduction

```sh
XDG_DATA_HOME=/tmp/opencode/T088/user/data \
XDG_CONFIG_HOME=/tmp/opencode/T088/user/config \
timeout 90s xvfb-run -a godot --path . --rendering-method gl_compatibility \
  --audio-driver Dummy res://docs/coordination/tasks/T088/render.tscn
./tools/run_all_tests.sh --keep-logs /tmp/opencode/T088/gate
git diff --check
```

- Final scoped Xvfb run: **exit 0, 107 assertions, 0 failures**, **0 SCRIPT ERROR:, 0 Parse Error:**. Real injected mouse press/release events click Start/Win/Start/Draw/Start/Loss. Revision advances exactly once per action: 1–6. Settled scores **12 → 12 → 10**, cumulative W/L/D **1/0/0 → 1/0/1 → 1/1/1**. Header activity, score/counters and enabled states checked reactively.
- All **12 cards** across both pages verified: width >=480 and <=696 at a 720×1600 viewport; non-null Texture2D and exact bridge icon resource path. All 15 views built with nonempty bodies; client-role disabling checked.
- Screenshots: `arena_scoreboard.png`, `viking_cards.png` (720×1600 each). Both inspected visually: header/buttons fit, card details wrap, body scroll clips correctly. Two-panel proof `docs/reports/visual-diffs/T088_arena_viking_ui.png` (1456×1636), generated with `adb_inspect.sh compare`, then headings relabeled Arena/Viking to avoid implying a reference-game comparison.
- Unified gate: **exit 0, 51 passed, 0 failed**. Full suite logs retained at `/tmp/opencode/T088/gate`; console retained in `gate.log`. Recursive diagnostic scan: **0 SCRIPT ERROR:, 0 Parse Error:**.
- `git diff --check`: exit 0. Local commit includes only task-authorized paths. Pre-existing untracked task folders and `.gd.uid` files elsewhere excluded.
- ADB state **online**, 720×1600 Samsung SM-A047F. Read-only live screenshot retained as `reference_20261223-212353.png`; it is contextual evidence only, not a claimed pixel-parity target for this new session UI.

### Diagnostics and limitations

Initial harness development caught two harness parse issues and seven bridge-fallback icon mismatches; corrected before final runs. Final retained render log is clean apart from non-fatal XCreateIC and unsupported V-Sync warnings.

Unified suites retain existing expected invalid JSON/root/row/reward fixtures, ambiguous catalog/currency/box fixture diagnostics, missing-item fixture error, corrupt-save/backup and invalid-snapshot refusal warnings, missing HUD fallback, and legacy ObjectDB/resource-at-exit warnings. These are not GDScript runtime/parse errors; no diagnostics hidden or runner modified.

This is trusted transient session UI, not production paid admission, online matchmaking, wallet ownership or reward claiming. Start uses default PvP division 1; high-score division switching and eliminated-player recovery are not introduced by this task. Bridge generic fallback art stays visibly generic where a specific entity mapping is unavailable. No fresh live Arena/Viking navigation was required.

## Review and next stage

Self-review confirms additive presentation-only integration, preserved service contracts/save version/network protocol and strict changed-file scope. Coordinator review and integration are next; no PR/push performed.
