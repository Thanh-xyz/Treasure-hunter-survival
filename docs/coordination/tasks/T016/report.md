# T016 — Collections / Artifacts catalog service

## Stages and scope
- SCOUT: inspected worker contract, coordination guide, role/skill, merged `ThsContentDatabase`, five source JSON catalogs, existing arena service/tests and unified runner. Correct branch: `worker/meta/base`.
- BRAINSTORM / PLAN: retain source order and raw fields using database deep-copy APIs; add strict ID guards and explicit owned-ID membership summary rather than inventing set bonuses or unlock requirements.
- HUMAN APPROVAL: T016 implement task contract authorizes precisely this service, scene, test script and evidence; no persistence or shared-contract expansion.
- IMPLEMENT / TEST / REVIEW: completed within allowed paths; reviewed strict invalid-input behavior, source count fidelity, ownership semantics and isolation. PR/integration remain coordinator-owned.

## Stable interface for Worker 7 (`ths_adb_art`)
`sense/systems/collections/ths_collections_artifacts_service.gd`, class `ThsCollectionsArtifactsService` (pure static RefCounted; no signals or autoload registration).

- `get_all_artifacts()`, `get_artifact(card_id)`, `get_artifacts_by_category(category)` (exact category text).
- `get_all_collections()`, `get_collection(card_id)`, `get_collections_by_equipment_type(equipment_type)`.
- `get_skins(section)`, `get_skin(section, card_id)`; sections exactly `body|eyes|face_hair|hair`.
- `get_cosmetics(section)`, `get_cosmetic(section, card_id)`; sections exactly `avatar_frames|emojis`.
- `get_all_leaderboards()`, `get_leaderboard(id)`, `get_leaderboards_by_type(leaderboard_type)`.
- `collection_summary(owned_card_ids: Array, equipment_type = null)` returns `total`, `unlocked_count`, `missing_count`, `unlocked_ids`, `missing_ids`, `fraction` (0..1), `complete`. IDs follow catalog order. `null` means all equipment types; unknown valid filter means empty denominator, fraction 0, complete false. Valid unknown owned IDs are ignored, duplicates count once. Malformed ownership/filter returns `{}`. Lists/lookups fail closed as `[]`/`{}` for invalid sections/IDs. Integral JSON numbers accepted; strings, bools, fractions, nonfinite/negative/out-of-range IDs rejected.

Ownership is only caller-supplied membership, not inferred acquisition eligibility. Unavailable records remain visible and in the denominator. Source costs/stats/reward metadata are unmodified; no formulas, grants, crafting or persistence added. UI must not interpret collection completion as a published reward entitlement. No asset paths or icon substitutions fabricated.

## Validation evidence
- `XDG_DATA_HOME=/tmp/opencode/T016/data XDG_CONFIG_HOME=/tmp/opencode/T016/cfg godot --headless --path . res://tests/ThsCollectionsArtifactsTests.tscn` → exit 0, **3253 assertions, 0 failures**, Godot 4.6 stable. Log: `/tmp/opencode/T016/target.log`.
- `./tools/run_all_tests.sh` → exit 0, **19 passed, 0 failed** (validator + 18 scenes). Log: `/tmp/opencode/T016/all.log`. Runner unchanged; new scene run separately as required, pending Worker 8/coordinator registration.
- `python3 tools/validate_ths_data.py` → exit 0, **0 Errors, 2 Warnings**; upstream duplicate box ID 38 and currency ID 22 explicitly verified. Log: `/tmp/opencode/T016/validate.log`.
- `git diff --check` → exit 0, no output.
- Exact counts tested: artifacts 103; collections 2159 (equipment types 23:413, 24:236, 25:176, 33:661, 34:661, 35:12); skins 636 (112/146/128/250); cosmetics 81 (65/16); leaderboards 44 (types 0:1, 1:19, 2:24). All record lookups match full database records; filters preserve partition/order; progress covers empty/partial/full/unknown/duplicate/malformed inputs, nonvacuous empty completion, deterministic ordering and nested copy isolation.
- Tests assert `SAVE_VERSION == 8` and `PROTOCOL_VERSION == 8`; both source files untouched.

## Warnings / remaining work
- Target scene emits pre-existing invalid-UID text-path fallback warnings in `interaction_manager.tscn` (font/script), `WhirlwindVFX.tscn` and `game_item.tscn`; scene passes without script errors. Unified runner suppresses successful per-suite logs, so no assertion of warning-free execution is made.
- Initial worktree contained unrelated untracked T003 files and generated combat/test `.gd.uid` files; left untouched and excluded from this commit.
- Pure service only: no UI/render, save schema, LAN protocol or leaderboard ranking/reward execution changes. New suite registration belongs to Worker 8/coordinator, not this task.
- Next stage: coordinator review/integration; Worker 7 can consume the listed APIs for read-only UI previews.
