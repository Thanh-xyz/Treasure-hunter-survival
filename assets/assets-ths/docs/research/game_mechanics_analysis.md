# Game Mechanics & Decompiled Systems Analysis: Treasure Hunter Survival

**Inspection Date:** 2026-11-09  
**Source Reference:** Extracted APK/Unity metadata, 24 JSON configs, 828 `Assembly-CSharp` classes, 1,066 RPC identifiers  
**Purpose:** Comprehensive architectural breakdown of all 14 core gameplay systems to guide 100% independent recreation from scratch.

---

## Evidence Classification Legend

Every finding in this document is labeled with one of five rigorous classification tags:
- `[CONFIRMED]`: Directly supported by unambiguous source code identifiers, configuration tables, or decompiled data structures.
- `[STRONGLY INFERRED]`: Supported by multiple consistent and corroborating independent clues (e.g., matching RPCs, data schemas, and GameObject components).
- `[WEAKLY INFERRED]`: Plausible hypothesis with partial evidence where exact internal implementation details remain unverified.
- `[UNKNOWN]`: Mechanism exists but specific server algorithms or mathematical formulas are absent from client artifacts.
- `[ORIGINAL DESIGN]`: Proposed original implementation architecture for our new game project.

---

## System A: Character System

### 1. System Overview
The character system provides player identity, appearance customization, spatial movement, stat aggregation, damage resolution, life cycle, and inventory connectivity. `[CONFIRMED]`

### 2. Underlying Logic
- **No Traditional Character Levels:** `[CONFIRMED]` Unlike conventional RPGs, player power is not driven by an arbitrary numerical character level (XP grind). Instead, power scales through:
  1. Equipped gear attributes and tier upgrades.
  2. Socketed upgrade stones.
  3. Pet and mount stat bonuses.
  4. Character titles (`CharacterTitle.json`).
  5. Village defense and clan totem buffs.
- **Modular Paperdoll Anatomy:** `[CONFIRMED]` Player avatars are constructed from layered 2D modular sprites (`CharacterBodySprites`, `CharacterCopySprite`):
  - Head (`Head`), Eyes (`Eye_X`), Hair (`Hair_X`, `equipmentType: 0`), Facial Hair (`FaceHair_X`, `equipmentType: 1`), Body Base (`Body_X`, `equipmentType: 7`).
  - Wearable Gear: Helmet (`Helmet_X`, `equipmentType: 2`), Armor/Cloth (`Cloth_X`, `equipmentType: 3`), Boots (`Boot_X`, `equipmentType: 4`), Back/Cape (`Back_X`, `equipmentType: 5`), Weapon (`Weapons_X`, `equipmentType: 6`).
- **Movement:** `[CONFIRMED]` Top-down 4-directional movement controlled by `AuthorativePlayerMovement` and synchronized via `Networkspeed` and `NetworkanimatorSpeed`.

### 3. Inputs and Outputs
- **Inputs:** Player directional input (WASD / D-Pad / Touch Stick), equip/unequip events, damage events.
- **Outputs:** Updated world position, animation state (Idle, Run, Attack), active composite sprite layers, composite stat sheet.

### 4. Dependencies
- Combat System (Health, Hit reactions), Equipment System (Sprite attachments, Stat buffs), Inventory System.

### 5. Relevant Data Structures
- `Card.json` (Equipment types 0, 1, 2, 3, 4, 5, 6, 7, 8, 32).
- `CharacterTitle.json` (149 titles granting passive multipliers).
- `CharacterBodyStatus` and `CharacterHealth` components.

### 6. Important Formulas
- **Composite Stat Calculation:** `[STRONGLY INFERRED]`
  $$\text{TotalStat}_k = \sum \text{EquipmentStat}_k + \text{PetStat}_k + \text{MountStat}_k + \text{TitleStat}_k + \text{TotemBuff}_k$$
- **Health Resolution:** `[CONFIRMED]`
  $$\text{CurrentHP} = \min(\text{MaxHP}, \text{CurrentHP} - \text{DamageTaken} + \text{HealingReceived})$$

### 7. State Transitions
`IDLE` $\rightarrow$ `RUN` $\rightarrow$ `ATTACK` $\rightarrow$ `HIT_STUN` $\rightarrow$ `DEAD` $\rightarrow$ `RESPAWN`.

