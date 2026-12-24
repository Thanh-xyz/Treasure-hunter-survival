# T083 — Session Quests and meta feature icons

## Stage / scope
SCOUT → implementation strategy / plan confirmed by the explicit T083 task → IMPLEMENT → TEST → self-REVIEW complete. Ready for coordinator review/integration; no push or PR. Only `sense/ui/mobile/ths_meta_panel.gd`, this task directory, and the requested three-panel proof changed. Existing unrelated untracked files were left untouched. All 15 views and existing selectors/equip/clan/world controls remain; no changes to save version, LAN protocol, datasets, runtime reducers or the seven legacy tabs.

## Implementation
- Cyan `Session Quests` header reads tracked/ready totals directly from `GameState.get_meta_runtime_summary().quest_progress_counts`.
- Per-ID local session progress mirrors a detached, read-only runtime snapshot, since the summary intentionally exposes only aggregate counts. Commands use `GameState.dispatch_meta_command({type: record_quest_progress, quest_id, progress})`; there is no snapshot import or authoritative-state mutation from the UI.
- Countable objectives use the existing pure quest evaluator. The default preview is explicitly milestone index zero. Only a boolean readiness result exposes `+1 Progress`, with `Ready` or `In Progress (cur/target)`. Stat objectives, absent requirements and missing assigned targets stay unavailable; no guessed target, reward grant, automatic milestone advance, ownership or save write.
- Cards react to quest-state changes; unrelated dig ticks do not rebuild them. Navigation preserves counters. Manual progress is a clearly labeled transient session preview, not verified gameplay accomplishment. Client role disables its progress button.
- Clan, Events, Leaderboards, Collections, Bestiary, Viking, Final War, Economy and Codex use existing licensed semantic feature art through `SpriteCatalog.resolve_icon_path`. Valid existing per-record icons take precedence; missing/question icons fall back to a feature trophy/crown/medal/monster/gold icon. Icons identify a feature, not an undocumented entity-art mapping. `icon_path` metadata records the actual loaded texture.

## Provenance / reference
`tools/adb_inspect.sh status`: **online**, SM_A047F, 720×1600, reference game foreground. Read-only capture: `reference_20261223-210600.png`. No taps, purchases, binary access or protection changes. This task implements the authorized session-preview specification; the proof is three implementation screens, **not** a claim of exact source-screen pixel parity.

`diagnostics.log` verifies six reused manifest asset IDs with status `verified`, commercial use `yes`: `th.ui.icons.icon_gold`, `th.ui.icons.icon_clan_trophy`, `th.ui.icons.icon_crown`, `th.bosses.icons.green_dragon_icon`, `th.ui.icons.icon_title`, `th.ui.icons.icon_trophy`. All retain their existing Mega Combat licence provenance. No new production assets or manifest changes.

## Executed validation
```sh
XDG_DATA_HOME=/tmp/opencode/T083/render/data \
XDG_CONFIG_HOME=/tmp/opencode/T083/render/config \
xvfb-run -a godot --path . --rendering-method gl_compatibility \
  res://docs/coordination/tasks/T083/RenderPreview.tscn
python3 docs/coordination/tasks/T083/compose.py
./tools/run_all_tests.sh --keep-logs /tmp/opencode/T083/gate
git diff --check
```
- Final scoped render exit **0**: **1335 assertions, 260 cards, 0 failures**. Nine target views / all datasets, first page each: actual non-question textures, existing paths, nearest filtering, card widths ≥480. Not an exhaustive every-page icon audit.
- Real mouse input clicks on quest 67 increment revision and count to one, then two after navigation. Badge/header react. An external dispatch to its published target 20 verifies Ready count/badge; readiness does not grant rewards. Unresolved quests expose no manual button. Unrelated ticks preserve card identity.
- Three 720×1600 screenshots: `codex_quests.png`, `clan_icons.png`, `events_icons.png`. Visually inspected all three. Combined proof: `docs/reports/visual-diffs/T083_quests_icons_polish.png`, **2192×1636**; the Codex image shows quest 67 Ready and quest 68 In Progress (0/35), both with visible controls.
- Final unified gate exit **0**, **49 passed, 0 failed**. An earlier redundant rerun was interrupted by the tool session; the final full rerun completed successfully and replaced `gate.log`.
- **0 `SCRIPT ERROR:` and 0 `Parse Error:` across 50 final render/suite logs**, recorded in `diagnostics.log`.
- `git diff --check`: passed.

## Warnings / limits / review
Xvfb reports XCreateIC and unsupported VSync warnings. `gate_warnings.log` preserves pre-existing negative-fixture diagnostics: ambiguous/invalid content IDs, missing shop item, corrupt JSON/save recovery and refused invalid snapshots, typed-array rejection; HUD-not-found warnings; ObjectDB leaks / resources still in use at test exit. These are not hidden and are distinct from script/parse errors; the strict gate succeeds.

Self-review checked the scoped diff, snapshot read-only usage, fixed source targets, dispatch-only writes, unchanged controls, semantic icon provenance and screenshot readability. The inherited horizontal tab strip can show Codex partially clipped at the right; it remains horizontally scrollable and was not redesigned. No fresh reference-screen navigation or on-device production interaction was required. Separate coordinator review remains the next gate before integration.

## Commit authorization
The task explicitly authorizes a scoped commit on `worker/art/base` with message `feat(ui): wire interactive Quest tracker and replace fallback icons across meta views (T083)`. No unrelated files are included.
