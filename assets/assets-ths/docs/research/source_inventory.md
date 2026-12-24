# Source Inventory & Technical Audit: Treasure Hunter Survival (v4.3.6)

**Inspection Date:** 2026-11-09  
**Source Directory:** `/home/thanh/Documents/1.Projects/assets-ths` (alias `/home/Documents/1.Projects/assets-ths`)  
**Target Game Version:** 4.3.6 (Build ID `com.megacombat.treasurehunter`)  
**Engine & Platform:** Unity 6000.6.2f1 / Android ARM64 (`arm64-v8a`)  
**Status:** Read-Only Static Extraction & Deep Inventory Verified  

---

## 1. Executive Summary

A comprehensive recursive inventory and structural audit was performed on the extracted reference directory `assets-ths`. The directory contains a complete unpacked Android XAPK distribution, decompiled Android manifest and Smali bytecode, exported native IL2CPP libraries with metadata, extracted Unity assets and Addressables bundles, 24 fully parsed gameplay and balance JSON configurations, and 23,505 high-resolution PNG image assets.

The original application is a 2D pixel-art survival MMORPG built with Unity 6 (6000.6.2f1) and compiled via IL2CPP into 64-bit ARM machine code (`libil2cpp.so`). Client-server communication utilized the Mirror networking framework atop KCP and SimpleWebTransport protocols.

No modifications were made to the source directory. All reference files remain in their original read-only state.

---

## 2. Global Storage & File Count Metrics

| Metric | Value | Technical Context |
| :--- | :--- | :--- |
| **Total Files** | **54,095** | Full recursive file count across all extraction folders |
| **Total Directories** | **11,134** | Directory tree hierarchy |
| **Total Storage Size** | **1,597,335,822 bytes (1.52 GB)** | Uncompressed disk footprint |
| **Active Target OS** | Linux (Ubuntu 22.04 / 64-bit) | Local development environment |
| **Source APK Packages** | 2 primary XAPKs (364 MB total) | `com.megacombat.treasurehunter_4.3.6.xapk` |

---

## 3. File Inventory by Extension

| Extension | File Count | Primary Contents & Description |
| :--- | :--- | :--- |
| `.png` | **24,171** | Exported game textures, atlas sprites, UI elements, icons, animations |
| `.smali` | **22,648** | Disassembled Dalvik bytecode from APK Dex files (Android wrapper & Pairip) |
| `.bundle` | **4,687** | Unity Addressables CAB asset bundles (textures, audio clips, meshes) |
| `[no_ext]` | **1,690** | Raw Unity serialized asset files in `assets/bin/Data` |
| `.xml` | **449** | Android resource definitions, layouts, manifest, drawables |
| `.json` | **55** | Extracted gameplay balance tables, reports, and system metadata |
| `.version` | **53** | Android and Addressables asset bundle version manifests |
| `.csv` | **44** | Analysis indexes, script catalogs, GameObject trees, and field schemas |
| `.properties` | **30** | Build and runtime configuration properties |
| `.txt` | **22** | String dumps, ELF headers, identifier indexes, and disassembly logs |
| `.log` | **15** | Image extraction and asset loading logs |
| `.resource` | **10** | Unity sound bank resources and audio streams |
| `.so` | **9** | Native shared libraries (`libil2cpp.so`, `libunity.so`, `libmain.so`, etc.) |
| `.kotlin_builtins`| **7** | Kotlin runtime metadata artifacts |
| `.md` | **6** | Preliminary analysis notes and technical documentation |
| `.dat` | **5** | IL2CPP metadata (`global-metadata.dat`), split APK manifests |
| `.py` | **4** | Python analysis and extraction tooling scripts |
| `.pyc` | **4** | Compiled Python bytecode |
| `.split[0-5]` | **24** | Split APK archive chunks |
| `.zip` | **3** | Archived image and analysis packages |

---

## 4. Visual Asset & Image Inventory

A total of **24,171 valid PNG images** exist across the source reference:

### 4.1. UnityPy Extraction Breakdown
- **Total Valid UnityPy Images:** 23,505
- **Texture2D (Full textures & sprite sheets):** 5,086
- **Sprites (Pre-sliced from Sprite Atlases):** 18,419
- **From Unity Data (`assets/bin/Data`):** 16,216
- **From Addressables Bundles (`CAB-*`):** 7,289
- **Invalid or Corrupt Images:** 0 (100% verified PNG header integrity)
- **Placeholders (Skipped):** 9 zero-size (0x0) Font Texture entries without pixel data

### 4.2. Android Layer Images
- **From APKTool Decompilation:** 666 PNGs (app icons, notification icons, splash graphics, third-party SDK drawables)

