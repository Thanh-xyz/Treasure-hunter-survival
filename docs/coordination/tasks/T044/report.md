# T044 — Independent full-system QA and THS parity gap audit

## 1. Checkpoint, scope, and verdict

- Date: 2026-12-23. Worker: `worker9` / `ths_meta_qa`.
- Audited checkout: `/home/thanh/Documents/1.Projects/treasure-hunter/meta`, branch `worker/meta/base`, HEAD **`2e785386bd4497f61153de57bdf47dd358624a07`**, identical to local `develop` at audit start. No fetch, merge, commit, push, or production edit performed. The coordinator's “36 merged PRs” is context, not a separately verified remote PR count.
- Workflow: SCOUT → evidence/coverage analysis → TEST → independent REVIEW. The supplied audit contract authorizes this read-only investigation and exactly two report artifacts; there is no implementation stage or architecture approval implied. Read worker contract, coordination guide, role, and system-port skill. No on-disk T044 brief existed; the supplied task message is the brief.
- **Verdict: WARN, audit completed.** The mandatory checkpoint gate passes **35/35**, but this is not 100% gameplay parity, not a proof that every runtime formula is authentic, and not full end-to-end multiplayer validation.
- Output schema uses `mode: "review"`: `tools/worker_brief.py` accepts only `implement|review`; the requested operational mode remains **audit**, with only `report.md` and `result.json` authorized as repository writes.

### Executive findings

1. There are **26 `ths_*.json` files, but only 25 gameplay datasets**. The 26th is the provenance manifest. All 25 have runtime load/query paths and executed tests; the manifest is intentionally a validation-time artifact, **not** a runtime service catalog. Therefore “26/26 loaded by ThsContentDatabase” would be an incorrect metric.
2. `ThsContentDatabase` directly loads **21** datasets and delegates **4** (cards, boxes, quests, titles) to existing database/resolver classes. All 25 targets are listed in the 25-entry manifest. No orphan gameplay dataset found.
3. There are **16 `sense/systems/**/ths*.gd` pure classes**, plus the stateful Node `AudioService` (17 service components if audio is included). `ThsContentDatabase` is separate. Calling these “17 pure THS services” is imprecise.
4. Four manifest counts/selectors are stale despite the validator passing: season events **10 → 8**, skins **65 → 636**, collections **263 → 2,159**, cosmetics **14 → 81**. Independent full upstream equality checks establish that the datasets, rather than those stale labels, match the configs.
5. A significant fidelity risk exists outside the new read-only services: `ThsCardDatabase` labels hard-coded growth/cost/crafting formulas “authentic,” without establishing their provenance here. `GameState.upgrade_ths_card` actually spends gold using this path. A green data gate cannot certify **zero fabricated runtime stats/formulas**.
6. The 13-route meta menu is explicitly a **read-only reference browser**. Arena, Clan/Siege, Viking and Final War services are not live scenes. `ThsLanMetaAuthority` is opt-in and has **no production caller in LanSession**. Existing combat, world, equipment, chest and paperdoll gameplay must not be mistaken for fully THS-wired versions of those systems.

## 2. Executed validation and diagnostic accounting

### Mandatory synchronized-checkout gate

Executed exactly:

```sh
./tools/run_all_tests.sh --keep-logs /tmp/opencode/T044/gate
```

- Godot **4.6.stable.official.89cea1439**; exit **0**.
- **35 passed, 0 failed**: 34 Godot scenes plus `validate_ths_data.py`.
- Retained scene/validator logs: `/tmp/opencode/T044/gate/*.log`.
- Independent log scan: **0 `SCRIPT ERROR:`**, **0 `Parse Error:`**, **0 `FAIL:`**.
- Validator: **0 Errors, 2 Warnings**. Tracked source duplicates: box ID 38 has rare types 0/1; currency ID 22 has TeamBattle Kill Point/Announcement variants. These are preserved, not silently deduplicated.
- Constants: `sense/globals/save_service.gd:12` **`SAVE_VERSION := 8`**; `sense/network/lan_session.gd:12` **`PROTOCOL_VERSION := 8`**. Executed integration/save suites also assert both.
- Harness uses temporary isolated `XDG_DATA_HOME`/`XDG_CONFIG_HOME` (`/tmp/emberfield-tests-*`); no real player profile was intentionally accessed. Existing project class cache was present for this run.

The gate is strict for script diagnostics and test failures, **not all warning/error strings**. Independent scan found **62 `WARNING:` lines and 25 `ERROR:` lines**, recorded in `/tmp/opencode/T044/diagnostic-scan.txt`:

