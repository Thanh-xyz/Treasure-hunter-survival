# T020 — Meta reference panels

## Scope / stage

Task-contract approval: implement on `worker/art/base`, commit authorized. Completed IMPLEMENT → TEST → self-REVIEW; coordinator integration review remains next. SCOUT used `HANDOFFS.md`, the six merged service implementations, existing drawer/GemPanel contracts, worker rules, and verified manifest records. Selected a modular read-only, paginated service browser rather than introducing gameplay transactions or duplicating balance data.

## Implementation

- `ThsMetaPanel` consumes all six merged services. Arena rules/schedules come from the content database and are validated through `ThsArenaService.validate_rules` with its published `wiki_rules`; the Arena kernel intentionally has no `get_rules()` API.
- Four existing drawer positions now route to Collections, Clan, Events/VIP and Leaderboards. Their shared navigation exposes Arena, Final War and Viking without relabeling unrelated drawer destinations. Seven legacy tabs, Character Details, World Map, `closed`, `open("system")` drawer semantics and `open_tab("system")` settings semantics remain intact.
- Dataset selectors, source-derived counts, eight-entry presentation pagination and scrolling expose rules, UTC schedules, entities, rarity rosters, rewards and catalogs. No hard-coded gameplay balance, ownership claims, live ranking claims, wallet changes, saves or reward grants were added.
- Every nested null renders literally `unpublished_on_wiki`. Unpublished status strings are retained. No inferred stats, event activation or ticket quantities.
- Reuses `GemPanel.apply_panel_chrome()` and verified manifest-backed chrome IDs `th.ui.buttons.button_0_7104`, `th.ui.buttons.button1_0_6916`; existing menu back/close art retained. No new production assets or manifest changes required. Nearest-neighbor rendering retained.

## Executed evidence

- `tools/adb_inspect.sh status`: **adb_state: online**, SM-A047F, 720×1600, original game foreground. Read-only capture: `docs/original-captures/live/T020_before_20261223-165010.png` (local ignored capture). This task does not claim newly inspected original meta screens or pixel parity with them.
- Deterministic render command (isolated storage):
  ```sh
  XDG_DATA_HOME=/tmp/opencode/T020/data XDG_CONFIG_HOME=/tmp/opencode/T020/config \
    LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . \
    --rendering-method gl_compatibility --audio-driver Dummy \
    res://docs/coordination/tasks/T020/RenderMetaPanels.tscn
  python3 docs/coordination/tasks/T020/contact_sheet.py
  ```
- `render.log`: **7 meta routes, all dataset pagination boundaries, 4 drawer buttons, 7 legacy routes, null labels PASS**. Rendered with Godot 4.6 / Mesa llvmpipe software OpenGL. Seven individual `T020_<route>.png` captures are each **720×1600**. Required `T020_meta_panels.png` is a **2160×3200** unscaled six-view contact sheet (Arena/Clan/Final War; Viking/Events/Collections); Leaderboards additionally captured separately.
- `tools/adb_inspect.sh compare` was exercised for Arena/Clan side-by-side; the required aggregate filename was subsequently replaced by the reproducible six-view contact sheet. This is a new-panel proof, **not** an original-game visual-difference metric.
- `./tools/run_all_tests.sh`: **exit 0; 23 passed, 0 failed** (`tests.log`). Executed twice, including after final production edits.
- `git diff --check`: **exit 0**, after final production edits.
- Visually reviewed rendered Arena and Collections captures: headings, navigation, selectors, cards and page controls fit the portrait frame; long content is intentionally scrollable.

## Review / limitations / handoff

- Xvfb emits known `XCreateIC couldn't create wd.xic` and unsupported V-Sync warnings; neither blocks software rendering. No script errors in render log.
- Reference-only panel: not event admission, matchmaking, clan management, a live leaderboard or reward claiming. Some service rule records contain long source/provenance text, accessible through scrolling. Actual handset touch usability is not certified by these Xvfb proofs.
- Stable UI API: `ThsMetaPanel.show_view(view)`, `current_view`, `view_changed(view)`; route IDs in `ThsMetaPanel.VIEWS`. Internal navigation updates the outer menu title/current route. Existing `GameMenu.TABS` remains exactly seven entries for compatibility.
- T001 untracked files and unrelated generated `.gd.uid` files are excluded from the commit. No forbidden systems, shared contracts, coordination registries or balances changed.
- Proposed next stage: coordinator cross-review and integration; no push or PR requested/performed.
