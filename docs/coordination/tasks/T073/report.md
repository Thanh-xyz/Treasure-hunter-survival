# T073 — Appearance sprites, session clan selection, world risk

## Workflow and approval

- SCOUT: read worker contract, role, coordination guide, parity skill, existing panel, appearance bridge, clan service, runtime command validator, death-outcome bridge, and T067 render harness.
- BRAINSTORM / PLAN: reuse the pure bridge for thumbnails, dispatch only the existing transient clan command, and evaluate world risk without dispatch. No new assets, rules, saves, or shared APIs.
- HUMAN APPROVAL: supplied T073 implement contract authorizes these exact changes and commit on `worker/art/base`; no separate on-disk brief exists.
- IMPLEMENT / TEST / REVIEW: complete in this worktree; local diff and rendered screenshots reviewed. No push or PR performed.

## Implementation

Only production edit: `sense/ui/mobile/ths_meta_panel.gd`.

- `SessionAppearance/AppearanceSpriteStrip`: visible equipped layers from `build_render_plan_from_runtime_summary`, independently verified nonempty paths, non-null Texture2D, 48×48 nearest-filtered slots. Question-icon fallback is deliberately not presented as verified equipped art. Unequip clears the strip; runtime gear changes also invalidate appearance thumbnails. Existing semantic toggles remain independent and unchanged.
- `SessionClan`: cyan frame, selected entity and role, transient disclaimer. Entity cards offer Leader / Co-leader / Member and Select/Clear, dispatching `{type: set_clan_selection, selection: {entity_name, role}}` or empty selection. Client mutation controls are disabled. Header/badge refresh is driven by `meta_runtime_updated`; unrelated ticks preserve cards and scroll.
- Each of four world cards has `WorldRiskButton` and `WorldRiskOutput`. Every click reads current inventory gold and invokes `evaluate_death_penalty`; gold loss, item count and ingredient risk are shown without choosing a rounding or item-selection policy. Full detached outcome is available as output metadata `outcome` for assertions. No state command or save operation is issued.
- All 15 views and existing seven legacy tabs preserved; no HUD, system, data, network or save implementation edits. Existing licensed catalog assets are reused, requiring no new provenance entry.

## Executed evidence

- ADB status online, SM_A047F, 720×1600. Read-only capture: `reference_20261223-203633.png`. This task validates new session browser functionality, not literal reference layout parity.
- Scoped run: `XDG_DATA_HOME=/tmp/opencode/T073/data XDG_CONFIG_HOME=/tmp/opencode/T073/cfg xvfb-run -a godot --path . --rendering-method gl_compatibility res://docs/coordination/tasks/T073/RenderPreview.tscn` -> exit 0; **458 assertions, 403 cards across 15 views/all datasets, 0 failures**. All sampled cards >=480 px. Mouse input exercised Equip/Unequip, all three clan roles and Clear, and four risk buttons. Nonzero fixture inventory gold **12347** yields fractional loss previews without rounding; gold and full runtime summary (including revision) unchanged. Saves disabled and isolated user directories throughout.
- Screenshots: `appearance_sprites.png`, `clan_selected.png`, `world_risk.png`, each 720×1600. Stitched proof `docs/reports/visual-diffs/T073_appearance_clan_world.png`: **2160×1636**, labels above three full-size panels.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T073/gate` -> exit 0; **45 passed, 0 failed**. Summary in `gate.log`; detailed suite logs retained in the requested temp directory.
- Final scoped render + all final gate logs: **0 SCRIPT ERROR:, 0 Parse Error:** (`diagnostics.log`). `git diff --check` passed.

## Initial environment issue and warnings

Initial render assertions passed but stale Godot class cache caused unrelated `ThsLanHostSessionBridge` compilation diagnostics; initial full gate therefore exited 1. A normal isolated `godot --headless --path . --editor --import --quit` refreshed generated metadata (see `import.log`), with no source fix. Repeated render and full gate passed cleanly. Final evidence refers to these successful reruns, not the initial attempt.

Scoped renderer reports XCreateIC and unsupported VSync warnings under Xvfb/llvmpipe. Full-suite expected negative fixtures report corrupt JSON/save fallbacks, invalid/ambiguous catalogs, missing shop item, invalid snapshot refusal and typed-array rejection. Existing suite teardown reports ObjectDB/resource leaks. Exact warning/error aggregation is in `gate_warnings.log`; these are not hidden or classified as script-error-free engine output. Existing unrelated untracked files and Godot-generated UID sidecars are not included in this commit.

## Handoff and limitations

- Stable node hooks: `AppearanceSpriteStrip`, `AppearanceSprite_hair`, `SessionClan`, `ClanRoleSelector`, `ClanSelectButton`, `WorldRiskButton`, `WorldRiskOutput`.
- No save/protocol version change. No new assets. Verified texture existence does not establish cut-out animation compatibility; these are thumbnails, not an animated rig.
- World risk remains an explicit point-in-time check: click again after gold/loadout changes. Unpublished rounding and item eligibility remain explicit.
- Next stage: coordinator cross-review and integration of the scoped commit.