- Intentional corrupt-save/JSON rejection, backup and invalid-snapshot fixtures; ambiguous IDs, invalid catalog/root/parallel-reward fixtures; missing-shop-item rejection.
- HUD-not-found fallback warnings in scene fixtures.
- **7 ObjectDB leak warnings**: CombatTests, ThsLogicTests, SurvivalTests, BossTests, LegacySystemTests, InventoryTransactionTests, AudioServiceTests.
- **1 resource-in-use diagnostic**, in InventoryTransactionTests. These teardown issues remain QA debt, not script-error-free evidence of leak-free operation.

Selected executed counters (not estimates):

| Suite | Result |
| --- | --- |
| ThsMetaIntegrationTests | 10 groups, 514 mutation cases, 13,530 assertions, 0 failures |
| ThsSaveCompatibilityTests | 245 public APIs, 708 round-trips, 675,725 assertions, 0 failures |
| ThsArenaTests / ThsLanMetaAuthorityTests | 369 / 194 assertions, 0 failures |
| ThsCompanionsTests / ThsGearProgressionTests | 58,231 / 13,905 assertions, 0 failures |
| ThsEventsVipTests / ThsLeaderboardsProgressionTests | 12,352 / 5,924 checks, 0 failures |
| ThsCharacterAppearanceTests / ThsStatusCombatRulesTests | 1,628 assertions / 251 checks, 0 failures |

### Cold-cache reproduction

A separate full file copy was created at `/tmp/opencode/T044/cold-project`, excluding `.git` and `.godot`. No symlinks back into source code and no deletion/renaming of this checkout's cache were needed. The copied project initially had no `global_script_class_cache.cfg`. The actual cold run is:

```sh
# Working directory: /tmp/opencode/T044/cold-project
./tools/run_all_tests.sh --keep-logs /tmp/opencode/T044/cold-cache-gate \
  > /tmp/opencode/T044/cold-cache-summary.log 2>&1
```

The full `.godot`-absent attempt started bootstrap, reached asset import (7% in its retained log), then the shell tool returned `Shell.NotFoundError`; no remaining process for that copy was found. It has **no completed gate result** and does not prove full cold-import resilience. Its partial bootstrap log has 0 script/parse diagnostics, but absence of errors before interruption is not a pass. A narrower **cold global-class-cache** reproduction was then started in the same disposable copy, with the original imported resource cache restored and only its `global_script_class_cache.cfg` removed. This specifically tests the harness's class-cache bootstrap branch while avoiding a full multi-gigabyte art reimport; its results are recorded below. An additional **warm** rerun produced 35 passed / 0 failed in `/tmp/opencode/T044/cold-gate`; despite that directory's name, it ran in the original checkout during copy setup and is **not** claimed as cold-cache evidence.

## 3. Dataset load/query/test coverage — all 26 files

All files were parsed, their records/sections counted, and runtime and test code inspected. Full-path SHA-256 inventory and independent upstream comparisons are retained in `/tmp/opencode/T044/source-audit.txt`. “Covered” means a load/query path and an executed catalog/rules test, **not** every field has a live gameplay consumer or every branch is tested. Below, all paths are relative to `data/`; suite names resolve to `tests/<Name>.tscn` and snake_case `.gd` scripts. `DB` means `ThsContentDatabase`.

