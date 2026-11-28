# Grouped Treasure Hunter Asset Library

Owner-confirmed design source, 2026-11-28:
`/home/thanh/Documents/1.Projects/emberfield/assets/treasure_hunter`

This is the user's already grouped asset library in the main checkout of the
same Emberfield repository. Read it first when selecting art. Work and write
only in the assigned Agent A art worktree; this source path is not permission
to edit, move, rename or commit in the main checkout. Keep the library read-only.

Use the following order for asset discovery:

1. Look up the matching group below and inspect the actual supplied asset.
2. If the same bytes are already imported into the current art worktree, reuse
   that target/asset ID instead of duplicating it.
3. Selectively import only missing verified assets and record grouped source
   path, original/source evidence, dimensions/alpha and hashes in the manifest.
4. Use raw `/home/thanh/Documents/1.Projects/assets-ths` exports/Unity metadata
   only for missing files, sprite/clip/pivot/PPU facts or identity validation.

Runtime captures remain the fidelity check for position, size, spacing and
states. Group/folder names are discovery aids, not proof of a gameplay ID,
active runtime state, animation order or source-to-gameplay equivalence.
Preserve exact pixels and transparent canvases; no bulk copying. Provenance
and local_only scope/approval gates are unchanged. Public availability of the
Git repository does not authorize uploading new supplied asset pixels.

## Group index

Counts below were measured on 2026-11-28. Art-file counts exclude `.import` and
`.uid` metadata; they are discovery snapshots, not counts of unique sprites.
Some filenames may be aliases or variants; compare actual bytes/pixels first.

| Group | Art files | Metadata files | Subgroups |
| --- | ---: | ---: | --- |
| `animations/` | 3,745 | 3,745 | `attack`, `death`, `general`, `idle`, `ready`, `run` |
| `backgrounds/` | 165 | 165 | `seasonal_banners`, `title_login` |
| `bosses/` | 78 | 78 | `frames`, `icons`, `sheets` |
| `character/` | 2,952 | 2,952 | `back`, `base`, `boots`, `cloth`, `eye`, `facehair`, `hair`, `helmet`, `modular` |
| `field/` | 4 | 4 | Files directly in group |
| `items/` | 288 | 288 | `consumables`, `gear`, `ingredients`, `materials`, `potions`, `weapons` |
| `map/` | 1,024 | 1,024 | `buildings`, `chests`, `nature`, `rocks`, `structures`, `terrain` |
| `monsters/` | 575 | 575 | `frames`, `icons`, `sheets` |
| `mounts/` | 5,978 | 5,978 | `frames`, `icons`, `sheets` |
| `npcs/` | 23 | 23 | `donx`, `general`, `kai`, `malice`, `mira`, `nami` |
| `pets/` | 2,639 | 2,639 | `eggs`, `frames`, `icons`, `sheets` |
| `ui/` | 1,854 | 1,854 | `badges_rarity`, `buttons`, `controls`, `emojis`, `icons`, `selection`, `title` |
| `vfx/` | 970 | 970 | `auras_buffs`, `magic`, `melee`, `traps` |

## Immediate verified lookups

These grouped files were matched by exact SHA-256 to the worktree's selected
assets, so future sessions can use them without repeating raw extraction.

### character header background

Worktree: `assets/treasure_hunter/ui/reference/login_tab_inactive.png`.

- Grouped source: `ui/icons/login_tab_1_6566.png`.
- SHA-256: `12404b527b68844e5f374fb7be32c6eac67b88d03762eddbd03f60d5b8c2a580`.

### empty helmet

Worktree: `assets/treasure_hunter/ui/reference/icon_equipment_helmet.png`.

- Grouped source: `ui/badges_rarity/icon_slot_helmet.png`.
- SHA-256: `4eaa98c9fa309376423263b84a6ae205934be245775e3cdef39ad1e8f4aa48ba`.

### empty armor

Worktree: `assets/treasure_hunter/ui/reference/icon_equipment_armor.png`.

- Grouped source: `ui/badges_rarity/icon_slot_armor.png`.
- SHA-256: `18a3cddf22dcaf9d59d76f2ef3573508c548a3077f2401e019b9615ac4fe18ec`.

### empty boots

Worktree: `assets/treasure_hunter/ui/reference/icon_equipment_boots.png`.

- Grouped source: `ui/badges_rarity/icon_slot_boot.png`.
- SHA-256: `302325ae18ccaea0be627a3f440861ae17ae2b0f0348795b880a9359aa3fe136`.

## Fonts and missing metadata

No TTF/OTF/FNT/WOFF font file was found in this grouped library snapshot.
Use source metadata to identify a missing font before selecting or extracting it.

The active character header Image was traced to source Sprite Login_Tab_1
(sharedassets1.assets path ID 6566). This matches the existing inactive login
tab background; do not pick a different panel by filename. Its source border,
pivot and PPU are in the current character-header scout evidence/report.
The header font identity is FVF Fernando 08; exact font consumption remains a
separate scoped art implementation step, not an assumed global theme change.

## Resume convention

Read AGENTS.md, ths-art-loop and current Agent A status/handoff first. Continue
the active unfinished feature, then use this index to select the next ready
source-backed art task. Do not re-capture completed login screens or repeat
completed asset inventory/implementation stages without a concrete new gap.
