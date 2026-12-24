# Content Design & World Catalog: Treasure Hunter Survival

**Document Version:** 1.0.0  
**Status:** Approved for Implementation Blueprinting  
**Author:** Lead Game Systems Designer & Balancing Engineer  
**Target Engine:** Godot 4.x  

---

## 1. Biome Design & World Regions

The world is structured into five cohesive biomes. Danger increases by natural monster strength, environmental hazards, and resource tiers rather than artificial character level locks.

```mermaid
flowchart TD
    B1["Biome 1: Green Wilderness<br/>(Tier 1 - Plains & Forest)"]
    B2["Biome 2: Whispering Cryptlands<br/>(Tier 2 - Undead Mire)"]
    B3["Biome 3: Glacial Crag<br/>(Tier 3 - Frozen Highlands)"]
    B4["Biome 4: Cinder Caldera<br/>(Tier 4 - Volcanic Wasteland)"]
    B5["Biome 5: Sunken Aethelgard<br/>(Tier 5 - Ancient Relic Ruins)"]

    B1 --> B2 --> B3 --> B4 --> B5
```

---

### Biome 1: Green Wilderness (Tier 1 - Temperate Woodland)
- **Atmosphere & Visual Identity:** Sun-dappled grassy plains, gentle dirt paths, dense oak and pine groves, mossy streams. Low fog at dawn, peaceful birdsong.
- **Terrain & Floor Tiles:** Lush grass, trampled earth, shallow river fords.
- **Harvestable Resources:**
  - Common Oak & Pine (`Hardwood Logs`, `Tree Sap`)
  - Stone Outcroppings (`Rough Stone`, `Flint`)
  - Surface Copper Veins (`Raw Copper Ore`)
- **Environmental Hazards:** None. Safe for initial exploration and village founding.
- **Monsters:**
  1. *Forest Slime* (Passive unless attacked, small melee bump)
  2. *Spiked Boar* (Territorial, forward charge attack)
  3. *Bramble Spider* (Fast skitter, light poison sting)
- **Biome Boss: The Great Bristleback**
  - HP: $1,200$ | Attack: $35$ | Speed: $130\text{ px/s}$
  - Mechanics: Enraged charge ($180\text{ px/s}$), ground stomp flinging rocks ($20\text{ AOE}$), summons $2$ Spiked Boars at $50\%$ HP.
  - Drops: *Boar Tusk Cleaver* (T1 Rare Axe), *Bristle Hide* ($5\text{--}8$), *Silver Chest Key*.

---

### Biome 2: Whispering Cryptlands (Tier 2 - Undead Mire & Fog)
- **Atmosphere & Visual Identity:** Decaying willow trees, murky stagnant waters, ancient stone crypts, eerie blue will-o'-the-wisps, rolling purple ground fog.
- **Terrain & Floor Tiles:** Dark marsh peat, crumbling tomb stone slabs, purple-tinted mud.
- **Harvestable Resources:**
  - Ancient Bog Oak (`Darkwood Logs`, `Petrified Resin`)
  - Iron Veins (`Raw Iron Ore`, `Pyrite Spark`)
  - Ground Soil Excavation (`Bone Shards`, `Ancient Coins`)
- **Environmental Hazards:** *Chilling Mists* (Reduces stamina regeneration by $20\%$ at night unless holding a torch).
- **Monsters:**
  1. *Skeleton Wanderer* (Carries broken sword, telegraphs a clean overhead slice)
  2. *Grave Ghoul* (Lethal leap attack, inflicts $3\text{ s}$ rot debuff)
  3. *Tomb Banshee* (Ranged projectile shrieks, floats through obstacles)
- **Biome Boss: The Swarm Overlord**
  - HP: $6,500$ | Attack: $75$ | Speed: $110\text{ px/s}$
  - Mechanics: Summon Crypt Bats ($4$ adds), Shockwave screech ($120\text{ px}$ radius, $45\text{ magic damage}$), Poison cloud aura.
  - Drops: *Cryptwarden Cuirass* (T2 Epic Armor), *Undead Key* ($100\%$ drop), *Emerald Soulstone*.

---

