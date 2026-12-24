# Game Design Document: Treasure Hunter Survival
## Original 2D Pixel-Art Survival RPG

**Document Version:** 1.0.0  
**Status:** Approved for Implementation Blueprinting  
**Author:** Lead Game Systems Designer & Autonomous Game Dev Team  
**Engine:** Godot 4.x (GDScript)  
**Target Platforms:** Linux Desktop, Windows Desktop, Web (WASM/WebGL2), Local LAN Multiplayer  

---

## 1. Executive Summary & Vision

### 1.1. Title & Working Identity
- **Working Title:** *Treasure Hunter Survival* (THS)
- **Tagline:** *"Forge your legend from dust and steel — no levels, only gear, skill, and grit."*
- **Genre:** 2D Top-Down Pixel-Art Survival Action-RPG.
- **Tone & Aesthetic:** Dark fantasy survival world with crisp retro pixel art, high-contrast visual clarity, rich environmental lighting, and rewarding tactical combat.

### 1.2. The Elevator Pitch
*Treasure Hunter Survival* is a top-down open-world survival RPG where player progression is driven entirely by equipment quality, crafting mastery, resource gathering, and territory control rather than arbitrary character levels. Players awaken in an untamed, perilous continent, gather raw timber and ores from destructible terrain, battle aggressive wild beasts and mythical horrors, construct a fortified home village with automated production, and venture deep into hazardous biomes in pursuit of world-spawned treasure chests that spark emergent, high-stakes combat encounters.

### 1.3. Core Development Philosophy
1. **Build From Zero:** Clean architecture designed specifically for Godot 4.x. Completely independent of any legacy codebases or third-party templates.
2. **Offline-First Resilience:** The game functions completely offline in single-player mode with local atomic persistence. Local network (LAN) multiplayer connects seamlessly via host-authoritative networking without needing internet or cloud accounts.
3. **True Gear-Based Progression:** Zero artificial character level gates. A player equipped with a forged dragon-forged blade and runic armor survives in volcanic ruins because of their gear preparation, tactical positioning, and upgrade choices—not because a number beside their avatar reached 50.
4. **Meaningful Exploration & High-Stakes Treasure:** Treasure chests are not generic static containers littered everywhere; they are scheduled, world-announced events in hostile territories requiring collected keys, daring players to risk life and loot for legendary rewards.

---

## 2. Core Gameplay Pillars

```mermaid
flowchart TD
    P1["Pillar 1: Gear-Driven Survival<br/>(No Character Levels)"]
    P2["Pillar 2: Contested Treasure Hunting<br/>(High-Stakes World Events)"]
    P3["Pillar 3: Interactive World & Gathering<br/>(Destructible Tiles & Digging)"]
    P4["Pillar 4: Settlement & Village Forge<br/>(Placement, Defense & Offline Mining)"]
    P5["Pillar 5: Tactical Modular Combat<br/>(Weapon Archetypes & Paperdoll Rig)"]

    P1 --- P2 --- P3 --- P4 --- P5
```

### Pillar 1: Gear-Driven Survival (Zero Character Levels)
- Progression is 100% tangible: Player attributes ($HP$, Attack, Defense, Critical, Speed) come from equipped armor, weapons, socketed upgrade stones, companion pets, and mount bonuses.
- Item stats roll dynamically within defined range brackets (`[minValue, maxValue]`), rewarding players for hunting superior drops and crafting higher-tier variants.
- Upgrading items scales compounding costs at a 1.5x exponential rate per level, establishing deep end-game resource sinks.

### Pillar 2: Contested Treasure Hunting
- The signature thrill of the game. Special Diamond and Undead chests spawn at scheduled intervals at hazardous world coordinates.
- Keys must be discovered or crafted.
- Opening a chest requires an uninterrupted 3-second channel, forcing players to secure the perimeter against aggressive monsters and rival hunters.

### Pillar 3: Interactive World & Destructible Gathering
- The world is alive and harvestable: Trees, mineral nodes, rock outcroppings, and ruins have discrete health bars.
- Striking resources with appropriate tools harvests materials while inflicting visible progressive cracking.
- Standing still on terrain allows manual excavation (digging) for buried relics, quest tokens, and secrets.
- Destroyed nodes naturally regenerate over a balanced respawn timer, keeping the open world sustainable.

### Pillar 4: Settlement Construction & Offline Production
- Players claim a village territory and place buildings on a modular grid.
- Village structures include Town Hall (`Main Building`), Vault (`Storage`), `Forge`, `Pet Stable`, automated extractors (`Gold Miner`, `Diamond Miner`), and automated defense turrets (`Archer`, `Cannon`, `Frost`, `Venom` towers).
- Miners accumulate resources over real-world time, allowing players to log off and return to gathered wealth capped by storage tier capacity.

### Pillar 5: Tactical Modular Combat
- Three distinct weapon archetypes with asymmetric gameplay feels:
  - **Swords:** Balanced damage, standard reach, moderate swing rate.
  - **Battleaxes:** Devastating single-hit damage, wide swing arc, slower recovery.
  - **Daggers:** High-frequency strikes, rapid mobility, high critical chance.
