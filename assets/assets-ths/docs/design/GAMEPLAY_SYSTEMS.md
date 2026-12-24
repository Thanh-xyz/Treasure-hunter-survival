# Gameplay Systems Specification: Treasure Hunter Survival

**Document Version:** 1.0.0  
**Status:** Approved for Implementation Blueprinting  
**Author:** Lead Game Systems Designer & Gameplay Programmer  
**Target Engine:** Godot 4.x (GDScript)  

---

## 1. Character & Movement System

### 1.1. Movement Physics & Locomotion
- **Base Node:** `CharacterBody2D` with top-down 8-directional movement normalized along diagonals.
- **Base Walk Speed:** $120\text{ px/s}$ (modifiable by boots and mount bonuses).
- **Mount Speed:** $+20\%$ to $+60\%$ multiplier ($144\text{ px/s}$ to $192\text{ px/s}$).
- **Acceleration & Friction:** Smooth acceleration ($1200\text{ px/s}^2$) and deceleration ($1600\text{ px/s}^2$) avoiding slippery handling while keeping movement responsive.
- **Collision Shape:** Capsule2D centered at feet origin (Radius: $6\text{ px}$, Height: $12\text{ px}$) enabling smooth sliding around terrain corners and narrow tree corridors.

### 1.2. Modular Paperdoll Rendering Architecture
Avatars are constructed using a custom `CompositeCharacter` node managing layered `Sprite2D` canvas items sharing synchronized animations via a master `AnimationPlayer`:

```
CompositeCharacter (Node2D, Y-sort enabled)
├── ShadowSprite (Sprite2D - Translucent black oval)
├── BackMount (Marker2D)
│   └── CapeSprite (Sprite2D - Layer 0)
├── BodySprite (Sprite2D - Layer 1: Skin Base)
├── ClothSprite (Sprite2D - Layer 2: Armor/Cuirass)
├── BootSprite (Sprite2D - Layer 3: Footwear)
├── HeadMount (Marker2D)
│   ├── HeadSprite (Sprite2D - Layer 4: Facial base & eyes)
│   ├── BeardSprite (Sprite2D - Layer 5: Facial hair)
│   ├── HairSprite (Sprite2D - Layer 6: Hairstyle)
│   └── HelmetSprite (Sprite2D - Layer 7: Headgear)
└── ArmMount (Marker2D)
    ├── ArmSprite (Sprite2D - Layer 8: Forearm)
    └── WeaponMount (Marker2D - Layer 9: Equipped weapon)
```

- **Horizontal Flipping:** When moving or aiming left, `scale.x` is set to `-1.0` on the root container.
- **Vertical Facing:** 4 directional sprites (Down, Up, Side) swapped dynamically based on movement vector angle.

---

## 2. Combat & Damage Calculation System

### 2.1. Weapon Archetypes & Timing
Combat actions are governed by strict frame-based state machines:

```mermaid
stateDiagram-v2
    [*] --> READY
    READY --> WINDUP: Attack Input
    WINDUP --> ACTIVE_HITBOX: Windup Duration Elapsed
    ACTIVE_HITBOX --> RECOVERY: Hitbox Active Duration Elapsed
    RECOVERY --> COOLDOWN: Recovery Duration Elapsed
    COOLDOWN --> READY: Cooldown Duration Elapsed
```

| Weapon Archetype | Base Damage Scale | Attack Range | Windup | Active Hit | Recovery | Critical Chance | Special Trait |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Broadsword** | $1.0\times$ (Balanced) | $32\text{ px}$ | $0.08\text{ s}$ | $0.12\text{ s}$ | $0.10\text{ s}$ | $10\%$ | Balanced swing arc ($120^\circ$ slice), moderate knockback. |
| **Battleaxe** | $1.8\times$ (Heavy) | $36\text{ px}$ | $0.16\text{ s}$ | $0.14\text{ s}$ | $0.18\text{ s}$ | $5\%$ | Hits through shields; triggers bonus Fury damage. |
| **Dagger** | $0.65\times$ (Fast) | $22\text{ px}$ | $0.04\text{ s}$ | $0.06\text{ s}$ | $0.06\text{ s}$ | $25\%$ | Rapid combo; high dodge chance during active frames. |