| File | Actual contents | Runtime load and representative query / service owner | Executed owning suite(s) |
| --- | --- | --- | --- |
| `arena/ths_arena.json` | PvP/clan rules, 4 schedules | DB `get_arena_rules/get_arena_event_schedules`; ThsArenaService plans/resolvers | ThsArenaTests, ThsMetaIntegrationTests |
| `artifacts/ths_artifacts.json` | 103 | DB `get_all_artifacts/get_artifact`; ThsCollectionsArtifactsService | ThsCollectionsArtifactsTests, ThsMetaIntegrationTests |
| `bosses/ths_bosses.json` | 15 majors, 51 boss cards | DB major/card queries; ThsCombatDropService direct reads; ThsStatusCombatRulesService source-aware definition | ThsCombatDropTests, ThsStatusCombatRulesTests, ThsLogicTests |
| `boxes/ths_boxes.json` | 835 rows, 834 IDs | DB facade → ThsBoxResolver; ThsEconomyBoxesService box/loot summary | ThsEconomyBoxesTests, ThsLogicTests |
| `cards/ths_cards.json` | 3,752 | DB `get_card` → ThsCardDatabase; ThsGearProgressionService complete enumeration/bounds | ThsGearProgressionTests, ThsLogicTests, ThsMetaIntegrationTests |
| `clan/ths_clan.json` | 17 buildings + 5 traps + 2 siege units; rules | DB clan rules/entities; ThsClanService guards/royalty/trophies | ThsClanTests, ThsMetaIntegrationTests, ThsLanMetaAuthorityTests |
| `collections/ths_collections.json` | 2,159 | DB full/ID/equipment-type queries; ThsCollectionsArtifactsService summary | ThsCollectionsArtifactsTests, ThsLogicTests, ThsMetaIntegrationTests |
| `companions/ths_mounts.json` | 84 | DB mount queries; ThsCompanionsService bounds/progress | ThsCompanionsTests, ThsMetaIntegrationTests |
| `companions/ths_pets.json` | 124 | DB pet queries; ThsCompanionsService bounds/progress | ThsCompanionsTests, ThsMetaIntegrationTests |
| `cosmetics/ths_cosmetics.json` | 65 avatar frames + 16 emojis | DB section/ID queries; ThsCollectionsArtifactsService, ThsCharacterAppearanceService | ThsCollectionsArtifactsTests, ThsCharacterAppearanceTests, ThsLogicTests |
| `currencies/ths_currencies.json` | 57 rows, 56 IDs | DB `get_currency/get_currencies_by_id`; ThsEconomyBoxesService | ThsEconomyBoxesTests, ThsLogicTests |
| `events/ths_daily_activities.json` | 21 | DB activity queries; ThsEventsVipService explicit display-day/schedule semantics | ThsEventsVipTests, ThsMetaIntegrationTests, ThsLogicTests |
| `events/ths_game_events.json` | 98 | DB game-event queries/filters; ThsEventsVipService | ThsEventsVipTests, ThsLogicTests, ThsMetaIntegrationTests |
| `events/ths_season_events.json` | 8 | DB season-event queries/parallel arrays; ThsEventsVipService | ThsEventsVipTests, ThsLogicTests, ThsMetaIntegrationTests |
| `final_war/ths_final_war.json` | 3 phases, entry/mechanics/rewards | DB `get_final_war_data`; ThsFinalWarService phases/capture/rewards | ThsFinalWarTests, ThsMetaIntegrationTests, ThsLanMetaAuthorityTests |
| `ingredients/ths_ingredients.json` | 30; 25 wiki matched, 5 config-only | DB ingredient queries; ThsCombatDropService, ThsCraftingUpgradeService | ThsCombatDropTests, ThsCraftingUpgradeTests, ThsMetaIntegrationTests |
| `items/ths_items.json` | 121 | DB item/type queries; ThsEconomyBoxesService affordability/catalog | ThsEconomyBoxesTests, ThsLogicTests |
| `leaderboards/ths_leaderboards.json` | 44 | DB board/type queries; ThsLeaderboardsProgressionService, ThsCollectionsArtifactsService | ThsLeaderboardsProgressionTests, ThsCollectionsArtifactsTests, ThsLogicTests |
| `manifest/ths_source_manifest.json` | 25 target provenance entries | **No runtime owner by design**; validator consumes source paths/hashes/target coverage | validate_ths_data.py (count-validation gap below) |
| `monsters/ths_mobs.json` | 15 | DB aliases/card IDs; ThsCombatDropService zone/name/ID queries | ThsCombatDropTests, ThsLogicTests |
| `quests/ths_quests.json` | 567 including placeholders | DB facade → ThsQuestDatabase; ThsEconomyBoxesService, ThsLeaderboardsProgressionService | ThsEconomyBoxesTests, ThsLeaderboardsProgressionTests, ThsLogicTests |
| `skins/ths_skins.json` | body 112, eyes 146, face_hair 128, hair 250 = 636 | DB sections/IDs; ThsCharacterAppearanceService, ThsCollectionsArtifactsService | ThsCharacterAppearanceTests, ThsCollectionsArtifactsTests, ThsLogicTests |
| `titles/ths_titles.json` | 149 | DB facade → ThsTitleDatabase; ThsEconomyBoxesService, ThsLeaderboardsProgressionService | ThsEconomyBoxesTests, ThsLeaderboardsProgressionTests, ThsLogicTests |
| `viking/ths_viking.json` | 9 units + 2 buildings, Common/Rare/Epic roster | DB entity/rules queries; ThsVikingService descriptors/membership | ThsVikingTests, ThsMetaIntegrationTests |
| `vip/ths_vip.json` | 6 documented seasons; rules/categories, unknown tier quantities | DB VIP data; ThsEventsVipService null-safe reward descriptors | ThsEventsVipTests, ThsMetaIntegrationTests |
| `world/ths_objects.json` | 9 square blocks | DB object/block queries; ThsCombatDropService probability boundary; ThsWorldProgressionService | ThsCombatDropTests, ThsWorldProgressionTests, ThsMetaIntegrationTests |

**Coverage conclusion:** 25/25 gameplay datasets have load/query/test coverage; 26/26 files have an accountable runtime-or-validation owner. No assertion of 26 runtime catalogs or full live-field consumption is warranted.

### Independent source checks beyond the passing validator

The current validator does not explicitly deep-compare the Wave-2 collections/skins/cosmetics/game/season/leaderboard catalogs (its manifest hash checks validate source integrity, not every derived target field). To avoid relying on raw-target-vs-service equality alone, this audit separately compared complete parsed structures:

- `ths_game_events` == licensed `GameEvent.json`: **98/98**, full ordered-list/deep equality.
- `ths_season_events` == `SeasonEventReward.json`: **8/8**, full deep equality.
- `ths_leaderboards` == `LeaderboardConfig.json`: **44/44**, full deep equality.
- `ths_collections` == full `Card.json` subset equipmentType `[23,24,25,33,34,35]`: **2,159/2,159**, full deep equality.
- Every skin section == corresponding full Card subset: body type 7 **112**, eyes type 8 **146**, face_hair type 1 **128**, hair type 0 **250**.
- Every cosmetic section == corresponding full Card subset: avatar_frames type 32 **65**, emojis type 36 **16**.

These checks passed with assertions, including original source ordering, raw nested fields, nulls, and availability flags. Manifest count/selector text still contradicts these four current datasets and should be corrected under explicit shared-manifest authorization, with regression checks added rather than merely changing the report.

## 4. Service audit and fidelity limits

The 16 pure system classes are Arena, Clan, CollectionsArtifacts, CombatDrop, StatusCombatRules, Companions, CraftingUpgrade, EconomyBoxes, EventsVip, FinalWar, GearProgression, LanMetaAuthority, CharacterAppearance, LeaderboardsProgression, Viking, WorldProgression (all `Ths*`). Their corresponding dedicated suites are present and were executed in the gate. AudioServiceTests covers the additional Node service.

- **Unpublished data stays unresolved in new services:** Viking HP/damage/cooldowns/costs/layout/sequence are null; VIP tier amounts remain null; Final War calendar/ticket quantity are unpublished; authentic THS boss schedule/phases are absent rather than borrowed from legacy bosses. Five ingredient records retain null tier/config-only/unresolved status. Square-block HP remains approximate; raw box chances are not labeled normalized probabilities. This is evidence of faithful uncertainty, not evidence that missing rules have been implemented.
- **Legacy separation matters:** crafting/gems use `data/equipment/balance.json`, templates and gems; status/spawn/legacy boss rules are explicitly provisional. World geometry is local; dig/loot tables are provisional. These services are accurate wrappers over those files, not proof those files match original THS combat balance or world layout.
- **Fidelity issue F1 (P1):** `sense/items/ths_card_database.gd:110–125` hard-codes 0.12 stat growth and rounding; `:147–158` uses fallback base cost 10 and exponential factor 1.5; `:176–187` assigns 0.60/0.45/0.30 success chances, +0.05 per level and a 0.05–0.95 clamp. `tests/ths_logic_tests.gd:722–726` asserts costs 10/15/23, thus can pass while reinforcing an unverified formula. These exact coefficients were **not established by the inspected authorized evidence**. Dialog 0/5 describes ingredients, failure semantics and level bonuses qualitatively, not these numeric rates; `docs/wiki_cache/equipment.md:15–20` describes 20–100% tier stats and a once-only craft constraint. The newer provisional crafting preview even returns unresolved cost instead of inventing one. Do not infer a direct equivalence between the legacy and THS rule namespaces, or label F1 definitively fabricated without further source investigation; **zero fabricated runtime formulas is not certified**.
- **Fidelity issue F2 (P1):** `GameState.upgrade_ths_card` (`game_state.gd:236–250`) reaches that numeric cost path and spends gold; it does not itself reject `can_upgrade == false` before upgrading. `ThsCardDatabase.upgrade_equipment` also lacks that eligibility guard. This is a static finding, not a newly executed exploit/repro test. Harden/source-verify before exposing more transactional buttons.
- **Coverage issue F3 (P2):** the “16 services” save sweep actually comprises DB + 14 pure system classes + AudioService; it omits **ThsGearProgressionService and ThsLeaderboardsProgressionService**. Its 245-API/708-round-trip evidence is real but not all 17 service components. MetaIntegration likewise lacks CharacterAppearance and LeaderboardsProgression in its combined instantiation sweep. Their individual suites pass; their missing cross-system/save sweeps must not be hidden by service-count labels.
- **Transport issue F4 (P1):** `ThsLanMetaAuthority` header explicitly says “opt-in adapter; NOT a transport, authentication provider or save schema.” Repository caller inspection finds tests, not a live `LanSession` consumer. No real socket/two-peer meta transaction/replication, atomic host commit, or restart dedup was established by the pure adapter tests.
- **Audio issue F5 (P2):** defaults register empty sound paths; no production code supplies paths via `register_sound`. Logical signal dispatch is wired/tested, but there is no demonstrated audible licensed BGM/SFX playback, and attack/hit/loot/UI events needing explicit dispatch have no production dispatch caller outside AudioService. AudioServiceTests also emits an exit leak warning.
- **Playable reward issue F6 (P1):** `world_chest.gd:195–203` calls `GameState.add_gold/add_diamonds` only if those methods exist, but GameState defines neither method (only getters). Thus that chest path can display positive currency feedback without applying the currency. `:211–213` extracts only `card_id > 0` and **rerolls** each already-rolled resolver instance through `grant_ths_card`; generic items are not granted here. `ThsBoxResolver._grant_pack:147–153` handles only gold/diamond currency packs; all other currency IDs are ignored even though the source contains many. Existing chest tests assert open/channel state and village spawn configuration, **not wallet deltas or preservation of awarded instance stats**. This static call-path finding is especially strong evidence for a controller-level end-to-end reward test; it was not repaired or dynamically reproduced in this audit.

