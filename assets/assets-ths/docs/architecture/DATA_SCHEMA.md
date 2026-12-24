# Data Schemas & Resource Definitions: Treasure Hunter Survival

**Document Version:** 1.0.0  
**Target Engine:** Godot Engine 4.x (GDScript)  
**Data Standards:** Strongly-Typed Custom Resources (`res://data/`) & Serialized JSON  
**Status:** Approved for Implementation  

---

## 1. Core Enumerations (`GlobalEnums.gd`)

```gdscript
class_name GlobalEnums

enum ItemType {
    GENERIC = 0,
    WEAPON = 1,
    EQUIPMENT = 2,
    MATERIAL = 3,
    CONSUMABLE = 4,
    UPGRADE_STONE = 5,
    KEY = 6,
    BLUEPRINT = 7,
    PET_EGG = 8
}

enum EquipmentSlot {
    NONE = 0,
    HELMET = 1,
    ARMOR = 2,
    BOOTS = 3,
    BACK = 4,
    WEAPON = 5,
    ARTIFACT = 6
}

enum WeaponArchetype {
    SWORD = 0,
    AXE = 1,
    DAGGER = 2
}

enum Rarity {
    COMMON = 0,
    UNCOMMON = 1,
    RARE = 2,
    EPIC = 3,
    LEGENDARY = 4,
    MYTHIC = 5
}

enum StatType {
    MAX_HEALTH = 0,
    ATTACK_DAMAGE = 1,
    CRIT_CHANCE = 2,
    ATTACK_SPEED = 3,
    DEFENSE = 4,
    COUNTERATTACK_RATE = 5,
    DODGE_RATE = 6,
    MOVE_SPEED = 15,
    AOE_RADIUS = 28
}

enum CurrencyType {
    GOLD = 1,
    DIAMOND = 2,
    SHARD = 3,
    CLAN_DIAMOND = 15
}

enum BuildingType {
    MAIN_HALL = 1,
    STORAGE = 2,
    FORGE = 3,
    PET_STABLE = 4,
    GOLD_MINER = 5,
    DIAMOND_MINER = 6,
    ARCHER_TOWER = 7,
    CANNON_TOWER = 8,
    FROST_TOWER = 9,
    TOTEM = 10
}
```

---

## 2. Resource Class Definitions (GDScript)

### 2.1. `ItemData.gd` (Base Item Resource)
```gdscript
class_name ItemData
extends Resource

@export var id: String = ""
@export var name: String = ""
@export_multiline var description: String = ""
@export var item_type: GlobalEnums.ItemType = GlobalEnums.ItemType.GENERIC
@export var rarity: GlobalEnums.Rarity = GlobalEnums.Rarity.COMMON
@export var icon: Texture2D
@export var is_stackable: bool = true
@export var max_stack: int = 99
@export var base_sell_price_gold: int = 5
@export var can_drop: bool = true

func to_dict() -> Dictionary:
    return {
        "id": id,
        "name": name,
        "item_type": item_type,
        "rarity": rarity,
        "is_stackable": is_stackable,
        "max_stack": max_stack,
        "base_sell_price_gold": base_sell_price_gold
    }
```

---

### 2.2. `EquipmentData.gd` (Wearable Weapons & Armor)
```gdscript
class_name EquipmentData
extends ItemData

@export var slot: GlobalEnums.EquipmentSlot = GlobalEnums.EquipmentSlot.NONE
@export var weapon_archetype: GlobalEnums.WeaponArchetype = GlobalEnums.WeaponArchetype.SWORD
@export var base_attack_damage: float = 10.0
@export var base_defense: float = 0.0
@export var base_crit_chance: float = 0.05
@export var base_attack_speed: float = 1.0
@export var base_move_speed_bonus: float = 0.0

# Stat roll ranges on generation
@export var min_rolled_damage: float = 10.0
@export var max_rolled_damage: float = 15.0
@export var min_rolled_defense: float = 0.0
@export var max_rolled_defense: float = 0.0

# Upgrades & Sockets
@export var max_upgrade_level: int = 10
@export var upgrade_cost_gold: int = 10
@export var upgrade_cost_multiplier: float = 1.5
@export var max_sockets: int = 2
@export var composite_sprite_texture: Texture2D

# Instance-specific dynamic values (saved per item)
var current_upgrade_level: int = 0
var rolled_damage: float = 10.0
var rolled_defense: float = 0.0
var socketed_stones: Array[String] = [] # Stone IDs

func roll_attributes() -> void:
    rolled_damage = randf_range(min_rolled_damage, max_rolled_damage)
    rolled_defense = randf_range(min_rolled_defense, max_rolled_defense)

func get_total_damage() -> float:
    var mult = 1.0 + (0.10 * current_upgrade_level)
    return rolled_damage * mult

func get_total_defense() -> float:
    var mult = 1.0 + (0.10 * current_upgrade_level)
    return rolled_defense * mult
```

---

### 2.3. `MonsterData.gd` (Hostile Creature Definition)
```gdscript
class_name MonsterData
extends Resource

@export var id: String = ""
@export var name: String = ""
@export var biome_tier: int = 1
@export var is_boss: bool = false
@export var max_health: float = 100.0
@export var attack_damage: float = 15.0
@export var attack_interval: float = 1.2
@export var attack_range: float = 24.0
@export var move_speed: float = 80.0
@export var defense: float = 5.0
@export var aoe_radius: float = 0.0

@export var sprite_frames: SpriteFrames
@export var loot_table_id: String = ""
@export var gold_drop_min: int = 2
@export var gold_drop_max: int = 8
@export var diamond_drop_chance: float = 0.0
```