- Visually supported by a modular 2D paperdoll rendering rig where equipped gear immediately displays on the character model.

---

## 3. The Core Gameplay Loop

```mermaid
flowchart TD
    A["Explore Open World"] --> B["Harvest & Mine Destructible Nodes"]
    B --> C["Engage Biome Monsters & Bosses"]
    C --> D["Gather Loot, Ores & Keys"]
    D --> E["Return to Village Forge"]
    E --> F["Craft Higher-Tier Gear & Upgrade Items"]
    F --> G["Expand Village & Defenses"]
    G --> H["Track World Chest Alerts & Quests"]
    H --> I["Venture into Contested Treasure Zones"]
    I --> J["Unlock Rare Artifacts & Mounts"]
    J --> A
```

### Loop Breakdown:
1. **Survive & Harvest:** Navigate the biome, mine copper/iron/mithril veins, chop timber, and monitor ambient threats.
2. **Combat & Loot:** Hunt wild beasts, elite champions, and regional dungeon bosses to acquire recipe fragments, monster trophies, and chest keys.
3. **Craft & Refine:** Spend gathered ingots and currencies at the Village Forge to craft next-tier armor pieces and weapons.
4. **Fortify Settlement:** Reinvest Clan Diamonds into expanding automated resource miners and building defensive towers.
5. **Compete for World Treasure:** When a global chime signals a Diamond Chest spawning in the central volcanic wasteland, equip your fastest mount, ride to the epicenter, defeat the guardian, and unlock fortune.

---

## 4. Player Experience & Pacing

### 4.1. The Early Game (Hours 0–2: Green Wilderness)
- **Goal:** Learn movement, harvest first timber and stone, construct basic stone hatchet and bronze sword.
- **Threats:** Low-aggro Forest Slimes and Spiked Boars.
- **Milestone:** Erect the Village Main Building, construct basic storage chest, and complete beginner guide quests from NPC Mira.

### 4.2. The Mid Game (Hours 2–8: Undead Forest & Frozen Highlands)
- **Goal:** Farm iron and mithril, craft Tier 2/3 armor, acquire first rideable horse mount, hatch pet companion egg.
- **Threats:** Fast Cave Spiders, armored Skeleton Knights, and the territorial Swarm Overlord boss.
- **Milestone:** Craft an Undead Key, survive the nighttime crypt spawn, and open the Undead Chest.

### 4.3. The End Game (Hours 8+: Volcanic Caldera & Sunken Ruins)
- **Goal:** Forge mythical Dragon-scale gear, max out weapon sockets with Tier 30 upgrade stones, build multi-element village defense towers.
- **Threats:** The Ancient Wyrm and Red TRex bosses, extreme environmental heat/blizzard hazards, lethal PvP skirmishes in LAN multiplayer.
- **Milestone:** Secure the Center Diamond Chest in the heart of the Volcanic Caldera.

---

## 5. Visual Hierarchy & Art Direction

### 5.1. Pixel-Art Aesthetic Specifications
- **Virtual Resolution:** $480 \times 270$ native rendering upscaled cleanly to $1920 \times 1080$ (4x integer scale) or $2560 \times 1440$ (5.33x scale) with point filtering.
- **Grid Standard:** 32x32 pixel terrain tiles; 48x48 / 64x64 character and creature bounding frames.
- **Palette Control:** Consistent 64-color master palette with dark fantasy saturation rules:
  - Low-saturation backgrounds allow high-saturation foreground items, damage floaters, and interaction sparkles to pop clearly.
  - 1-pixel dark outline around all interactive characters, enemies, and chests.
  - Distinct elemental telegraphs: Orange (Physical / Heavy), Blue (Magic / Frost), Purple (Venom / Poison), Crimson (Fatal / Boss AOE).

### 5.2. Lighting & Atmosphere
- 2D CanvasModulate system for a dynamic day/night environmental cycle.
- Nightfall brings ambient gloom, torchlight halos around the player, glowing eyes on nocturnal monsters, and illuminated village lanterns.

---

## 6. Offline-First & LAN Multiplayer Modes

### 6.1. Single-Player Offline Mode
- 100% self-contained. Runs an internal server loop on `localhost` with zero external dependencies, no telemetry, and no mandatory login.
- Saves stored locally as versioned, atomic JSON files in the user profile directory.

### 6.2. Local LAN Multiplayer Mode (2–4 Players)
- Host/Join architecture powered by Godot’s High-Level Multiplayer API (`ENetMultiplayerPeer`).
- One player clicks "Host Game" (selecting world save), advertising on local network subnet via UDP broadcast.
- Other players join via local lobby browser or direct IP entry.
- **Strict Authority Rules:**
  - Host acts as the authoritative server, verifying all damage, item drops, crafting rolls, and chest unlocks.
  - Clients run predictive movement with smooth positional interpolation.
  - Configurable PvP toggle: Co-op PvE (friendly fire disabled) vs Full Survival PvP (contest chests and loot drops).

