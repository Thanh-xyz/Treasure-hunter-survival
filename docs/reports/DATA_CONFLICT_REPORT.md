# Treasure Hunter Data Conflict & Reconciliation Report

**Date:** 2026-11-11  
**Project:** Emberfield (`config/name: emberfield`)  
**Authorization:** Owner Decision 2026-11-11  
**Scope:** Data synchronization between public Wiki (`https://wiki.treasurehunter.asia/`) and licensed local configs (`assets/assets-ths/code-analysis/configs/`).

---

## 1. Conflict Resolution Policy

As stipulated in project directives and Owner Decision 2026-11-11:
1. **Public Wiki** is authoritative for published gameplay mechanics, public schedules, activity requirements, visible stat caps, drop descriptions, and published game rules.
2. **Local Licensed Configs** (`Card.json`, `Box.json`, `Item.json`, `Quest.json`, `CharacterTitle.json`, `Currency.json`, `GameEvent.json`, `LeaderboardConfig.json`, `SeasonEventReward.json`) are authoritative for internal numeric IDs, enums, precise stat ranges, foreign key references, and sub-systems not exposed directly on the wiki.
3. **Observed Behavior & Real Captures** validate runtime interactions.
4. Existing project data and historical reports yield to verified authentic evidence.
5. Datasets derived from `Card.json` (such as mounts, pets, artifacts, skins, collections, and cosmetics) and `CharacterTitle.json` map directly to those canonical source files; no synthetic config filenames (such as `Title.json` or `Vehicle.json`) are referenced.

---

## 2. Identified Discrepancies and Reconciliations

### 2.1 Spacing and Orthography Differences

| Entity | Wiki Display Value | Licensed Config (`Card.json`) | Reconciled Canonical Name | Source ID | Resolution & Reason | Confidence |
|---|---|---|---|---|---|---|
| Mob (Gray Zone) | `Mono evil` | `Monoevil` | `Monoevil` (alias: `Mono evil`) | Card 209 | Config holds exact PascalCase/camelCase symbol; alias preserved for search | Exact |
| Mob (Ice Zone) | `White Wolf` | `WhiteWolf` | `WhiteWolf` (alias: `White Wolf`) | Card 617 | Config identifier preserved; display alias retained | Exact |
| Mob (Ice Zone) | `Snow Bear` | `SnowBear` | `SnowBear` (alias: `Snow Bear`) | Card 618 | Config identifier preserved; display alias retained | Exact |
| Mob (Ice Zone) | `Snow Cow` | `SnowCow` | `SnowCow` (alias: `Snow Cow`) | Card 615 | Config identifier preserved; display alias retained | Exact |
| Mob (Ice Zone) | `Snow Mammoth` | `SnowMammoth` | `SnowMammoth` (alias: `Snow Mammoth`) | Card 616 | Config identifier preserved; display alias retained | Exact |
| Boss | `Grumble Troll` | `Grumbletroll` | `Grumbletroll` (alias: `Grumble Troll`) | Card 84 | Config identifier preserved; display alias retained | Exact |
| Boss | `Red Trex` | `Red TRex` | `Red TRex` (alias: `Red Trex`) | Card 121 | Config capitalization matches authentic asset and quest refs | Exact |
| Boss | `Undead Trex` | `Undead TRex` | `Undead TRex` (alias: `Undead Trex`) | Card 224 | Config capitalization matches authentic asset and quest refs | Exact |
| Boss | `High noon Phantom` | `Highnoon Phantom` | `Highnoon Phantom` | Card 874 | Config identifier without space is canonical | Exact |

---

### 2.2 Approximate Values vs Deterministic Numbers

