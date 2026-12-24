# Emberfield Agent Rules

These rules apply to the entire repository (folder and Godot `config/name`: `emberfield`).
Emberfield is an **original** 2D pixel-art survival RPG. It aims for gameplay breadth and depth comparable to Treasure Hunter – Survival, built through
independent design, implementation and content. Preserve the existing Godot 4.6 project and its
architecture; never replace it with a new scaffold.

Superseded on 2026-11-07 by owner approval: the earlier "Treasure Hunter Recreation" rules
(pixel parity, runtime captures as visual source of truth, `local_only` extracted assets). Owner confirmation on 2026-11-21 restores active Agent A (art) and Agent B (logic)
work in `/home/thanh/Documents/1.Projects/treasure-hunter/art` and
`/home/thanh/Documents/1.Projects/treasure-hunter/logic`. These are linked Git
worktrees of this Emberfield repository. Keep work isolated in each assigned
worktree; do not move both agents into this main checkout.

## Design sources

- Current design: `docs/design/` (start at `GAME_DESIGN_DOCUMENT.md`) and roadmap
  `docs/design/ROADMAP.md`.
- Current state: `docs/reports/SCOUT_REPORT.md` and companion reports.
- When code and design disagree, record the difference and ask; don't silently pick one.

## Workflow

Use the following stages in order:

`SCOUT -> BRAINSTORM -> PLAN -> HUMAN APPROVAL -> IMPLEMENT -> TEST -> REVIEW -> PR -> MAIN`

- Record the active stage and its evidence.
- Do not silently skip a stage or claim validation that was not executed.
- Human approval may be specific or a standing approval for a clearly defined plan. Stop when
  scope, architecture, a save format, or a shared contract expands beyond that approval.
- Tasks marked 🔒 in the roadmap always need explicit approval before IMPLEMENT.
- Every feature uses a dedicated branch and receives testing and review.
- Never commit directly to `main`, force-push, rewrite history, or delete branches/worktrees
  without explicit approval. Never push or open a PR without the owner asking.

## Originality and assets

The game's title, lore, characters, monsters, bosses, items, icons, maps, tilesets, UI, animations,
quests, dialogue, audio and balance numbers must be original.

- Research the reference game only through lawful public sources (store pages, official site,
  public wiki, public videos). Use it for general mechanics, never for names, text, numbers, maps,
  layouts or art.
- **Treasure Hunter Data Synchronization Authorization (Owner decision 2026-11-11)**:
  The project owner authorizes exact recreation and synchronization of gameplay data, names, numbers,
  stats, formulas, tiers, rarities, drop rates, rewards, progression, and schedules of Treasure Hunter – Survival
  from designated authorized sources (`https://wiki.treasurehunter.asia/`, `assets/assets-ths/code-analysis/configs/`,
  and licensed assets authorized under `docs/legal/Mega Combat Asset Usage License Agreement.pdf`).
  Within the scope of THS data synchronization, this decision supersedes prior originality clauses requiring
  renaming, original balance numbers, or synthetic recreation. Core architectural boundaries remain strictly mandatory:
  preserve save compatibility and migration requirements (`SAVE_VERSION := 8`), preserve LAN networking protocol,
  maintain asset provenance records, adhere to defined workflow stages and testing gates, observe Git safety policies
  (no unauthorized commits, pushes, PRs, or history rewrites), and never bypass platform protections or use
  unauthorized private sources.
- **Asset source authorization (Owner decision 2026-11-09)**: Assets in
  `assets/assets-ths` and `assets/treasure_hunter/**` are permitted for production use in the project,
  authorized by the owner under the license agreement stored at
  `docs/legal/Mega Combat Asset Usage License Agreement.pdf`.
  Character parts, equipment, monsters, props, and UI from `assets-ths` may be integrated directly
  or assembled into modular cut-out rigs / sprite sheets.
- Owner decision 2026-11-09: Assets from `assets-ths` are authorized under the stored license in
  `docs/legal/`. They may be used for modular paperdoll rigs, sprite sheets, items, and UI.
- Owner decision 2026-11-08: Open-source licence-verified packs found online (CC0: Ninja Adventure,
  Kenney, Tiny Creatures, The Pack, Gridwright) remain supported alongside licensed `assets-ths` art.
- Asset priority: original Cinderwild assets → verified-licence assets with documented
  commercial use → new original pixel art → properly licensed third-party packs.
- Every production asset needs a provenance record (source, creator, licence, commercial use,
  modification, attribution, restrictions). Assets without one are `unverified`: allowed in
  development, never in a public or commercial build.
- Reference assets by stable asset ID, not hard-coded paths in gameplay data.
- Do not modify the reference game's data or bypass platform protections.

## Visual style

- 2D pixel art, 16 px tile grid, nearest-neighbour filtering, integer scaling.
- Keep palettes, scale and outline rules consistent (art bible to be added in PLAN).
- Visual features follow `specification -> render -> screenshot -> review -> fix`. Don't claim a
  visual result without a render.

## Implementation boundaries

- Keep gameplay IDs stable unless an approved migration covers saves, quests, LAN snapshots and
  tests (`docs/design/SAVE_MIGRATION_PLAN.md`). Never silently discard player data.
- Gameplay rules live in pure functions/services shared by offline play and the LAN host, never
  only in presentation code or only in `LanSession`.
- Content and balance live in data tables, not UI code.
- Do not install dependencies, convert assets, or change architecture outside an approved plan.
- Do not mark a feature complete without passing tests; placeholders are never "complete".

## Testing

- Godot 4.6 headless suites in `tests/`. Run them with `user://` isolated (for example
  `XDG_DATA_HOME`/`XDG_CONFIG_HOME` pointing at a temporary directory) so real player saves are
  never touched.
- Standard unified gate for all workers: `./tools/run_all_tests.sh` (runs `tools/validate_ths_data.py`
  plus all 15 Godot 4.6 headless suites with isolated `/tmp` storage).
- Multi-worker lane ownership, branching, and integration rules live in
  `docs/architecture/MULTI_WORKER_COORDINATION.md`.
- Report real pass/fail output. Known harness warnings must be listed, not hidden.

## Stage closeout

Every stage reports findings, files inspected or modified, validation evidence, risks,
unresolved questions, and the proposed next stage.