### 4.3. Dimension Distribution Profile
Pixel-art standards are evident in the sprite dimensions:
- `64x64`: 2,867 sprites (Standard item icons, equipment icons, VFX, small units)
- `32x32`: 1,635 sprites (Currency icons, UI widgets, terrain elements)
- `50x50`: 646 sprites (Standard character frame animations: Run, Idle, Attack)
- `128x128`: 576 sprites (Boss frames, building structures, large reward chests)
- `96x96`: 188 sprites (Mounted units, intermediate monsters)
- **Modular Paperdoll Sub-elements:** Hundreds of micro-sprites (e.g., `4x7`, `6x7`, `9x9`, `20x15`, `16x14`) representing individual animated limbs, facial hair, headwear, boots, and weapons composited dynamically in-engine.

---

## 5. Large Files Audit (>10 MB)

| Path | Size (MB) | Hash / Type | Gameplay & Architectural Role |
| :--- | :--- | :--- | :--- |
| `source/Treasure+Hunter+-+MMORPG_4.3.6_APKPure.xapk` | 181.66 | Split APK Archive | Raw distribution package from APKPure |
| `source/com.megacombat.treasurehunter_4.3.6.xapk` | 181.64 | Split APK Archive | Duplicate mirror distribution package |
| `analysis/.../xapk_contents/com.megacombat.treasurehunter.apk` | 145.76 | Base APK | Primary base APK containing Unity engine and data |
| `exports/TreasureHunter_UnityPy_images.zip` | 104.84 | ZIP Archive | Compressed archive of all 23,505 exported PNGs |
| `analysis/.../lib/arm64-v8a/libil2cpp.so` | 91.42 | ELF 64-bit ARM | Compiled game logic and runtime (IL2CPP) |
| `analysis/.../xapk_contents/config.arm64_v8a.apk` | 35.87 | Split APK | Native architecture binary package |
| `analysis/.../lib/arm64-v8a/libunity.so` | 25.17 | ELF 64-bit ARM | Unity 6000.6.2f1 engine runtime core |
| `code-analysis/configs/Card.json` | 18.81 | JSON (3,752 items) | Master balance table: items, monsters, equipment, cards |
| `code-analysis/textassets/.../Card__9b4c43d3...json` | 18.81 | TextAsset (Unity) | Original raw TextAsset source of `Card.json` |
| `analysis/.../assets/bin/Data/9b4c43d39acc841b48cd48f75ae84b88` | 18.81 | Unity Serialized | Unity engine serialized binary containing Card data |
| `analysis/.../assets/bin/Data/6d0f4f09f9eb64cf085cc4320dd8fafd` | 18.71 | Unity Serialized | Serialized Unity asset bundle |
| `analysis/.../Data/Managed/Metadata/global-metadata.dat` | 17.70 | IL2CPP Metadata | String pool, method names, field descriptors (v108) |
| `analysis/.../assets/bin/Data/1df02b40e2e5f470da97637d25563114` | 16.94 | Unity Serialized | Serialized Unity asset bundle |

---

## 6. Structured Gameplay Data & Configuration Tables

The extracted data includes **24 structured JSON configuration files** recovered from Unity `TextAsset` resources:

| Configuration File | Record Count | Primary Fields & Data Model | Core Mechanics Managed |
| :--- | :--- | :--- | :--- |
| `Card.json` | **3,752** | 52 fields (`equipmentType`, `stats`, `cost`, `craftOutputIds`, `upgradeCost`, `isBoss`, `keyId`, `heightOfMount`, etc.) | Equipment, weapons, monsters, bosses, pets, mounts, buildings, crafting trees, keys, chests |
| `Box.json` | **835** | `boxType`, `randomType`, `randomPacks`, `isSeason`, `cost`, `languageItem` | Gacha boxes, monster loot drop tables, chest contents, quest rewards |
| `Quest.json` | **567** | `questCategory`, `questType`, `durationReset`, `anwser`, `boxId`, `minNumber`, `maxNumber` | Beginner quests, kill quests, digging/gathering quests, cyclic daily quests, clan quests |
| `Dialog.json` | **1,558** | `dialogType`, `id`, `languageItem` (multilingual strings across 36 locales) | NPC dialogue lines, quest briefings, tutorial instructions, error messages |
| `CharacterTitle.json` | **149** | `rareType`, `equipmentType`, `stats`, `cost`, `languageItem` | Player titles, stat multipliers, cosmetic achievements |
| `Item.json` | **121** | `itemType`, `boxId`, `isDailyReward`, `vipLevel`, `maxDay`, `productId` | Store bundles, VIP passes, daily login rewards, consumables |
| `GameEvent.json` | **98** | `dayStart`, `dayEnd`, `gameEventTimes`, `boxIds`, `arenaId`, `leaderboardConfigId` | Timed seasonal events, boss invasion events, festival schedules |
| `ServerInfo.json` | **63** | `ServerId`, `ServerName`, `startServerDate`, `serverLocation`, `AllowTransfer` | Server shards, geographic cluster regions, world age tracking |
| `Currency.json` | **57** | `Code`, `id`, `languageItem`, `iconUrl` | 57 game currencies: Gold, Diamond, Shards, THCoin, Arena Coin, Chest Keys, Raid Points |
| `LeaderboardConfig.json` | **44** | `currencyType`, `valueType`, `leaderboardType`, `topCount`, `rewardDataConfigs` | Clan & solo PvP leaderboards, boss hunt rankings, cyclic point rankings |
| `Language.json` | **36** | Language code list (English, Vietnamese, Russian, Spanish, Japanese, Korean, etc.) | Localization framework configuration |
| `RemoteConfig.json` | **1** | `serverRegions` (63 entries), `transmissionType`, version requirements | Server endpoints, IP addresses, port pairs (Mirror/KCP) |
| `NewArenaConfig.json`| **7** | `arenaId`, `arenaRadius`, `entryCost`, `teamConfig`, `usingStamina`, etc. | PvP arena geometry, lobby rules, match stakes, team modes |
| `SeasonEventReward.json`| **8** | `seasonEventType`, `itemRewardIds`, `equipments`, `mounts`, `pets` | Battle pass rewards, end-of-season cosmetic claims |
| `Arena.json` | **4** | `arenaType`, `winScore`, `preparationTime`, `matchDuration`, `centerX`, `centerY` | Arena game mode configs (Survival, Team Battle, Faction War) |
| `Notification.json` | **3** | `sendType`, `scheduleType`, `dayToStart`, `hourToStart`, `minuteToStart` | Push notifications and automated reminder schedules |
| `BillingMode.json` | **1** | `androidStore` configuration | Google Play billing integration settings |