### Biome 3: Glacial Crag (Tier 3 - Frozen Highlands)
- **Atmosphere & Visual Identity:** Sweeping snowdrifts, jagged blue glacial spires, frozen pine needles, biting blizzard gusts.
- **Terrain & Floor Tiles:** Packed snow, slick ice sheets (slight momentum slide), frosted rock.
- **Harvestable Resources:**
  - Frosted Iron Veins (`Deep Iron Ore`)
  - Mithril Crystal Outcrops (`Raw Mithril Ore`, `Frost Crystals`)
  - Glacial Pine (`Frostwood Logs`)
- **Environmental Hazards:** *Freezing Blizzard* (Periodic snowstorms reduce visibility; moving onto ice sheets reduces turn responsiveness).
- **Monsters:**
  1. *Frostbite Wolf* (Prowls in packs of 2–3, lunges with teeth)
  2. *Glacial Spireling* (Hard ice shell with high defense; reflects ranged projectiles)
  3. *Frost Golem* (Slow lumbering giant with heavy ground slam)
- **Biome Boss: The Blizzard Warden**
  - HP: $18,000$ | Attack: $140$ | Speed: $95\text{ px/s}$
  - Mechanics: Ice Spikes eruption from ground, Frost Nova blast ($150\text{ px}$ slow ring), Ice Shield absorb ($2,000\text{ HP}$ barrier).
  - Drops: *Glacial Fang Dagger* (T3 Legendary), *Frost Wyrm Egg* (Pet), *Mithril Ingots* ($10$).

---

### Biome 4: Cinder Caldera (Tier 4 - Volcanic Wasteland)
- **Atmosphere & Visual Identity:** Scorched obsidian rock, bubbling lava pools, glowing ember sparks rising into ashen skies, tectonic fissures.
- **Terrain & Floor Tiles:** Basalt stone, glowing magma borders, ash drifts.
- **Harvestable Resources:**
  - Obsidian Blocks (`Obsidian Chunks`)
  - Pure Mithril Veins (`Mithril Ore`, `Fire Rubies`)
  - Sulfur Pools (`Sulfur Powder`, `Alchemical Ash`)
- **Environmental Hazards:** *Lava Margins* (Stepping directly onto magma tiles causes $25\text{ true damage/sec}$).
- **Monsters:**
  1. *Magma Salamander* (Spits arcing fireballs that leave burning ground patches)
  2. *Cinder Orc* (Wields heavy two-handed flaming axes with high knockback)
  3. *Infernal Drake* (High-speed flying dive-bomb attack)
- **Biome Boss: The Pyroclast Dragon**
  - HP: $45,000$ | Attack: $280$ | Speed: $140\text{ px/s}$
  - Mechanics: Flame Breath sweep ($90^\circ$ cone, $180\text{ px}$ range), Tail sweep ($360^\circ$ knockback), Molten Meteor shower ($5$ targeted red circles).
  - Drops: *Dragon Wyrmblade* (T4 Mythic Sword), *Diamond Chest Key* ($100\%$), *Dragon Scale Heart*.

---

### Biome 5: Sunken Aethelgard (Tier 5 - Ancient Relic Ruins)
- **Atmosphere & Visual Identity:** Sunken marble temples overgrown with celestial glow-moss, floating runic stones, golden obelisks, deep subterranean echo.
- **Terrain & Floor Tiles:** Carved marble mosaic tiles, runic pressure plates, celestial water mirrors.
- **Harvestable Resources:**
  - Relic Obelisks (`Aethelgard Relic Shards`)
  - Celestial Ore Veins (`Starfall Ore`, `Diamond Shards`)
- **Environmental Hazards:** Periodic runic lightning strikes on metal-armored players during arcane surges.
- **Monsters:**
  1. *Automaton Sentinel* (Fires continuous laser beams; high physical defense)
  2. *Void Stalker* (Teleports behind player; strikes with critical daggers)
  3. *Rune Titan* (Massive construct smashing dual pillar hammers)
- **Biome Boss: The Eternal Arch-Construct**
  - HP: $120,000$ | Attack: $450$ | Speed: $100\text{ px/s}$
  - Mechanics: Arcane Laser orbital sweep, Runic Prison (stuns player unless broken), Overcharge Fury ($+50\%$ attack speed under $25\%$ HP).
  - Drops: *Aethelgard Relic Armor* (T5 Divine Set), *Ancient Star Steed* (T5 Mythic Mount), *Mythic Blueprint Cache*.

