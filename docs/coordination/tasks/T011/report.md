# T011 — Viking Village pure runtime rules

## Scope and stages
- SCOUT: read worker contract, role, system-port skill, multi-worker rules, authorized JSON/wiki, content database, test harness and GemPanel scene/script UID. Branch confirmed `worker/logic/base`.
- BRAINSTORM/PLAN: choose read-only, deterministic metadata/membership queries instead of inventing combat simulation, build costs or reward grants. Preserve raw published reward text (including last-hit/participant distinctions); split level labels and explicit boss origins only.
- HUMAN APPROVAL: supplied T011 implement contract authorizes this bounded service, suite, harness registration and commit.
- IMPLEMENT/TEST/REVIEW: completed within allowed paths; no save, protocol, data, UI, or shared runtime changes. Local diff reviewed for source fidelity, defensive copies, invalid inputs and lack of world/state effects. Independent coordinator review/integration remains next; no push/PR requested.

## Implemented
- `ThsVikingService`, a `RefCounted` static rules facade over `ThsContentDatabase.get_viking_entities()` and metadata getter: exactly 9 units / 2 buildings / 11 entities, source order and original strings retained.
- Normalized exact name/full-name lookup. Strict canonical Common/Rare/Epic membership validation; unknown names, unknown levels and unsupported level/entity combinations rejected.
- Published raid/defense rosters: Common/Rare contain 5 unit types, Epic 7; all levels contain the 2 building types. These are type rosters, not spawn counts or a fabricated raid sequence. Archer/storage counts and main-building rewards remain exact published level text.
- HP, damage, cooldowns, unlock requirements, building costs, summon-scroll cost, raid sequence and defense layout are explicitly null where applicable, with `unpublished_on_wiki` status. There are no invented unlock levels, build/summon actions, HP/damage formulas, timers or monetary grants.
- Results are detached, nested dictionaries/arrays; no signals, clocks, RNG, scene dependencies, persistence or networking changes. SAVE_VERSION and PROTOCOL_VERSION remain 8.

## Stable UI handoff (Worker 7)
Script: `res://sense/systems/viking/ths_viking_service.gd`, class `ThsVikingService`. All methods static:
- `get_rules() -> Dictionary`: location, scroll_source, viking_levels, provenance; unknown unlock_requirements/building_costs/raid_sequence/defense_layout/summon_scroll_cost are null, rules_status marks unpublished.
- `get_entities(section: String = "all_entities") -> Array`: sections units/buildings/all_entities only; invalid section returns [].
- `get_entity(name: String) -> Dictionary`: trims/case-folds exact name or full_name; missing returns {}.
- Entity contract: original name/full_name/wiki_details plus kind (unit/building), hp/damage/cooldowns=null, stats_status, unlock_requirements/building_costs=null, rules_status, ordered published_levels and details_by_level (published text, not executable costs/rewards).
- `validate_entity(name: String, level: String) -> Dictionary`: valid bool + reason (unknown_entity/unknown_level/not_published_for_level/published_membership_only). This validates published roster membership, NOT authority to summon/build or spend resources.
- `get_raid_structure(level: String) -> Dictionary`: {} for invalid level; otherwise level, units, buildings, null raid_sequence/defense_layout, rules_status. Entries include level_details. Display reward strings verbatim; do not interpret ingredient parentheses as combat status effects or assume payout stacking.
- No new signals, asset IDs, save fields or LAN messages. Offline and LAN authority call identical read-only APIs.

## Executed evidence
- `./tools/run_all_tests.sh` → exit 0; **17 passed, 0 failed** (data validator + 16 scenes including new Viking suite). Godot 4.6.stable.official.89cea1439. Transcript: `/tmp/opencode/T011-tests.log`.
- Isolated direct Viking scene invocation → exit 0; **429 checks, 0 failures**; no warnings/errors in its output. Transcript: `/tmp/opencode/T011-viking.log`.
- `git diff --check` → exit 0, no output.
- Coverage includes every original field on all 11 entities, wiki names, all 3 levels, source data isolation, exact counts/reward snippets, null stats, invalid sections/names/levels, boss-origin restrictions, deterministic results and nested mutation isolation.
- Harness suppresses successful scene logs; its passing summary is not evidence of absence of every warning in legacy suites.

## GemPanel investigation and risks
- Reported `augment_panel.gd` problem **not reproducible in current checkout**: `sense/ui/gems/GemPanel.tscn:3` already references `res://sense/ui/gems/gem_panel.gd`, UID `uid://cq2j144uiiqqn`, matching `gem_panel.gd.uid`. No augment reference/file exists under `sense/`; no UI edit is justified or allowed by the write allowlist.
- If another checkout still has `augment_panel.gd` in that scene's script resource, the precise coordinator/UI-owned fix is to restore the above gem_panel.gd path and matching UID; investigate stale local Godot UID cache only if on-disk references already match. Do not add a fake augment script.
- Wiki does not publish combat/build/unlock numbers or executable raid flow. This is intentionally a rules/metadata layer, not a complete playable Viking encounter.
- Pre-existing unrelated deleted `.import` files and untracked artifacts were present before implementation; left untouched and excluded from this commit. Therefore the entire worktree is not clean, but the T011 changes are separately committed.

## Next stage
Coordinator review/integration, then Worker 7 can wire metadata/rarity panels and explicit unpublished-stat placeholders without modifying balance or treating membership as gameplay authorization.