### 8. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Implement `Player` character with `CharacterBody2D`.
- Use a dedicated `CompositeSprite2D` node with layered canvas items for paperdoll rendering.
- Maintain a clean `PlayerStats` resource recalculated on inventory/equipment change events via signals.

---

## System B: Combat System

### 1. System Overview
Real-time 2D melee and ranged combat featuring weapon archetypes, critical strikes, dodges, counterattacks, active fury bonuses, area-of-effect (AOE) shockwaves, monster aggro AI, and boss encounters. `[CONFIRMED]`

### 2. Underlying Logic
- **Weapon Archetypes:** `[CONFIRMED]` Defined by `equipmentType: 6` with distinct stat profiles:
  - **Swords:** Balanced damage, standard attack interval, moderate critical rate.
  - **Axes:** Heavy base damage, slower attack interval, high fury damage multiplier.
  - **Daggers:** Fast attack speed, lower base damage, high critical strike probability.
- **Stat Type Encoding:** `[CONFIRMED]` Recovered directly from `Card.json`:
  - `Stat 0`: Max Health (`HP`)
  - `Stat 1`: Attack / Base Damage
  - `Stat 2`: Critical Chance (percentage)
  - `Stat 3`: Attack Interval / Cooldown
  - `Stat 4`: Defense / Damage Reduction
  - `Stat 5`: Counterattack Rate
  - `Stat 15`: Movement Speed
  - `Stat 28`: Shockwave / AOE Radius
- **Combat Events:** Handled via explicit RPC calls: `RpcCriticalDamage`, `RpcCriticalBonusDamage`, `RpcFuryDamage`, `RpcCounterAttack`, `RpcDodge`.

### 3. Inputs and Outputs
- **Inputs:** Attack trigger, weapon hitbox overlap, target collision mask.
- **Outputs:** Damage floating numbers, hit stun, knockback vector, death triggers, loot drops.

### 4. Dependencies
- Collision layers (World, Player, Monsters, Hitboxes, Projectiles), Audio/VFX system.

### 5. Relevant Data Structures
- `CombatContext`, `CharacterHealth`, `CharacterBuffs`, `ShockWaveAbility`, `SpawnMobAbility`.

### 6. Important Formulas
- **Damage Dealt:** `[STRONGLY INFERRED]`
  $$\text{Damage} = \max\left(1, (\text{AttackerDamage} \times \text{Multiplier}) - \text{DefenderDefense}\right)$$
- **Critical Hit:** If $\text{rand}(0, 1) < \text{CriticalChance}$, then:
  $$\text{Damage}_{\text{crit}} = \text{Damage} \times 1.5 + \text{CriticalBonus}$$
- **Dodge:** If $\text{rand}(0, 1) < \text{DodgeChance}$, damage is nullified (`RpcDodge`).
- **Counterattack:** When hit, defender has a chance to trigger immediate counterattack damage (`RpcCounterAttack`).

### 7. State Transitions
`READY` $\rightarrow$ `WINDUP` $\rightarrow$ `ACTIVE_HITBOX` $\rightarrow$ `RECOVERY` $\rightarrow$ `COOLDOWN`.

### 8. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Component-based architecture: `HitboxComponent`, `HurtboxComponent`, `HealthComponent`.
- Host/server validates all damage calculations to avoid client manipulation.

---

## System C: World System

### 1. System Overview
A grid/tile-based continuous 2D survival map partitioned into biomes with distinct difficulty tiers, monster populations, ambient hazards, and periodic world events. `[CONFIRMED]`

### 2. Underlying Logic
- **Biomes:** Natural progression through danger tiers:
  1. *Wilderness / Plains:* Starting zone, passive/low-aggro mobs (Turtle, Snailu), abundant basic wood and stone.
  2. *Undead Forest:* Aggressive undead mobs (Spectres, Gravelings), higher tier minerals, Undead Chest spawn point.
  3. *Volcanic / Center Land:* Extreme danger zone, high-level bosses (Red Dragon, TRex), Center Diamond Chest spawn point.
- **Dynamic Tilemap:** Terrain is fully interactable; tiles sustain damage, break, and drop materials, with automated regeneration via `RestoreDamagedTiles`. `[CONFIRMED]`
- **World Spatial Management:** `MMOSpatialInterestManagement` partitioned network synchronization to nearby players.