---

## 2. Complete Bestiary & Monster Stat Catalog

| Monster Name | Biome Tier | Base HP | Attack | Interval | Move Speed | Defense | Special Behavior & Attack Pattern |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Forest Slime** | 1 | $60$ | $12$ | $1.2\text{ s}$ | $60\text{ px/s}$ | $2$ | Hops forward; splits into 2 mini-slimes on death. |
| **Spiked Boar** | 1 | $140$ | $24$ | $1.5\text{ s}$ | $110\text{ px/s}$ | $6$ | Winds up for $0.8\text{ s}$ then charges forward in straight line. |
| **Bramble Spider** | 1 | $90$ | $18$ | $0.9\text{ s}$ | $125\text{ px/s}$ | $3$ | Skitters in zigzag; bite inflicts $5\text{ poison dmg/s}$ for $3\text{ s}$. |
| **Skeleton Wanderer** | 2 | $280$ | $45$ | $1.4\text{ s}$ | $85\text{ px/s}$ | $14$ | Blocks with shield ($50\%$ frontal damage reduction); cleaves. |
| **Grave Ghoul** | 2 | $380$ | $58$ | $1.1\text{ s}$ | $130\text{ px/s}$ | $10$ | Leaps over obstacles toward target; inflicts rot slowing move speed. |
| **Tomb Banshee** | 2 | $220$ | $65$ | $1.6\text{ s}$ | $95\text{ px/s}$ | $4$ | Floats through terrain; shoots homing spirit orb. |
| **Frostbite Wolf** | 3 | $650$ | $85$ | $1.0\text{ s}$ | $145\text{ px/s}$ | $20$ | Howls to buff pack speed; pounces with critical damage. |
| **Glacial Spireling** | 3 | $900$ | $70$ | $1.8\text{ s}$ | $70\text{ px/s}$ | $45$ | Retracts into shell when hit; shoots ice spikes in $8$ directions. |
| **Frost Golem** | 3 | $1,600$ | $130$ | $2.2\text{ s}$ | $65\text{ px/s}$ | $35$ | Punches ground causing local tremor shockwave ($60\text{ px}$). |
| **Magma Salamander** | 4 | $1,800$ | $160$ | $1.5\text{ s}$ | $100\text{ px/s}$ | $30$ | Spits mortar fireballs leaving burning ground patches. |
| **Cinder Orc** | 4 | $2,600$ | $210$ | $1.7\text{ s}$ | $110\text{ px/s}$ | $40$ | Heavy overhead axe smash causing physical armor fracture. |
| **Infernal Drake** | 4 | $2,200$ | $240$ | $1.3\text{ s}$ | $150\text{ px/s}$ | $25$ | Swoops from above; breathes straight fire line. |
| **Automaton Sentinel** | 5 | $4,500$ | $320$ | $2.0\text{ s}$ | $80\text{ px/s}$ | $65$ | Charges continuous laser beam; reflects normal melee attacks. |
| **Void Stalker** | 5 | $3,200$ | $390$ | $0.8\text{ s}$ | $160\text{ px/s}$ | $20$ | Teleports into blind spot; executes backstab with $+100\%$ crit. |
| **Rune Titan** | 5 | $8,500$ | $420$ | $2.4\text{ s}$ | $75\text{ px/s}$ | $55$ | Smashes twin pillars; creates expanding ring of runic lightning. |

---

## 3. Weapons & Equipment Catalog (Across 5 Tiers)

### 3.1. Weapons Roster (15 Archetype Weapons)
Every weapon rolls random base damage within its tier bracket when forged:

| Tier | Weapon Name | Archetype | Rolled Damage Range | Attack Range | Speed Scale | Critical Rate |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: |
| **1** | **Bronze Broadsword** | Sword | $15\text{--}22$ | $32\text{ px}$ | $1.0\times$ | $10\%$ |
| **1** | **Crude Stone Axe** | Axe | $24\text{--}35$ | $34\text{ px}$ | $0.75\times$ | $5\%$ |
| **1** | **Flint Dirk** | Dagger | $10\text{--}15$ | $22\text{ px}$ | $1.4\times$ | $25\%$ |
| **2** | **Iron Longsword** | Sword | $35\text{--}50$ | $34\text{ px}$ | $1.0\times$ | $12\%$ |
| **2** | **Bearded Battleaxe** | Axe | $55\text{--}80$ | $36\text{ px}$ | $0.75\times$ | $6\%$ |
| **2** | **Rogue Stiletto** | Dagger | $25\text{--}36$ | $24\text{ px}$ | $1.45\times$ | $28\%$ |
| **3** | **Mithril Claymore** | Sword | $75\text{--}105$ | $38\text{ px}$ | $1.05\times$ | $15\%$ |
| **3** | **Glacial Waraxe** | Axe | $120\text{--}170$| $38\text{ px}$ | $0.80\times$ | $8\%$ |
| **3** | **Frostfang Kris** | Dagger | $52\text{--}74$ | $26\text{ px}$ | $1.5\times$ | $30\%$ |
| **4** | **Obsidian Greatblade**| Sword | $150\text{--}210$| $40\text{ px}$ | $1.1\times$ | $18\%$ |
| **4** | **Pyroclast Cleaver** | Axe | $240\text{--}330$| $42\text{ px}$ | $0.85\times$ | $10\%$ |
| **4** | **Cinder Kukri** | Dagger | $105\text{--}150$| $28\text{ px}$ | $1.55\times$ | $35\%$ |
| **5** | **Starforged Sovereign**| Sword | $300\text{--}420$| $44\text{ px}$ | $1.15\times$ | $22\%$ |
| **5** | **Titan Worldbreaker** | Axe | $480\text{--}660$| $46\text{ px}$ | $0.90\times$ | $12\%$ |
| **5** | **Astral Shadowfang** | Dagger | $210\text{--}300$| $30\text{ px}$ | $1.65\times$ | $40\%$ |

---

### 3.2. Armor Sets (20 Wearable Armor Pieces)
Each set consists of $4$ equippable items: **Helmet**, **Cuirass**, **Boots**, and **Cape**.

| Tier | Armor Set Name | Total Set Defense | Total Set HP Bonus | Move Speed Bonus | Inherent Set Bonus |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **1** | **Wanderer's Leather** | $12$ | $+80\text{ HP}$ | $+5\%$ | Reduces stamina drain on tools by $15\%$. |
| **2** | **Iron Cryptguard** | $32$ | $+220\text{ HP}$ | $0\%$ | $+10\text{ Armor}$ against undead creatures. |
| **3** | **Mithril Frostward** | $70$ | $+550\text{ HP}$ | $+8\%$ | Immune to freezing blizzard slow debuffs. |
| **4** | **Dragonscale Molten** | $145$ | $+1,200\text{ HP}$| $+10\%$ | $+20\%\text{ Fire Damage}$ and immunity to lava burn. |
| **5** | **Aethelgard Relic** | $280$ | $+2,500\text{ HP}$| $+15\%$ | Attacking triggers an arcane shockwave ($100\text{ AOE dmg}$). |

---

### 3.3. Upgrade Stones Catalog (30 Distinct Sockets)

