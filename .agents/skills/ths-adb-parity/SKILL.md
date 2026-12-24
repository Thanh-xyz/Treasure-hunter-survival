---
name: ths-adb-parity
description: Workflow for Worker 7 (ths_adb_art) to inspect live Treasure Hunter Survival screens via Android ADB, map licensed assets-ths sprites, implement Godot UI/art, and produce side-by-side visual diffs.
---

# THS ADB Visual Parity Workflow

1. **Check Device**: Run `tools/adb_inspect.sh status`.
   - If `ADB_STATUS=online`: capture the target screen (`tools/adb_inspect.sh capture <screen_id>`), navigating via `tap`/`swipe`/`back` only as needed to view UI.
   - If `ADB_STATUS=offline`: record `adb_state: offline` and use existing captures in `docs/original-captures/` + `assets/assets-ths/` when sufficient; return `BLOCKED` only if a new live screen is strictly required.
2. **Audit Geometry & Assets**: Measure exact layout proportions (720×1600 portrait logical viewport) and locate authentic sprites in `assets/treasure_hunter/` or `assets/assets-ths/`. Record provenance in `docs/architecture/asset-manifest.json` if adding new assets.
3. **Implement**: Edit ONLY within `Allowed write paths` in `brief.md`. Preserve nearest-neighbor pixel art and integer scaling.
4. **Render & Compare**:
   - Run the relevant deterministic render scene (`godot --headless --path . res://tests/Render*.tscn`).
   - Generate side-by-side proof with `tools/adb_inspect.sh compare <orig.png> <render.png> docs/reports/visual-diffs/<task_id>.png`.
5. **Validate**: Run `./tools/run_all_tests.sh` and return the single contract JSON object.