| Domain / Entity | Wiki Specification | Config Specification | Target Representation | Resolution Reason | Confidence |
|---|---|---|---|---|---|
| Square Blocks (Object) | `~ 400 HP`, `~ 900 HP`, `~ 1100 HP`, `~ 300 HP`, `~ 450 HP`, `~ 600 HP`, `~ 800 HP` | Object tile health varies by hardness in tile data | `{"hp": 400, "hp_is_approximate": true}`, etc. | Approximate wiki numbers retain the `hp_is_approximate: true` flag and are not stated as exact facts | Confirmed |
| Breakable Tile Drops | `Drop rate: 40%`, `60%`, `70%` | Loot pack probabilities in `Box.json` (e.g. 40.0) | `{"drop_rate_pct": 40.0, "drop_rate_prob": 0.40}` | Store both percentage (display) and normalized probability (0-1 runtime) | Exact |
| Daily Activity Day Starts | `From Day 2`, `From Day 3`, `From Day 7`, etc. | `dayStart: 1`, `dayStart: 2`, `dayStart: 6` in `GameEvent.json` | `{"day_start_display": 2, "day_start_index": 1}` | Wiki is 1-indexed (Day 1 = start of month), configs are 0-indexed | Exact |

---

### 2.3 Legacy Prototype Data vs Authentic Synchronized Datasets

| Domain | Legacy Project File | Authentic Dataset File | Primary Source |
|---|---|---|---|
| Bosses | `data/bosses/bosses.json` (proto: `slime_king`, `infernal_dragon`) | `data/bosses/ths_bosses.json` (all 15 authentic THS bosses + 51 boss cards) | `boss.md` + `Card.json` |
| Mobs | `data/monsters/spawn_rules.json` (proto: `slime`, `bat`, `boar`) | `data/monsters/ths_mobs.json` (all 15 authentic mobs with stats, zones, drops) | `mobs.md` + `Card.json` |
| Companions | `data/companions/mounts.json`, `pets.json` (proto animals) | `data/companions/ths_mounts.json`, `data/companions/ths_pets.json` | `Card.json` (eqType 9: 84 mounts, eqType 11: 124 pets) |
| Items & Economy | `data/items/items.json` (proto seeds/potions) | `data/items/ths_items.json` (121 authentic items with cost, box_id, item_type) | `Item.json` |
| Cards & Gear | `data/cards/cards.json` (proto 30 items) | `data/cards/ths_cards.json` (all 3,752 cards, stats, flags) | `Card.json` |
| Quests | `data/quests/quests.json` (proto quest milestones) | `data/quests/ths_quests.json` (all 567 quests, categories, types) | `Quest.json` |
| Titles | `data/titles/titles.json` (proto titles) | `data/titles/ths_titles.json` (all 149 character titles) | `CharacterTitle.json` |
| Currencies | `data/currencies/currencies.json` (proto gold/gems) | `data/currencies/ths_currencies.json` (all 57 currency records) | `Currency.json` |
| World Objects | `data/world/ths_objects.json` (with temporary chests) | `data/world/ths_objects.json` (9 authentic square blocks, chests removed) | `object.md` |

---

### 2.4 Duplicate Upstream Primary Keys

`Box.json` and `Currency.json` from the authentic reference client contain upstream duplicate IDs:

#### 1. Duplicate Box ID 38
- Entry 0: `id = 38`, `rareType = 0` (Common box).
- Entry 1: `id = 38`, `rareType = 1` (Rare box).
- **Resolution**: Both records are preserved in `data/boxes/ths_boxes.json`. Entry 1 receives `discriminator: "duplicate_index_1"`. `ThsBoxResolver` provides explicit accessors: `get_box_by_rare_type(38, rare_type)` and `get_box(38, "duplicate_index_1")`. Calling `get_box(38)` without a discriminator emits an error and returns null.

#### 2. Duplicate Currency ID 22
- Entry 0: `id = 22`, Name: `"TeamBattle Kill Point"`.
- Entry 1: `id = 22`, Name: `"Announcement"`.
- **Resolution**: Both records are preserved in `data/currencies/ths_currencies.json`. Entry 1 receives `discriminator: "duplicate_index_1"`. `ThsContentDatabase` provides discriminator-aware lookup `get_currency_by_name(22, name)`. Calling `get_currency(22)` without a discriminator emits an error and returns an empty dictionary.

---

### 2.5 World Objects & Chest Data Resolution

