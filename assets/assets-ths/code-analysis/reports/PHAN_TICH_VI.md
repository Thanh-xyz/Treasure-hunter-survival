# Phan tich logic va co che Treasure Hunter Survival 4.3.6

## Ket luan nhanh

XAPK co chua logic client va du lieu can bang game, nhung khong chua source C# goc va khong chua 
toan bo logic server. `Assembly-CSharp` da duoc bien dich IL2CPP thanh ma ARM64 trong 
`libil2cpp.so`; ten class/method/field van con trong metadata va du lieu Unity.

Da lap chi muc 828 class game rieng, 50.985 MonoBehaviour, 30.231 GameObject trong scene, 
24 cau hinh JSON va 128.871 identifier tu metadata.

## Du lieu gameplay trich xuat

- Card: 3752
- Box: 835
- Quest: 567
- Item: 121
- Bundle: 80
- CharacterTitle: 149
- Currency: 57
- GameEvent: 98
- LeaderboardConfig: 44
- NewArenaConfig: 7
- Arena: 4
- SeasonEventReward: 8
- ServerInfo: 63
- RemoteConfig: 1

## Nhom class Assembly-CSharp

- misc: 200
- ui: 118
- quests: 75
- inventory_items: 67
- data_models: 55
- combat: 51
- economy_shop: 45
- world_map: 45
- character: 39
- networking: 39
- clan_social: 35
- live_events: 34
- arena_pvp: 25

## Co che nhan dien duoc

- Combat: health, normal/critical/fury damage, shockwave, AOE, projectile, buff/debuff, poison, shield va summon mob.
- Character: body/sprite, equipment, inventory, wallet, pet, mount, title, movement va auto-path.
- Item/economy: craft, upgrade, sell, auto-sell, auto-merge, shop, box/chest, IAP, currency va reward.
- Quest: main/cyclic/event quest, reroll, multi-level, reset schedule, VIP requirements va progress RPC.
- Clan/social: clan membership, recruitment, chat, buildings, pet egg/stable, protection va clan war.
- Arena/PVP: dang ky, matchmaking, team battle, revive, score, reward va leaderboard.
- Live events: season/festival, game-event schedule, server age conditions va event reward.
- World: map, building placement, NPC, chest, world config, automation va navigation.

## Network va ranh gioi client/server

- RemoteConfig co 63 region, 13 dia chi dich va cac cap cong [(3001, 3000), (8956, 8955)].
- Networking dung Mirror, KCP, Telepathy va SimpleWebTransport.
- Metadata co nhieu `Cmd...`, `Rpc...`, `Server...`, `Client...`; day la dau vet RPC, serializer va client prediction.
- Ten `Server...` trong APK khong dong nghia voi viec server implementation nam trong APK.
- Cac quyet dinh quan trong ve tai khoan, kinh te, item va combat co the duoc xac thuc lai tren server.
- Bao cao chi phan tich tinh; khong ket noi, quet hay thu nghiem cac may chu nay.

## Scene va thanh phan khoi dong

- `level1/NetworkAuthenticatorMMO`: Transform, NetworkAuthenticatorMMO
- `level1/EventSystem`: Transform, UnityEngine.EventSystems.EventSystem [UnityEngine.UI], UnityEngine.EventSystems.StandaloneInputModule [UnityEngine.UI]
- `level1/ACTk Detectors`: Transform
- `level1/SoundManager`: Transform, SoundManager, AudioSource, AudioSource, AudioSource
- `level1/StartPosition`: Transform, Mirror.NetworkStartPosition [Mirror]
- `level1/BattleManager`: Transform, BattleManager, EventManager, VikingVillageManager, HelpManager, QuestManager, WorldManager, ChestKeyManager, NetworkTracker, BotDetectManager
- `level1/ClientManager`: Transform, ClientManager
- `level1/NavigationManager`: Transform, NavigationManager
- `level1/UIManager`: Transform, UIManager, HUDSystem, HUDElementRegistry, BuildingPlacementController
- `level1/MapManagerParent`: Transform
- `level1/Main Camera (1)`: Transform, Camera, AudioListener, CharacterCamera
- `level1/PoolManager`: Transform
- `level1/LocalNotificationManager`: Transform, LocalNotificationManager
- `level1/NetworkManagerMMO`: Transform, NetworkManagerMMO, MMOSpatialInterestManagement, kcp2k.KcpTransport [Mirror.Transports], NetworkPools, NetworkPools, NetworkPools, NetworkPools, NetworkPools, NetworkPools
- `level1/AppsFlyerObject`: Transform, AppsFlyerObjectScript [AppsFlyer]
- `level1/AssetManager`: Transform, AssetManager
- `level0/Main Camera`: Transform, Camera, AudioListener, CharacterCamera
- `level0/AdManager`: Transform, AdManager, MCP.Manager.AnalyticsManager, GameAnalyticsSDK.Events.GA_SpecialEvents [GameAnalyticsSDK]
- `level0/PushNotificationManager`: Transform, PushNotificationManager
- `level0/MmoApi`: Transform, MmoApiManagerMono
- `level0/IntroCanvas`: RectTransform, Canvas, UnityEngine.UI.CanvasScaler [UnityEngine.UI], UnityEngine.UI.GraphicRaycaster [UnityEngine.UI]

