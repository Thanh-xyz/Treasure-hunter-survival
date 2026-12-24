# Asset & Animation Reverse Engineering Analysis: Treasure Hunter Survival

**Inspection Date:** 2026-11-09  
**Source Catalog:** 23,505 indexed PNG images (`exports/TreasureHunter_UnityPy_images/`)  
**Scope:** Visual anatomy, sprite sheet structures, animation frame timings, pivots, and rendering pipelines.

---

## 1. Visual Style & Pixel Art Profile

### 1.1. Artistic Philosophy & Palette
- **Style:** Dark fantasy 2D pixel art with saturated, high-contrast gameplay elements.
- **Visual Hierarchy:** 
  - Dark, low-saturation ground terrain tiles (deep soil, mossy grass, dark cobblestone) create high legibility.
  - High-saturation, bright foreground interactables (glowing diamonds, gold veins, treasure chests with golden highlights).
  - High-contrast character silhouettes with clear 1-pixel dark outlines (`OutlineAble` component) ensuring instant readability against crowded backgrounds.
- **Color Palettes:** Dominant earthy baseline (forest greens, dark stone grays, obsidian blacks) accented by distinct elemental hues:
  - Cyan / Electric Blue: Undead magic, Frost Towers, Diamond resources.
  - Fiery Orange / Gold: Critical strikes, Fury attacks, Gold Miner buildings.
  - Toxic Violet: Poison traps, Venom Towers, swamp slimes.
  - Blood Crimson: Boss aggro indicators, low health pulses, last-hit notifications.

### 1.2. Pixel Density & Proportions
- **Native Resolution Standard:** Built for pixel-perfect presentation at standard 16x16 / 32x32 / 64x64 grid units.
- **Character Proportions:** Chibi/retro-stylized humanoid proportions (~2.5 heads tall).
  - Head: ~16x14 pixels.
  - Torso: ~20x15 pixels.
  - Limbs: ~4x7 to 6x7 pixels.
  - Total assembled character height: ~36 to 48 pixels tall.
- **Sprite Scaling:** Rendered unscaled (1:1 pixel to world unit or fixed 2x / 3x virtual viewport scaling) with nearest-neighbor point filtering, avoiding blurry sub-pixel distortion.

---

## 2. Image Asset Classification (23,505 Extracted Assets)

| Category Index | Category Name | Asset Count | Percentage | Representative Dimensions | Functional Role |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **01** | **Player Modular Parts & Skins** | 5,769 | 24.5% | 4x7, 6x7, 16x14, 36x48 | Hair, face hair, heads, limbs, eyes, skin suits |
| **02** | **Pets & Companions** | 2,943 | 12.5% | 38x48, 50x50, 64x64 | Follower pet idle and run frames |
| **03** | **Mounts & Steeds** | 2,545 | 10.8% | 49x48, 64x64, 96x64 | Horse/steed idle, run, and gallop frames |
| **04** | **Effects & Projectiles** | 782 | 3.3% | 32x32, 64x64, 128x128 | Slash arcs, magic missiles, shockwave rings |
| **05** | **Armor & Wearables** | 777 | 3.3% | 32x32, 64x64 | Helmets, cloths/cuirasses, boots, capes |
| **06** | **UI Elements & Widgets** | 563 | 2.4% | 32x32, 128x32, 256x256 | Slot frames, progress bars, tab headers, buttons |
| **07** | **Icons & Badges** | 512 | 2.2% | 32x32, 64x64 | Inventory icons, status icons, emojis |
| **08** | **Monsters & Hostiles** | 298 | 1.3% | 32x32, 48x48, 64x64 | Slimes, skeletons, orcs, bats, turtles |
| **09** | **Buildings & Fortifications** | 295 | 1.3% | 64x64, 96x96, 128x128 | Town hall, towers, miners, stables, forge |
| **10** | **Environment & Terrain** | 275 | 1.2% | 32x32, 64x64 | Ground autotiles, trees, rocks, bushes |
| **11** | **Weapons & Tools** | 247 | 1.1% | 32x32, 64x64 | Swords, axes, daggers, bows, pickaxes |
| **12** | **Backgrounds & Banners** | 180 | 0.8% | 512x512, 1536x2048 | Title splashes, seasonal event backdrops |
| **13** | **Materials & Stones** | 148 | 0.6% | 32x32, 64x64 | Upgrade stones 1-30, ore chunks, diamond shards |
| **14** | **Treasure Chests & Keys** | 107 | 0.5% | 32x32, 64x64 | Diamond chest, undead chest, gold keys |
| **15** | **Bosses & Colossi** | 93 | 0.4% | 128x128, 256x256 | Red TRex, Blue Dragon, Orc Warlord |
| **16** | **Consumables & Potions** | 67 | 0.3% | 32x32, 64x64 | Health elixirs, buffs, teleport scrolls |
| **17** | **Color Ramps & Shaders** | 31 | 0.1% | 64x1 | Gradient color lookups for dynamic particle shaders |
| **18** | **NPCs & Questgivers** | 14 | 0.1% | 48x48, 64x64 | Village elder, guide Mira, merchant Donx |
| **19** | **Uncategorized / Atlas Slices** | 7,859 | 33.4% | Various | Unnamed texture atlas fragments and UI cutouts |