## 5. Gameplay and visual parity matrix

Labels describe **the specific surface in each row**, not a percentage or a claim of original-game pixel equivalence. `EXACT_DATA_READY` means source-backed available definitions, with stated unknowns retained; `UI_BROWSER_READY` means navigable reference-only UI; `LIVE_GAMEPLAY_WIRED` means a production path exists (possibly legacy/partial); `GAP_NEEDED` means the requested authentic interactive loop or parity proof is absent. Splitting data/browser/play rows prevents a reference browser from inflating playable coverage.

| Major system / surface | Category | Evidence and remaining gap |
| --- | --- | --- |
| All 25 synchronized definition catalogs | EXACT_DATA_READY | Complete runtime exposure/tests above; approximate/unpublished fields remain so; manifest labels need repair. Not a complete rule specification. |
| Arena rules/calendar browser | UI_BROWSER_READY | `ths_meta_panel.gd:141–147`; schedule validation, divisions and reducers tested. |
| Arena registration → live match → settlement | GAP_NEEDED | No live Arena scene/production authority caller; matchmaking, admission policy, combat observations and wallet commit remain host responsibilities. |
| Clan/Siege rules, trophies, buildings/traps browser | UI_BROWSER_READY | `ths_meta_panel.gd:148–149`; guards/royalty calculations exist. |
| Clan create/join/roles → siege → occupation/shield | GAP_NEEDED | No authoritative interactive ownership/siege flow or unit combat integration. Shield price/unknown combat capabilities must not become guessed costs/stats. |
| Viking roster/level browser | UI_BROWSER_READY | `ths_meta_panel.gd:152–156`; service validates published membership only. |
| Viking Village Ice-zone map/NPC/scroll/raid loop | GAP_NEEDED | No service consumer in map/NPC gameplay; layout, sequence, combat stats and summon cost unresolved. Scope a source-resolved subset, not fabricated raids. |
| Final War phase/reward browser | UI_BROWSER_READY | `ths_meta_panel.gd:150–151`; time-of-day, budget, capture reducers exist. |
| Final War entry/fortress/siege/brawl/reward loop | GAP_NEEDED | No event scene/calendar admission or authoritative wallet/claim flow. Ticket quantity cannot be assumed. |
| Daily/game/season events and VIP browser | UI_BROWSER_READY | `ths_meta_panel.gd:157–158`; exact records, explicit schedule semantics and unknown VIP rewards. |
| Events/VIP eligibility → claim → durable receipt | GAP_NEEDED | No live dispatcher/claim ledger for these services; VIP unpublished amounts block exact claims. |
| Artifacts/collections/skins/cosmetics browser | UI_BROWSER_READY | `ths_meta_panel.gd:159–174`; catalogs and hypothetical summaries only, not actual ownership. |
| Collection unlocks/artifact effects/cosmetic application | GAP_NEEDED | No verified inventory-to-owned-THS-ID adapter, claim flow or full production effect pipeline. |
| Leaderboard/quest/title definitions browser | UI_BROWSER_READY | `ths_meta_panel.gd:135–136,175–176`; definitions explicitly not live rankings. |
| THS quest progress/reward and season rankings | GAP_NEEDED | Progression service is not called by production UI/game loop; host objective validation, durable claims, authoritative scores/rewards absent. Local ranking order is application policy, not THS tie/reward evidence. |
| THS companion catalog/stat bounds | UI_BROWSER_READY | Companions browser uses empty ownership preview intentionally; 84/124 records covered. |
| Existing pet/mount following/combat/equipment | LIVE_GAMEPLAY_WIRED | Legacy companion systems and CompanionTests run; not proof THS IDs, ownership, rolled stats and assets are bound end-to-end. THS-specific bridge remains a gap. |
| THS bestiary/mob/boss/drop catalog | UI_BROWSER_READY | `ths_meta_panel.gd:139–140`; authentic definitions, approximate blocks and reward text. |
| Existing combat/status/boss encounters | LIVE_GAMEPLAY_WIRED | CombatTests/BossTests, combat nodes, BossCatalog/WorldBossSchedule exist; live boss behavior reads legacy `bosses.json`, not ThsCombatDropService. |
| Authentic THS encounter → exact drop/reward loop | GAP_NEEDED | No production combat service caller; unresolved mob stats/schedules/phases cannot be copied from legacy or inferred from card ranges. |
| World rings/movement/dig/chests/death | LIVE_GAMEPLAY_WIRED | Existing world/player/chest code and Overworld/WorldData/Survival suites. `world_chest.gd:190–213` calls ThsBoxResolver and grants THS cards. Local map and provisional loot are not original-map parity. |
| Gear/economy/world reference browser | UI_BROWSER_READY | `ths_meta_panel.gd:121–140`; gear sample is hypothetical and read-only, world data clearly marked provisional. |
| THS card inventory/equip/stat/upgrade API | LIVE_GAMEPLAY_WIRED | `game_state.gd:200–263,312–316`; chest-to-card grant and partial stat aggregation exist. Transaction fidelity/eligibility F1/F2 remain, and live menu ownership integration is incomplete. |
| Exact craft/upgrade interactive actions | GAP_NEEDED | ThsCraftingUpgradeService is preview-only/provisional; no full original base+ingredient+fee/once-only failure/success loop. Existing legacy equipment actions are not the requested exact THS transaction. |
| Existing paperdoll sprites/animation/equipment rendering | LIVE_GAMEPLAY_WIRED | `player.gd:294–354` instantiates CharacterPaperdoll and sets appearance; actual sprite rig exists. Do not queue “build a paperdoll from nothing.” |
| THS appearance-service → owned skin → live rig | GAP_NEEDED | `ThsCharacterAppearanceService.resolve_paperdoll_layers` has no production caller; truth-table tests are not a complete equipped-ID/asset binding or live pixel-parity proof. |
| Mobile HUD/menu/map and character UI | LIVE_GAMEPLAY_WIRED | Existing game menu/HUD/map render runners and T037 implementation evidence; no new render/device session performed by this audit. |
| Live Android HUD/in-game visual parity | GAP_NEEDED | T010 provides an actual in-game original/recreation comparison and measured partial HUD geometry, but different maps/accounts and acknowledged missing rows prevent a full parity claim. T037's later device capture was login-only. No fresh same-state comparison executed here. |
| LAN movement/combat/save compatibility baseline | LIVE_GAMEPLAY_WIRED | Existing v8 LanSession and save suites; meta plans remain detached. Real multiplayer coverage must be stated separately from headless pure tests. |
| Audio event mapping | LIVE_GAMEPLAY_WIRED | Autoload/GameEvent bridge tested; licensed sound assets and audible/explicit event integration remain GAP_NEEDED (F5). |