### 2.2. Damage Resolution Mathematical Model
All physical and monster attacks evaluate through the authoritative calculation sequence:

$$\text{IncomingDamage} = \text{AttackerBaseDamage} \times \text{WeaponScale} \times \text{DamageBonusMultiplier}$$

1. **Dodge Check:**
   $$\text{Roll}_{\text{dodge}} \sim U(0, 1)$$
   If $\text{Roll}_{\text{dodge}} < \text{DefenderDodgeRate}$, damage is completely avoided ($\text{Damage} = 0$), emitting `Dodge!` floater.

2. **Defense Mitigation Curve (Asymptotic Percentage):**
   $$\text{MitigatedDamage} = \text{IncomingDamage} \times \left(\frac{100}{100 + \text{DefenderDefense}}\right)$$
   $$\text{FinalBaseDamage} = \max(1.0, \text{MitigatedDamage})$$

3. **Critical Strike Check:**
   $$\text{Roll}_{\text{crit}} \sim U(0, 1)$$
   If $\text{Roll}_{\text{crit}} < \text{AttackerCritChance}$:
   $$\text{Damage}_{\text{crit}} = \text{FinalBaseDamage} \times (1.5 + \text{CriticalBonusRate})$$

4. **Counterattack Trigger:**
   If target survives and $\text{Roll}_{\text{counter}} < \text{DefenderCounterRate}$:
   Target immediately retaliates with $50\%$ of incoming damage reflected as true physical damage to attacker.

5. **Damage Float Indicators:**
   - **Normal:** White text (`#FFFFFF`) with small upward bounce.
   - **Critical:** Bold yellow-gold text (`#FFD700`) with dramatic scale pulse ($1.5\times$).
   - **Fury / Boss Hit:** Crimson text (`#FF2020`) with screen shake ($0.15\text{ s}$, amplitude $3\text{ px}$).
   - **Dodge:** Gray text (`#A0A0A0`).

---

## 3. Health, Death & Penalty System

### 3.1. Health Pool & Regeneration
- Health calculated as:
  $$\text{MaxHP} = 100 + \sum \text{EquipmentHP} + \text{PetHP} + \text{MountHP} + \text{TitleHP}$$
- Passive regeneration: Base $1\text{ HP/s}$ outside of combat, boosted by consumables and village totem auras.

### 3.2. Death & Protected Wallet Mechanics
When a player’s HP reaches zero:
1. **Death Animation:** Player collapses backward; controls lock for $1.5\text{ s}$.
2. **Item Drop Rules (Risk vs Reward):**
   - **Protected Wallet Slots:** Equipment currently worn, quick-slot tools, and all items stored in the designated **Protected Wallet** (`CmdUnlockWalletInventorySlot`) are **never dropped**.
   - **Standard Backpack:** Unlocked inventory items (raw wood, raw stone, unbanked monster drops) drop as a loot gravestone on the death coordinate.
   - **Currency Penalty:** $10\%$ of unbanked Gold drops at the death site. Diamonds and Clan Diamonds are immune to death loss.
3. **Respawn:** Player respawns at the Village Main Building with full HP after a 5-second countdown. A skull marker marks their gravestone on the world map.

---

## 4. Destructible Terrain & Resource Gathering

### 4.1. Tile Durability System
Harvestable world objects (oaks, pines, copper rocks, iron nodes, ancient ruins) are tracked via a memory-efficient sparse hash map: `var tile_durability = { Vector2i: int }`.

| Harvest Node | Durability (HP) | Required Tool Archetype | Harvest Drop (Normal) | Rare Drop Chance ($15\%$) | Respawn Interval |
| :--- | :---: | :---: | :--- | :--- | :---: |
| **Common Tree** | $30$ | Any Axe / Tool | $3\text{--}5$ Hardwood Logs | Tree Seed ($1$) | $90\text{ s}$ |
| **Stone Outcropping**| $40$ | Pickaxe | $4\text{--}6$ Rough Stone | Flint Chunk ($1$) | $120\text{ s}$ |
| **Copper Vein** | $60$ | Bronze+ Pickaxe | $2\text{--}4$ Copper Ore | Raw Malachite ($1$) | $180\text{ s}$ |
| **Iron Vein** | $90$ | Iron+ Pickaxe | $2\text{--}4$ Iron Ore | Pyrite Crystal ($1$) | $240\text{ s}$ |
| **Mithril Deposit** | $140$ | Steel+ Pickaxe | $1\text{--}3$ Mithril Ore | Diamond Shard ($1$) | $360\text{ s}$ |