| Stone ID | Name | Stat Modifiers Imparted | Roll Value Range | Rarity Tier |
| :---: | :--- | :--- | :--- | :---: |
| **Stone 01** | Ruby of Vitality | Max HP | $+30\text{ to }+80\text{ HP}$ | Common |
| **Stone 02** | Amber of Might | Attack Damage | $+3\text{ to }+8\text{ DMG}$ | Common |
| **Stone 03** | Jade of Precision | Critical Strike Chance | $+1.5\%\text{ to }+3.5\%$ | Common |
| **Stone 04** | Sapphire of Iron | Physical Defense | $+4\text{ to }+10\text{ DEF}$ | Common |
| **Stone 05** | Topaz of Alacrity | Attack Speed | $+2\%\text{ to }+5\%$ | Common |
| **Stone 06** | Citrine of the Wind | Movement Speed | $+3\%\text{ to }+7\%$ | Uncommon |
| **Stone 07** | Beryl of Reflection | Counterattack Chance | $+2\%\text{ to }+6\%$ | Uncommon |
| **Stone 08** | Malachite of Thorns | Thorns Damage Reflect | $+5\text{ to }+15\text{ DMG}$ | Uncommon |
| **Stone 09** | Quartz of Regeneration | Passive HP Regen | $+1\text{ to }+3\text{ HP/s}$ | Uncommon |
| **Stone 10** | Garnet of Impact | Melee Knockback Force | $+15\%\text{ to }+30\%$ | Uncommon |
| **Stone 11** | Amethyst of the Viper | Poison on Hit (Duration $3\text{ s}$) | $+6\text{ to }+14\text{ DPS}$ | Rare |
| **Stone 12** | Aquamarine of Frost | Chill on Hit (Slow $25\%$) | $1.5\text{ to }3.0\text{ s}$ | Rare |
| **Stone 13** | Carnelian of Fury | Bonus Damage Below $30\%$ HP | $+15\%\text{ to }+35\%$ | Rare |
| **Stone 14** | Onyx of Avoidance | Dodge Chance | $+2\%\text{ to }+5\%$ | Rare |
| **Stone 15** | Peridot of the Prospector | Bonus Ore Drop Chance | $+10\%\text{ to }+25\%$ | Rare |
| **Stone 16** | Moonstone of Night | Bonus Damage at Night | $+12\%\text{ to }+25\%$ | Rare |
| **Stone 17** | Sunstone of Dawn | Healing Received Bonus | $+10\%\text{ to }+20\%$ | Rare |
| **Stone 18** | Tourmaline of Fortitude | Stun & Knockback Resistance | $+20\%\text{ to }+40\%$ | Epic |
| **Stone 19** | Zircon of Accuracy | Ignore Target Armor | $+8\%\text{ to }+18\%$ | Epic |
| **Stone 20** | Opal of Equilibrium | Balanced HP & Defense | $+100\text{ HP}, +12\text{ DEF}$ | Epic |
| **Stone 21** | Spinel of the Berserker | Attack $+15$, Defense $-5$ | Static Tradeoff | Epic |
| **Stone 22** | Tanzanite of Sparks | Lightning Arc on Crit ($2$ targets) | $25\text{ to }50\text{ DMG}$ | Epic |
| **Stone 23** | Bloodstone of Leech | Life Steal on Hit | $+2.5\%\text{ to }+5.0\%$ | Epic |
| **Stone 24** | Obsidian of the Bulwark | Block Stance Damage Reduct | $+15\%\text{ to }+30\%$ | Epic |
| **Stone 25** | Diamond of Supremacy | All Base Attributes | $+5\%\text{ to }+10\%$ | Legendary |
| **Stone 26** | Dragon's Eye Gem | Fire Blast on Heavy Hit | $60\text{ to }120\text{ DMG}$ | Legendary |
| **Stone 27** | Void Crystal | Teleport Dodge on Lethal Hit | $1\times\text{ per }5\text{ min}$ | Legendary |
| **Stone 28** | Starfall Shard | Meteor Strike on Boss Hit ($5\%$)| $150\text{ to }300\text{ DMG}$ | Legendary |
| **Stone 29** | Ancient Runic Core | Cooldown Reduction | $+15\%\text{ to }+25\%$ | Legendary |
| **Stone 30** | Heart of Aethelgard | Invulnerable for $3\text{ s}$ on Low HP | $1\times\text{ per }10\text{ min}$ | Mythic |

---

## 4. Companion Pets & Rideable Mounts

### 4.1. Companion Pets (6 Original Pets)
Pets follow their owner, cannot be targeted or harmed by enemies, and grant passive aura bonuses alongside periodic combat support:

1. **Forest Sproutling:**
   - Acquisition: Hatched from Common Pet Egg found in Wilderness.
   - Passive Aura: $+50\text{ Max HP}$, $+1\text{ HP/s}$ passive regeneration.
   - Active Skill: *Healing Spores* — Heals owner for $40\text{ HP}$ every $12\text{ s}$.
2. **Crypt Raven:**
   - Acquisition: Rewarded by defeating Swarm Overlord in Cryptlands.
   - Passive Aura: $+5\%\text{ Critical Chance}$, $+8\text{ Movement Speed}$.
   - Active Skill: *Shadow Peck* — Dives at enemy eyes, blinding them for $2\text{ s}$ every $10\text{ s}$.
