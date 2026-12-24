# Implementation Plan: Treasure Hunter Survival
## Phased Step-by-Step Engineering Roadmap

**Document Version:** 1.0.0  
**Target Engine:** Godot Engine 4.x (GDScript)  
**Execution Standard:** Small, independently testable, runnable milestones  
**Status:** Approved for Implementation  

---

## 1. Master Task Overview & Execution Phasing

```mermaid
flowchart TD
    P1["Phase 1: Project Bootstrap & Core Singletons"] --> P2["Phase 2: Player Movement & Paperdoll Rig"]
    P2 --> P3["Phase 3: Tile-Based World & Destructible Nodes"]
    P3 --> P4["Phase 4: Combat Engine & Monster AI"]
    P4 --> P5["Phase 5: Inventory, Equipment & Sockets"]
    P5 --> P6["Phase 6: Crafting & Upgrade Systems"]
    P6 --> P7["Phase 7: Village Construction & Offline Production"]
    P7 --> P8["Phase 8: Companion Pets & Rideable Mounts"]
    P8 --> P9["Phase 9: World Treasure Hunting System"]
    P9 --> P10["Phase 10: Quests & Progression"]
    P10 --> P11["Phase 11: Atomic Persistence & Save/Load"]
    P11 --> P12["Phase 12: LAN Multiplayer Synchronization"]
    P12 --> P13["Phase 13: Audio, Polish & Release Validation"]
```

---

## 2. Phase-by-Phase Task Breakdown

### Phase 1: Project Bootstrap & Core Autoloads
- [ ] **TASK-01: Initialize Godot 4 Project Configuration**
  - Create clean `project.godot` with 2D pixel-art settings:
    - Display viewport: $480 \times 270$, mode: `canvas_items`, aspect: `keep`.
    - Default texture filter: `Nearest` (point sampling).
    - Custom layer names: 2D Physics layers (World, Player, Monsters, Hitboxes, Hurtboxes, Pickups).
  - *Verification:* Open project in Godot; runs empty scene with black background and crisp viewport scaling.
- [ ] **TASK-02: Implement Core Autoload Singletons**
  - Implement `scripts/core/global_enums.gd` (Constants and IDs).
  - Implement `scripts/core/event_bus.gd` (Central signal dispatcher).
  - Implement `scripts/core/game_manager.gd` (State machine).
  - Implement `scripts/core/sound_manager.gd` (Audio bus pooling).
  - Register singletons in `project.godot`.
  - *Verification:* Execute test script emitting and receiving signals across singletons without errors.

---

### Phase 2: Player Movement, Modular Paperdoll & Camera
- [ ] **TASK-03: Modular Composite Character Scene**
  - Create `scenes/player/composite_character.tscn` with layered Sprite2Ds (Shadow, Cape, Body, Armor, Boots, Head, Hair, Beard, Helmet, Weapon).
  - Create basic pixel placeholder sprite sheets for 4-directional movement (Idle 2 frames, Run 4 frames, Attack 6 frames).
  - *Verification:* Play animations in Godot editor; layers move in lockstep without visual tearing.
- [ ] **TASK-04: Player Controller & Physics**
  - Implement `scripts/player/player_controller.gd` (`CharacterBody2D`).
  - Read input vectors (WASD / Arrows), apply acceleration/deceleration, handle horizontal sprite flipping.
  - *Verification:* Player moves smoothly around screen; stops instantly when keys are released.
- [ ] **TASK-05: Smooth Camera2D & Bounds**
  - Implement `scenes/world/world_camera.tscn` with position smoothing (`position_smoothing_enabled = true`, speed $8.0$).
  - Add screen-shake listener hooked to `EventBus.screen_shake_requested`.
  - *Verification:* Camera follows player smoothly; test button triggers controlled screen shake.

---

### Phase 3: Tile-Based World & Destructible Nodes
- [ ] **TASK-06: Dual-Layer TileMapLayer Setup**
  - Create `scenes/world/world_map.tscn` with dual `TileMapLayer`:
    - `GroundLayer`: Grass, dirt, stone, water.
    - `PropsLayer`: Y-sorted trees, mineral rocks, ruins with collision shapes.
  - *Verification:* Player collides correctly with tree trunks and water edges while walking over grass.