### 4.2. Tool Efficiency & Progressive Damage Visuals
- Each strike from a matching tool deals tool power damage (e.g., Bronze Axe: $15\text{ dmg/swing}$; Iron Axe: $25\text{ dmg/swing}$).
- At $66\%$ and $33\%$ HP, cracking overlay sprites are drawn across the tile.
- On zero HP: Destruction particle burst emits, loot is spawned as collectible physics items, and the tile is replaced with a flat stump/rubble tile until its respawn timer completes.

### 4.3. Ground Digging (Excavation)
- By holding the interaction key while stationary on open terrain for $2.5\text{ seconds}$, the player plays an excavation animation.
- Yields clay, earthworms, rare buried treasure map fragments, and satisfies cyclic excavation quests.

---

## 5. Equipment, Sockets & Upgrading System

### 5.1. Equipment Slots
1. **Headgear (Helmet):** Focuses on Max HP, Defense, and Crowd Control resistance.
2. **Torso (Armor/Cuirass):** Highest Defense values and damage mitigation.
3. **Footwear (Boots):** Movement speed bonuses and dodge percentage.
4. **Cloak (Back):** Stamina regeneration, elemental resistances, and critical strike multipliers.
5. **Weapon (Main Hand):** Base damage, attack speed, and swing arc.
6. **Artifact (Trinket):** Unique passive triggers (e.g., periodic lightning shocks on hit).

### 5.2. Randomized Stat Rolling
When gear drops or is crafted, stats are chosen randomly between `minValue` and `maxValue`:

```gdscript
func generate_item_stat(stat_type: int, min_val: float, max_val: float) -> ItemStat:
    var rolled_val = randf_range(min_val, max_val)
    # 5% chance to roll an exceptional pristine stat (90-100% of max range)
    if randf() < 0.05:
        rolled_val = lerp(min_val, max_val, randf_range(0.90, 1.0))
    return ItemStat.new(stat_type, rolled_val)
```

### 5.3. Exponential Upgrade Scaling
Equipment can be enhanced up to Level $+10$:
- **Base Cost:** 10 Gold (Tier 1) up to 200 Gold (Tier 5).
- **Cost Formula:**
  $$\text{UpgradeCost}(\text{level}) = \text{BaseCost} \times (1.5)^{\text{level} - 1}$$
- **Stat Growth:** Each level grants $+10\%$ additive bonus to all base rolled stats on the item.

### 5.4. Sockets & Upgrade Stones
Items of Rare quality or higher feature $1\text{--}3$ sockets. Upgrade Stones (`Stone_1` through `Stone_30`) can be permanently fused into sockets to impart dedicated perks (e.g., `Stone_1` grants $+50\text{ Max HP}$; `Stone_2` grants $+3\%\text{ Crit Chance}$; `Stone_3` grants $+5\text{ Attack Damage}$).

---

## 6. Inventory, Storage & Auto-Sell System

### 6.1. Inventory Specifications
- **Player Backpack:** $30$ standard grid slots ($6 \times 5$).
- **Protected Wallet:** $5$ dedicated protected slots at the base of the UI.
- **Village Storage Chest:** Starts at $20$ slots, expandable to $100$ slots via Village Storage Building upgrades.
- **Stack Limits:** Materials, potions, and stones stack to $99$; equipment does not stack.

### 6.2. Auto-Sell Filter (Quality of Life)
An automated salvaging filter can be configured in settings:
- Toggle auto-selling by rarity: Common, Uncommon, Rare.
- Toggle auto-selling by stat thresholds: Immediately converts unwanted loot into Gold upon pickup, keeping inventory uncluttered during prolonged wilderness expeditions.

