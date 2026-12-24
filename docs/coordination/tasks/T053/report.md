# T053 — Strict THS manifest count and selector validation

## Scope and workflow

- Worker8 / ths_core_logic; implement; branch `worker/logic/base`.
- SCOUT: read worker contract, coordination guide, role/skill, T044 audit, manifest, validator, and parsed all 25 actual gameplay JSON datasets.
- BRAINSTORM / PLAN: use explicit target selectors instead of guessing dictionary lengths or parsing wiki prose; preflight every target before legacy content checks. Preserve existing source-equivalence and provenance checks. The supplied T053 task is human implementation/commit approval for these four paths only.
- IMPLEMENT → TEST → self-REVIEW complete. No push, PR or merge performed. Independent coordinator review remains next.
- Only the authorized manifest, Python validator and these two task artifacts were edited. No gameplay data, runtime service, UI, save or network file was changed; v8 contracts remain untouched.

## Implementation

Corrected the four stale target counts and both copies of each source selector:
season events **10 → 8**, skins **65 → 636**, collections **263 → 2159**,
cosmetics **14 → 81** (65 frames / 16 emojis). Corrected explanatory notes.
Programmatic comparison against HEAD confirms every source URL, licensed file
reference, SHA-256, retrieval timestamp and source-modification timestamp is unchanged.

Added `target_record_selector` to each of the 25 manifest entries. It is an
ordered list: `["$"]` selects the root record array; other strings select
top-level arrays and their lengths are summed. Metadata keys are never counted.
The validator's explicit 25-path selector catalog prevents a missing/duplicate
entry or an arbitrary selector replacement from weakening coverage.

`validate_manifest_targets(data_dir) -> bool` now runs before legacy checks.
It rejects missing/unexpected datasets, noncanonical/duplicate targets, invalid
UTF-8/JSON, empty or wrong roots, missing/empty selected arrays, invalid record
types, invalid/mismatched declared counts, and selector drift. VIP documented
seasons intentionally contain nonempty strings; other selected records are
nonempty objects. Failures print `ERROR:` and return a nonzero CLI result.
Successful preflight explicitly prints **25/25 count/selector entries verified**.

`validate_config_selector(source, path) -> None` checks the existing licensed
config selector grammar without eval: full arrays, equipmentType equality/set
filters, and isBoss=true, including per-type cosmetic counts. A stale supported
source count or unsupported grammar raises ValueError and fails validation.
Primary source selector text must equal `sources[0].source_selector`.
Wiki selectors remain descriptive provenance, not executable expressions.
The Monsters secondary selector is also descriptive: equipmentType 12 has 102
upstream cards, whereas the wiki-resolved overworld subset has 15 target rows.
It is deliberately excluded from config selector execution; its target count is
still strictly verified. No unrelated source declaration was rewritten to hide this distinction.

## Exact on-disk recomputation

All rows below were recomputed by parsing actual UTF-8 JSON, not copied from old
manifest labels. Paths are relative to `data/`; selector names are top-level.

| Dataset | Target selector | Actual = corrected declared count |
|---|---|---:|
| cards/ths_cards.json | $ | 3752 |
| boxes/ths_boxes.json | $ | 835 |
| quests/ths_quests.json | $ | 567 |
| items/ths_items.json | $ | 121 |
| titles/ths_titles.json | $ | 149 |
| currencies/ths_currencies.json | $ | 57 |
| ingredients/ths_ingredients.json | $ | 30 |
| monsters/ths_mobs.json | $ | 15 |
| bosses/ths_bosses.json | all_boss_cards | 51 |
| companions/ths_mounts.json | $ | 84 |
| companions/ths_pets.json | $ | 124 |
| artifacts/ths_artifacts.json | $ | 103 |
| events/ths_daily_activities.json | $ | 21 |
| events/ths_game_events.json | $ | 98 |
| clan/ths_clan.json | buildings + traps + siege_units | 17 + 5 + 2 = 24 |
| viking/ths_viking.json | units + buildings | 9 + 2 = 11 |
| arena/ths_arena.json | event_schedules | 4 |
| final_war/ths_final_war.json | phases | 3 |
| vip/ths_vip.json | seasons_documented | 6 |
| events/ths_season_events.json | $ | 8 |
| skins/ths_skins.json | body + eyes + face_hair + hair | 112 + 146 + 128 + 250 = 636 |
| collections/ths_collections.json | $ | 2159 |
| cosmetics/ths_cosmetics.json | avatar_frames + emojis | 65 + 16 = 81 |
| leaderboards/ths_leaderboards.json | $ | 44 |
| world/ths_objects.json | square_blocks | 9 |

## Executed evidence

1. `python3 tools/validate_ths_data.py`: **exit 0**, **25/25** target entries
   verified, **0 Errors, 2 Warnings**. Log: `/tmp/opencode/T053/validator.log`.
   The two tracked upstream duplicate warnings (box 38 / currency 22) are preserved.
2. Temporary negative checks used a copied data directory under
   `/tmp/opencode/T053/negative-*` and the real CLI `--data-dir`; production
   datasets/manifest were never broken. **34 rejection cases, each exit 1 with
   an explicit ERROR and no traceback**: independently increment each of 25
   counts; invalid target selector; invalid JSON; invalid UTF-8; empty list;
   wrong root; invalid record; missing target; duplicate manifest target; stale
   season source selector. Restoring the copy produced exit 0; copy was removed.
   Evidence: `/tmp/opencode/T053/negative-checks.log`.
3. `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T053-tests`: **exit 0**,
   **38 passed, 0 failed**. Summary: `/tmp/opencode/T053/gate-summary.log`.
   Independent scan of retained logs: **0 SCRIPT ERROR:**, **0 Parse Error:**.
   This run retains existing fixture/teardown diagnostics: **62 WARNING:**,
   **27 ERROR:** lines, including **7 ObjectDB leak notices** and **1 resources
   still in use** notice. These are not claimed fixed or absent.
4. `git diff --check`: exit 0. Self-review verified explicit staging restricted
   to the four authorized files. Pre-existing 14 deleted `.import` files and
   untracked T002 / UID sidecars were left alone, not staged or cleaned.
5. `python3 tools/worker_brief.py --validate docs/coordination/tasks/T053/result.json`:
   strict result schema validated before commit.

## Handoff and limits

- No new Godot signal, runtime API, save field or LAN protocol contract.
- Tool APIs: `validate_manifest_targets(Path) -> bool` and
  `validate_config_selector(dict, Path) -> None` (raises on invalid selector).
- Manifest contract: `target_record_selector: list[str]` as defined above; future
  target datasets or changed schemas must update the validator's explicit catalog.
- This is a count/selected-structure guard, not new full-field deep equality for
  every dataset, not live-gameplay parity, and not a wiki prose parser.
- Next: coordinator independent review and integration of the scoped commit.