## Script xuat hien nhieu

- `SortingObject` (misc): 2955 instance; vi du: Birthday_Baloon (2), Fan, Image, Lamp (28), LunarNewYear_Coin (2)
- `TweenUI` (ui): 1922 instance; vi du: BG, BoxUI, BoxUI_Stockable, Button Buy, Cancel
- `ItemUI` (inventory_items): 1272 instance; vi du: ItemUI_CollectionView, ItemUI_CollectionView (1), ItemUI_CollectionView (2), ItemUI_CollectionView (3), ItemUI_CollectionView (4)
- `MCPButton` (ui): 1115 instance; vi du: ItemUI, ItemUI_CollectionView, ItemUI_CollectionView (1), ItemUI_CollectionView (2), ItemUI_CollectionView (3)
- `TabButtonUI` (ui): 1005 instance; vi du: Accept, Button Buy, ButtonQuit, Cancel, Chat
- `LanguageUI` (ui): 784 instance; vi du: BanText, CraftTitle, Dependency, Dialog, GoButton
- `MCP.Ability.HealthPercentCondition` (combat): 581 instance; vi du: Health less than 10%, Health less than 15%, Health less than 2%, Health less than 20%, Health less than 25%
- `FAQDataSO` (misc): 542 instance; vi du: Ingredient_Accuracy_Wiki, Ingredient_Counterattack_Wiki, Ingredient_CraftChance_Wiki, Ingredient_CriticalBonus_Wiki, Ingredient_Critical_Wiki
- `StatUI` (ui): 468 instance; vi du: HidenStat, HidenStat (11), HidenStat (14), HidenStat (2), HidenStat (6)
- `CharacterCopySprite` (character): 460 instance; vi du: Back, Front, FrontFootBottom, FrontFootTop
- `MCP.Ability.ShockWaveAbility` (combat): 432 instance; vi du: BigBomb_30%, BigBomb_90%, Blossom (1), Blossom (2), Bomb
- `FontSize` (misc): 401 instance; vi du: ClanName, ClanName (1), ClanName (2), ClanName (3), ClanNameIcon
- `UIMonoBehavior` (ui): 385 instance; vi du: ArenaShopView, ClanQuestUI (1), Ends, Free, Holder
- `TooltipFAQ` (misc): 299 instance; vi du: ArenaCoin, Boss, ButtonOpenHelpPanel, CanCraft, CanPutToMarket
- `BlockInteractable` (misc): 284 instance; vi du: Button, Button Buy, ButtonCompleteStep, Buy, ChangeButton
- `OutlineAble` (misc): 268 instance; vi du: Astromophy Body, Bat Junior Body, Diamond Miner Body, Dracula Body, Golden Steed Warden Body
- `SettingAutoSellToggle` (misc): 202 instance; vi du: Toggle_Common, Toggle_Counterattack_Epic, Toggle_CriticalBonus_Common, Toggle_Defense_Legendary, Toggle_DiamondRate_Legendary
- `CharacterMap` (world_map): 164 instance; vi du: Bat, Buff Trophy Tower, Devouring Blossom, Donx, Highnoon Phantom
- `CharacterBody` (character): 158 instance; vi du: Anbe Body, Balloon_0 Body, Balloon_1 Body, Boley Body, Boney Body
- `GetColorByClanId` (clan_social): 151 instance; vi du: GetColor, GetColorGameObject, HealthBar, Totem Body
- `MCP.Ability.SpawnMobAbility` (combat): 151 instance; vi du: AutoSummon, Spawn, Spawn (1), Spawn (2), Spawn Bat By HP (1)
- `GetColorByTeamId` (misc): 139 instance; vi du: FactionWarHUDView, GetColor, HealthBar
- `CharacterBodyStatus` (character): 132 instance; vi du: Horse_15, Horse_16, Horse_17, Horse_25, Horse_32
- `CharacterHealth` (combat): 131 instance; vi du: Archer Clan War_0, Bat Junior, Blizzard Warden, Blue Dragon, Chest
- `NetworkPools` (networking): 130 instance; vi du: NetworkManagerMMO
- `HealthBar` (combat): 129 instance; vi du: HealthBar, HealthBar (2)
- `PetBehavior` (character): 124 instance; vi du: Birthday_Pet_1, EasterFestival_Pet_0, Event_Pet_2, Gift_Pet_7, Gift_Pet_8
- `CharacterBodySprites` (character): 116 instance; vi du: BearCommon, CrocodileCommon, Horse_19, Horse_2, Horse_25
- `MobBehavior` (misc): 99 instance; vi du: Aquasaur, Axe Orc, Devouring Blossom, Graveling, Grumbletroll
- `CharacterEffects` (combat): 85 instance; vi du: Axe Orc, Bat, Birthday, Blizzard Mini, Chest