3. **Frost Whelp:**
   - Acquisition: Hatched from Frozen Highland Pet Egg.
   - Passive Aura: $+12\text{ Armor Defense}$, $+15\%\text{ Frost Resistance}$.
   - Active Skill: *Frost Spit* — Shoots an ice projectile dealing $35\text{ damage}$ and slowing target $30\%$.
4. **Cinder Imp:**
   - Acquisition: Discovered in Volcanic Caldera lava caves.
   - Passive Aura: $+12\text{ Attack Damage}$, $+15\%\text{ Fire Resistance}$.
   - Active Skill: *Firebolt* — Hurls a flaming bolt dealing $60\text{ damage}$ and setting target ablaze.
5. **Celestial Sprite:**
   - Acquisition: Found in Sunken Aethelgard Relic Chest.
   - Passive Aura: $+100\text{ Max HP}$, $+5\%\text{ Dodge Chance}$, $+5\%\text{ All Stats}$.
   - Active Skill: *Aegis Ward* — Grants owner an absorbing shield ($120\text{ HP}$) every $20\text{ s}$.
6. **Golden Treasure Pup:**
   - Acquisition: Milestone reward for discovering $25$ World Treasure Chests.
   - Passive Aura: $+25\%\text{ Gold Drop Multiplier}$, $+15\%\text{ Extra Ore Yield}$.
   - Active Skill: *Treasure Scent* — Barks excitedly when within $200\text{ px}$ of a hidden dig site or chest.

---

### 4.2. Rideable Mounts (5 Original Mounts)

| Mount Name | Movement Multiplier | Height Offset | Inherent Trait | Visual Appearance |
| :--- | :---: | :---: | :--- | :--- |
| **Wild Plains Mustang** | $+25\%$ ($150\text{ px/s}$) | $+5\text{ px}$ | Fast cross-country sprint; low stamina drain. | Sturdy chestnut horse with leather saddle. |
| **Armored Warhorse** | $+20\%$ ($144\text{ px/s}$) | $+6\text{ px}$ | High poise: takes $30\%$ more damage before dismounting. | Heavy steel-barded war steed with iron chanfron. |
| **Frost Tundra Stag** | $+35\%$ ($162\text{ px/s}$) | $+7\text{ px}$ | Ignores snow and mud terrain friction penalties. | Magnificent white stag with luminous icy antlers. |
| **Volcanic Magma Boar** | $+30\%$ ($156\text{ px/s}$) | $+4\text{ px}$ | Can charge across lava margins for $5\text{ s}$ unharmed. | Massive tusked boar with flaming bristle mane. |
| **Starforged Pegasus** | $+55\%$ ($186\text{ px/s}$) | $+8\text{ px}$ | Glides over obstacles, rivers, and chasm ravines. | Ethereal winged steed leaving starlight hoofprints. |

---

## 5. Village Building Components & Sub-Parts

Every structure placed on the village grid includes independently upgradeable sub-parts:

```mermaid
graph TD
    B[Village Building] --> Sub1[Body: HP & Armor Defense]
    B --> Sub2[Action / Turret: Damage, Range & AOE]
    B --> Sub3[Utility: Storage Capacity / Mining Speed]
    B --> Sub4[Self-Repair: Passive HP Regeneration]
```

### 1. Main Building (Town Hall)
- Tier 1: $15,000\text{ HP}$ | Tier 2: $30,000\text{ HP}$ | Tier 3: $60,000\text{ HP}$
- Sub-Parts:
  - *Main Hall Body:* Enhances total structure durability.
  - *Banner of the Clan:* Expands village territory radius from $16\text{ to }32\text{ tiles}$.
  - *Hearth Regeneration:* Heals all nearby allied players at $5\text{--}15\text{ HP/s}$.

### 2. Village Storage Vault
- Tier 1: $20\text{ slots}$ | Tier 2: $40\text{ slots}$ | Tier 3: $70\text{ slots}$ | Tier 4: $100\text{ slots}$
- Sub-Parts:
  - *Reinforced Safe:* Immune to monster attack damage during wilderness sieges.
  - *Ingredient Bins:* Dedicated separate storage for raw ores, timber, and crops.

### 3. The Forge & Anvil
- Tier 1: Crafts Tier 1–2 gear | Tier 2: Unlocks Tier 3 | Tier 3: Unlocks Tier 4–5 Mythic.
- Sub-Parts:
  - *Bellows & Hearth:* Increases crafting success probability $+5\%\text{ to }+15\%$.
  - *Master Anvil:* Decreases gold crafting cost by $20\%$.