### 3. Inputs and Outputs
- **Inputs:** Player coordinate queries, chunk streaming triggers, time-of-day clock.
- **Outputs:** Tile rendering, enemy spawns, environmental lighting, world chest spawns.

### 4. Dependencies
- Godot `TileMapLayer`, NavigationServer2D, Save System.

### 5. Relevant Data Structures
- `ServerInfo.json`, `NewArenaConfig.json`, `CharacterMap`, `ITilemap`.

### 6. Important Formulas
- **Biome Difficulty Scaling:** Monster stats scale exponentially by biome tier rather than player level.

### 7. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Dual-layer `TileMapLayer` setup (Ground terrain layer + Interactive props/vegetation layer).
- Coordinate-based chunking system with procedural rules ensuring guaranteed paths and secret clearings.

---

## System D: Resource Gathering

### 1. System Overview
Interactive gathering combining terrain destructibility, manual digging, tool harvesting, and automated village production. `[CONFIRMED]`

### 2. Underlying Logic
- **Damaged Tile Mechanics:** Every harvestable tile (rock, ore vein, tree) possesses an internal health pool managed by `DamagedTileHandler`. `[CONFIRMED]`
- Hitting a tile deducts tile health (`OnDamagedTile`, `GetTileDamage`). When tile health drops to zero, it yields resource drops and enters a respawn queue (`RestoreDamagedTiles`).
- **Digging:** Standing still on eligible tiles allows excavation of buried treasures and quest clues (`Quest 305: Move to any tile and stand still to dig`). `[CONFIRMED]`
- **Automated Harvesters:** Village production miners generate passive resources using `AutomationTile` tokens (`Currency 28`). `[CONFIRMED]`

### 3. Inputs and Outputs
- **Inputs:** Tool strike on tile coordinate, standing-still digging duration.
- **Outputs:** Material items (wood, stone, ores, diamonds), tile destruction particle effects.

### 4. Dependencies
- TileMapLayer, Inventory System, Drop Tables (`Box.json`).

### 5. Relevant Data Structures
- `DamagedTileHandler`, `ClientAutomationData`, `AutoSettingElement`.

### 6. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Maintain a sparse hash map of damaged tiles: `damaged_tiles[Vector2i] = current_durability`.
- Automatically restore tile durability over a configurable interval.

---

## System E: Inventory System

### 1. System Overview
Grid-based inventory with stack management, item locking, protected wallet slots, auto-sell rules, and storage chest integration. `[CONFIRMED]`

### 2. Underlying Logic
- **Protected Wallet:** Players have secure slots (`CmdUnlockWalletInventorySlot`, `CmdGetProtectedItems`) immune to item loss upon death. `[CONFIRMED]`
- **Item Locking:** Players can lock valuable gear (`CmdLockItem`, `CmdUnLockItem`) preventing accidental selling or batch salvaging. `[CONFIRMED]`
- **Auto-Sell Filter:** Advanced quality-of-life mechanism (`SettingAutoSellToggle`, `CmdSaveAutoSellSettings`) allowing players to auto-convert loot below chosen rarity/stat tiers into Gold immediately upon pickup. `[CONFIRMED]`
- **Stacking Rules:** Defined per item via `isStackable`. Currencies and materials stack to 999; equipment does not stack (`isStackable: false`).

### 3. Inputs and Outputs
- **Inputs:** Drag-and-drop, split, consume, lock, discard, move-to-storage actions.
- **Outputs:** Updated slot states, weight/slot capacity checks, item tooltips.

### 4. Dependencies
- UI Framework, Persistence / Save System, Economy System.

### 5. Relevant Data Structures
- `CharacterInventory`, `CharacterWallet`, `ItemUI`, `Item.json`.

### 6. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Pure data-driven `InventoryGrid` resource managing array of `InventorySlot` structs.
- Signals emit on slot modifications (`item_added`, `item_removed`, `slot_updated`).

---

## System F: Equipment System

### 1. System Overview
Five core combat equipment slots (Helmet, Armor, Boots, Weapon, Back) plus cosmetic titles and artifacts, with randomized stat rolls and multi-tier upgrade paths. `[CONFIRMED]`

