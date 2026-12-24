# T041 — Crafting and appearance service browsers

## Stage and authorization

Stage: IMPLEMENT → TEST → local REVIEW, ready for coordinator review/integration.
The user's T041 implement contract is approval for this bounded plan and explicitly
requests a commit on `worker/art/base`. No push or PR is authorized or performed.

Read-only scout inspected the worker contract, coordination guide, Worker 7 role,
parity skill, both target UI files and both newly merged static services. The
implementation choice was to reuse the existing paged browser and panel chrome,
not introduce a second UI architecture or invent missing crafting data.

## Implementation and data fidelity

- Added `crafting` and `appearance` to the existing 13 routes, titles and drawer.
  The seven legacy tabs, explicit `ThsMetaPanelScript` preload,
  `GemPanel.apply_panel_chrome()` and `view_changed(view: String)` remain intact.
- Crafting datasets call `get_all_equipment_templates()`, `get_all_gems()`,
  `get_all_ingredients()` and `get_equipment_balance()` directly.
  Equipment preview calls `get_equipment_template()`, `preview_upgrade_cost()`
  and `preview_upgrade_multiplier()`; gem preview calls `get_gem()` and
  `can_fuse_gems()`. Slot/tier filters include a distinct unpublished/null tier.
  Recipe/template choice, level and hypothetical same-ID count are interactive.
- **Service limitation, not invented content:** T035 supplies no THS recipe or
  ingredient-quantity API and no enhancement probability. Its equipment and gems
  are explicitly legacy/provisional, separate from synchronized THS ingredients.
  The UI says so, labels missing requirements/costs/rates
  `unpublished_on_wiki`, distinguishes maximum level/tier, and describes growth
  as a total budget multiplier rather than per-stat scaling. The default six
  stones are an explicitly hypothetical input checked through the service,
  not an asserted THS recipe or a player inventory count.
- Appearance calls `get_skins_by_section()` for body/eyes/face_hair/hair and
  `get_cosmetics_by_section()` for avatar_frames/emojis: 636 + 81 records.
  Uses exact raw source `rareType` filters and eight-record pagination.
  Compact cards show source names, IDs, rarity and icon URLs without guessing
  texture mappings or ownership.
- Paperdoll Layer Preview is explicitly a **semantic visibility preview**, not
  an assembled sprite render. Hair/bald, facial hair, helmet, boolean allow_hair
  and boots switches build detached hypothetical slots. All seven output
  visibility indicators come directly from `resolve_paperdoll_layers()`.
  Default body/eyes are not assigned fabricated catalog IDs. Helmet/boots
  descriptors are visibly hypothetical and never inventory IDs.
- New controls only update local UI, call static services and render labels.
  No transaction, inventory mutation, currency spend or persistence call was
  added. Existing unrelated `GameMenu.close()` persistence behavior is unchanged.
  No new production asset was imported, so no provenance manifest edit is needed.

## Validation evidence

1. `./tools/adb_inspect.sh status`: **ADB_STATUS=online**, SM_A047F,
   720×1600. Read-only capture found the reference game at login. No taps,
   credentials entry, login or account action performed. Account fields in the
   retained screenshot were redacted. This is device evidence, not a matching
   crafting/appearance screen or a claim of pixel parity with the original UI.
2. Scoped harness:

   ```sh
   XDG_DATA_HOME=/tmp/opencode/T041/render/data \
   XDG_CONFIG_HOME=/tmp/opencode/T041/render/config \
   LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . \
     --rendering-method gl_compatibility --resolution 720x1600 \
     res://docs/coordination/tasks/T041/RenderCraftingAppearance.tscn
   ```

   Exit **0**, Godot **4.6**, Mesa **llvmpipe**, **712 checks** passed:
   all 15 views/all datasets, routing signal, all seven legacy tabs, exact new
   filter subsets, page boundaries, template/level preview, fusion count and
   max tier, all six appearance sections/totals, and 32 combinations of layer
   inputs (including independent bald/helmet/allow_hair and bare-feet checks).
   Both screenshots are **720×1600**. Zero `SCRIPT ERROR:` / `Parse Error:`.
3. `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T041/gate`:
   exit **0**, **33 passed / 0 failed** (the hardened gate currently includes
   more suites than the older 15-suite contract description).
   All 33 complete logs are copied to `T041/gate/`. Zero `SCRIPT ERROR:` /
   `Parse Error:` across those logs and the scoped render log.
4. `git diff --check`: exit **0**. Local diff review confirmed only the two
   authorized production UI files are changed; no services, data, runner,
   saves, LAN or project settings changed. Pre-existing unrelated untracked
   files were left alone and excluded from staging.
5. Visual review of both rendered PNGs: navigation, selectors, disclaimers,
   crafting output, all seven visibility indicators and pagination are legible
   inside the 720×1600 viewport. The inherited outer menu scroll exposes the
   remaining content; the catalog body retains its inner scrolling behavior.
   `combine_proofs.py` creates the required **1456×1636** side-by-side proof
   with truthful implementation-render labels, not misleading ORIGINAL labels.

## Non-failing diagnostics

`validation.log` lists exact grouped counts. The Xvfb render reports unavailable
XCreateIC and V-Sync configuration. Gate diagnostics include intentional invalid
JSON/corrupt-save fixtures and backup/refused-invalid-snapshot warnings,
ambiguous/missing ID fixtures, missing shop-item fixture, HUD fallback warnings,
seven ObjectDB leak warnings and one four-resources-at-exit error. These are
retained, not hidden; the hardened gate still returned 33 passes and zero script
or parse diagnostics. The scoped render itself has no resource-leak report.

## Handoff / remaining limits

- Stable routes: `crafting`, `appearance`; existing signal and tabs unchanged.
- Evidence: `crafting.png`, `appearance.png`, `render.log`, `gate.log`, `gate/`,
  `adb_status.log`, redacted live capture, `validation.log` and the combined proof
  at `docs/reports/visual-diffs/T041_crafting_appearance.png`.
- No claim of live reference-game screen parity: the device was at login.
- Full executable crafting transactions, published THS recipes/rates, inventory
  ownership and sprite-asset mapping are outside this read-only UI task.
- Next stage: coordinator cross-review, then integrate the requested commit;
  do not push or open a PR without owner instruction.