Visual assessment includes direct inspection of the **existing** `docs/reports/visual-diffs/T010_live_hud.png` (1456×1636) and its T010 report, not a new visual sign-off. The composite visibly shows a denser original left stat stack and right diamond/event rows versus four recreation stat rows, three resource rows, six separate tiny colored indicators and floating timer/quest feedback; the recreation also shows a green strip below its tray, different world/character content and missing inner action controls. These are concrete partial-parity gaps, not a pixel error score. T010's screenshot has eight hotbar slots; future tasks should preserve the actual current/public contract rather than infer a different slot count from shorthand. No ADB connection, Android login, new screenshot capture, deterministic renderer or newly computed pixel-diff was executed in T044. Existing render scenes are not part of the 35 headless checks; passing those checks alone does not validate their output. This is an explicit fresh/same-state parity-evidence gap, not a claim prior live HUD evidence or current sprites/HUD are absent.

## 6. Recommended next wave — six disjoint tasks, two per worker

These are proposed briefs requiring coordinator/owner approval, **not implementation authorization**. Freeze ownership/contracts before parallel execution; shared files (`GameState`, `SaveService`, `LanSession`, manifest, project) require explicit coordinator-approved scope. Preserve v8; stop for migration/protocol approval if additive compatible integration is insufficient. Do not invent missing rates or reuse legacy IDs as THS IDs.