### 2. Underlying Logic
- **Equipment Slots:** `[CONFIRMED]`
  - `Slot 1 - Helmet` (`equipmentType: 2`)
  - `Slot 2 - Armor / Cloth` (`equipmentType: 3`)
  - `Slot 3 - Boots` (`equipmentType: 4`)
  - `Slot 4 - Back / Cape` (`equipmentType: 5`)
  - `Slot 5 - Weapon` (`equipmentType: 6`)
  - `Slot 6 - Artifact` (`equipmentType: 14`)
- **Randomized Stat Roll Range:** `[CONFIRMED]` Every item in `Card.json` defines stats with `minValue` and `maxValue`. When dropped or crafted, the actual stat value rolls randomly within that range.
- **Upgrade Mechanics:** Items possess an upgrade level. Upgrades require Gold (`currencyId: 1`) or Diamonds (`currencyId: 2`). Cost scales compounding by `upgradeLevelRate: 1.5` per level. `[CONFIRMED]`
- **Socketing / Enhancement:** Upgrade Stones (`Stone_1` through `Stone_30`, `equipmentType: 15`) can be fused into equipment to augment base attributes. `[CONFIRMED]`

### 3. Inputs and Outputs
- **Inputs:** Equip/unequip commands, upgrade button clicks, stone socketing.
- **Outputs:** Stat recalculation, visual paperdoll sprite updates, item power rating.

### 4. Dependencies
- Character System, Combat System, Inventory System.

### 5. Relevant Data Structures
- `Card.json`, `CharacterEquipments`, `EquipmentContainerRules`.

### 6. Important Formulas
- **Upgrade Cost Formula:** `[CONFIRMED]`
  $$\text{Cost}(\text{level}) = \text{BaseCost} \times (\text{upgradeLevelRate})^{\text{level} - 1} = \text{BaseCost} \times 1.5^{\text{level} - 1}$$
- **Stat Growth per Level:** `[STRONGLY INFERRED]`
  $$\text{Stat}(\text{level}) = \text{BaseStat} \times \left(1 + 0.10 \times (\text{level} - 1)\right)$$

### 7. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Equipment items are `ItemData` Godot Resources.
- Equipment container emits `equipment_changed(slot, item)` connecting directly to the player's stat calculator.

---

## System G: Pet System

### 1. System Overview
Companion pets that hatch from eggs, follow the player, provide permanent passive stat bonuses, and actively attack hostile targets. `[CONFIRMED]`

### 2. Underlying Logic
- **Egg Hatching & Stables:** Eggs (`Clan_Egg_0..2`, `equipmentType: 37`) are placed into the village Pet Stable (`CmdPutEggToClanPetStable`), incubated, and hatched (`CmdHatchClanPetEgg`). `[CONFIRMED]`
- **Following Behavior:** `PetBehavior` implements pathfinding following the player's trail with collision disabled against the owner. `[CONFIRMED]`
- **Combat Assistance:** Pets inherit a portion of the owner's attack and engage nearby aggroed targets.
- **Upgrades:** Upgraded using Diamonds (`currencyId: 2`), boosting their stat contribution to the master (Health, Attack, Critical). `[CONFIRMED]`

### 3. Relevant Data Structures
- `Card.json` (`equipmentType: 11`, 124 distinct pets), `PetBehavior`, `HatchPetView`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- `Pet` node instances with simple steer-follow AI and attack state machine.

---

## System H: Mount System

### 1. System Overview
Rideable mounts that increase traversal speed across large world maps and contribute to character defense and health. `[CONFIRMED]`

### 2. Underlying Logic
- **Mount Types:** 84 mount entries in `Card.json` (`equipmentType: 9`), ranging from basic horses (`Horse_1..8`) to rare holiday steeds. `[CONFIRMED]`
- **Speed Boost:** Grants a movement speed multiplier (Stat 15, typically +10% to +30%). `[CONFIRMED]`
- **Visual Integration:** Modifies player sprite height offset via `heightOfMount` so the player body aligns naturally on the saddle. `[CONFIRMED]`
- **Dismounting on Combat:** Taking heavy damage or initiating an attack dismounts the rider. `[STRONGLY INFERRED]`

### 3. Relevant Data Structures
- `Card.json` (`equipmentType: 9`), `CharacterBodyStatus`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Mount state toggles player `max_speed` and plays riding composite animation.

---

## System I: Crafting System

