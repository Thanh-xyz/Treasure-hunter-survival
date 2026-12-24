# Technical Architecture & Systems Engineering: Treasure Hunter Survival

**Document Version:** 1.0.0  
**Target Engine:** Godot Engine 4.x (Stable, GDScript 2.0)  
**Architecture Paradigm:** Component-Based, Event-Driven, Data-Oriented & Host-Authoritative  
**Status:** Approved for Implementation  

---

## 1. High-Level Engine & Technology Stack

| Component | Selected Technology | Architectural Justification |
| :--- | :--- | :--- |
| **Game Engine** | **Godot 4.x (GDScript)** | First-class 2D pixel engine, lightweight headless runner, native TileMapLayer, robust networking. |
| **Language** | **GDScript 2.0** | Static typing enabled (`:=`, strict type hints), high developer velocity, zero transpilation lag. |
| **Rendering** | **2D Canvas Item Rendering (Forward+ / Mobile / Compatibility)** | Crisp pixel-art scaling, CanvasModulate day/night lighting, Y-sorted canvas layers. |
| **Map Architecture** | **TileMapLayer (Dual Layer)** | Independent ground terrain layer and interactable props layer with built-in navigation and collision. |
| **Data Definitions** | **Custom Godot `Resource` Classes (`.tres`) & JSON** | Strongly-typed inspector editing during authoring; clean serialization for saves and mods. |
| **Persistence** | **Atomic JSON File Storage** | Human-readable, version-tagged, platform-agnostic, immune to write corruption via temporary swap files. |
| **Networking** | **Godot High-Level Multiplayer (`ENetMultiplayerPeer`)** | Host-authoritative client/server topology; zero external network dependencies for offline/LAN play. |

---

## 2. Directory Architecture & File Structure

The project starts from a clean, independent directory structure:

```
res://
├── project.godot
├── assets/
│   ├── characters/          # Original modular player paperdoll parts
│   ├── monsters/            # Hostile creature sprites & animation sheets
│   ├── bosses/              # Multi-frame boss sprites
│   ├── pets/                # Companion pet sprites
│   ├── mounts/              # Mount sprites
│   ├── tilesets/            # 32x32 autotile textures (Wilderness, Crypts, Caldera)
│   ├── items/               # 32x32 item, weapon & equipment icons
│   ├── buildings/           # Village structures and defense turrets
│   ├── ui/                  # Dark-fantasy UI frames, buttons, bars, font resources
│   ├── effects/             # Slash arcs, explosions, shockwaves, particles
│   └── audio/               # Royalty-free CC0 SFX and atmospheric ambient loops
├── scenes/
│   ├── main/                # Game bootstrapper, TitleScreen, LobbyView
│   ├── world/               # WorldMap, ChunkManager, DayNightCycle, Camera2D
│   ├── player/              # Player.tscn, CompositeCharacter.tscn
│   ├── monsters/            # BaseMonster.tscn, specialized boss scenes
│   ├── buildings/           # BuildingBase.tscn, DefenseTower.tscn
│   ├── treasure/            # WorldChest.tscn, KeyPickup.tscn
│   └── ui/                  # HUD.tscn, InventoryUI.tscn, CraftingUI.tscn, VillageUI.tscn
├── scripts/
│   ├── core/                # Autoloads: GlobalEnums, EventBus, GameManager, SoundManager
│   ├── combat/              # HealthComponent, HitboxComponent, HurtboxComponent, DamageFloater
│   ├── player/              # PlayerController, PaperdollRenderer, PlayerStats
│   ├── monsters/            # MonsterController, MonsterAI, BossBehavior
│   ├── world/               # TileDestructionManager, WorldEventManager, DayNightCycle
│   ├── inventory/           # InventoryManager, ItemContainer, Wallet, AutoSellFilter
│   ├── equipment/           # EquipmentManager, SocketingSystem
│   ├── crafting/            # CraftingSystem, RecipeDatabase
│   ├── village/             # VillageManager, BuildingPlacementGrid, OfflineProduction
│   ├── pets/                # PetController, PetSteeringAI
│   ├── mounts/              # MountController, MountRidingState
│   ├── treasure/            # TreasureSpawnController, ChestInteraction
│   ├── quests/              # QuestManager, ObjectiveTracker
│   ├── save_system/         # SaveManager, AtomicFileWriter, SaveDataMigrator
│   └── multiplayer/         # NetworkManager, NetworkPlayerSync, HostAuthoritativeState
├── data/
│   ├── items/               # Item resources (.tres)
│   ├── equipment/           # Equipment resources (.tres)
│   ├── recipes/             # Recipe resources (.tres)
│   ├── monsters/            # Monster stat resources (.tres)
│   ├── buildings/           # Building template resources (.tres)
│   └── loot_tables/         # Probabilistic drop tables (.tres)
├── tests/                   # Automated unit tests, integration tests, mock data
└── docs/                    # Research, design, and architecture documentation
```