- In Round 2 review, `data/world/ths_objects.json` included `Wood Chest` (channel time 3s, box 276) and `Gold Chest` (channel time 5s, box 277).
- Neither entry is published in `docs/wiki_cache/object.md` nor defined in `Box.json` / `Item.json`.
- **Resolution (Option B)**: The unsupported chest records were completely removed from `data/world/ths_objects.json`. The wiki-synchronized object dataset now strictly contains the 9 published Square Blocks from `object.md`. Runtime `WorldChest` behavior remains isolated in gameplay code and is not masqueraded as wiki-exact.

---

### 2.6 Unmatched Ingredients (Config-Only Entities)

The public Wiki defines ingredients up through Tier 4 (Stones 0–26, excluding Stone 13). However, licensed `Card.json` defines 30 ingredient cards (Equipment Type 15). To prevent inventing acquisition sources or tiers while preserving exact config IDs and stats, the following records are explicitly marked as `source_scope: "config_only"`, `wiki_match_status: "unresolved"`, `conflict_status: "missing_wiki_definition"`, and `confidence: "config_only"`:

| Card ID | Code Name | Stats in Card.json | Tier Assigned | Sources Assigned | Match Status | Confidence |
|---|---|---|---|---|---|---|
| 358 | `--` | 2 stat modifiers (type 0, type 5) | `null` | `[]` (empty) | unresolved | `config_only` |
| 2160 | `Stone_27` | 2 stat modifiers (type 0, type 1) | `null` | `[]` (empty) | unresolved | `config_only` |
| 2161 | `Stone_28` | 2 stat modifiers (type 0, type 1) | `null` | `[]` (empty) | unresolved | `config_only` |
| 2162 | `Stone_29` | 2 stat modifiers (type 0, type 5) | `null` | `[]` (empty) | unresolved | `config_only` |
| 2163 | `Stone_30` | 2 stat modifiers (type 0, type 1) | `null` | `[]` (empty) | unresolved | `config_only` |

`tools/validate_ths_data.py` strictly asserts that none of these 5 config-only records masquerade as `exact` or claim a matched Wiki tier/source.

---

### 2.7 Subsystem Rules Parsing & Removal of Fabricated Data

All hardcoded gameplay dictionaries and silent parser fallbacks have been replaced with strict, anchored Markdown regex and table parsing:

1. **Viking Village (`viking.md`)**:
   - Parsed 9 units and 2 buildings from the wiki table.
   - Zero fallback to "Unknown"; missing fields raise fatal `ValueError`.
   - Unsupported fabricated entities (`Viking Grunt`, `Viking Boss`) and fabricated combat numbers (HP, damage, cooldowns) are excluded.
2. **Arena & PvP (`arena.md`)**:
   - Strict anchored parsing for registration fees (10 Diamond PvP, 10 Clan Diamond Clan Arena).
   - Match duration: 120s for PvP Arena; 180s for Clan Arena parsed from text.
   - Scoring rules: Win +2, Loss -2, Draw 0 parsed from text.
   - Division: Arena 1 (< 20 points, requires 150 Power) and Arena 2 (>= 20 points).
   - Event schedules: 4 phase schedules parsed from the Event Times table.
3. **Final War (`final-war.md`)**:
   - Strict anchored parsing for NPC ("Obnit"), ticket item ("Rex Fang"), max buildings (20), defender budget (200,000 Clan Diamonds), starting Main Building level (15).
   - 3 distinct phases: Preparation (17:00–19:00 UTC), Siege (19:00–21:59 UTC), Rewards (22:00–23:59 UTC).
   - Rewards: Top 1 (7 items) and Top 2-12 (6 items) parsed from images.
4. **Clan Rules (`clan.md`)**:
   - Strict anchored parsing for unlock Day 7, creation cost 10 Diamonds, 5000 Clan Score, final hit roles (Leader or Co-leader).
   - Main Building Royalty: max 20, hit reduction 5, recovery 1/hour, ~4 hits to capture.
   - Explicit entity arrays parsed from tables:
     - `buildings`: exactly 17 records.
     - `traps`: exactly 5 records (Fire, Freeze, Poison, Wind, Bomb).
     - `siege_units`: exactly 2 records (Catapult, Balloon).
     - Total: exactly 24 clan entities.