| Rank / worker | Concrete task and exclusive lane | Acceptance evidence / dependencies |
| --- | --- | --- |
| 1 / worker8 | **Source-resolved gear transaction slice.** Own `sense/items/ths_card_database.gd`, new economy transaction code, its dedicated tests; explicitly authorize a narrow `GameState` hook owned only by this worker. Resolve or mark unavailable F1 coefficients, validate can_equip/can_upgrade and costs/currencies, reject unsupported/once-only crafts; atomic debit/replace with injected RNG and receipts. Expose a controller API, not another raw catalog. | One legitimate owned card can be previewed, equipped and upgraded only when authorized by exact source; insufficient funds/invalid flags/unknown rules cause no mutation. Craft success/failure only for a fully source-resolved recipe; otherwise explicit unavailable, not a guessed playable formula. Tests prove no duplicate debit, source fidelity and save round-trip. Hand API to worker7 task 4; no UI edits here. |
| 2 / worker9 | **Arena host-owned playable vertical slice.** Extend the later-T043 transient `ThsMetaRuntimeController` / arena authority to a host command adapter and new Arena scene; first inspect whether T045 already consumes controller contracts to avoid overlap. Own a single explicitly authorized transport surface if integration is in scope; ask coordinator before any `LanSession` change. Connect registration, one host-observed PvP match and settlement to ThsArenaService/ThsLanMetaAuthority. Keep unpublished matchmaking/coin/tie policy explicit and source- or owner-approved, never claim application policy is wiki data. | Local host plus remote peer can request entry, fight, finish and see the same result; sender-bound identity, stale revision/replay/disconnect tests, one fee/reward application. Use current wire envelopes only if truly compatible; otherwise request protocol approval first. No production wallet bypass or client-supplied outcome. No edits to worker8 economy controller or worker7 HUD without explicit ownership handoff. |
| 3 / worker8 | **One source-resolved overworld encounter/drop bridge.** Own combat/enemy/world encounter controller, `world_chest.gd` reward application and its tests; use approved definitions from ThsCombatDropService and existing combat renderer rather than writing new HUD. Pick only an encounter with sufficiently specified stats/rewards; distinguish known card stats from unknown combat policy. Resolve F6 via a shared grant adapter, preserving rolled instances and rejecting unsupported currencies explicitly. | Spawn → combat → defeat → one authoritative published reward → inventory/save loop; offline/host results agree for fixed RNG, no double drops on repeat death/reconnect. Chest feedback equals actual wallet/card delta; no reroll during grant. Unknown schedule/phase/drop fields stay unavailable. If no exact encounter is fully specified, first deliver a precise missing-source decision, not invented balance. Reuse task 1 grant API after its contract freezes; no duplicate GameState/shared-file ownership. |
| 4 / worker7 | **Playable THS gear controls + paperdoll binding.** Own UI/art and `CharacterPaperdoll` presentation adapter only, no economy rules or direct wallet mutation. Connect owned THS instances to equip/unequip/upgrade controls and source-backed asset IDs; consume worker8 task 1 API and appearance layer descriptors. | Player changes equipment, sees correct live rig and stats, and retains state after approved save/reload. Render bare/helmet-hair/boots removal, four facings, and reject unsupported appearance IDs visibly. Deterministic screenshots plus interaction smoke test; preserve legacy inventory IDs until an approved bridge exists. |
| 5 / worker7 | **In-game Android HUD/action-loop parity proof.** Own HUD/input presentation, captures/provenance and visual tests (separate from task 4 gear/menu files). Use authorized reachable in-game original state and matched recreation state; if original stays at login, record blocked reference evidence without logging in or claiming parity. Show health/target/reward/interaction feedback for task 3 encounter and task 2 Arena via their frozen signals. | Same-resolution gameplay captures, annotated side-by-side and measured geometry/visual deltas; touch/interact/attack/reward feedback smoke test on device. No formulas, host transactions or gameplay changes hidden in UI. Implementation-only renders are labeled as such. |
| 6 / worker9 | **End-to-end acceptance + durable coverage guard.** Own new QA/validator/test files and, only with explicit shared-manifest approval, the four stale metadata entries. Add config-subset deep comparisons, save sweeps for Gear/LeaderboardsProgression and combined integration for Appearance/Progression. Add controller-level acceptance tests for tasks 1–3 and a real two-process Arena run; address observed teardown leaks only in test fixtures this brief owns. | 35 existing checks stay green plus newly registered checks; missing dataset/service makes coverage fail. Clean cold bootstrap in a disposable copy; scene/controller tests prove actual grants survive reload and replay does not duplicate them. This task owns new acceptance tests, not task 2's authority unit tests or transport code. Register suite changes only under explicit harness authorization. |

Tasks 1/2/3 supply logic contracts; tasks 4/5 consume them without balancing or shared-code ownership; task 6 verifies rather than duplicates implementation. The two worker8 tasks execute sequentially if they need the same approved GameState hook. The two worker9 tasks likewise serialize test/harness coordination. This is six non-overlapping deliverables, not six simultaneous editors.

**Deferred but explicit:** Viking map/NPC/raid, Clan/Siege interactive ownership, Final War fortress flow, VIP claim amounts, full collection/artifact progression, companion THS-ID migration and audible audio are still gaps. Do not bundle all into one broad “wire everything” task. Viking/Siege/Final War need source-resolution/admission policies before exact playable combat/claims; the next wave above prioritizes a small playable acquisition → equip → fight → reward loop and a separate PvP loop.

