# BackSlot Art Preview — 2026-11-28

Stage: REVIEW complete for isolated preview; PR continuing into confirmed develop.
Production BackSlot remains gated on Agent B interface approval.
Branch: `feature/th-art-back-slot-preview`, based on `a7ad40faa`.
Owner: Agent A. Distribution: local/private only (`local_only`).

## SCOUT

- The current user explicitly resumed continuous art, then directed continuation
  of the unfinished work instead of revisiting login. No login file was changed.
- The existing BackSlot plan confirms Weapon first and Back second in a right
  rail beside CharacterPreview. Existing InventoryData and ItemData still expose
  seven slots and no Back item type; Agent B's latest handoff has not approved
  or implemented that contract. Production wiring remains blocked.
- The retained before/after captures in the main checkout's
  `docs/original-captures/inventory-open.png` and
  `inventory-pants-equipped.png` support that rail ordering and empty/equipped
  Back appearance. They do not reveal Card 161/162 identity.
- Back_0 is the exact 26x26 RGBA source at
  `/home/thanh/Documents/1.Projects/assets-ths/exports/TreasureHunter_UnityPy_images/addressables/sprites/CAB-1e180bb18490c9111462ded94bdb9675/Back_0__5107215105671248968.png`,
  SHA-256 `b6239307ee7ea6c0e5db3f8b5c014addd99fce6db3929b1cd2fa50a94278fa92`.
  The existing `ui.reference.hud.icon.back` supplies the empty glyph.
- Shared inventory scene/controller/slot history and Agent B's actual diff were
  inspected; Agent B is changing blacksmith lifecycle code and gameplay tests,
  with no overlap in the preview files. The tracked tree has 610 paths.
- ADB briefly reconnected and yielded a 4.4.1/build 1405 login capture; the device
  disconnected before a navigation tap could be delivered. No login or resource
  mutation occurred. Further login work was abandoned on user direction.

## BRAINSTORM

1. Wire production BackSlot now: blocked by the missing gameplay contract.
2. Wait without producing art: preserves gates but leaves the agreed visual
   work unreviewable.
3. Build an isolated Godot art preview from the real inventory scene: selected.
   It demonstrates the agreed rail without modifying production or asserting
   that back equipment/save/LAN behavior exists.

## PLAN and scoped authorization

The standing Art/UI authorization and user-confirmed layout cover a reversible,
preview-only implementation. This is independent visual preparation, not
approval of the pending production BackSlot contract.

Files: this Agent A report, `tests/RenderBackEquipmentSlot.tscn`,
`tests/render_back_equipment_slot.gd` (with its Godot-generated `.uid`), and
Agent A shared status/handoff only.
Existing stat-cell WIP and owner AGENTS/skill changes remain byte-for-byte intact.

Instantiate the production InventoryPanel in a deterministic fixture. Reparent
its live weapon display into a preview-only right rail beside CharacterPreview,
retain a same-size spacer in the old grid cell, and add the Back display below.
Use a test-local Control with the existing hotbar-frame asset, empty glyph and an external
read-only Back_0 ImageTexture; do not add an item type, runtime asset ID, catalog
mapping, registry consumer, or inventory/equip/save/LAN command. Back remains
outside `equipment_slots` and InventoryData.

Acceptance: deterministic empty/equipped/return-to-empty images at 360x800;
Weapon precedes Back to the right of CharacterPreview; all original slot IDs,
instances, state and six non-weapon grid positions remain intact; original
weapon still opens the real equipment detail; Back visual state never changes
inventory or gold. Source SHA/dimensions, nearest sampling, in-bounds geometry,
expected changed-pixel bounds, and source/render crop comparison are checked.
Full-screen/source pixel parity is not an acceptance claim. Also run existing
equipment-detail render/actions and whitespace validation.

Evidence goes under `/tmp/th-art-loop-20261128/`; hashes and commands remain in
this report. Rollback removes the three preview files and own coordination
entries only. No gameplay migration or production rollback is needed.

PR remains blocked by the unresolved shared integration-target register.
Production COOK still waits for Agent B's approved back interface. No direct
`main` operation is authorized or planned.

## COOK complete

- Added the native Godot scene/script plus generated UID listed above. The fixture
  instantiates the existing InventoryPanel, moves the real Weapon display beside
  CharacterPreview, preserves a spacer in its former grid position, and adds a
  preview-only Back display below it. No production scene/controller was edited.
- Reuses the existing `hotbar_frame.png`, `icon_back.png` and UiTheme font. Loads
  only the exact external Back_0 file into a preview ImageTexture, read-only and
  SHA-verified; no copied texture, duplicate asset, manifest ID or consumer added.
- Empty Back uses captured `(32,32,32)` field and `(143,139,143)` glyph tint.
  The white source silhouette remains unchanged on disk. Equipped Back uses
  the established Rare field and unchanged Back_0 source pixels.
- Owner's new asset-first execution preference was additionally saved to
  AGENTS.md and ths-art-loop at their request. Existing owner changes there were
  preserved; all five other protected pre-existing stat-cell files remain
  byte-identical to the entry snapshot.

## TEST complete

Engine: `4.6.stable.official.89cea1439`; renderer: GL Compatibility / llvmpipe.
Use isolated data with `XDG_DATA_HOME=/tmp/th-art-loop-20261128/data`.

