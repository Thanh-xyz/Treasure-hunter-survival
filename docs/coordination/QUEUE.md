# THS Recreation Continuous Task Queue

> Coordinator-owned backlog. Tasks are dispatched in parallel waves (up to 3 workers at once) with disjoint write paths.

## Wave 1 — End-to-End Automation Smoke & Real Audit (Read/Artifact-First)
- [ ] **T001** (`worker7` / `ths_adb_art`): Verify live Android ADB connection (`tools/adb_inspect.sh status`), capture current Treasure Hunter Survival screen on connected device `SM_A047F`, and write an ADB UI parity audit report comparing it with Emberfield's current mobile HUD/village (`docs/coordination/tasks/T001/report.md`).
- [ ] **T002** (`worker8` / `ths_core_logic`): Audit `sense/globals/ths_content_database.gd` and `sense/items/ths_box_resolver.gd` against `data/ths_*.json` for any unexposed THS tables (`arena`, `clan`, `final_war`, `viking`, `vip`, `events`, `artifacts`, `collections`), and produce an exact API/architecture spec in `docs/coordination/tasks/T002/report.md` for Wave 2 implementation.
- [ ] **T003** (`worker9` / `ths_meta_qa`): Audit `data/arena/ths_arena.json` + `docs/wiki_cache/arena.md` and design the pure GDScript `ThsArenaService` implementation + test spec in `docs/coordination/tasks/T003/report.md` (ready to code in Wave 2).

## Wave 2 — Parallel Feature Implementation (Next after Wave 1 verified)
- [ ] **T004** (`worker7` / `ths_adb_art`): HUD & Village visual parity fixes identified in T001 (with side-by-side ADB vs Godot render diff).
- [ ] **T005** (`worker8` / `ths_core_logic`): Expose remaining THS JSON datasets cleanly in `ThsContentDatabase` + headless unit tests.
- [ ] **T006** (`worker9` / `ths_meta_qa`): Implement pure `ThsArenaService` (PvP 120s, Clan Arena 180s, +2/-2/0 scoring, Arena 1/2 divisions, 4 event schedules) + `tests/ThsArenaTests.tscn`.

## Wave 3+ Backlog (Continuous Queue)
- [ ] Viking Village runtime (`data/viking/ths_viking.json`) + UI
- [ ] Clan & Siege runtime (`data/clan/ths_clan.json`) + UI
- [ ] Final War runtime (`data/final_war/ths_final_war.json`) + UI
- [ ] Daily / Game / Season Events & VIP runtime (`data/events/`, `data/vip/`)
- [ ] Artifacts, Collections, Cosmetics, Skins, Leaderboards
- [ ] AudioService + SFX/BGM hooks
- [ ] LAN multiplayer replication gaps (`PROTOCOL_VERSION := 8`)
