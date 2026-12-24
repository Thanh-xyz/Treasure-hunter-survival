# T067 — Interactive dig and companion/appearance session equip

## Stage and authorization
Task contract provides implementation approval on `worker/art/base`. SCOUT inspected worker contract, coordination rules, T064 UI/render evidence, runtime controller command shapes, dig service timing and appearance services. PLAN preserves all shared APIs and existing controls: HUD owns transient dig ticks; catalog actions dispatch complete companion pairs or copied appearance slots; only relevant signals rebuild cards. IMPLEMENT → TEST → self-REVIEW complete; coordinator cross-review/integration remains next. No push or PR.

## Implementation
- Inner-right `DigButton` dispatches `start_dig` with current zone, or village when the legacy zone is not recognized. Active cyan treatment and an 8px progress bar replace the previous auto-dig shortcut; portrait auto-dig remains intact.
- HUD sends binary-exact 0.125-second `tick_dig` batches, interpolating residual time visually. Completion hides the bar, restores input and shows a brief existing toast: “Dig complete · preview only, no items granted”. No inventory, save, gameplay data or grant APIs changed.
- Companion cards offer Equip/Unequip and live Equipped badges. `SessionCompanions` follows the T064 teal loadout style and shows both transient IDs. Each action preserves the other companion slot.
- Body, eyes, face_hair and hair cards offer Equip/Unequip. Actions preserve other appearance slots. `SessionAppearance` under Paperdoll Layer Preview shows the runtime-derived visibility and equipped count; existing hypothetical visibility switches remain separate, labeled read-only semantic preview.
- Signals compare only the relevant session subset: dig and guard ticks do not rebuild catalog cards or reset scrolling. Equipment remains transient and does not assert inventory ownership.
- Existing licensed icons are reused; no asset added and no provenance changes needed. SAVE_VERSION/PROTOCOL_VERSION, all 15 views, legacy tabs, Shield/Gear controls and shared services are untouched.

## Evidence
- ADB online: SM_A047F, 720×1600. Read-only capture: `reference_20261223-201842.png`. No device state changes or binary inspection. Capture documents the reference context; this task does not claim pixel-exact source parity for the new original preview UI.
- Isolated XDG + Xvfb: `godot --path . --audio-driver Dummy res://docs/coordination/tasks/T067/RenderInteractive.tscn` → exit 0. `render.log`: **467 assertions, 403 cards across 15 views/all datasets, 0 failures**.
- Harness injects actual mouse clicks for Dig, Mount/Pet and all four appearance section Equip/Unequip controls; asserts controller slot IDs, live header/badges, resolved layer semantics, no catalog rebuild during ticks, dig progress/completion/empty grants and external interruption. Every examined card width ≥480px.
- Screenshots `hud_dig.png`, `companions_equipped.png`, `appearance_equipped.png`: each 720×1600. Reviewed rendered HUD and compact appearance banner. Stitched proof: `docs/reports/visual-diffs/T067_interactive_dig_companions.png`, 2192×1636. First pair generated through `tools/adb_inspect.sh compare`; third appended with Pillow.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T067/gate` → exit 0, **42 passed, 0 failed** (`gate.log`). Final render plus 42 suite logs: **0 SCRIPT ERROR:, 0 Parse Error:** (`diagnostics.log`).
- Intermediate compact-banner iteration introduced a shadowed variable parser error; renamed to `live_layers`, then reran both mandatory validations successfully. Interrupted runs were replaced by final complete runs, not counted as passes.
- Existing fixture errors (ambiguous content IDs/invalid fixture rows), Player HUD fallback, ObjectDB/resource exit warnings and X11/V-Sync warnings are enumerated in `diagnostics.log`, not hidden.
- `git diff --check` → exit 0. Only the two authorized UI scripts and task evidence/proof are staged for the requested commit; baseline unrelated untracked files remain excluded.

## Risks and handoff
- Dig timer runs while MobileHUD processes, matching the existing Guard UI policy. It is a local provisional channel preview, not an authoritative world action or inventory transaction.
- Appearance banner reflects runtime paperdoll semantics; it does not replace the live character sprite rig or claim exact card-to-outfit rendering.
- Existing hypothetical visibility switches intentionally remain independent of the live session banner.
- API: `GameState.dispatch_meta_command`, `get_meta_runtime_summary`, `meta_runtime_updated(summary)` unchanged. Appearance uses `active_loadout`, not a nonexistent summary `appearance` key. No shared contract expansion.
- Next: coordinator cross-review and integrate the scoped commit, without push/PR unless separately requested.
