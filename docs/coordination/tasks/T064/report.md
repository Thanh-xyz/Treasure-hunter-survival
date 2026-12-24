# T064 — Interactive Guard and session Gear preview

## Workflow and scope

- Worker 7 / `ths_adb_art`, implement, branch `worker/art/base`.
- SCOUT: inspected worker contract, coordination guide, role/skill, both target UI scripts, GameState facade, runtime controller, gear transaction contract, sprite formatting service, and prior render harness.
- BRAINSTORM / PLAN: reuse the merged transient facade and existing sprites; one-second Guard commits; reactive gear-only refresh; never infer rolls from catalog bounds.
- HUMAN APPROVAL: supplied T064 task explicitly authorizes implementation, evidence and the scoped commit.
- IMPLEMENT / TEST / REVIEW: complete. Review was a scoped self-review; coordinator cross-review remains next. No push or PR.
- Only the two authorized UI scripts and T064 evidence paths changed. Existing unrelated untracked files were not staged. No assets added; existing provenance remains unchanged. Save/protocol version 8, globals, data, systems, and seven legacy tabs remain untouched.

## Implementation

### MobileHUD

The inner-right Shield button now dispatches `activate_guard`, guarded by `has_method`. The ninth left stat row is the Shield/Guard timer and reads `summary.guard.formatted_timer` when active, otherwise `00:00:00`. Removed the old respawn-invulnerability overwrite of this row.

`_process` accumulates elapsed time while Guard is active/cooling down and dispatches integer-second `tick_guard` commands. This avoids per-frame revision churn and the runtime controller's strict JSON roundtrip precision boundary. Overshoot is preserved as elapsed whole seconds; idle HUD frames dispatch nothing. Activation resets the fractional accumulator. The button receives a cyan/gold active frame, a dim cooldown state, ready restoration, and a descriptive tooltip. Active, cooldown and client roles cannot reactivate it.

### ThsMetaPanel

All Cards in Gear now have a compact Equip/Unequip action and an Equipped badge reflecting the actual session summary. Commands carry `{type: equip_gear_card, card: {id}}` or `{type: unequip_gear_slot, slot}` with slots resolved by the existing transaction service.

The Session Loadout header shows the equipped slot count and aggregate rolled stats formatted by `ThsSpriteCatalogService.format_stat_bound`. Catalog bounds are not rolled values: newly preview-equipped cards intentionally have no fabricated rolls, so the bar honestly says `No rolled stats · transient preview only`. Existing/external session rolls display clean aggregate labels (tested with `HP +12`). No inventory mutation, grant, spend or save call was introduced.

The panel listens to `GameState.meta_runtime_updated`, compares gear facts, and refreshes only when gear/loadout stats change. Guard ticks do not rebuild cards or reset scroll/focus. Gear refreshes retain filters/page and restore scroll position. All 15 views remain available.

## Executed validation

1. Live device inspection: `tools/adb_inspect.sh status` returned `ADB_STATUS=online`, SM_A047F, 720×1600. Read-only `capture` stored `reference_20261223-200221.png`; no navigation or game-state tampering.
2. Render command (isolated user storage):

   ```sh
   XDG_DATA_HOME=/tmp/opencode/T064/data XDG_CONFIG_HOME=/tmp/opencode/T064/config \
     xvfb-run -a godot --path . --rendering-method gl_compatibility \
     res://docs/coordination/tasks/T064/RenderInteractive.tscn
   ```

   Exit **0**; **428 assertions, 403 cards across 15 views/all datasets, 0 failures**. Real GUI mouse press/release events activate Shield and Equip/Unequip. Assertions cover revisions, `00:00:05` → `00:00:04` → zero, active/cooldown/ready states, idle no-op, badges/header, clean externally supplied rolled stats and every rendered card width ≥480 px. HUD/world simulation is frozen during captures; the Shield GUI target remains input-enabled in the test harness. First harness attempt froze its GUI input too; corrected only the harness process mode and reran successfully.
3. `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T064/gate`: exit **0**, **42 passed, 0 failed**. Transcript: `gate.log`; per-suite full logs retained at the requested `/tmp/opencode/T064/gate` path.
4. Final recursive scan of 43 render/suite logs: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**. Accepted fixture and runtime diagnostics are enumerated in `diagnostics.log`: malformed JSON/corrupt-save fallback, invalid-save/ambiguous content rejection, TypedArray rejection, missing shop item, missing-HUD fallback, ObjectDB/resource exit warnings; render also reports X11 input-context and unsupported V-Sync warnings. These were not suppressed or reported as absent.
5. `git diff --check`: exit **0** before closeout/staging.

## Visual evidence and review

- `hud_guard_active.png`: 720×1600, actual Shield click, ninth row reads `00:00:05`, cyan/gold highlighted Shield.
- `gear_equipped.png`: 720×1600, actual Equip click, Session Loadout reports one slot, first card shows Unequip + Equipped.
- `reference_hud_comparison.png`: generated using `tools/adb_inspect.sh compare` for reference context only; not a claim of exact reference layout/content parity.
- `docs/reports/visual-diffs/T064_interactive_guard_gear.png`: requested two-proof montage, 1456×1636, explicitly labelled Guard and Gear (not mislabelled as original/recreation comparison).
- Inspected both output screenshots. Text/actions fit, nearest-neighbour rendering retained; no new assets or production provenance changes.

## Handoff and limitations

- Stable facade: `GameState.dispatch_meta_command(Dictionary)`, `get_meta_runtime_summary()`, `meta_runtime_updated(summary)`.
- UI evidence nodes: `ShieldButton`, `SessionLoadout`, per-card `GearEquipButton` and `GearSessionAction`.
- Gear catalog selection is a transient session preview, not ownership-validated equipment; no new stats are rolled. Guard is the existing service timer policy, not new damage mitigation.
- Guard ticking is owned by the active MobileHUD and remains one-second granularity. This task does not move timing into a global background service or change LAN authority behavior.
- Cross-review/integration by coordinator is next; do not push or open PR without owner instruction.
