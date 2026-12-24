# T057 — Live HUD schedules and companion/crafting polish

## Stage and approval
SCOUT → scoped strategy/PLAN → IMPLEMENT → TEST → self-REVIEW completed under the explicit T057 implementation and commit authorization. Assigned branch: `worker/art/base`. No push, PR, integration, save change or shared-contract change.

## Investigation and implementation
- Inspected the worker contract, coordination guide, role/skill instructions, schedule/catalog/companion services, both UI scripts, source catalogs, existing asset manifest, and T052 harness/evidence.
- `MobileHUD` resolves schedule projections immediately at creation and on its independent 1 Hz tick using the system Unix clock. Arena displays the published schedule countdown; boss displays the world-event projection unless the current-zone spawner supplies a live countdown. Spawner deadlines use monotonic milliseconds between signals. Other zones are ignored; zone changes and nonfinite signals clear the override.
- Chest remains `--:--:--`; its tooltip provides the daily UTC boundary countdown explicitly without claiming a published THS reset or chest recurrence. The service's boss fallback represents supported world events, not an invented boss recurrence.
- Companion labels previously selected `statDataType` (value formatting, commonly `0.0`) instead of the stat identity. They now use `SpriteCatalog.format_stat_bound`, preserving source bounds and enum labels. Type 2 correctly reads **Crit Rate**, not Speed; no data was altered to match an illustrative label.
- Exact source basenames `Horse_1` and `Pet_2` are absent from the production index. After normal catalog resolution fails, the panel explicitly resolves the existing Horse 1 common preview / Pet 2 idle frame through the catalog's verified-path API. Existing Pet 0/1 catalog icons remain intact. These previews do not claim distinct art for each catalog row sharing the same source icon.
- Legacy boots templates contain unresolved `ui.icon.speed` aliases. Their presentation now resolves existing licensed `boot_0.png` after catalog fallback, without modifying templates or inventing numeric card mappings.
- All three reused assets already have verified commercial-use provenance. Exact records are copied to `existing-asset-provenance.json`; no new production asset or manifest edit was needed.

## Executed validation
- ADB: **online**, SM_A047F, 720×1600; read-only capture `live_reference_20261223-194338.png`. No navigation, binary access or device modification.
- Isolated Xvfb render: `XDG_DATA_HOME=/tmp/opencode/T057/render-data XDG_CONFIG_HOME=/tmp/opencode/T057/render-config xvfb-run -a godot --path . res://docs/coordination/tasks/T057/RenderProof.tscn` → exit 0; **15 views / every dataset / all companion pages, 595 cards, 0 failures**.
- Harness asserts Arena HH:MM:SS, real timer tick/throttle, unpublished chest, honest daily tooltip, active boss precedence/decrement, foreign-zone rejection, zone-reset fallback, no companion `0.0:`, no fallback companion/target boots icons, nearest filtering and card width ≥480 px.
- `hud.png`, `companions.png`, `crafting.png`: each **720×1600**, visually inspected. Horse/stat labels and both named boots icons are visible. `stitch.py` produces `docs/reports/visual-diffs/T057_live_timers_companions.png` at **2192×1636**. ADB compare produces `live_hud_comparison.png` at **1456×1636**; it is contextual evidence, not a claim of identical game state or clock.
- Unified gate: `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T057/gate` → **exit 0, 39 passed, 0 failed**. The earlier invocation was interrupted externally after InventoryTransactionTests; the required full gate was rerun to completion, not inferred from partial output.
- Scanned render plus 39 retained gate logs: **40 logs, 0 SCRIPT ERROR:, 0 Parse Error:**. Full warning inventory: `diagnostics.log`.
- `git diff --check` passes. Automated old/new comparison confirms all public function signatures and signals unchanged. Fifteen views and seven legacy tabs preserved; only authorized files staged for the requested commit.

## Review / remaining limitations
No required gate remains open. Existing harness warnings include XIC/VSync support, fallback player HUD parenting, ObjectDB leaks at test shutdown, and deliberate negative-fixture duplicate-ID/discriminator/corrupt-save warnings; these were not hidden or modified. Published Arena semantics are next-start, zero during an active window, across both regions. Screenshots use the real wall clock by requirement; their countdown values will differ on rerun. No live event admission, acquisition, ownership, gameplay or persistence behavior was changed. Next stage: coordinator review/integration; do not push without owner request.