---

## 7. Tier-Based Crafting System

### 7.1. Recipe Architecture
Crafting follows an upgrade tree where lower-tier items serve as foundations for higher tiers:

```mermaid
flowchart LR
    Ingots["Copper / Iron Ingots<br/>+ Hardwood Logs"] --> T1["Bronze Sword (Tier 1)"]
    T1 -->|Refined Steel + Ruby| T2["Iron Broadsword (Tier 2)"]
    T2 -->|Mithril Ingot + Diamond| T3["Mithril Claymore (Tier 3)"]
    T3 -->|Dragon Scale + Void Shard| T4["Dragon Wyrmblade (Tier 4)"]
```

### 7.2. Success Probability & Failure Protection
- Basic Tiers (1–2) have $100\%$ crafting success.
- Advanced Tiers (3–5) have base $70\text{--}85\%$ success rate.
- Success rate can be boosted to $100\%$ by socketing a Craft Catalyst Stone or crafting at an upgraded Village Forge.
- **Failure Rule:** If a craft fails, the base foundation item is **never destroyed**; only secondary flux catalysts and gold currency are lost.

---

## 8. Village Settlement & Offline Production

### 8.1. Building Grid & Placement
Players can place village buildings inside their claimed territory using a clean grid cursor (`BuildingPlacementGhost`):
- Green footprint: Valid build terrain.
- Red footprint: Colliding with trees, rocks, or existing buildings.

### 8.2. Building Catalog & Upgrades

| Structure | Initial Build Cost | Functional Benefit | Sub-Part Upgrade Components |
| :--- | :--- | :--- | :--- |
| **Main Building** | $20\text{ Clan Diamonds}$ | Village core; player respawn anchor point; clan management | Body (HP & Defense); Healing Aura |
| **Storage Vault** | $50\text{ Clan Diamonds}$ | Adds $20$ storage slots per upgrade tier (max $100$) | Capacity (Slots); Durability |
| **Village Forge** | $50\text{ Clan Diamonds}$ | Unlocks Tier 2–5 recipes; boosts crafting success $+15\%$ | Anvil Tier; Forge Crafting Speed |
| **Pet Stable** | $50\text{ Clan Diamonds}$ | Incubates pet eggs; unlocks companion training | Stable Slots (Egg capacity); Warmth (Hatch speed) |
| **Gold Miner** | $100\text{ Clan Diamonds}$| Passively excavates $+10\text{ Gold / 10 min}$ | Drill Bit (Mining speed); Body (HP) |
| **Diamond Miner**| $100\text{ Clan Diamonds}$| Passively excavates $+1\text{ Diamond / 30 min}$ | Drill Bit (Mining speed); Body (HP) |
| **Archer Tower** | $50\text{ Clan Diamonds}$ | Defends village ($400\text{ dmg}$ single-target arrows) | Arrow Damage; Range; Fire Rate |
| **Cannon Tower** | $50\text{ Clan Diamonds}$ | Physical AOE mortar ($300\text{ dmg}$ splash) | Splash Radius; Shell Damage |
| **Frost Tower** | $50\text{ Clan Diamonds}$ | Chills enemies, slowing movement speed by $40\%$ | Chill Radius; Freeze Duration |
| **Totem of Vigor**| $50\text{ Clan Diamonds}$ | Grants $+10\%$ Attack & $+15\%$ HP aura to defenders | Aura Radius; Stat Multiplier |

### 8.3. Offline Production Mathematical Model
When a player loads their save file:
$$\Delta t = \min(\text{MaxOfflineSeconds}, \text{CurrentTimestamp} - \text{LastSavedTimestamp})$$
$$\text{GoldProduced} = \min\left(\text{StorageGoldCap}, \left\lfloor \frac{\Delta t}{600} \right\rfloor \times \text{MinerRate}\right)$$

Offline generation is strictly capped at 24 hours of real-world elapsed time, rewarding consistent returns without allowing runaway inflation.

---

## 9. Pet & Mount Systems