---

## 7. Code, Assemblies & Scene Architecture

### 7.1. Assemblies & Scripts
- **Game Assembly:** `Assembly-CSharp`
- **Total Unique Game Classes:** **828 classes** indexed
- **MonoBehaviour Attachments:** **50,985 instances** across scenes and prefabs
- **Scene GameObjects:** **30,231 GameObjects** indexed across game scenes
- **Identified Script Categories:**
  - `misc`: 200 classes (anti-cheat wrappers, tweens, sorting objects, visual helpers)
  - `ui`: 118 classes (HUD views, bag views, store views, trade panels, dialogs)
  - `quests`: 75 classes (main quest, daily quest, cyclic quest controllers)
  - `inventory_items`: 67 classes (equipment manager, wallet, crafting view, item tooltips)
  - `data_models`: 55 classes (data schemas, remote configs, network DTOs)
  - `combat`: 51 classes (skills, health systems, damage handlers, shockwaves, buffs)
  - `world_map`: 45 classes (tilemap handlers, building placement, navigation)
  - `economy_shop`: 45 classes (shop managers, IAP handlers, reward popups)
  - `character`: 39 classes (body controllers, sprite composites, camera, avatars)
  - `networking`: 39 classes (Mirror client network managers, movement synchronizers, RPC stubs)
  - `clan_social`: 35 classes (clan management, clan war behavior, chat)
  - `live_events`: 34 classes (season countdowns, event dispatchers)
  - `arena_pvp`: 25 classes (matchmaking zones, arena state synchronizers)

### 7.2. Scenes Identified
- `level0`: Bootstrap, Intro Canvas, AdManager, PushNotificationManager, MmoApiManagerMono.
- `level1`: Main Game World, NetworkManagerMMO, BattleManager, VikingVillageManager, QuestManager, WorldManager, ChestKeyManager, NavigationManager, UIManager, PoolManager.

### 7.3. Networking Protocol Footprint
- **Engine Framework:** Mirror Networking (Unity)
- **Transports:** KCP (`kcp2k`), SimpleWebTransport (WebSocket fallback), Telepathy (TCP fallback)
- **RPC Descriptors:** 1,066 network/RPC identifiers recovered from string tables, including `Cmd*` (Client-to-Server requests) and `Rpc*` (Server-to-Client multicasts).

---

## 8. Missing, Inaccessible & Protected Resources

1. **Original C# Source Code (`.cs`):** Entirely absent. All C# was transpiled into C++ and compiled into stripped ARM64 machine code (`libil2cpp.so`). Local variable names and comments are permanently lost.
2. **Authoritative Server Implementation:** Not present in the XAPK. The client includes data models, RPC serializers, client-side prediction, and movement interpolation, but decisive server logic (authoritative anti-hack validation, central economy balances, matchmaking algorithms) executes on remote server nodes.
3. **Android Tamper Protection:** Protected by Pairip and Anti-Cheat Toolkit (ACTk). Native startup routines decrypt memory and enforce integrity checks.
4. **Unity 6 Serialization:** MonoBehaviour structures rely on Unity 6000.6.2f1 serialization formats, requiring custom schema fallback where engine TypeTrees were omitted.

---

## 9. Conclusion of Source Inventory

The `assets-ths` directory provides an exceptionally complete and pristine reference library:
- All 23,505 art assets are extracted and indexed.
- Complete data-driven balance definitions (cards, items, quests, boxes, currencies, arenas) are fully parsed into clean JSON.
- Architectural topologies, class names, RPC methods, and scene hierarchies are fully documented.
- The environment is ready for deep gameplay mechanics analysis.