- [ ] **TASK-07: Destructible Tile Durability Handler**
  - Implement `scripts/world/tile_destruction_manager.gd`.
  - Maintain sparse durability dictionary `tile_durability[Vector2i]`.
  - Emit cracking overlay particles when hit by tools.
  - On zero HP, spawn loot and queue automatic respawn after timer.
  - *Verification:* Striking a tree 3 times with an axe plays cracking FX, drops timber items, and replaces tree with a stump.

---

### Phase 4: Combat Engine & Monster AI
- [ ] **TASK-08: Component-Based Hitbox & Hurtbox**
  - Implement `scripts/combat/hitbox_component.gd` and `hurtbox_component.gd`.
  - Add damage calculations: defense mitigation, critical rolls, dodges.
  - Implement `scripts/combat/damage_floater.gd` for animated rising damage text.
  - *Verification:* Weapon hitbox colliding with hurtbox triggers damage deduction, emits floating damage number, and plays hit flash.
- [ ] **TASK-09: Weapon Attack State Machine**
  - Implement Broadsword, Battleaxe, and Dagger attack states (Windup $\rightarrow$ Active Hitbox $\rightarrow$ Recovery).
  - Draw animated melee slash arcs in front of the player.
  - *Verification:* Pressing Space initiates attack; cannot turn during active strike; attack arc matches weapon reach.
- [ ] **TASK-10: Hostile Monster AI (Slime & Boar)**
  - Implement `scenes/monsters/base_monster.tscn` with `MonsterController.gd`.
  - State machine: `PATROL` $\rightarrow$ `AGGRO_CHASE` $\rightarrow$ `ATTACK` $\rightarrow$ `DEATH`.
  - Implement Spiked Boar charge attack telegraph.
  - *Verification:* Monster roams randomly; chases player when entering $120\text{ px}$ radius; attacks and deals damage; drops loot and disappears on 0 HP.

---

### Phase 5: Inventory, Equipment & Sockets
- [ ] **TASK-11: Data-Driven Inventory & Backpack UI**
  - Implement `scripts/inventory/inventory_manager.gd` ($30$ backpack slots + $5$ protected wallet slots).
  - Create `scenes/ui/inventory_ui.tscn` with grid slots, drag-and-drop item movement, item splitting, and tooltips.
  - *Verification:* Picking up items places them in empty slots; dragging moves items; pressing split divides stacks.
- [ ] **TASK-12: Equipment Paperdoll Integration**
  - Implement `scripts/equipment/equipment_manager.gd`.
  - Equipping helmet, armor, boots, or sword updates the corresponding Sprite2D layer on `CompositeCharacter` and recalculates player stats.
  - *Verification:* Equipping an Iron Helmet immediately updates the character's visual appearance and increases Defense by $+14$.
- [ ] **TASK-13: Socketing & Upgrade Stones**
  - Implement socket fusing UI. Dragging a `Ruby of Vitality` (`Stone_01`) into a weapon socket fuses the stone and adds $+50\text{ HP}$.
  - *Verification:* Sockets reflect inserted stones; tooltip updates; stats apply immediately.

---

### Phase 6: Crafting & Upgrade Systems
- [ ] **TASK-14: Crafting Recipe Database & UI**
  - Implement `scripts/crafting/crafting_system.gd` reading `RecipeData` resources.
  - Create `scenes/ui/crafting_ui.tscn` displaying recipes by tier.
  - Deduct materials on craft; roll success probability; handle failed crafts by preserving the base foundation item.
  - *Verification:* Crafting Bronze Sword consumes $4$ Copper Ingots and $2$ Hardwood Logs; spawns sword in backpack.
- [ ] **TASK-15: Exponential Gear Upgrading**
  - Implement item enhancement screen: Level $+1$ to $+10$.
  - Calculate gold cost scaling compounding at $1.5\times$ per level.
  - *Verification:* Upgrading sword from Lv 0 to Lv 1 costs $10\text{ Gold}$; Lv 1 to Lv 2 costs $15\text{ Gold}$; stats scale $+10\%$ per level.