### 4. Pet Stable & Hatchery
- Capacity: 1 Egg (T1) $\rightarrow$ 3 Eggs (T2) $\rightarrow$ 6 Eggs (T3).
- Sub-Parts:
  - *Incubation Hearth:* Reduces egg hatching duration by $25\%\text{ to }50\%$.
  - *Training Dummy:* Passively gains pet exp for leveled companions.

### 5. Automated Resource Extractors (Gold Miner & Diamond Miner)
- Base Output: Gold Miner generates $+10\text{ Gold / 10 min}$; Diamond Miner generates $+1\text{ Diamond / 30 min}$.
- Sub-Parts:
  - *Hardened Drill Bit:* Multiplies extraction rate up to $3\times$.
  - *Storage Hopper:* Expands uncollected buffer capacity before requiring collection.

### 6. Defense Towers (Archer, Cannon, Frost, Venom, Cyclone)
- **Archer Tower:** Single-target rapid arrows ($400\text{ dmg}$, $1.0\text{ s}$ interval, $180\text{ px}$ range).
- **Cannon Tower:** Long-range mortar splash ($300\text{ physical dmg}$, $2.5\text{ s}$ interval, $240\text{ px}$ range, $60\text{ px}$ AOE).
- **Frost Tower:** Chilling aura ($150\text{ px}$ radius, slows invaders by $40\%$).
- **Venom Tower:** Acid spray inflicts stacking poison ($25\text{ dmg/s}$ for $5\text{ s}$).
- **Cyclone Tower:** Wind vortex knocks back advancing monsters by $40\text{ px}$.

---

## 6. World Treasure Chests & Probability Tables

World Treasure Chests are the premier economic and progression event in the game. When a chest event triggers, its contents evaluate through weighted probabilistic pack tables (`randomPacks`):

### 6.1. Silver Chest (Wilderness Biome)
- **Spawn Interval:** Every $15\text{ minutes}$.
- **Key Required:** Silver Key (Crafted from Copper + Iron).
- **Interaction:** $2.0\text{ s}$ channel.
- **Drop Table:**
  - Guaranteed Gold: $80\text{ to }150\text{ Gold}$ ($100\%$)
  - Tier 1 Rare Weapon or Armor ($100\%$ - 1 item guaranteed)
  - Upgrade Stones 1–5: $2\text{--}4$ random stones ($80\%$)
  - Common Pet Egg ($25\%$)

### 6.2. Undead Chest (Cryptlands Biome)
- **Spawn Interval:** Every $25\text{ minutes}$ (Night only).
- **Key Required:** Undead Key (Defeat Tomb Banshees or Swarm Overlord).
- **Interaction:** $3.0\text{ s}$ channel.
- **Drop Table:**
  - Guaranteed Gold: $300\text{ to }600\text{ Gold}$ ($100\%$)
  - Guaranteed Diamonds: $15\text{ to }25\text{ Diamonds}$ ($100\%$)
  - Tier 2–3 Epic Equipment ($100\%$ - 1 item guaranteed)
  - Upgrade Stones 6–15: $3\text{--}5$ stones ($100\%$)
  - Undead Horse Saddle Skin ($15\%$)

### 6.3. Diamond Chest (Center Caldera & Sunken Ruins)
- **Spawn Interval:** Every $45\text{ minutes}$ (Announced globally across the entire world).
- **Key Required:** Diamond Key (Forged from $5$ Diamond Shards + Dragon Scale).
- **Interaction:** $3.5\text{ s}$ unbroken channel (taking damage resets channel).
- **Drop Table:**
  - Guaranteed Diamonds: $40\text{ to }60\text{ Diamonds}$ ($100\%$)
  - Guaranteed Gold: $1,000\text{ to }2,500\text{ Gold}$ ($100\%$)
  - Tier 4–5 Mythic Equipment ($100\%$ - 1 guaranteed pristine roll)
  - Upgrade Stones 20–30: $2\text{--}4$ Legendary/Mythic stones ($100\%$)
  - Mythic Mount Blueprint: Starforged Pegasus / Magma Boar ($25\%$)
  - Celestial Sprite Pet Egg ($20\%$)