## Dau vet RPC dang chu y

- `ClientApiBaseRequest`
- `ClientAutomationData`
- `ClientAutomationElement`
- `ClientClanManager`
- `ClientExitAttackState`
- `ClientGetMaxReviveClan`
- `ClientGetQuestDataProgress`
- `ClientQuestManager`
- `ClientToken`
- `ClientTokens`
- `CmdAbandonQuest`
- `CmdAcceptApplyClan`
- `CmdAddLimitReviveClan`
- `CmdApplyClan`
- `CmdBatchSetAutomation`
- `CmdBuyBox`
- `CmdBuyBoxArena`
- `CmdBuyBoxArtifact`
- `CmdBuyBoxIAP`
- `CmdBuyBoxSuggestionTHCoin`
- `CmdBuyBoxTHC`
- `CmdCancelApplyClan`
- `CmdClaimLeaderboardReward`
- `CmdClaimRequest`
- `CmdClaimSocialReward`
- `CmdCompleteQuests`
- `CmdCraftBlueprint`
- `CmdCraftItem`
- `CmdCreateClan`
- `CmdEndProtectClan`
- `CmdFeedClanPetEgg`
- `CmdGetAutomationSetting`
- `CmdGetBeginnerQuest`
- `CmdGetClanBuildingEquipment`
- `CmdGetClanBuildingEquipments`
- `CmdGetClanChatHistory`
- `CmdGetClanData`
- `CmdGetClanPetStable`
- `CmdGetGetClanBuildings`
- `CmdGetGetClanMembers`
- `CmdGetGetClanRecruitmentData`
- `CmdGetJoinClanRequests`
- `CmdGetMyApplyClan`
- `CmdGetOrAddQuestCyclic`
- `CmdGetOtherClanDailyQuests`
- `CmdGetProtectedItems`
- `CmdGetQuest`
- `CmdGetShopData`
- `CmdGetTimeReviveClan`
- `CmdGetTopClan`
- `CmdHatchClanPetEgg`
- `CmdInitGetClanData`
- `CmdInviteClan`
- `CmdJoinClan`
- `CmdLeaveClan`
- `CmdLockItem`
- `CmdLockItemOnStorage`
- `CmdNewCyclicQuest`
- `CmdProtectClan`
- `CmdPutEggToClanPetStable`
- `CmdRefreshCyclicQuestPoint`
- `CmdRegisterArena`
- `CmdRegisterNewArena`
- `CmdRejectApplyClan`
- `CmdRequestWorldConfig`
- `CmdRerollOtherQuest`
- `CmdRerollQuest`
- `CmdSaveAutoSellSettings`
- `CmdSearchClan`
- `CmdSellItem`
- `CmdSellShardItem`
- `CmdSendClanChat`
- `CmdSetAutomationSetting`
- `CmdSpeedUpClanPetEgg`
- `CmdUnEquipItem`
- `CmdUnLockItem`
- `CmdUnRegisterArena`
- `CmdUnlockWalletInventorySlot`
- `CmdUnregisterNewArena`
- `CmdUpdateClanRecruitmentData`
- `CmdUpdateMeetNPCQuestProgress`
- `CmdUpgradeItem`
- `CmdUpgradeItemToLevel`
- `CmdUpgradeMaxItem`
- `CmdUseItem`
- `CmdUseSkill`
- `NetworkarenaCoin`
- `NetworkarenaId`
- `NetworkarenaPos0`
- `NetworkarenaPos1`
- `NetworkarenaState`
- `NetworkarenaTime0`
- `NetworkarenaTime1`
- `NetworkarenaTime6`
- `NetworkarenaWinner`
- `NetworkautomationState`
- `NetworkautomationTile`
- `NetworkcenterChestNumber`
- `NetworkchestNumber`
- `NetworkclanCoin`
- `NetworkclanId`
- `NetworkclanScore`
- `NetworkcraftNumber`
- `NetworkdiamondChestPos`
- `NetworkdiamondChestTime`
- `NetworkkillMobFireCraftNumber`
- `NetworkleaveClanTime`
- `NetworkmapItemState`
- `NetworknextTimeUseSkill`
- `NetworkplayerArena`
- `NetworkreviveClan`
- `NetworkslotInventory`
- `NetworksyncClanPurchasePet`
- `NetworksyncTeamBattleArenaCount`
- `NetworksyncTeamBattleArenaScore`
- `NetworkteamBattleArenaTime`
- `Networktoken`
- `NetworkundeadChestNumber`
- `NetworkundeadChestPos`
- `NetworkundeadChestTime`
- `RpcAbandonQuestError`
- `RpcAcceptApplyClan`
- `RpcAddLimitReviveClanWithTH`
- `RpcApplyClan`
- `RpcApplyClanToModerator`
- `RpcArenaResponse`
- `RpcAutoSellNotify`
- `RpcAutomationSettingSnapshot`
- `RpcAutomationSettingUpdated`
- `RpcBoxSuggestion`
- `RpcBuyBoxFromShop`
- `RpcBuyBoxIAP`
- `RpcBuyBoxIAPFailed`
- `RpcBuyBoxTHC`
- `RpcCancelApplyClan`
- `RpcClaimLeaderboardRewardResponse`
- `RpcClaimQuest`
- `RpcClaimSocialReward`
- `RpcClan`
- `RpcCounterAttack`
- `RpcCriticalBonusDamage`
- `RpcCriticalDamage`
- `RpcDailyReward`
- `RpcDamageToPlayerIngredisterZone`
- `RpcEndProtectClan`
- `RpcFuryDamage`
- `RpcGetApplyClans`
- `RpcGetClanBuildingEquipmentResult`
- `RpcGetClanBuildingEquipmentsResult`
- `RpcGetClanBuildings`