---

### Phase 7: Village Construction & Offline Production
- [ ] **TASK-16: Grid Building Placement Controller**
  - Implement `scripts/village/building_placement_grid.gd`.
  - Show green/red placement ghost following tile cursor.
  - Deduct Clan Diamonds and instantiate building node into world.
  - *Verification:* Clicking places building on open ground; clicking on rocks or existing structures is blocked.
- [ ] **TASK-17: Automated Resource Miners & Offline Accumulation**
  - Implement Gold Miner and Diamond Miner extraction loops.
  - Implement timestamp delta calculation on save load ($\Delta t \times \text{rate}$), clamping output to storage cap.
  - *Verification:* Closing game, advancing system clock by 2 hours, and reloading yields accumulated gold in miner buffer.

---

### Phase 8: Companion Pets & Rideable Mounts
- [ ] **TASK-18: Follower Pet AI & Combat Buffs**
  - Implement `scripts/pets/pet_controller.gd` with smoothed follow steering.
  - Apply passive aura stats ($+HP$, $+Crit$) to owner; fire periodic support bolts at aggroed targets.
  - *Verification:* Pet smoothly follows player trail without colliding; casts healing spell when player is hurt.
- [ ] **TASK-19: Rideable Mount Mechanics**
  - Implement mount toggle hotkey (`[R]`).
  - Increase player velocity by mount multiplier; offset composite sprite elevation by $+6\text{ px}$.
  - Implement heavy hit dismount trigger.
  - *Verification:* Mounting accelerates movement speed; taking heavy hit dismounts with recovery stagger.

---

### Phase 9: World Treasure Hunting System
- [ ] **TASK-20: Scheduled World Chest Spawner**
  - Implement `scripts/treasure/treasure_spawn_controller.gd`.
  - Schedule timed spawns at world coordinates; emit realm-wide broadcast banner and sky beacon.
  - *Verification:* Event fires; announcement displays on HUD; chest entity appears at designated coordinates.
- [ ] **TASK-21: Channel Interaction & Loot Explosion**
  - Implement $3.0\text{ s}$ unbroken channel interaction on chest.
  - Any incoming damage interrupts channel.
  - Consumes matching Key (`Diamond Key` / `Undead Key`); dispenses probabilistic loot explosion.
  - *Verification:* Player channels for 3 seconds; chest bursts open dispensing gold, diamonds, and rare gear.

---

### Phase 10: Quests & Progression
- [ ] **TASK-22: Quest Manager & Objective Tracker**
  - Implement `scripts/quests/quest_manager.gd`.
  - Track harvest counts, monster kills, excavation events, and chest unlocks.
  - Connect to HUD quest tracker overlay.
  - *Verification:* Killing 5 Slimes completes tutorial quest and enables reward claim button.

---

### Phase 11: Persistence & Save/Load
- [ ] **TASK-23: Atomic JSON Save Writer & Migrator**
  - Implement `scripts/save_system/save_manager.gd`.
  - Write temporary file $\rightarrow$ compute checksum $\rightarrow$ rotate backup $\rightarrow$ atomic rename.
  - *Verification:* Save writes cleanly; simulating power kill during write does not corrupt previous valid save.

---

### Phase 12: LAN Multiplayer Synchronization
- [ ] **TASK-24: Host/Client ENet Connection & Authority**
  - Implement `scripts/multiplayer/network_manager.gd`.
  - Host server registers on local subnet; clients join via IP.
  - Replicate player movement and enforce host authority on damage and loot.
  - *Verification:* Two local instances connect; Player 1 sees Player 2 moving in real time; hitting a monster syncs damage across both screens.

---

### Phase 13: Audio, Polish & Release Validation
- [ ] **TASK-25: Audio Integration, UI Polish & Standalone Export**
  - Hook SFX to weapon swings, hit impacts, chest unlocks, and UI clicks.
  - Export playable standalone binaries for Linux and Windows desktop.
  - *Verification:* Launch standalone executable; full gameplay loop plays seamlessly from new game to save/load.

