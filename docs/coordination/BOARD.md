# THS Multi-Worker Coordination Board

- **Coordinator**: Active session (`/home/thanh/Documents/1.Projects/emberfield`, branch `develop`)
- **Base commit**: synchronized `develop` (`SAVE_VERSION := 8`, `PROTOCOL_VERSION := 8`)
- **Gate command**: `./tools/run_all_tests.sh`

## Active Workers

| Worker | Agent | Model | Worktree | Current Task | State |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `worker7` | `ths_adb_art` | `worker7/gpt-6.1-sol#medium` | `../treasure-hunter/art` | `T098` (Wire ThsEconomyShopBridge into Economy view in ThsMetaPanel — offline ADB mode) | `RUNNING` |
| `worker8` | `ths_core_logic` | `worker8/gpt-6.1-sol#medium` | `../treasure-hunter/logic` | `T097` (Pure ThsBestiaryPresentationBridge + 56/56 strict gate) | `RUNNING` |
| `worker9` | `ths_meta_qa` | `worker9/gpt-6.1-sol#medium` | `../treasure-hunter/meta` | `T096` (EventsVip & EconomyShop O(N) sweeps + LanSession host-dispatch integration) | `RUNNING` |

## Completed & Merged Tasks

| Task ID | Worker | Summary | Review Verdict | Merged Commit |
| :--- | :--- | :--- | :--- | :--- |
| `T001` | `worker7` | Live ADB verification (`SM_A047F` 720×1600) + Startup/HUD parity audit | `WARN` (loading screen only) | *(audit artifact)* |
| `T004` | `worker7` | Startup loading screen geometry parity + Xvfb render + ADB diff (16/16 pass) | `PASS` | `9776e6d22` |
| `T002` | `worker8` | Audited all 26 `data/**/ths_*.json` datasets & Wave 2 loader API spec | `BLOCKED` (`.godot` cache fixed) | *(audit artifact)* |
| `T008` | `worker7` | Inventory & Equipment Detail panel verified sprite chrome + 3 renders (16/16 pass) | `WARN` (alt capture used) | `376a1141f` |
| `T009` | `worker7` | Unified Gem, Crafting & Gear Slot panel chrome + renders (16/16 pass) | `PASS` | `d2c349fe4` |
| `T005` | `worker8` | Loaded 7 remaining THS gameplay catalogs + 35 static APIs + 4 test groups (19/19 THS, 16/16 gate) | `PASS` (`exact`) | `714b869d0` |
| `T003` | `worker9` | Audited `ths_arena.json` + `arena.md` & designed `ThsArenaService` + 17 test groups | `WARN` (spec only) | *(audit artifact)* |
| `T011` | `worker8` | Implemented pure `ThsVikingService` + `ThsVikingTests` (429 checks, 17/17 gate) | `PASS` (`exact`) | `e8bebcdfd` |
| `T010` | `worker7` | Live ADB HUD parity on `SM_A047F` + 22 geometry checks + visual diff (16/16 gate) | `PASS` | `dde6af65e` |
| `T012` | `worker8` | Implemented pure `ThsClanService` + `ThsClanTests` (583 checks, 24 entities, 18/18 gate) | `PASS` (`exact`) | `54568419b` |
| `T014` | `worker8` | Implemented pure `ThsFinalWarService` + `ThsFinalWarTests` (1578 checks, 19/19 gate) | `PASS` (`exact`) | `5ea148613` |
| `T006` | `worker9` | Implemented pure `ThsArenaService` + `ThsArenaTests` (17 groups, 369 assertions) | `PASS` (`exact`) | `65d788729` |
| `T015` | `worker8` | Implemented pure `ThsEventsVipService` + `ThsEventsVipTests` (12,352 checks, 20/20 gate) | `PASS` (`exact`) | `ff76ddecd` |
| `T016` | `worker9` | Implemented pure `ThsCollectionsArtifactsService` + tests (3,253 assertions) | `PASS` (`exact`) | `6b95b6495` |
| `T017` | `worker8` | Implemented `AudioService` + `AudioServiceTests` (83 checks, 22/22 gate) | `PASS` | `583cdf2df` |
| `T013` | `worker7` | Live ADB Right Menu Drawer parity `(456,126)` 252×1044 + 22 probe checks + 4 renders | `PASS` | `3c91e378f` |
| `T019` | `worker8` | Implemented pure `ThsCombatDropService` + `ThsCombatDropTests` (458 checks, 24/24 gate) | `PASS` (`exact`) | `75fd867ab` |
| `T021` | `worker8` | Implemented pure `ThsCompanionsService` + `ThsCompanionsTests` (58,231 assertions, 25/25 gate) | `PASS` (`exact`) | `e5885116e` |
| `T018` | `worker9` | Implemented `ThsMetaIntegrationTests` (3,708 assertions, 139 mutation cases) + LAN QA | `PASS` (`exact`) | `0fbacfae7` |
| `T020` | `worker7` | Built `ThsMetaPanel` (7 views wired to 6 Meta Services) + 7 renders + contact sheet (23/23 gate) | `PASS` | `7437fba41` |
| `T022` | `worker8` | Implemented pure `ThsEconomyBoxesService` + `ThsEconomyBoxesTests` (6,165 assertions, 26/26 gate) | `PASS` (`exact`) | `00ca1f39f` |
| `T024` | `worker7` | Added `companions` & `bestiary` views to `ThsMetaPanel` + Xvfb renders (25/25 gate) | `PASS` | `84d101e8a` |
| `T023` | `worker9` | Implemented pure `ThsLanMetaAuthority` + `ThsLanMetaAuthorityTests` (194 assertions) | `PASS` | `abcb60014` |
| `T026` | `worker8` | Registered `ThsAudioService` autoload + auto-bound `GameEvent` hooks (91 checks, 27/27 gate) | `PASS` (`exact`) | `8557d6685` |
| `T027` | `worker9` | Full-system QA audit across 20 PRs: caught `ThsMetaPanel` cache dep & 4 legacy `SCRIPT ERROR` suites | `BLOCKED` (fixes queued) | *(QA audit)* |
| `T025` | `worker7` | Added `economy` & `codex` views to `ThsMetaPanel` (431 UI checks, 5 renders, 27/27 gate) | `PASS` | `911b221b1` |
| `T029` | `worker9` | Verified 0 `SCRIPT ERROR` / 0 `Parse Error` across all 4 legacy suites + `28/28` gate pass | `PASS` (`exact`) | `81dba1fdc` |
| `T028` | `worker8` | Implemented pure `ThsGearProgressionService` + tests (13,905 assertions, 3,752 cards, 29/29 gate) | `PASS` (`exact`) | `64f909362` |
| `T031` | `worker9` | Implemented `ThsSaveCompatibilityTests` (207 APIs, 12 services, 473 round-trips, 25,202 assertions) | `PASS` (`exact`) | `3f2d6e9ce` |
| `T032` | `worker8` | Hardened `tools/run_all_tests.sh` (`SCRIPT ERROR`/`Parse Error` gate + `--keep-logs` + bootstrap); caught `GemPanel` bug | `BLOCKED` (fix queued T033) | `577265a20` |
| `T033` | `worker8` | Fixed stale `GemPanel.tscn` UID (`30 passed, 0 failed; 0 SCRIPT ERROR, 0 Parse Error`) | `PASS` (`exact`) | `c011aef97` |
| `T034` | `worker9` | Implemented pure `ThsWorldProgressionService` + tests (7,524 assertions, 30/30 strict gate) | `PASS` | `4a874bfeb` |
| `T030` | `worker7` | Polished Character Details & World Map chrome (`MenuProbe` 30/30, 28/28 gate, 2 renders) | `WARN` (no ref screen) | `6b26686bf` |
| `T035` | `worker8` | Implemented pure `ThsCraftingUpgradeService` + tests (792 assertions, 31/31 strict gate) | `PASS` (`exact`) | `1dd3871b1` |
| `T036` | `worker9` | Implemented pure `ThsStatusCombatRulesService` + tests (251 checks, 30/30 strict gate) | `PASS` (`exact`) | `c2389273c` |
| `T038` | `worker8` | Implemented pure `ThsCharacterAppearanceService` + tests (1,628 assertions, 636 skins/81 cosmetics, 33/33 strict gate) | `PASS` (`exact`) | `f02f7768b` |
| `T037` | `worker7` | Added `gear` (3,752 cards/469 pages) & `world` (4 rings/dig/death penalty) views to `ThsMetaPanel` + Xvfb renders (30/30 strict gate) | `PASS` | `f47b4b962` |
| `T039` | `worker9` | Expanded `ThsMetaIntegrationTests` to all 15 THS services + audio autoload (10 groups, 514 mutations, 13,530 assertions, 32/32 gate) | `PASS` (`exact`) | `bf44e82ec` |
| `T040` | `worker8` | Implemented pure `ThsLeaderboardsProgressionService` (44 leaderboards, 149 titles, 567 quests, 5,924 checks, 35/35 strict gate) | `PASS` (`exact`) | `d0c5cb0d9` |
| `T042` | `worker9` | Expanded `ThsSaveCompatibilityTests` to 16 services, 245 APIs, 708 round-trips, 675,725 assertions (33/33 strict gate) | `PASS` (`exact`) | `2dca6b1b0` |
| `T041` | `worker7` | Added `crafting` & `appearance` views (15 views total) + paperdoll preview + Xvfb renders (712 checks, 33/33 strict gate) | `PASS` | `2923f0b6f` |
| `T043` | `worker8` | Implemented `ThsMetaRuntimeController` (offline/LAN-host unified state, atomic dispatch, 161 assertions, 36/36 strict gate) | `PASS` | `c434b10d6` |
| `T045` | `worker7` | Overhauled `MobileHud` to match live THS capture (9 left stat rows, 7 right info rows, 5 inner buttons, flush hotbar, 35/35 strict gate) | `WARN` (countdowns `--:--:--`) | `fe1cba56b` |
| `T046` | `worker8` | Implemented `ThsSpriteCatalogService` (verified 20,295 PNGs, rarity styles, clean labels, 15,239 assertions, 37/37 strict gate) | `PASS` | `merged` |
| `T044` | `worker9` | Independent 26-dataset & parity QA audit (35/35 + cold-cache pass; flagged chest reward bug, 4 manifest counts, save/integration sweep gaps) | `WARN` (audit findings) | *(audit artifact)* |
| `T047` | `worker7` | Redesigned `ThsMetaPanel` tabs & menu `!` badges — **visual review caught 25px squished card width bug**; held for `T050` fix | `BLOCKED` (layout bug) | *(held on `worker/art/base`)* |
| `T049` | `worker9` | Closed save & integration sweep gaps for Gear, Progression, Runtime, Sprite (675,956 save + 13,594 integration assertions, 37/37 gate) | `PASS` | `7b09208ac` |
| `T050` | `worker7` | Fixed full-width card expansion (`>=480px`), wired `ThsSpriteCatalogService`, merged `T047`+`T050` compact tabs + menu `!` badges (`37/37` gate) | `PASS` | `f37961556` |
| `T048` | `worker8` | Implemented pure `ThsWorldScheduleService` for live HUD Arena/Boss/Daily countdowns (34 checks, 38/38 strict gate) | `PASS` | `156555c7e` |
| `T051` | `worker9` | Fixed `WorldChest` reward application (`GameState.grant`, preserved rolled cards, receipt signal, 833×2 box regression, 37/37 gate) | `PASS` (`exact`) | `c188229b5` |
| `T053` | `worker8` | Synced 4 stale THS manifest counts & hardened `validate_ths_data.py` (25/25 targets, 34 negative checks, 38/38 strict gate) | `PASS` (`exact`) | `af4ae5ec3` |
| `T054` | `worker9` | Added `ThsLanTwoPeerSimulationTests` (host/client snapshot/Arena/replay/rollback) + Schedule save sweep (`39/39` strict gate) | `PASS` | `d62fae1cb` |
| `T052` | `worker7` | Cleaned 513 cards across 15 views (0 `res://`, real icons) + moved HUD world alerts to top-center ticker (`37/37` gate) | `PASS` | `3a7f62c44` |
| `T055` | `worker8` | Implemented pure `ThsEncounterDropBridge` (combat/boss phase/seeded drops/death penalty, 153 checks, 38/38 gate) | `PASS` | `d9a734110` |
| `T058` | `worker8` | Wired transient `ThsMetaRuntimeController` facade + `meta_runtime_updated` signal on `GameState` (87 assertions, 39/39 gate, strict v8 invariance) | `WARN` (ctor adapt) | `91bb8313f` |
| `T056` | `worker9` | Implemented pure `ThsGearTransactionService` (atomic equip/unequip/stat-deltas, 10,979 assertions, 40/40 strict gate) | `PASS` (`exact`) | `3a067b505` |
| `T059` | `worker8` | Implemented pure `ThsGuardDigActionService` (Guard timer + Dig channel/interrupt/complete, 98 checks, 39/39 gate) | `PASS` | `09dec600d` |
| `T060` | `worker9` | Registered `T055`/`T058` in **42/42 strict gate** + expanded save (677,424) & integration (13,650) sweeps | `PASS` (`exact`) | `d4e064307` |
| `T061` | `worker8` | Extended `ThsMetaRuntimeController` with `equip_gear_card`/`unequip_gear_slot`/`activate_guard`/`tick_guard` (353 assertions, 40/40 gate) | `PASS` (`exact`) | `a1f2d69a3` |
| `T057` | `worker7` | Wired live 1 Hz HUD Arena/Boss timers + fixed Mount/Pet/Boots icons & stat labels (595 cards, 39/39 strict gate) | `PASS` | `195fc8590` |
| `T063` | `worker8` | Added Dig commands (`start_dig`/`tick_dig`/`interrupt_dig`) & read-only Encounter/Death queries to `ThsMetaRuntimeController` (611 assertions, 42/42 gate) | `PASS` (`exact`) | `2db84e234` |
| `T065` | `worker8` | Implemented pure `ThsLanSyncEnvelopeService` (v8 canonical JSON, SHA-256, 65KB limit, anti-replay, 55 assertions, 42/42 gate) | `PASS` (`exact`) | `f8f9e1db2` |
| `T064` | `worker7` | Wired interactive HUD Shield Guard (`00:00:05` active highlight) & Gear Equip/Unequip preview (428 assertions, 42/42 strict gate) | `PASS` | `ea5c26493` |
| `T066` | `worker8` | Implemented pure `ThsLanHostSessionBridge` (per-peer watermarks, atomic client import, broadcast, 66 assertions, 42/42 gate) | `PASS` (`exact`) | `2de87765f` |
| `T062` | `worker9` | Held — recursive `_json()` inside `_t062_fidelity` caused O(N^2) hang in `ThsSaveCompatibilityTests`; superseded by `T068` | `BLOCKED` (perf bug) | *(superseded by `T068`)* |
| `T069` | `worker8` | Added opt-in `ThsLanHostSessionBridge` facade on `LanSession` v8 (86 methods/23 RPCs unchanged, 37 assertions, 42/42 gate) | `PASS` (`exact`) | `2d56392cf` |
| `T068` | `worker9` | Registered `T059`/`T065`/`T066` in **45/45 strict gate** + fast 8.89s O(N) save sweep (469,648 assertions); caught `start_dig` StringName codec bug | `WARN` (flagged codec bug) | `9d4843b51` |
| `T070` | `worker8` | Implemented pure `ThsPlayerAppearanceBridge` (paperdoll layer -> verified PNG render plan, 247 assertions, 42/42 gate) | `PASS` | `3408c1bca` |
| `T067` | `worker7` | Wired interactive HUD Dig progress bar + Companions/Appearance Equip/Unequip preview (467 assertions, 42/42 strict gate) | `PASS` | `c1c77f02d` |
| `T071` | `worker9` | Fixed `StringName` key normalization in `ThsLanSyncEnvelopeService` (dig/guard LAN sync PASS) + registered `T069` in **46/46 strict gate** | `PASS` (`exact`) | `d2b73108a` |
| `T072` | `worker8` | Implemented pure `ThsPlayerStatsBridge` (base + gear + companion effective stats & HUD rows, 176 assertions, 45/45 gate) | `PASS` | `3489e8854` |
| `T073` | `worker7` | Wired Appearance 48×48 sprite thumbnail strip, Clan role selection & World Check Risk calculator (458 assertions, 45/45 strict gate) | `PASS` | `e56bcbcaa` |
| `T075` | `worker8` | Implemented pure `ThsAudioEventBridge` (10 commands + chest receipt -> AudioService cues, 117 checks, 46/46 gate) | `WARN` (`result.dig` ctx) | `d03b85bfa` |
| `T074` | `worker9` | Registered `T070` in **47/47 strict gate** + fast O(N) AppearanceBridge & LanSession sweeps (469,792 save + 13,859 integration) | `PASS` (`exact`) | `7e1387b95` |
| `T077` | `worker8` | Wired centralized `ThsAudioEventBridge` SFX cue dispatch into `GameState.dispatch_meta_command` (263 assertions, 46/46 gate, byte-identical v8 save) | `PASS` (`exact`) | `984ec497e` |
| `T076` | `worker7` | Wired live `ThsPlayerStatsBridge` into `MobileHud` 8 stat rows & `GameMenu` Character Details (`HP 150/250`, `ATK 37`, `DEF 40`, 46/46 gate) | `PASS` | `f14503def` |
| `T078` | `worker9` | Registered `T072`/`T075` in **49/49 strict gate** + fast O(N) StatsBridge & AudioBridge sweeps (469,903 save + 13,968 integration) | `PASS` (`exact`) | `22e6b1b30` |
| `T079` | `worker8` | Implemented pure `ThsOverworldZoneBridge` (tile->zone ring & PvP danger-crossing alerts, 441 assertions, 47/47 gate) | `PASS` (`exact`) | `c121eb1ca` |
| `T080` | `worker7` | Cleanly blocked at SCOUT: `record_arena_result` needs `start_arena_match` runtime prerequisite; split into `T083` (UI) + runtime follow-up | `BLOCKED` (runtime prereq) | *(scout probe)* |
| `T081` | `worker9` | Fixed `TypedArray` poison diagnostics (`0 TypedArray`) + added `M22` full-chain GameState/Stats/Appearance/Audio integration (`49/49` gate, 8.90s save) | `PASS` (`exact`) | `89644259b` |
| `T082` | `worker8` | Registered `T079` in **50/50 strict gate** + wired live zone-crossing PvP ticker & live Dig zone in `MobileHud` (484 assertions, 0 `SCRIPT ERROR`) | `PASS` (`exact`) | `800e2b2a0` |
| `T085` | `worker8` | Implemented pure `ThsVikingShopBridge` (verified Viking NPC/activity presentation cards, 30 checks, **51/51 strict gate**) | `PASS` | `5de193069` |
| `T084` | `worker9` | Added `start_arena_match` & detached session Arena summary (`score`/`W-L-D`/`match_active`) to `ThsMetaRuntimeController` (918 assertions, 49/49 gate) | `PASS` (`exact`) | `161539ee5` |
| `T083` | `worker7` | Wired interactive `Session Quests` (`+1 Progress`, `Ready`/`In Progress`) + replaced all `[?]` icons across 9 views (1,335 assertions, 49/49 gate) | `PASS` | `8c9850b17` |
| `T086` | `worker8` | Implemented pure `ThsFinalWarPresentationBridge` (10 verified cards, 3 phases, 2 reward brackets, 94 checks, **52/52 strict gate**) | `PASS` (`exact`) | `41a6844f0` |
| `T087` | `worker9` | Added O(N) sweeps for `ZoneBridge`, `VikingBridge` & two-peer `LanSession` Arena sync (470,100 save + 14,099 integration, 51/51 gate) | `PASS` (`exact`) | `0ddfdf910` |
| `T088` | `worker7` | Wired interactive `Session Arena` (`Start`/`Win`/`Draw`/`Loss`, `107 assertions`) + 12 Viking cards via `ThsVikingShopBridge` (51/51 gate) | `PASS` | `82ab14b5c` |
| `T089` | `worker8` | Implemented pure `ThsCollectionsArtifactsBridge` (2,159 collections + 103 artifacts, 745 verified PNGs, 17,996 assertions, **53/53 strict gate**) | `PASS` (`exact`) | `1e0e5d025` |
| `T090` | `worker9` | Added public `dispatch_host_command` on `ThsLanHostSessionBridge` + FinalWar O(N) sweep (77 LAN + 470,186 save + 14,131 integration, 52/52 gate) | `PASS` (`exact`) | `95a0b4683` |
| `T092` | `worker8` | Implemented pure `ThsEventsVipPresentationBridge` (21 Daily, 98 Game, 8 Season, 3 VIP, 130 verified PNGs, 1,453 checks, **54/54 strict gate**) | `PASS` (`exact`) | `863302af5` |
| `T091` | `worker7` | Wired `ThsFinalWarPresentationBridge` (10 cards) + replaced all `[?]` icons on `Arena` & `Viking` (449 assertions, 52/52 strict gate) | `PASS` | `9d16e373f` |
| `T093` | `worker9` | Exposed `LanSession.dispatch_host_meta_command` (49 LAN checks, 23 RPCs/92 methods intact) + `CollectionsBridge` O(N) sweep (470,280 save + 18,678 integration, 53/53 gate) | `PASS` (`exact`) | `f8f30dacf` |
| `T094` | `worker8` | Implemented pure `ThsEconomyShopBridge` (835 boxes, 57 currencies, 30 ingredients, 121 items, 13,292 assertions, **55/55 strict gate**) | `PASS` | `f02a1fdf9` |
| `T095` | `worker7` | Wired `ThsCollectionsArtifactsBridge` & `ThsEventsVipPresentationBridge` into `ThsMetaPanel` (341 rendered cards, live 1 Hz UTC banner, 54/54 gate; `WARN` only due to ADB offline) | `WARN` (ADB offline) | `f0b89c442` |
