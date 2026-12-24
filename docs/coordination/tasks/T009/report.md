# T009 — Socket stones, crafting and equipment entry chrome

## Scope and workflow
- Branch: `worker/art/base`. T009 is the implementation/commit approval for the three specified presentation scripts and task evidence only.
- SCOUT: inspected all three scripts, `GemPanel.tscn`, the deterministic renderer, T008 report/styles, and verified production manifest records.
- BRAINSTORM / PLAN: reuse T008's provenance-gated sliced gray/dark-parchment frame and wooden orange buttons; keep recipes, socket transactions, combat lock and signals unchanged. Apply one presentation-only skin helper across the three panels instead of repeating asset paths.
- IMPLEMENT → TEST → visual self-REVIEW completed. No push or PR. No asset conversion, manifest, save, network, recipe or data changes.

## Reference availability / provenance
- `tools/adb_inspect.sh status`: **online**, SM_A047F, **720×1600**. Captured and inspected the current screen: it is the login form, not gameplay. No login, account action or gameplay transaction was performed. Account-bearing screenshot was removed rather than committed.
- No fresh gameplay gem/crafting screen was available. T008 chrome, existing local gem render evidence and licensed verified UI assets suffice for this bounded consistency pass, **not** exact reference geometry certification.
- `asset-map.json` records the three reused full manifest records: `th.ui.buttons.button_0_7104` (outer frame), `th.ui.buttons.button1_0_6916` (wooden action states), and `th.ui.buttons.button_close_6576` (close icon). All already verified under the owner-authorized Mega Combat agreement; no new production assets.

## Implemented
- GemPanel exposes presentation-only static helpers `apply_panel_chrome(Control)` and `apply_slot_chrome(Button, Color)`. All three presenters share the same local theme, nearest filtering, tiled sliced frame and hover/pressed/disabled button states. Global UiTheme is duplicated, not mutated.
- Socket grid retains **4 columns / 8 sockets**, **146×64** cells and 6 px gaps. Empty/locked sockets remain disabled; tier-colored square borders distinguish occupied cells. Bag rows expand to available width, keep 32 px maximum icons and visible fusion actions; titles and summaries wrap.
- Crafting retains category, selection, tier, ingredient, result and transaction APIs. Category targets are **100×48**, craft action **150×52**, recipe rows at least **56 px** tall. Selected recipe uses a gold square rim; ingredient/result text wraps rather than forcing horizontal overflow.
- Gear entry panel reuses the same frame/buttons, 48 px close icon and rarity-rimmed **56 px** item icon field. Item names wrap; wear/take-off/stones callbacks unchanged.

## Executed validation
Render environment: isolated `XDG_DATA_HOME=/tmp/opencode/T009/data`, `XDG_CONFIG_HOME=/tmp/opencode/T009/config`, `LIBGL_ALWAYS_SOFTWARE=1`, `xvfb-run -a godot --path . --resolution 720x1600 --rendering-method gl_compatibility --quit-after 120 <scene>`.

| Check | Result |
|---|---|
| `tests/RenderGemPanel.tscn` | exit 0; `[RENDER] ... (OK)`; raw `gem-panel-render.png`, **720×1600** |
| `docs/coordination/tasks/T009/RenderPanels.tscn` | exit 0; selected recipe, unavailable craft disabled, worn-item assertions passed; `crafting-gear-render.png`, **720×1600** |
| `./tools/run_all_tests.sh` | exit **0**, **16 passed, 0 failed** (data validator + all 15 suites); `tests.log` |
| `git diff --check` | exit **0**, no whitespace errors |
| `tools/adb_inspect.sh compare <before> <after> docs/reports/visual-diffs/T009_gem_before_after.png` | exit 0; **1456×1636** proof |

The comparison tool labels its left column ORIGINAL; **here that column is the pre-T009 Emberfield render**, not a reference-game screenshot. Visually reviewed both final raw renders: socket/bag controls stay inside the frame, fusion states are distinct, crafting text does not overlap, and gear entry matches the shared chrome. No whole-screen pixel score or live gameplay parity is claimed.

## Diagnostics / limitations
- First baseline attempt encountered the pre-existing stale UID cache mapping GemPanel to missing `sense/ui/augment/augment_panel.gd`, leaving the renderer waiting. Stopped that process and refreshed local generated resource metadata with isolated `godot --headless --editor --path . --quit`; reran baseline successfully. No tracked scene/script UID was changed. Generated unrelated `.import`/`.gd.uid` sidecars were removed; pre-existing T001 files were untouched.
- Final baseline/gem/secondary renders use **Mesa llvmpipe OpenGL 4.5**, not the dummy headless renderer. XCreateIC and unsupported V-Sync warnings remain in renderer logs; final suite log contains no warnings/errors.
- Fresh gem/crafting reference geometry, long localized names, every companion/combat-locked layout, and manual live socket actions were not exhaustively visually tested. Underlying existing automated suites passed; no new transaction behavior was introduced.
- Next stage: independent cross-review, then coordinator integration. A gameplay-ready reference device is needed before claiming exact screen parity.