### 9.1. Companion Pets
- **Egg Hatching:** Pet Eggs found in boss chests are incubated in the Village Pet Stable ($30\text{--}120\text{ minutes}$ incubation, speedable with Diamonds).
- **Follow Steering AI:** Uses smoothed arrival steering behaviors to stay within $30\text{ px}$ of the owner without jittering or blocking player movement.
- **Combat Participation:** Automatically casts assistance spells or spits elemental bolts at the player’s target every $3\text{ seconds}$.
- **Passive Buff:** Always provides flat stat additions ($+HP$, $+Crit$) directly to the owner.

### 9.2. Rideable Mounts
- **Mount Activation:** Pressing the mount hotkey toggles mounted locomotion after a $0.5\text{ s}$ cast.
- **Height Offset:** The player sprite is raised vertically by $6\text{ px}$ (`heightOfMount`) to align on the steed's saddle.
- **Combat Dismount:** Taking damage greater than $15\%$ of maximum health causes an immediate dismount with brief $0.3\text{ s}$ recovery stun.

---

## 10. The World Treasure Hunting System

### 10.1. World Chest Spawns
- Every $20\text{ minutes}$ of game time, the world event scheduler rolls for a World Chest Event.
- A realm-wide banner announces: *"A Diamond Chest has materialized in the Volcanic Caldera! (Coordinates: 450, 820)"*.
- A prominent beacon beam shines into the sky on the world map.

```mermaid
sequenceDiagram
    autonumber
    participant W as World Event Manager
    participant P as Player / LAN Host
    participant C as World Chest Node
    participant M as Biome Guardians

    W->>P: Global Chime & Broadcast Coordinates
    W->>C: Spawn Chest Entity & Lock Hitbox
    W->>M: Spawn Elite Defender Guards
    P->>C: Approach & Clear Guardians
    P->>C: Initiate 3-Second Unbroken Channel
    Note over P,C: Any hit interrupts channel!
    P->>C: Channel Completes & Key Consumed
    C->>P: Dispense High-Tier Loot Explosion
```

### 10.2. Chest Tiers & Keys
- **Silver Chest:** Found in Wilderness; requires Silver Key; yields $100\text{ Gold}$ and Tier 2 gear.
- **Undead Chest:** Spawns in Cryptlands; requires Undead Key; yields $20\text{ Diamonds}$, Tier 3 items, and Rare Stones.
- **Diamond Chest:** Spawns in Center Caldera; requires Diamond Key; yields $50\text{ Diamonds}$, Mythic Blueprints, and Legendary Mount Skins.

---

## 11. Quest & Milestone Framework

- **Tutorial & NPC Quests:** Guide players step-by-step through first harvests, combat kills, crafting, and building.
- **Extermination Quests:** Kill $10$ Forest Slimes, defeat Red Dragon boss.
- **Excavation Quests:** Dig up $5$ soil tiles in the Whispering Crypts.
- **Cyclic Daily Milestones:** Daily rotating task boards granting Daily Quest Points (`Currency 7`) redeemable for premium mystery chests.

---

## 12. Economy & Currency Architecture

```
Currencies
├── Gold (GD) ---------> Primary soft currency: upgrades, repairs, vendor purchases
├── Diamond (DM) ------> Premium currency: pet/mount upgrades, instant stable hatches
├── Clan Diamond (CDM) -> Structural currency: village building construction & tower fortification
└── Shard (SD) --------> Special craft currency: artifact forging
```

- **Faucets:** Monster bounties, destructible ore veins, ground excavation, offline miners, world chests.
- **Sinks:** Compounding $1.5\times$ gear upgrades, building construction, crafting catalyst fees, pet training.

---

## 13. Persistence & Save Data Architecture

### 13.1. Atomic Versioned Save Strategy
Save files are stored locally under `user://saves/` as validated, versioned JSON records:
- **Atomic File Writing:** Writes first to `save_slot_X.tmp`, validates schema and checksum, then atomically replaces `save_slot_X.json`.
- **Automatic Rotation:** Keeps 3 rolling backup snapshots (`save_slot_X.bak1`, `.bak2`, `.bak3`) preventing save corruption during sudden power losses.
- **Version Migration:** Each save file carries a `"version": 1` integer header, allowing future schema upgrade scripts to run transparently on older save files.