---

## 3. Character Construction & Paperdoll Architecture

A critical architectural discovery: **The game does not use monolithic pre-rendered sprite sheets for every character-equipment combination.** Doing so would require billions of permutation frames ($50 \text{ hairs} \times 38 \text{ helmets} \times 38 \text{ armors} \times 53 \text{ weapons} \times \text{frames}$).

Instead, the game implements a **modular paperdoll composite rig**:
1. **Base Skeleton Rig:** A hierarchical bone tree with defined attachment pivots:
   - Root (Feet origin `(0, 0)`)
   - `Pelvis` $\rightarrow$ `Torso` (`(0, 8)`)
   - `Torso` $\rightarrow$ `Head` (`(0, 20)`)
   - `Torso` $\rightarrow$ `Arm_L` (`(-8, 16)`), `Arm_R` (`(8, 16)`)
   - `Pelvis` $\rightarrow$ `Foot_L` (`(-5, 4)`), `Foot_R` (`(5, 4)`)
   - `Hand_R` $\rightarrow$ `WeaponMount` (`(0, 0)`)
   - `Torso` $\rightarrow$ `BackMount` (`(0, 14)`)
2. **Layer Sorting (`SortingObject` with 2,955 instances):**
   - Layer 0 (Backmost): Back/Cape (`Back_X`)
   - Layer 1: Left Arm / Offhand
   - Layer 2: Torso Base Body (`Body_X`)
   - Layer 3: Armor/Cloth (`Cloth_X`)
   - Layer 4: Head Base (`Head`) + Eyes (`Eye_X`)
   - Layer 5: Facial Hair (`FaceHair_X`)
   - Layer 6: Hair (`Hair_X`)
   - Layer 7: Helmet (`Helmet_X`)
   - Layer 8: Feet / Boots (`Boot_X`)
   - Layer 9: Right Arm / Forearm
   - Layer 10 (Frontmost): Weapon (`Weapons_X`)
3. **Directional Symmetry:**
   - Left and right facing are mirrored dynamically via horizontal scale flip (`scale.x = -1`).
   - Up and down facing utilize separate modular head and back sprite attachments (`BodyFront` vs `BodyBack`).

---

## 4. Animation Frame Sequences & Timing

The source reference reveals distinct frame allocations across animation states:

### 4.1. Player Character Animation Cycles
| State | Frame Count | Target Frame Rate | Duration | Loop Mode | Description |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **Idle** | 2 frames | 4–6 FPS | 0.40s | Ping-pong / Loop | Subtle vertical breathing bob (1 pixel torso offset) |
| **Run** | 4 frames | 10–12 FPS | 0.33s | Loop | 4-step leg cycle with opposing arm swing |
| **Attack** | 6 frames | 15–18 FPS | 0.35s | One-shot | Windup (F1–F2), Active Strike (F3–F4), Recovery (F5–F6) |
| **Hit** | 1–2 frames | 15 FPS | 0.15s | One-shot | Brief backward knock-tilt accompanied by white flash shader |
| **Death** | 4 frames | 10 FPS | 0.40s | Hold last frame | Collapse backward onto ground |
| **Digging / Gathering** | 3 frames | 8 FPS | 0.37s | Loop | Downward tool swing against ground tile |

