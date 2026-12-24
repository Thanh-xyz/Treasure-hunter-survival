# Overworld report (owner request 2026-11-09)

Stage: IMPLEMENT → TEST → REVIEW (self) on branch `feature/overworld` (from `feature/appearance-hud`).

## Request

"Village in the centre, then 3 regions around it, a wider map: zone 1 from −100,−100 to 100,100,
zones 2 and 3 likewise", "make the art smoother", "colours between regions should be completely
different", and "find free art online for anything missing".

## What changed

- **One continuous overworld** (`sense/maps/world/overworld.gd`/`.tscn`) replaces the town scene
  as zone `town`.
  - The layout is square rings in tiles from the centre: village ±14, Meadow ±100, Ash ±200 and
    Snow ±300. Borders wobble ±5 tiles.
  - Each ring reuses the roster, mini-bosses and area boss of its old field zone (greenwood /
    cinderwaste / frostvale).
  - Crossing into a ring emits that zone's `zone_entered`, so travel quests still complete.
  - Content streams in 16×16-tile chunks around the player, and around LAN peers on the host.
  - World-boss altars are per region. Card bosses work only in their region.
- **Pure rules** live in `WorldLayout` (`sense/maps/world/world_layout.gd`) and come from data in
  `data/world/overworld.json`. Every peer builds the same world.
- **Smoother art:**
  - The ground is drawn at integer scale 2, so one tile is 32 world px. Every art pixel is now the
    same size as the sprite pixels; before, the ground was 1× and the sprites 2×.
  - The ground uses each region's plain tile with rare variants, plus 9-sliced patches. The old
    random mix of edge tiles caused the stripes and the chequered borders.
  - Transparent decals (grass tufts, ash rubble and bones, snowy tufts) come from the CC0 Ninja
    Adventure `TilesetFloorDetail` / `TilesetFloorB`.
  - Each region has its own ground and no blending: village light grass, Meadow dark grass, Ash
    taupe, Snow white. The test checks that no ground cell is shared between regions.
  - The compact village has a dirt plaza, forge, shop, two houses, portal, torii exit and
    surrounding trees, all positioned from data.
  - Dig plots now draw CC0 nature sprites per tile type instead of flat-coloured squares: soil
    mound, root, rock, gem rock, crystal, snowball, ice cube, plus a dug hole when depleted.
    Sprite cells are listed in `data/world/dig_tiles.json`.
- **Fix:** removed the stale `animation = "move_right"` from `player.tscn`, which logged an error
  on every start.

## Assets

`TilesetFloor`, `TilesetHouse`, `TilesetFloorDetail` and `TilesetFloorB` (Ninja Adventure, CC0)
are copied into `assets/ninja_adventure/Backgrounds/Tilesets/` and registered with
`tools/provenance/register_third_party.py`.

## Validation

- `tools/run_tests.sh`: **ALL PASSED**. That covers 13 suites, including the new
  `OverworldTests`, plus the 3 LAN two-process harnesses.
- `OverworldTests` covers:
  - ring borders on all four sides;
  - the ±300 limit;
  - altars in their regions;
  - no shared ground between regions, and every sampled tile using its own region's ground;
  - patches staying inside one region, at least 2×2;
  - decals coming from their own region;
  - the village layout on the plaza;
  - the scene itself: start in the village with no monsters there, chunk load and unload,
    entering the Ash emits `cinderwaste`, ash dig plots with sprites, and the boss card refused in
    the village and working in the Ash.
- Known harness warnings: "Player: HUD not found" in headless tests, and the release provenance
  gate stays at 17 unverified (unchanged; it is reported, not counted).
- Renders (`tests/RenderOverworld.tscn`): village, village edge, Meadow/Ash, Ash/Snow and deep
  Snow were reviewed.

## Risks / open items

- The old `FieldMap` scenes (greenwood / cinderwaste / frostvale) and `town.tscn` remain. Combat
  and boss tests still use them. Retire them in a later cleanup.
- Species art follow-up (same day, after the owner downloaded the packs):
  - **Used:** Tiny Creatures by Clint Bellanger (CC0; `License.txt` in the archive), copied to
    `assets/tiny_creatures/` (`Tilemap/tilemap_packed.png` and `License.txt`) and registered.
    - It replaces the rabbit (3 bunny pets; dark and frost tints), tortoise (Moss Turtle pet and
      Shell Tortoise mount), stag, wolf (icy tint), rhino and eagle placeholders.
    - The art is one frame per creature. Pets hop and mounts bob while they move. The rabbit is
      drawn facing left, so it is flagged `faces_left` and the flip logic inverts for it.
    - Render: `tests/RenderCreatures.tscn`.
  - **Not used:**
    - `All.zip` (side-view "Wild Animals") and `sTurt_Move.png` contain no licence file, so they
      stay out until a licence is confirmed.
    - The Seasons of Forest sample (CC0, licence included) is not used yet. Candidates: doe, fox,
      owl, squirrel and frog with 4-direction animation.
  - Wolf art is a front-facing sitting wolf (the pack has no side-view wolf).
  - Release provenance: verified 14 → 15; 17 unverified unchanged.

## Next stage

Owner review of the renders and gameplay. After the owner downloads the animal packs: verify
their licences, register them and replace the placeholders.

## Follow-up 2 (owner request 2026-11-09): riding pose, dense plots, stone slices

- **Riding pose:**
  - The rider sits in the saddle. A small shader (`sense/art/shaders/rider_seat.gdshader`) hides
    the outfit's legs below the hip line while mounted.
  - The hip line sits `saddle` of the way down the mount frame: default 0.22, overridable per
    mount in `mounts.json`.
  - Mounts stay at integer scale 2, so pixels match. Dig dips and resets keep the rider seated
    (`_rider_base`).
- **Dig plots everywhere:**
  - 26 plots per 16×16-tile chunk in every ring (about 10% of tiles), placed away from props.
  - Chunks that straddle the village edge now fill their outer tiles too.
- **Stone slices:**
  - The map is cut into 20×20-tile slices. Each slice yields one socket-stone type from its
    ring's pool (`overworld.json → slices`).
  - Neighbouring slices in a ring never share a type. Each slice colour is built from non-zero
    column and row steps.
  - A finished dig adds that slice's stone with a chance of 30% in the Meadow, 35% in the Ash and
    40% in the Snow. Tiers rise with the ring:

    | Ring | Tier 1 | Tier 2 | Tier 3 | Tier 4 |
    |---|---|---|---|---|
    | Meadow | 85% | 15% | – | – |
    | Ash | 45% | 45% | 10% | – |
    | Snow | – | 55% | 38% | 7% |

  - Walking into a slice shows "<Stone> vein — dig here for <Stone>s".
  - These are provisional balance numbers; tune them after playtests.
- **Tests:** `OverworldTests` now also checks:
  - slice stones belong to their ring's pool, and neighbouring slices differ;
  - every stone and tier in the tables exists;
  - the drop rate matches the configured chance;
  - plot density per chunk;
  - every plot rolls its slice stone;
  - slice tracking under the player;
  - mount and dismount seat state.
- **Full suite:** ALL PASSED.
