class_name ThsEnums
extends RefCounted
## Authentic enumerations and data types from Treasure Hunter Survival.
## Sourced from IL2CPP metadata and Assembly-CSharp static analysis.

enum EquipmentType {
	HAIR = 0,
	FACE_HAIR = 1,
	HELMET = 2,
	CLOTH = 3,
	BOOT = 4,
	BACK = 5,
	WEAPON = 6,
	BODY = 7,
	EYE = 8,
	HORSE = 9,
	ITEM = 10,
	PET = 11,
	KEY = 13,
	SCROLL = 16,
	EVENT_ITEM = 29,
	SKIN_PET_RUN = 33,
	SKIN_PET_IDLE = 34,
	HORSE_SKIN = 35,
	CLAN_EGG = 37,
	BLUEPRINT = 38,
}

enum StatType {
	HEALTH = 0,
	DAMAGE = 1,
	CRITICAL = 2,
	ATTACK_SPEED = 3,
	ACCURACY = 4,
	DEFENSE = 5,
	CRITICAL_BONUS = 6,
	MOVE_SPEED = 9,
	DODGE = 10,
	LIFE_STEAL = 11,
	COUNTERATTACK = 12,
	LUCK = 13,
	FIRE_STAT = 14,
	FREEZE_STAT = 15,
	POISON_STAT = 16,
	HEAL_LONG_TIME = 18,
	MULTITARGET = 19,
	CRAFT_CHANCE = 20,
	GOLD_RATE = 21,
	DIAMOND_RATE = 22,
	INGREDIENT_RATE = 23,
}

enum RarityType {
	COMMON = 0,
	UNCOMMON = 1,
	RARE = 2,
	EPIC = 3,
	LEGENDARY = 4,
	MYTHIC = 5,
}

enum BoxType {
	DEFAULT = 0,
	ARENA = 7,
	CLAN = 11,
	SHOP = 15,
	CHEST = 31,
	SPECIAL = 32,
}

enum RandomType {
	WEIGHTED = 0,
	CHECKBOX = 1,
}

enum CurrencyType {
	GOLD = 1,
	DIAMOND = 2,
	SHARD = 3,
	HONOR = 4,
	ARENA_COIN = 5,
	CLAN_DIAMOND = 15,
}

enum QuestType {
	KILL_MOBS = 0,
	INTERACT_NPC = 1,
	GATHER = 2,
	CRAFT = 3,
	EQUIP = 5,
	FIND_EQUIPMENT_WITH_STATS = 6,
	UPGRADE_EQUIPMENT = 8,
	OPEN_CHEST = 16,
	CLEAR_DUNGEON = 22,
	EVENT_OBJECTIVE = 26,
}

const STAT_NAMES := {
	StatType.HEALTH: "Health",
	StatType.DAMAGE: "Damage",
	StatType.CRITICAL: "Critical Chance",
	StatType.ATTACK_SPEED: "Attack Speed",
	StatType.ACCURACY: "Accuracy",
	StatType.DEFENSE: "Defense",
	StatType.CRITICAL_BONUS: "Critical Damage",
	StatType.MOVE_SPEED: "Movement Speed",
	StatType.DODGE: "Dodge",
	StatType.LIFE_STEAL: "Life Steal",
	StatType.COUNTERATTACK: "Counterattack",
	StatType.LUCK: "Luck",
	StatType.FIRE_STAT: "Fire Damage",
	StatType.FREEZE_STAT: "Freeze Damage",
	StatType.POISON_STAT: "Poison Damage",
	StatType.HEAL_LONG_TIME: "Health Regeneration",
	StatType.MULTITARGET: "Multitarget",
	StatType.CRAFT_CHANCE: "Craft Success Rate",
	StatType.GOLD_RATE: "Gold Drop Rate",
	StatType.DIAMOND_RATE: "Diamond Drop Rate",
	StatType.INGREDIENT_RATE: "Ingredient Drop Rate",
}

const RARITY_NAMES := {
	RarityType.COMMON: "Common",
	RarityType.UNCOMMON: "Uncommon",
	RarityType.RARE: "Rare",
	RarityType.EPIC: "Epic",
	RarityType.LEGENDARY: "Legendary",
	RarityType.MYTHIC: "Mythic",
}

const RARITY_MULTIPLIERS := {
	RarityType.COMMON: 1.0,
	RarityType.UNCOMMON: 1.3,
	RarityType.RARE: 1.6,
	RarityType.EPIC: 2.0,
	RarityType.LEGENDARY: 2.5,
	RarityType.MYTHIC: 3.2,
}

static func get_stat_name(stat_type: int) -> String:
	return STAT_NAMES.get(stat_type, "Unknown Stat")

static func get_rarity_name(rarity: int) -> String:
	return RARITY_NAMES.get(rarity, "Common")

static func get_rarity_multiplier(rarity: int) -> float:
	return float(RARITY_MULTIPLIERS.get(rarity, 1.0))