## Gioi han phuc hoi source

- Khong co file `.cs` goc, comment, ten bien cuc bo hoac lich su project.
- Metadata header co version field 108 va game dung Pairip/OPS Obfuscator/ACTk, nen cong cu IL2CPP pho thong co the can cap nhat hoac xu ly bao ve.
- UnityPy doc duoc MonoScript va header component; 50.692 MonoBehaviour Unity Data can fallback header vi schema Unity 6 khong khop hoan toan.
- De co pseudocode can dung Cpp2IL/Il2CppDumper phu hop Unity 6000, sau do phan tich ARM64 bang Ghidra.
- Ket qua pseudocode van khong the khoi phuc project Unity ban dau mot cach chinh xac.

## Tep quan trong

- `tables/assembly_csharp_scripts.csv`: danh sach class game.
- `tables/unity_data_script_usage.csv`: class gan vao GameObject nao va tan suat.
- `tables/unity_data_scene_gameobjects.csv`: cay scene va component.
- `tables/unity_data_monobehaviour_instances.csv`: toan bo MonoBehaviour da lap chi muc.
- `configs/`: du lieu gameplay/can bang da chuyen thanh JSON.
- `native/network_rpc_identifiers.txt`: identifier network/RPC.
- `native/game_logic_identifiers.txt`: identifier logic game.
- `native/readelf_*.txt`: cau truc ELF cua libil2cpp.so.
- `reports/mechanics_summary.json`: thong ke phan phoi chi tiet.