### 1. System Overview
Tier-based crafting tree allowing players to forge weapons, armor, elixirs, and building blueprints from raw and processed materials. `[CONFIRMED]`

### 2. Underlying Logic
- **Tier Trees:** Detailed in `Card.json` (`useForCraft: true`, `craftOutputIds`, `craftOutputTiers`). For example, basic `Helmet_0` combines with materials to craft Tier 1 `Helmet_3` (ID 54), which upgrades to Tier 2 (ID 141), then Tier 3 (ID 144). `[CONFIRMED]`
- **Crafting Stations:** Complex gear must be forged at the Village `Forge` (`buildingParts: Forge Craft`, granting stat 38 success bonuses). `[CONFIRMED]`
- **Success Probabilities:** Governed by `CraftChance` and boosted by specialized crafting ingredients (`CRAFTCHANCE_INGREDIENT_ID`). `[CONFIRMED]`

### 3. Relevant Data Structures
- `Card.json`, `CraftView`, `EquimentCraftUI`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Data-driven `Recipe` resources specifying input items, required building level, crafting duration, and output item.

---

## System J: Village System

### 1. System Overview
Player/Clan settlement featuring customizable structure placement, defensive fortifications, offline resource generation, and utility stations. `[CONFIRMED]`

### 2. Underlying Logic
- **Building Placement:** Grid-based tile placement handled by `BuildingPlacementController` and `BuildingPlacementGrid` with visual placement ghosts (`BuildingPlacementGhost`). `[CONFIRMED]`
- **Building Catalog (`equipmentType: 21`):** `[CONFIRMED]`
  - `Main Building:` Town hall and core village heart.
  - `Storage Building:` Expands clan/player inventory and ingredient banks.
  - `Forge:` Unlocks advanced weapon/armor crafting recipes.
  - `Pet Stable:` Houses pet eggs and manages incubation.
  - `Resource Miners:` `Gold Miner`, `Diamond Miner`, `Ingredient Miner` for passive gathering.
  - `Defensive Towers:` `Archer Tower` (single-target ranged), `Cannon Tower` (physical AOE), `Frost Tower` (slow/freeze), `Venom Tower` (poison AOE), `Cyclone Tower` (wind knockback), `Watch Tower` (expanded vision).
  - `Totems & Buff Towers:` `Totem`, `Buff Damage Tower`, `Buff Trophy Tower`, `Blessing Tower`.
- **Modular Building Upgrades (`equipmentType: 20`):** `[CONFIRMED]` Each building has independently upgradable sub-components:
  - `Body:` Increases structure max HP and defense.
  - `Weapon / Arrow / AOE:` Upgrades turret attack damage and range.
  - `Heal / Auto-repair:` Grants passive self-repair per second (`Stat 11`).

### 3. Relevant Data Structures
- `Card.json` (Equipment types 20 and 21), `BuildingBaseBehavior`, `BuildingPlacementController`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Independent `VillageData` save model detached from active world scene so offline production calculates accurately based on elapsed timestamp differences.

---

## System K: Quest System

### 1. System Overview
Extensive quest framework spanning 567 quests categorized into beginner tutorials, kill targets, exploration/digging, daily cyclic milestones, and clan challenges. `[CONFIRMED]`

### 2. Underlying Logic
- **Quest Categories (`questCategory`):** `[CONFIRMED]`
  - `0:` Tutorial & NPC Question Quests (`anwser: mira`, etc.)
  - `1:` Stat Finding & Evaluation Quests
  - `2:` Monster / Boss Extermination Quests (`Defeat Snailu`, `Defeat Red Dragon`, etc.)
  - `3:` Leaderboard / Season Rank Quests
  - `5:` Live Event Quests
  - `6:` Exploration & Digging Quests (`Move to tile and dig`)
  - `8:` Multi-level Challenge Quests
  - `9 - 12:` Daily / Achievement / Cyclic Quest Points
  - `13:` Cyclic Repeatable Quests (147 quests)
  - `14:` Clan Co-op Quests
- **Reset Schedules (`questResetSchedule`):** `0` = One-time, `2` = Daily reset, `5` = Seasonal / Event reset. `[CONFIRMED]`
- **Rewards:** Quests award Gold, Diamonds, and targeted reward boxes (`boxId`). `[CONFIRMED]`

