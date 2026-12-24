# T095 — Collections / Events bridge-backed presentation

## Scope and workflow

- Worker: worker7 / ths_adb_art; worktree: `art`; branch: `worker/art/base`.
- SCOUT: inspected worker contract, coordination guide, existing meta-panel controls, T089/T092 bridges, schedule service, sprite catalog and existing asset provenance.
- BRAINSTORM / PLAN: use the existing dataset selector and pager for bridge-backed modes, prepend the new modes without removing raw legacy catalogs, and update only the countdown label on each wall-clock second. Reuse licensed feature markers only when bridge artwork is unresolved.
- HUMAN APPROVAL: the explicit T095 implement contract authorizes these changes and the requested commit.
- IMPLEMENT: only `sense/ui/mobile/ths_meta_panel.gd` plus authorized task evidence and comparison image.
- TEST / REVIEW: scoped executable render assertions and visual inspection described below; coordinator integration review remains the next stage. No push or PR.

## Implementation

- Collections defaults to `Collection cards`: overview of 2,159 collections, 103 artifacts, six equipment sections; All / 23 / 24 / 25 / 33 / 34 / 35 filter; eight-card pages directly projected from the bridge's one-based pagination API.
- `Artifact cards` mode uses bridge presentations and local eight-card pagination. Rarity background, border and text colors come from each bridge card. Existing catalog totals, raw artifacts/collections, skins and cosmetics remain selectable.
- Events defaults to the `daily` category; `game`, `season`, and `vip` are selectable alongside every preexisting event dataset. The cyan-bordered overview includes category counts, UTC Daily Reset HH:MM:SS, Next World Event time/name and active status.
- Countdown projection uses `int(Time.get_unix_time_from_system())`, updates at most once per second and never rebuilds cards or resets scroll/focus. Banner explicitly distinguishes mathematical UTC midnight from an unverified server reset and describes world cadence limitations.
- Existing verified bridge artwork is retained. Missing/question artwork uses previously manifested, commercially authorized collection-title/crown semantic markers, with honest artwork-unresolved text. No assets, bridge contracts, gameplay data, saves, networking, HUD or menu files changed.
- All 15 views and original controls remain. The seven legacy top-level tabs are outside this diff and unchanged.

## Render evidence

Command (Godot 4.6, Xvfb / Mesa compatibility renderer):

```sh
XDG_DATA_HOME=/tmp/opencode/T095/data XDG_CONFIG_HOME=/tmp/opencode/T095/cfg \
  timeout 90s xvfb-run -a godot --path . --rendering-method gl_compatibility \
  res://docs/coordination/tasks/T095/RenderT095.tscn
```

- Final `render.log`: **341 cards verified; 0 failures; 15 views navigated**, exit 0; **0 SCRIPT ERROR:, 0 Parse Error:**.
- Harness covers all seven section choices, exact bridge projections, next/previous page navigation, all 103 artifacts, every page of all four event categories, minimum 480px card widths, no horizontal overflow, non-null Texture2D and existing verified/commercial-use manifest records, non-question icons, and matching rarity borders.
- Live update checked across 1.2 seconds with card instance and scroll position unchanged.
- `collections.png`, `artifacts.png`, `events.png`, and four category screenshots: 720×1600 each. Layout/content are stable; the requested live wall-clock banner intentionally varies with capture time.
- Visual review: clear cyan overview panels, bounded readable cards, nearest-filtered sprites, dropdown/pager visible, cards scroll within the panel. No claim of live reference-game pixel parity.
- `tools/adb_inspect.sh compare collections.png events.png docs/reports/visual-diffs/T095_collections_events_ui.png`: exit 0; labeled two-panel proof **1456×1636** (two 720×1600 panels plus tool framing).
- Render environment warnings: XCreateIC could not create wd.xic; V-Sync changes unsupported by the graphics driver. These do not affect assertions or captures.
- `adb_state: offline`; no fresh live screen was required for this bridge-wiring task. Existing licensed production assets and their manifest records were sufficient.

## Unified gate and closeout

- Final `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T095/gate`: **exit 0; 54 passed, 0 failed**. `gate.log` retains the summary; full suite logs remain at the requested `/tmp/opencode/T095/gate` path. All retained gate logs contain **0 SCRIPT ERROR:, 0 Parse Error:**.
- `git diff --check`: exit 0. Only the authorized panel script, T095 task artifacts and requested proof image are staged for the explicitly requested commit message.
- Known gate diagnostics are not suppressed: intentional invalid-JSON fixtures (expected key / expected brace / unterminated string), invalid root/row/parallel-season fixture records, duplicate/ambiguous ID 0, ambiguous currency 22 and unknown discriminator, ambiguous box 38 and unmatched rare_type 99, missing shop-item fixture, corrupt-save backup fixtures, refusal of invalid snapshots, missing HUD fallback, ObjectDB instances leaked at exit, and four resources still in use at exit. The unified runner reports all 54 suites passing despite these existing fixture/cleanup diagnostics; none are GDScript parse/script errors.

Self-review found no high/medium scope, compatibility or UI regression issue: only the authorized panel script changes runtime behavior, all original dataset keys remain accessible, bridge dictionaries are read-only, page indices are converted explicitly, no save/network/transaction methods are added, and the per-second path touches only label text/metadata. Screenshot inspection confirms the expanded event overview fits the 720px viewport. This is author self-review, not independent coordinator approval.

## Limits / handoff

- No ownership, activation, reward claiming, VIP purchase or live eligibility is inferred. Published/config-only source caveats remain visible.
- World countdown is the bridge's earliest calendar-independent published cadence across regions, not every possible seasonal event.
- Exact missing item artwork remains unresolved; semantic markers are explicitly not asserted likenesses.
- Collection page coverage: first two pages of All and each of the six sections, not all 2,159 collection rows. All artifact rows and event cards are covered.
- Stable public interface remains `show_view(view)` and `view_changed(view)`; no sibling changes needed. Render harness nodes include `CollectionsOverview`, `EventsOverview`, `EventsLiveCountdown`, `CardIcon`; cards expose `bridge_card`, `icon_node`, `icon_path` metadata.