---

### 2.4. `RecipeData.gd` (Crafting Tree Recipe)
```gdscript
class_name RecipeData
extends Resource

@export var recipe_id: String = ""
@export var output_item_id: String = ""
@export var output_amount: int = 1
@export var required_forge_tier: int = 1
@export var craft_duration_seconds: float = 0.5
@export var base_success_probability: float = 1.0

# Dictionary format: { "item_id": required_amount }
@export var input_ingredients: Dictionary = {}
@export var required_gold: int = 10
@export var required_diamonds: int = 0
```

---

### 2.5. `BuildingData.gd` (Village Construction Definition)
```gdscript
class_name BuildingData
extends Resource

@export var building_id: String = ""
@export var name: String = ""
@export var building_type: GlobalEnums.BuildingType = GlobalEnums.BuildingType.MAIN_HALL
@export var footprint_tiles: Vector2i = Vector2i(2, 2)
@export var max_health: float = 10000.0
@export var defense: float = 20.0
@export var self_repair_per_second: float = 2.0

# Construction Costs
@export var cost_clan_diamonds: int = 50
@export var cost_timber: int = 20
@export var cost_stone: int = 20

# Automated Production / Turret Specs
@export var production_rate_per_hour: float = 0.0
@export var storage_capacity: int = 0
@export var turret_attack_damage: float = 0.0
@export var turret_range: float = 0.0
@export var turret_fire_interval: float = 1.0
@export var turret_aoe_radius: float = 0.0
```

---

### 2.6. `ChestData.gd` (World Treasure Definition)
```gdscript
class_name ChestData
extends Resource

@export var chest_id: String = ""
@export var name: String = ""
@export var chest_tier: int = 1
@export var required_key_id: String = ""
@export var channel_duration_seconds: float = 3.0
@export var guaranteed_gold_min: int = 100
@export var guaranteed_gold_max: int = 200
@export var guaranteed_diamonds_min: int = 0
@export var guaranteed_diamonds_max: int = 0
@export var loot_table_id: String = ""
@export var beacon_color: Color = Color.GOLD
```

---

## 3. Save Game Schema (`user://saves/save_slot_1.json`)

The entire game state is serialized into a robust, structured JSON format with complete schema validation:

```json
{
  "header": {
    "version": 1,
    "game_title": "Treasure Hunter Survival",
    "saved_timestamp": 1794220000,
    "playtime_seconds": 3640.5,
    "checksum": "e8a9f3b174cd92b0"
  },
  "player": {
    "name": "Hunter",
    "position": { "x": 1240.5, "y": 860.0 },
    "current_health": 240.0,
    "max_health": 240.0,
    "appearance": {
      "hair_id": 2,
      "beard_id": 1,
      "skin_tone": 1
    },
    "wallet": {
      "gold": 1450,
      "diamonds": 45,
      "shards": 12,
      "clan_diamonds": 85
    }
  },
  "inventory": [
    { "slot": 0, "item_id": "iron_ore", "count": 18, "is_locked": false },
    { "slot": 1, "item_id": "hardwood_log", "count": 42, "is_locked": false },
    { "slot": 2, "item_id": "healing_potion", "count": 5, "is_locked": false }
  ],
  "protected_wallet": [
    { "slot": 0, "item_id": "silver_key", "count": 2, "is_locked": true }
  ],
  "equipment": {
    "helmet": {
      "item_id": "iron_helmet",
      "upgrade_level": 3,
      "rolled_defense": 14.5,
      "sockets": ["stone_01"]
    },
    "armor": {
      "item_id": "iron_cuirass",
      "upgrade_level": 4,
      "rolled_defense": 28.0,
      "sockets": ["stone_01", "stone_04"]
    },
    "boots": {
      "item_id": "iron_boots",
      "upgrade_level": 2,
      "rolled_defense": 8.0,
      "sockets": []
    },
    "back": {
      "item_id": "wanderer_cape",
      "upgrade_level": 1,
      "rolled_defense": 4.0,
      "sockets": []
    },
    "weapon": {
      "item_id": "iron_longsword",
      "upgrade_level": 5,
      "rolled_damage": 46.2,
      "sockets": ["stone_02", "stone_03"]
    },
    "artifact": null
  },
  "companions": {
    "active_pet_id": "forest_sproutling",
    "active_mount_id": "plains_mustang",
    "unlocked_pets": ["forest_sproutling"],
    "unlocked_mounts": ["plains_mustang"]
  },
  "village": {
    "last_production_timestamp": 1794215000,
    "buildings": [
      {
        "instance_id": "main_hall_0",
        "building_id": "main_hall",
        "grid_coord": { "x": 10, "y": 10 },
        "level": 2,
        "current_health": 30000.0
      },
      {
        "instance_id": "gold_miner_0",
        "building_id": "gold_miner",
        "grid_coord": { "x": 14, "y": 10 },
        "level": 1,
        "current_health": 8000.0,
        "uncollected_output": 40
      }
    ]
  },
  "quests": {
    "completed_quest_ids": ["q_tutorial_01", "q_first_harvest", "q_craft_sword"],
    "active_quests": [
      { "quest_id": "q_defeat_bristleback", "current_progress": 0, "target_amount": 1 }
    ]
  },
  "world_state": {
    "unlocked_biomes": ["green_wilderness", "whispering_cryptlands"],
    "chests_opened_count": 4
  }
}
```