---

## 3. Autoload Singletons (Core Services)

To prevent circular dependencies and monolithic God-objects, only 6 focused singletons are configured as Project Autoloads:

```mermaid
graph TD
    GE[GlobalEnums<br/>Constants, IDs & Enums] --> GM[GameManager<br/>Game State Machine & Scene Swapping]
    EB[EventBus<br/>Decoupled Global Signals] --> GM
    SM[SaveManager<br/>Atomic Writes & Migrations] --> GM
    NM[NetworkManager<br/>Multiplayer Peer & RPCs] --> GM
    AM[SoundManager<br/>Audio Channels & Music] --> GM
```

1. **`GlobalEnums` (`res://scripts/core/global_enums.gd`):**
   - Pure static constants: `ItemType`, `EquipmentSlot`, `Rarity`, `StatType`, `BiomeType`, `BuildingType`, `CurrencyType`.
   - Never holds mutable state.
2. **`EventBus` (`res://scripts/core/event_bus.gd`):**
   - Central observer hub for cross-system events.
   - Signals: `player_damaged`, `item_equipped`, `tile_harvested`, `chest_spawned`, `quest_completed`, `building_placed`, `currency_changed`.
   - Enables UI to listen to gameplay changes without referencing player nodes directly.
3. **`GameManager` (`res://scripts/core/game_manager.gd`):**
   - High-level game state lifecycle: `TITLE_SCREEN`, `PLAYING`, `PAUSED`, `SAVING`, `GAME_OVER`.
   - Handles world scene loading and transitions.
4. **`SaveManager` (`res://scripts/core/save_manager.gd`):**
   - Coordinates atomic disk writes to `user://saves/save_slot_X.json`.
   - Handles offline timestamp delta calculation on game boot.
5. **`NetworkManager` (`res://scripts/core/network_manager.gd`):**
   - Wraps `ENetMultiplayerPeer` creation for hosting, local discovery, and LAN client connection.
   - Enforces host authority over critical RPC calls.
6. **`SoundManager` (`res://scripts/core/sound_manager.gd`):**
   - Manages AudioServer buses (`Master`, `BGM`, `SFX`, `UI`), pooling temporary sound players for spatial hit effects.

---

## 4. Component-Based Entity Architecture

Entities (Player, Monsters, Bosses, Village Buildings) compose behavior via modular nodes rather than deep inheritance trees:

```mermaid
classDiagram
    class CharacterBody2D {
    }
    class HealthComponent {
        +float max_health
        +float current_health
        +take_damage(amount, is_crit)
        +heal(amount)
        +signal health_changed
        +signal died
    }
    class HitboxComponent {
        +float damage
        +float knockback_force
        +bool is_fury
        +int attack_mask
        +signal hit_landed
    }
    class HurtboxComponent {
        +int defense_value
        +float dodge_rate
        +signal damage_received
    }
    class InteractionArea {
        +String interaction_prompt
        +signal interacted
    }
    class LootDropper {
        +LootTableResource loot_table
        +drop_loot(position)
    }

    CharacterBody2D <|-- Player
    CharacterBody2D <|-- BaseMonster
    Player *-- HealthComponent
    Player *-- HurtboxComponent
    Player *-- HitboxComponent
    BaseMonster *-- HealthComponent
    BaseMonster *-- HurtboxComponent
    BaseMonster *-- HitboxComponent
    BaseMonster *-- LootDropper
```