## 7. New develop evidence since audit HEAD

While preparing the closeout, `develop` advanced from audit HEAD `2e785386bd44…` to **`6f596302a9575262dcd9cf1f7d24aa34002b5c3d`**, merging T043 and T045. This update is strictly read-only; the original audited checkout and gate logs have not been modified or rerun. It is important for coordinator use:

- T043 adds **`ThsMetaRuntimeController`** in the logic worktree at `sense/systems/runtime/ths_meta_runtime_controller.gd` (166 lines; report at `/home/thanh/Documents/1.Projects/treasure-hunter/logic/docs/coordination/tasks/T043/report.md`). Its T043 report states a final gate of **36 passed, 0 failed**. The new class is present on new develop, not on T044's audit HEAD. It is a trusted transient controller for appearance/companions/verified quest progress and Arena settlement using preseeded host state. It is explicitly **not transport or save integration**: no socket/RPC, public network projection, external wallet effect application, save migration, acquisition/ownership enforcement, or UI binding; non-null VIP and unsupported helmet/boots fail closed. This narrows the previously stated “no meta consumer/controller” gap but does not establish E2E playable systems or parity. Its state and command fields are trust-sensitive and must remain host-derived.
- Coordinator context also includes **T045**, reported as a live THS HUD overhaul with the original T010 HUD capture used as visual input. T044 did not review the T045 implementation report/diff. T043's report says worker7 can wire UI to the new controller, but that is a proposed next step, not evidence that T045 (or any landed HUD) consumes `ThsMetaRuntimeController`.
- T045 adds a live HUD visual overhaul on new develop. Existing T010 evidence already showed the starting gaps; T045's commit proves substantial in-game HUD work now landed after this audit snapshot. It does not resolve Clan/Siege, Viking, Final War, Arena gameplay or Android account-feature authorization.
- The new head's own `tools/run_all_tests.sh` includes **36** entries, not 35. The additional entry is `ThsMetaRuntimeControllerTests`. T044's mandatory command was executed at its synchronized audit HEAD and correctly reported **35/35**. Do not retroactively call it 36 or pretend T044 ran after the later merges.
- Stage-accurate ordering: report all gates at their recorded revision, and describe T043/T045 only as later synchronized develop evidence. Ask coordinator for a targeted new-head gate if post-merge integration confidence is required; no edits, fetch, branch movement or rerun in this audit.
- **Re-check required:** T045 and T043 landed on develop **after** T044's dataset/call-site/browser inspections. Do not extend “no live Arena entry point”, “13 views”, or “no UI binding” to the new head without rechecking the updated source. Those claims in this report are explicitly findings on the T044 snapshot. T043 opens local/host commands for Arena settlement and appearance, but doesn't provide remote two-player match creation, external rewards, real ownership or avatar rendering from the runtime descriptors.

## 8. Audit closeout

Repository changes are restricted to this report and `result.json`. Pre-existing untracked T003/T027 artifacts and numerous `.gd.uid` sidecars were present at the start and are not this task's work. No source/data/scene/harness edit or commit is authorized.

- `python3 tools/worker_brief.py --validate docs/coordination/tasks/T044/result.json`: **VALID**, exit 0; review is the strict-schema equivalent used for audit.
- `git diff --check`: exit 0. `git diff HEAD --name-only -- sense data tests tools project.godot`: empty; no tracked production/test/tool changes. Only T044's two files are newly present relative to the initial `git status --short` listing.
- The unmodified whole-worktree `--check-scope` tool exits **1**, because it includes **40 pre-existing untracked files** (T003/T027 reports and UID sidecars). Output: `/tmp/opencode/T044/scope-check.txt`. This is **not claimed as SCOPE_OK**; initial/final status comparison attributes no new out-of-scope path to T044. Existing files were not removed, staged or rewritten to make the check green.
- Disposable cold-copy identity comparison: **362** code/data/test/tool/project files, **0 differences** (`/tmp/opencode/T044/cold-copy-identity.txt`); generated imports/caches do not alter that source identity.
- **Cold global-script-cache gate:** removed only the ignored `global_script_class_cache.cfg` from the disposable imported cache, then ran the full harness which bootstrapped/rebuilt it and passed **35/35, 0 failures**, exit 0, at T044 audit HEAD. Retained output: `/tmp/opencode/T044/cold-class-cache-summary.log`; logs: `/tmp/opencode/T044/cold-class-cache-gate/`. Diagnostic scan: 0 script errors, 0 parse errors, 0 FAIL; same 62 warnings / 25 error-category fixture messages / 7 leak notices / 1 in-use notice as the standard gate. This verifies the **cold class-cache path only**, not blank `.godot` full asset reimport; that broader attempt was interrupted as disclosed. A later worker commit updated develop after this cold run, so this is specifically 35/35 on the original T044 audit HEAD.