### 3. Relevant Data Structures
- `Quest.json`, `QuestManager`, `MainQuestPanel`, `DailyQuestUI`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- `QuestManager` autoload tracking active objectives, emitting signals on monster kills, tile digging, or item pickups.

---

## System L: Treasure System

### 1. System Overview
A foundational gameplay pillar centered on world-spawned treasure chests, requiring specific collectible keys, spawning in contested biomes, and dispensing high-tier wealth. `[CONFIRMED]`

### 2. Underlying Logic
- **Chests & Keys:** `[CONFIRMED]`
  - `Diamond Key` (ID 35, `equipmentType: 13`) opens `Diamond Chest` (ID 1097, `equipmentType: 30`).
  - `Undead Key` (ID 1059, `equipmentType: 13`) opens `Undead Chest` (ID 1098, `equipmentType: 30`).
- **Timed World Spawns:** `[CONFIRMED]` Chests appear at scheduled world intervals at designated coordinates (`NetworkcenterChestNumber`, `NetworkdiamondChestPos`, `NetworkdiamondChestTime`, `NetworkundeadChestPos`, `NetworkundeadChestTime`).
- **PVP Flashpoints:** Chests spawn in open, hazardous territories (`Center Land` and `Undead Biome`). Players must fight off rival hunters and hostile mobs to claim the chest.
- **Rewards:** Guaranteed large Diamond payouts (20 to 50 Diamonds), rare equipment packs, and chest open milestone tokens (`Currency 31 & 32`). `[CONFIRMED]`

### 3. Relevant Data Structures
- `Card.json` (Equipment types 13 and 30), `ChestKeyManager`, `ChestBehavior`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- `TreasureManager` scheduling periodic world chest spawns with global announcement broadcast. Opening requires a 3-second uninterruptible channel interaction.

---

## System M: Progression and Economy

### 1. System Overview
Dual-tier economy (Gold for standard crafting and common upgrades, Diamonds for premium enhancements, pets, mounts, and revives) supported by 57 specialized currencies. `[CONFIRMED]`

### 2. Underlying Logic
- **Currencies:** `[CONFIRMED]`
  - `Gold (GD, ID 1):` Primary soft currency from monsters and digging; sinks into gear upgrades, repairs, and crafting.
  - `Diamond (DM, ID 2):` Premium/rare currency from chests, bosses, and daily milestones; sinks into pet/mount upgrades and village structures.
  - `Shard (SD, ID 3):` Artifact currency.
  - `Clan Diamond (CDM, ID 15):` Dedicated currency for erecting village buildings and defensive towers.
  - `Arena / PvP Coins (AR, ID 5):` Earned in battlegrounds for exclusive weapon skins.
- **Reward Boxes (`Box.json`):** 835 defined loot boxes utilizing probabilistic drop tables (`randomPacks`) with guaranteed minimums and rarity weights. `[CONFIRMED]`

### 3. Relevant Data Structures
- `Currency.json`, `Box.json`, `CharacterWallet`, `ShopManager`.

### 4. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Maintain a local `Wallet` resource with dedicated getters, deduct methods, and balance change signals.

---

## System N: Multiplayer Architecture

### 1. System Overview
Authoritative host/client network topology supporting smooth spatial synchronization, anti-cheat validation, combat resolution, and shared world events. `[CONFIRMED]`

### 2. Underlying Logic
- **Protocol:** Mirror atop KCP/WebSocket.
- **Client Intents (`Cmd*`):** Client requests actions (e.g., `CmdCraftItem`, `CmdUseSkill`, `CmdBuyBox`, `CmdApplyClan`).
- **Server Notifications (`Rpc*`):** Server validates and multicasts outcomes (`RpcCriticalDamage`, `RpcCounterAttack`, `RpcAutomationSettingUpdated`).
- **Spatial Culling:** `MMOSpatialInterestManagement` limits replication to nearby grid cells.

### 3. New Game Implementation Strategy `[ORIGINAL DESIGN]`
- Offline-first architecture: The single-player game runs an internal host server with loopback connection, ensuring 100% feature parity between single-player and LAN multiplayer modes.
- Godot 4 High-Level Multiplayer API (`ENetMultiplayerPeer` or `WebSocketMultiplayerPeer`) with server authority over inventory, damage, and chest unlocks.