### 4.2. Mount Animation Cycles (84 Mounts)
- **Idle:** 4 frames (gentle head and tail sway).
- **Run / Gallop:** 4–5 frames (high-energy 4-beat gallop cycle).
- **Attack / Stomp:** 7–8 frames (rearing back on hind legs and slamming forehooves).

### 4.3. Pet Animation Cycles (124 Pets)
- **Idle:** 10–15 frames (fluid hovering, floating wings, or expressive ear/tail twitches).
- **Run:** 15–20 frames (rapid following locomotion matching player sprint velocity).
- **Attack:** 6–8 frames (projectile spit, lunge, or magical spin).

### 4.4. Monster & Boss Animation Cycles
- **Standard Hostiles (e.g. Turtle, Snailu, Orc):**
  - Walk: 3–4 frames.
  - Attack: 4–5 frames.
  - Death: 3 frames (poof/dissolve).
- **Major Bosses (e.g. Red TRex, Blue Dragon):**
  - Walk: 6–8 frames (heavy screen-shake step sync).
  - Melee Bite / Claw: 6 frames.
  - AOE Roar / Breath: 10–12 frames (charging particle aura followed by ground shockwave).

---

## 5. Visual Effects (VFX) & Particle Systems

The source data cataloged **2,112 ParticleSystem instances** in Unity data:
1. **Melee Slash Arcs:** Radial sweep textures masked over 0.12 seconds following the weapon pivot.
2. **Shockwaves (`ShockWaveAbility`):** Expanding concentric ring sprites (`128x128`) scaling up from 0.2x to 2.5x with alpha fadeout.
3. **Tile Destruction Bits:** 4 to 8 small square debris particles (4x4 pixels) flung outward with gravity when a rock or tree breaks.
4. **Damage Floaters:** Custom bitmap font numbers bouncing upward with distinct color codes:
   - White: Normal damage.
   - Yellow/Gold: Critical strike (`RpcCriticalDamage`).
   - Red: Fury damage (`RpcFuryDamage`).
   - Green: Healing (`+HP`).
   - Cyan: Shield absorb.
   - Blue/Gray: Dodge notice (`RpcDodge`).

---

## 6. Pivot Points & Coordinate Origins

- **Floor Anchor Standard:** All ground tiles, characters, mounts, and buildings share a bottom-center origin point (`Pivot: (0.5, 1.0)` or `(Width/2, Height)`).
- **Benefit:** Guarantees automatic Y-sorting:
  $$\text{RenderOrder} = \text{floor}(\text{GlobalPosition.y})$$
- Ensures that characters standing behind trees or towers naturally render behind them, while walking in front renders over them without manual sorting hacks.

---

## 7. Asset Usage Restrictions & Original Replacement Blueprint

> [!IMPORTANT]
> **Strict Legal Quarantine:** All 23,505 extracted image files from `assets-ths` are proprietary intellectual property belonging to the original developer. They cannot be packaged, distributed, or imported into our playable game build.

### Original Production Asset Plan `[ORIGINAL DESIGN]`
For our new Godot 4 implementation, we will engineer a 100% original pixel-art asset pack conforming strictly to these reverse-engineered technical specifications:
1. **Character Pack:** Original humanoid base with 4-direction modular hair (6 styles), beards (4 styles), skin tones (3 tones), and clothing sets.
2. **Equipment Pack:** Original 5-piece armor tiers (Bronze, Iron, Mithril, Dragon) and 3 weapon archetypes (Broadsword, Battleaxe, Curved Dagger).
3. **Monster Roster:** 6 distinct original survival monsters (Forest Slime, Spiked Boar, Cave Spider, Skeleton Wanderer, Frost Golem, Ancient Wyrm).
4. **Environment Tileset:** Original 32x32 autotile set covering 3 biomes (Green Wilderness, Dark Cryptlands, Volcanic Ridge).
5. **UI Kit:** Clean original dark-fantasy pixel UI with stone/wood container borders, metallic buttons, and high-contrast font rendering.