### Component Roles:
- **`HealthComponent`:** Encapsulates HP, invulnerability frames, regeneration, and death signals.
- **`HurtboxComponent` (`Area2D`):** Receives hits, evaluates dodge rolls and armor defense reduction, and calls `take_damage()` on the sibling `HealthComponent`.
- **`HitboxComponent` (`Area2D`):** Belongs to weapons or monster attacks; detects overlapping hurtboxes and delivers calculated attack payloads.
- **`InteractionArea` (`Area2D`):** Used by chests, harvestable nodes, and NPCs; registers player proximity and prompts user input (`[E] Interact`).
- **`LootDropper`:** Reads weighted probability tables and spawns physical item drops when the parent entity dies.

---

## 5. Scene Hierarchy & World Chunking

```
World (Node2D)
├── DirectionalLight2D (Day/Night Modulate)
├── GroundTileMapLayer (TileMapLayer: Grass, Water, Stone, Sand)
├── PropsTileMapLayer (TileMapLayer: Destructible Trees, Ores, Ruins)
├── YSortEntities (Node2D, y_sort_enabled = true)
│   ├── VillageStructures/ (Placed buildings, defense towers)
│   ├── WorldChests/       (Active world treasure containers)
│   ├── Monsters/          (Active mobs and bosses)
│   ├── ItemDrops/         (Physical world loot pickups)
│   └── Players/           (Local and peer Player instances)
├── WorldCamera2D (Smooth dampening, screen-shake listener)
└── CanvasLayer (HUD & Interface)
    ├── HUD (HealthBar, QuickBar, MiniMap, ChestAlertBanner)
    ├── InventoryUI (Backpack grid, Protected wallet, Equipment paperdoll)
    ├── CraftingUI (Forge recipes, catalyst slots, success rate)
    ├── VillageUI (Building placement catalog, miner collection)
    └── SettingsMenu (Volume, auto-sell thresholds, keybinds)
```

### World Chunking Strategy:
- The open world map ($1024 \times 1024\text{ tiles}$) is partitioned into virtual chunks of $32 \times 32\text{ tiles}$.
- The `ChunkManager` monitors player positions and only activates monster AI and physics processing within a $3 \times 3\text{ chunk}$ window ($96 \times 96\text{ tiles}$), ensuring steady 60 FPS performance regardless of total world scale.

---

## 6. Host-Authoritative Networking Topology

The game operates under an **authoritative host model** guaranteeing identical logic in single-player and LAN multiplayer:

```mermaid
sequenceDiagram
    autonumber
    participant Client as Local / Peer Client
    participant Host as Host Server (Player 1 or Headless)
    participant World as Synchronized World State

    Client->>Client: Read Player Input (WASD / Space)
    Client->>Client: Apply Local Predictive Movement
    Client->>Host: rpc_id(1, "send_input_vector", input_dir)
    Host->>Host: Validate Physics & Collision Mask
    Host->>World: Update Authoritative Position
    Host-->>Client: rpc("sync_entity_state", player_id, verified_pos)

    Client->>Host: rpc_id(1, "request_attack", weapon_id)
    Host->>Host: Verify Weapon Cooldown & Range
    Host->>Host: Roll Hitbox Collision & Damage Math
    Host-->>Client: rpc("broadcast_damage", target_id, final_dmg, is_crit)
```

- **Single-Player Mode:** The local client is also the host (`peer_id == 1`). Network calls execute directly without network packet latency.
- **LAN Multiplayer:** Host acts as the definitive source of truth. Clients never tell the server *"I dealt 500 damage"* or *"I gave myself 50 Diamonds"*; clients only send intents (`request_attack`, `request_open_chest`, `request_craft`), and the host validates all rules.

---

## 7. Persistence & Atomic Save Architecture

Saves must be resilient against game crashes, OS reboots, and power interruptions:

```mermaid
flowchart TD
    A["Save Trigger<br/>(Autosave / Manual Save)"] --> B["Serialize Game State to Dictionary"]
    B --> C["Compute CRC32 / SHA256 Checksum"]
    C --> D["Write to Temporary File: save_slot_1.tmp"]
    D --> E["Verify Temporary File Written & Matches Checksum"]
    E --> F["Rotate Previous Save to Backup: save_slot_1.bak1"]
    F --> G["Atomic OS File Rename: save_slot_1.tmp -> save_slot_1.json"]
    G --> H["Emit save_completed Signal"]
```

- If an unexpected crash occurs during writing, `save_slot_1.json` remains completely intact and uncorrupted.
- On startup, if a save file is detected as corrupt, `SaveManager` automatically restores from `save_slot_1.bak1`.