5. **VIP System (`vip.md`)**:
   - Published reward categories: Special VIP (once per season) and Daily VIP (claim daily).
   - Rarity rule: All skins, mounts, and pets are Legendary.
   - Pool refresh every 3 seasons; VIP points do NOT reset.
   - Fabricated tier numbers removed; daily tier amounts marked `unpublished_on_wiki`.
6. **World Objects (`object.md`)**:
   - Strict table parsing for 9 Square Blocks.
   - Zero fallbacks to default 400 HP or 40% drop rate (missing values raise fatal `ValueError`).

---

## 3. Machine-Derived Record Counts & Provenance Summary

All counts are dynamically verified against output files in `data/`:

| Dataset | Output Path | Primary Source(s) | Machine-Derived Record Count |
|---|---|---|---|
| Cards | `data/cards/ths_cards.json` | `Card.json` | 3,752 records |
| Boxes | `data/boxes/ths_boxes.json` | `Box.json` | 835 records (834 unique IDs) |
| Quests | `data/quests/ths_quests.json` | `Quest.json` | 567 records (13 categories, 39 types) |
| Items | `data/items/ths_items.json` | `Item.json` | 121 records |
| Titles | `data/titles/ths_titles.json` | `CharacterTitle.json` | 149 records |
| Currencies | `data/currencies/ths_currencies.json` | `Currency.json` | 57 records (56 unique IDs) |
| Ingredients | `data/ingredients/ths_ingredients.json` | `ingredient.md` + `Card.json` | 30 records (25 exact, 5 unresolved) |
| Monsters | `data/monsters/ths_mobs.json` | `mobs.md` + `Card.json` | 15 records |
| Bosses | `data/bosses/ths_bosses.json` | `boss.md` + `Card.json` | 51 boss cards, 15 major bosses |
| Mounts | `data/companions/ths_mounts.json` | `Card.json` (eqType 9) | 84 records |
| Pets | `data/companions/ths_pets.json` | `Card.json` (eqType 11) | 124 records |
| Artifacts | `data/artifacts/ths_artifacts.json` | `Card.json` (eqType 14) | 103 records |
| Daily Activities | `data/events/ths_daily_activities.json` | `daily-activities.md` | 21 records |
| Game Events | `data/events/ths_game_events.json` | `GameEvent.json` | 98 records |
| Clan Rules | `data/clan/ths_clan.json` | `clan.md` | 24 entities (17 buildings, 5 traps, 2 siege) |
| Viking Village | `data/viking/ths_viking.json` | `viking.md` | 11 entities (9 units, 2 buildings) |
| Arena | `data/arena/ths_arena.json` | `arena.md` | 4 schedules, 120s duration, achievement |
| Final War | `data/final_war/ths_final_war.json` | `final-war.md` | 3 phases, 200k budget, rewards |
| VIP | `data/vip/ths_vip.json` | `vip.md` | 6 documented seasons, rules |
| Season Events | `data/events/ths_season_events.json` | `SeasonEventReward.json` | 8 seasons |
| Skins | `data/skins/ths_skins.json` | `Card.json` (eqType 0, 1, 7, 8) | 636 records |
| Collections | `data/collections/ths_collections.json` | `Card.json` (eqType 23-25, 33-35) | 2,159 records |
| Cosmetics | `data/cosmetics/ths_cosmetics.json` | `Card.json` (eqType 32, 36) | 65 frames, 16 emojis |
| Leaderboards | `data/leaderboards/ths_leaderboards.json` | `LeaderboardConfig.json` | 44 records |
| World Objects | `data/world/ths_objects.json` | `object.md` | 9 square blocks (chests removed) |
| Source Manifest | `data/manifest/ths_source_manifest.json` | Dynamically computed | 25 provenance entries |

- **Total Output Files in `data/`:** 26 JSON files
- **Total Manifest Provenance Entries:** 25 entries (covering all 25 domains with multi-source arrays)
- **Fabricated Data Remaining:** 0
- **Known Remaining Gaps:**
  - Public Wiki does not publish server-side drop rolls for Stones 27–30 or internal combat netcode formulas; these are preserved as `config_only` without speculative fabrication.
  - Daily VIP numeric reward quantities are not published on the Wiki and are marked `unpublished_on_wiki`.