- `godot --headless --editor --path . --quit`: exit 0; initial import log
  `back-preview-import.log` has no script/parse/compile error.
- `timeout 25 xvfb-run -a godot --path . --resolution 360x800
  tests/RenderBackEquipmentSlot.tscn`: final exit 0 / `[ART PREVIEW] ALL PASSED`,
  `back-preview-final.log`. Confirms rail ordering, on-screen bounds, original
  seven slot instances, unchanged six non-weapon rectangles, real weapon-detail
  callback and unchanged Gold/equipped weapon. Back never enters InventoryData
  or the production equipment display dictionary.
- `timeout 40 xvfb-run -a godot --path . --resolution 360x800
  tests/RenderEquipmentDetail.tscn`: exit 0, existing layout/action checks pass,
  `equipment-regression.log`; no script errors.
- `python3 /tmp/th-art-loop-20261128/validate_preview.py`: final exit 0 after
  using this environment's supported Pillow `Image.NEAREST` API. Four viewport
  images are 360x800. Empty/equipped changes: 932 pixels, bbox
  `(275,124)-(309,157)` (exclusive end), entirely within Back bounds
  `(275,124)-(309,158)`; zero changes outside. Restored empty state is identical.
- The unobscured top 26x18 source-icon pixels composite exactly over the Rare
  field. The bottom eight rows have the level annotation and are excluded from
  this particular icon comparison; the whole icon/screen is not claimed exact.
  Source bytes/dimensions/hash and nearest filtering are independently checked.
- Visual inspection of `source-render-rail-comparison.png` confirms the selected
  placement/order, Back glyph tint and cape asset. Current local slots are 68
  logical pixels, while the retained source crop is about 80; full rail scale,
  frame identity and whole-panel parity remain unverified, not passed.
- `quick_validate.py .agents/skills/ths-art-loop`: `Skill is valid!`.
  Whitespace checks and preserved-WIP hashes pass.

Earlier failing fixture runs are retained, not acceptance evidence:
`back-preview-render-1.log` (invalid filter enum), `-2.log` (NinePatch property),
`-3.log` (incorrect fixture access to InventoryData internals). They timed out
with exit 124 after those script errors. The fixture now uses native
`draw_center` and the existing `get_equipped()` API. Run 4 passed before the
final source-backed empty tint refinement. The first Python comparison used an
unsupported Pillow API; it was corrected without installing dependencies.
No production defect was fixed in these test-only iterations.

Outputs are ephemeral under `/tmp/th-art-loop-20261128/back-slot-preview/`.
Rerun the command above if they disappear. Final PNG hashes:

- `back-empty-restored.png`: `b393df05bd0557a4fe5ac289485dab715f22a565f6f58e675a9390e6d7e17b12`.
- `back-empty.png`: `b393df05bd0557a4fe5ac289485dab715f22a565f6f58e675a9390e6d7e17b12`.
- `back-equipped.png`: `90069930ce59d649fe35ab64caefc7fdbc292aaa69e8e507d9a632384fd24228`.
- `inventory-before-reflow.png`: `f9dcb557a70b958c6c800ee7872d7cd48c12def61d9b7181309fe430ff716bcc`.
- `source-render-rail-comparison.png`: `ab25947c1d2e39f2d68c8776996c0b831845d128a5902cba0c81ef44703438a4`.

## REVIEW / handoff

Full scoped in-session review: no blocking issue for the isolated art fixture or
persistent preference. This is not an independent-agent review and not approval
of production BackSlot. The source/render crop visibly differs in overall rail
size and Weapon occupancy; only relative placement, empty Back tint, source
pixel use and the explicit local checks above are certified.

No ItemData type, gameplay ID, catalog mapping, InventoryData, save, quest,
LAN, runtime manifest, production scene/controller or Agent B file changed.
No purchase, upgrade, equip, login submission or protected-data access occurred
on the source device; its disconnected navigation command returned not found.
Only native fixture data was equipped to check the existing Weapon callback.

Next permitted production step: Agent B publishes/obtains approval of the back
interface and its save/LAN acceptance plan, then resume the original Agent A
BackSlot PLAN. PR publication also requires reconciliation of the shared
integration-target record. Both gates remain open; no commit, push, PR, merge
or main change occurred. The current branch has the intact pre-existing
stat-cell WIP plus the new preview, so stage exact feature paths only when those
gates clear. Preference edits are a separate owner-authorized documentation
change. There is no ready production BackSlot step to execute in this session.


## 2026-11-28 — PR continuation after target reconciliation

The existing standing approval for develop was recovered and independently
verified in current remote/PR evidence. Agent B/A owned status and handoff
records satisfy the old missing-target condition. This supersedes the
provisional PR blocker above; production BackSlot contract approval is still
separate. Stat-cell PR #168 is now integrated, so this preview branch is
fast-forwarded to the current integrated base before its scoped publication.

The already reviewed four-file preview change is committed separately from
owner AGENTS/loop preferences. Revalidate Godot import, this native fixture and
its visual-state comparison against the integrated base before PR. Current
receipts will be under `/tmp/th-art-continue-20261128/back-preview/`; do not
redo completed evidence inventory, brainstorm or art implementation stages.
