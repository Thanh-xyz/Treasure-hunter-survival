# Inventory Navigation Art — 2026-11-28

Stage: TEST and in-session REVIEW complete; PR next.
Branch: feature/th-art-inventory-navigation, based on approved develop.

## SCOUT

Current InventoryPanel._add_touch_close_button creates a generic X at the top
right. Retained inventory-open.png shows the existing orange Back affordance
at the top left. Exact button_back.png is already in the project and consumed
by GameMenu's native Back button using StyleBoxTexture with 12px slice margins.
Its source is recorded by ui.reference.button.back; no new supplied binary is
needed. The source crop supports approximately (38,44) to (102,108) at 720x1600.
Current seven slot IDs, layout and InventoryData are unchanged.

Inspected shared controller/scene history, current Agent B status/diff and its
new Back contract gate. This visual change does not overlap the deferred back
item slot, rank/stat generation, saves or LAN work. The separate exact-glyph
feature is complete locally but cannot publish new local_only PNGs to PUBLIC.

## BRAINSTORM

Keep X: least change, but ignores a verified supplied navigation asset and source
placement. Replace the affordance with the existing Back texture while keeping
its close_inventory callback: selected. A complete character header/tab rebuild
is deferred because it expands the scene/layout contract beyond this slice.

## PLAN / scoped standing approval

Use the existing Button_Back texture as normal/hover/pressed artwork, with the
same slicing convention as GameMenu. Position a 64x64 native Button at (38,44)
in the existing logical 720x1600 inventory. Remove the generic X label. Keep
close_inventory, inventory_closed, ESC handling, data/stat bindings and seven
slot positions unchanged. Add only an internal visual node name for inspection;
no mandatory new public API, item type or gameplay ID.

Files: inventory_panel.gd, existing Back manifest usage entry, new
RenderInventoryNavigation scene/script/UID, this report, owned progress and
art-to-logic handoff. Existing artwork only; no new PNG or public redistribution
scope. Keep unrelated owner AGENTS and skill UI metadata out of commits.

COOK first records a deterministic before image. TEST then renders the native
panel, compares pixels outside the old/new navigation rectangles, checks all
seven slot rectangles/data unchanged, and exercises the native Button callback,
ESC and reopening. Run equipment-detail actions, BackSlot preview and existing
gameplay suites for regression. Source placement crop is a check, not a claim
of whole-panel parity. Rollback restores only the original generic close
construction and removes the fixture/usage additions; no migration required.

Next stage: COOK. No production implementation happened in PLAN.


## COOK / TEST / REVIEW complete

- Reuses the already tracked 48x48 Button_Back texture with the same 12px
  StyleBoxTexture convention as GameMenu. Native 64x64 button at (38,44);
  generic X removed, same close_inventory signal connection. Existing Back
  manifest entry adds only this consumer. No new PNG or source asset copied.
- Before/after `RenderInventoryNavigation.tscn` at 360x800 both exit0 /
  ALL PASSED. Native viewport mouse press/release closes exactly once; the
  existing ESC input closes once after reopening; a further reopen preserves
  Gold and all seven slot displays. Geometry receipts confirm all seven slot
  rectangles unchanged. This is native synthetic input, not physical touch.
- Pixel comparison: 1,843 changed pixels, confined to the old/new navigation
  rectangles; zero outside. Whole character-panel parity is not claimed.
- Godot4.6 editor import, InventoryTransaction, Survival, Legacy+embedded
  Survival, EquipmentDetail actions, InventoryRarity and BackSlot preview all
  exit0; gameplay suites ALL PASSED, no script/parse/compile errors. Expected
  fixtures/resource/shutdown/Xvfb warnings remain in logs.
- Runtime/harness hashes verified after tests. Full scoped in-session review:
  no high/medium finding, shared contract expansion, runtime transaction/scene
  layout/data/save/LAN or Agent B change. Not an independent-agent review.
  Owner AGENTS identity edit and pre-existing skill UI metadata stay excluded.
- Source capture was reused for placement; artwork comes from the existing
  project asset. No ADB navigation or account/resource action was needed.

Evidence and commands: `/tmp/th-art-continue-20261128/navigation/` contains
before/after logs, geometry JSON and PNGs, visual-validation.json,
regressions.py / regressions.json and named suite logs. Runs use isolated
XDG_DATA_HOME and `xvfb-run -a godot --path . --resolution 360x800
 tests/RenderInventoryNavigation.tscn` with THS_ART_PHASE=before|after.
`/tmp` is ephemeral; regenerate if absent without redoing the completed art
selection/implementation. Current image identities:

- `before.png`: `d86fefe4f5f5210d1c5384b71f539d24f7b415529c890ada706cdd20bcb1b611`.
- `after.png`: `e88c688271423f6a303778bfcf608ec026507279da664f9d8d6b441e50863206`.

Next stage: exact scoped PR/INTEGRATION into established develop. The public
remote receives no new supplied asset pixels in this feature. The separate
local glyph branch and production BackSlot approval gate are unchanged.
