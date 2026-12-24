# T091 — Final War bridge and Arena / Viking icons

## Stage and authorization
SCOUT → strategy / PLAN approved by the explicit T091 implementation contract → IMPLEMENT → TEST → self-REVIEW. Separate coordinator review/integration remains required. Work stays on `worker/art/base`; no push or PR. Only the authorized UI script, task artifacts and requested proof are included. Existing unrelated untracked files are untouched.

## Implementation and fidelity
- Final War's default dataset is the complete, unmodified array from `ThsFinalWarPresentationBridge.get_final_war_cards()`: **10 cards**, paginated 8 + 2 with the existing Previous / Next controls. Titles, subtitles and every detail string are rendered directly, rather than dumping nested dictionaries. The summary reads `get_final_war_overview()` and clearly labels the three phases, two reward brackets and unpublished calendar/points/formulas. No activation, admission, reward grant, computed points, inferred dates or formulas.
- Non-question bridge icons retain precedence, including Final War's overview/mechanics art and Viking's verified named boss icons. Some bridge cards return the existing question fallback (their verification checks file existence, not icon semantics). UI-only replacements use existing licensed semantic markers: crown for entry/phases, sword for capture and ordinary Viking units, trophy for victory/reward brackets/Arena achievement, clan trophy for Clan Arena, crown for Event Schedules, village for unresolved building art, generic boss only for unresolved boss art. These are presentation markers, **not claims about exact entity likenesses or reward artwork**; substituted icons have an explanatory tooltip. Bridge/services/data are unchanged.
- Icons in the three target views align at the top of long cards, so Event Schedules and Viking Leader icons are visible without scrolling down to the vertical middle of their cards.
- All **15 views**, dataset/filter/pager widgets and existing interactive controls remain. The seven legacy tabs and their owner files are untouched. No save, LAN, runtime service, asset manifest or dataset changes. Final War's old raw-data selector options are replaced by the bridge card collection, including both published reward tiers.

## Reference and provenance
`tools/adb_inspect.sh status`: **online**, SM_A047F, **720×1600**. Read-only capture `reference_20261223-213714.png` shows the source game's server selector. No login, server selection, purchases, binary inspection or protection changes. This task is an authorized bridge/semantic-icon integration; it does **not** claim pixel parity to a live Final War/Arena/Viking reference screen. No fresh reference navigation was required.

`compose.py` independently matches every rendered icon to `docs/architecture/asset-manifest.json`: **11 reused asset records**, all `provenance.status: verified`, `commercial_use: yes`, under the existing Mega Combat agreement. Full existing provenance is copied to `provenance.json`. No new production assets or provenance edits.

## Executed visual validation
```sh
XDG_DATA_HOME=/tmp/opencode/T091/render/data \
XDG_CONFIG_HOME=/tmp/opencode/T091/render/config \
xvfb-run -a godot --path . --rendering-method gl_compatibility \
  res://docs/coordination/tasks/T091/render.tscn
python3 docs/coordination/tasks/T091/compose.py
./tools/run_all_tests.sh --keep-logs /tmp/opencode/T091/gate
git diff --check
```
- Final scoped render: exit **0**, **449 assertions, 90 cards, all 10 Final War cards, 0 failures**. Checks **every dataset/page** of Arena/Viking, actual non-null non-question licensed `Texture2D`, nearest filtering, widths **≥480 and ≤696 px**, and every exact bridge detail. Also checks all 15 views render, browsing leaves runtime revision unchanged, Arena start/win dispatch still works, and clients cannot dispatch. Existing UI controls outside this task were not exhaustively re-clicked.
- Main captures: `final_war.png`, `arena.png`, `viking.png`, each **720×1600**. Additional page-two and bottom-of-scroll captures document the remaining cards, including all Final War phases/capture/victory/rewards and all Viking bosses/buildings.
- Three-panel proof: `docs/reports/visual-diffs/T091_finalwar_arena_viking.png`, **2192×1636**, generated from the three named main captures. Screenshots visually reviewed for icon visibility and readable text. Main captures naturally show only the visible scroll region; the full collection is verified across pages, not squeezed into one screen.
- An initial harness-only inferred-type parse error was corrected (`String` annotation), and its idle process stopped. All reported final results are from the corrected successful render. The final render log contains **0 `SCRIPT ERROR:` / 0 `Parse Error:`**. Xvfb XCreateIC and unsupported VSync warnings remain.

## Unified gate and review
Final unified gate: exit **0**, **52 passed, 0 failed**. Full suite logs retained at `/tmp/opencode/T091/gate`; top-level output is `gate.log`. The gate was rerun after the final UI change. `diagnostics.py` scanned **54 final logs**: **0 `SCRIPT ERROR:` and 0 `Parse Error:`**. `git diff --check`: exit **0**; branch/scope checks recorded in `scope.log`.

`gate_warnings.log` retains **92 warning/error diagnostic lines**, including XCreateIC/VSync, expected missing-item and corrupt-JSON/save-recovery fixtures, invalid snapshot/ambiguous-content rejection, HUD-not-found, ObjectDB leaks and resources-in-use at exit. These diagnostics are not suppressed or mislabeled as absent; the strict unified gate passes despite these existing fixture/harness warnings.

Self-review covers the scoped diff, read-only bridge consumption, exact source details and unknowns, non-question icon precedence/provenance, pager access to all cards and unchanged runtime controls. Commit is explicitly authorized by T091 with message `feat(ui): wire FinalWar presentation bridge and replace Arena/Viking fallback icons (T091)`.
