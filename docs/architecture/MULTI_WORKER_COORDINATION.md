# Multi-Worker Coordination Guide — Treasure Hunter Survival Recreation

- **Established**: 2026-12-23
- **Base branch**: `develop` (synchronized from `feature/authentic-treasure-hunter-logic`, `SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8`)
- **Primary goal**: Exact, evidence-backed recreation of *Treasure Hunter – Survival* using authorized sources (`assets/assets-ths/`, `https://wiki.treasurehunter.asia/`, `docs/original-captures/`, and licensed art under `docs/legal/Mega Combat Asset Usage License Agreement.pdf`).

---

## 1. Branching & Worktree Protocol

1. **Single source of truth**: Every worker branch MUST fork from the latest synchronized `develop` (never from stale `main` or pre-v8 branches).
2. **One isolated worktree per active worker**: Never run two editing workers inside the same working directory.
3. **Branch naming**: `worker/<role>/<short-feature>` (for example `worker/meta/arena-runtime`, `worker/art/inventory-hud-polish`).
4. **Integration**:
   - Workers commit only to their own feature branch.
   - The coordinator reviews diffs, runs `./tools/run_all_tests.sh`, and merges approved branches into `develop` one at a time.
   - Never push, rewrite history, or commit directly to `main` without explicit owner approval.

---

## 2. Worker Ownership Boundaries (Parallel-Safe Lanes)

Assign at most **one** worker per lane at a time so edits do not collide:

| Lane | Owned Paths | Responsibilities |
| --- | --- | --- |
| **Art & UI (`art`)** | `assets/treasure_hunter/**`, `docs/architecture/asset-manifest.json`, `sense/art/**`, `sense/ui/**` (layout/visuals), `tests/Render*.tscn` | Pixel-faithful HUD, menus, paperdoll parts, monster/boss/pet/mount visuals, VFX, deterministic render diffs. |
| **World & Core Loop (`world`)** | `sense/maps/**`, `sense/entities/npcs/**`, `sense/entities/player/**` (movement/dig/interact) | Overworld rings, village layout, dig plots, world chests, NPCs, gathering, zone transitions, death penalties. |
| **Combat & Bosses (`combat`)** | `sense/combat/**`, `sense/components/**`, `sense/entities/enemies/**`, `sense/skills/**` | Damage formulas, status effects, monster/elite AI, world boss schedules/phases/rewards, skills. |
| **Meta Systems (`meta`)** | New subsystems under `sense/systems/**` + data bindings for `data/arena/`, `data/clan/`, `data/final_war/`, `data/viking/`, `data/vip/`, `data/events/`, `data/artifacts/`, `data/collections/`, `data/leaderboards/` | Runtime implementation of THS systems currently present only as synchronized JSON tables. |
| **Items, Economy & Companions (`economy`)** | `sense/items/**`, `sense/entities/companions/**`, `sense/entities/pets/**`, `sense/ui/crafting/**`, `sense/ui/inventory/**` (logic) | Cards, boxes, gear crafting/fusion/upgrade, socket stones, pets/mounts, titles, shops, currencies. |
| **LAN & Save/QA (`qa`)** | `sense/network/**`, `sense/globals/save_service.gd`, `tests/**`, `tools/**` | Save compatibility (`SAVE_VERSION := 8`), LAN replication (`PROTOCOL_VERSION := 8`), automated test suites, regression guards. |

### Shared Contract Files (Coordinator Approval Required)
Edits to these files affect multiple lanes and MUST be coordinated before editing:
- `project.godot` (autoloads, input map, main scene)
- `sense/globals/game_state.gd`, `sense/globals/game_event.gd`, `sense/globals/save_service.gd`, `sense/network/lan_session.gd`
- `data/manifest/ths_source_manifest.json`

---

## 3. Legacy Data Migration Policy

All 12 non-`ths_` JSON files in `data/` (`bosses.json`, `statuses.json`, `mounts.json`, `pets.json`, `balance.json`, `templates.json`, `gems.json`, `spawn_rules.json`, `appearance.json`, `dig_tiles.json`, `loot_tables.json`, `overworld.json`) are **still actively referenced** by runtime code and tests.
- Do **not** delete any legacy data file until every code/test reference is migrated to its `ths_*.json` equivalent and save migration tests pass.
- All 25 synchronized `ths_*.json` datasets are validated by `python3 tools/validate_ths_data.py` (0 errors required).

---

## 4. Mandatory Validation Gate

Before any worker marks a task ready for coordinator integration, run:

```bash
./tools/run_all_tests.sh
```

This runs:
1. `python3 tools/validate_ths_data.py` (schema, provenance manifest, SHA-256 checks)
2. All 15 Godot 4.6 headless suites (`ThsLogicTests`, `CharacterPaperdollTest`, `SaveFixtureTests`, `ProvenanceTests`, `OverworldTests`, `CombatTests`, `CompanionTests`, `BossTests`, `EquipmentSystemTests`, `WorldDataTests`, `SurvivalTests`, `InventoryTransactionTests`, `LegacySystemTests`, `AppearanceTests`, `ArtCatalogTests`) with isolated `XDG_DATA_HOME`/`XDG_CONFIG_HOME` in `/tmp`.

Visual/UI tasks additionally require deterministic render evidence from the matching `tests/Render*.tscn` scene.
