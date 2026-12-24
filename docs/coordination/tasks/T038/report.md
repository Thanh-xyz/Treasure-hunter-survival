# T038 — Character appearance, skins and cosmetics

## Stage / scope
- SCOUT: read worker contract, lane coordination, role instructions, existing database APIs, appearance JSON, skin/cosmetic schema and existing paperdoll rules.
- BRAINSTORM / PLAN: thin validated database delegation plus stateless, detached visual descriptors; preserve legacy appearance config verbatim rather than inventing new assets or changing rendering.
- HUMAN APPROVAL: T038 implement contract authorizes the listed service, tests, runner registration, report and commit on `worker/logic/base`.
- IMPLEMENT / TEST / REVIEW: complete; scoped self-review confirms no entity, data, save, protocol or UI edits. Integration review remains coordinator-owned. No push or PR requested/performed.

## Implementation / handoff
- `ThsCharacterAppearanceService` (`sense/systems/player/ths_character_appearance_service.gd`) is a pure static query/rules service, with no signals or persisted fields.
- `get_appearance_config() -> Dictionary` returns a fresh deep copy of `data/player/appearance.json`, including its legacy whole-outfit mappings and comment. Those mappings do not override the explicitly approved modular visibility rules.
- `get_skins_by_section(section: Variant) -> Array`, `get_skin(section: Variant, card_id: Variant) -> Dictionary`, and equivalent `get_cosmetics_by_section` / `get_cosmetic` delegate to `ThsContentDatabase`. Exact, case-sensitive sections: skins `body|eyes|face_hair|hair`; cosmetics `avatar_frames|emojis`. Nonnegative integer or finite integral JSON numeric IDs only. Unknown/invalid input returns empty collections, never coerced string/bool IDs.
- `resolve_paperdoll_layers(equipped_slots: Dictionary) -> Dictionary`: recognizes `body`, `eyes`, `face_hair`, `hair`, `helmet`, `boots`; unknown keys ignored. Slot values: nonblank String visual ID, nonnegative integral numeric card ID, or descriptor Dictionary containing such an `id`. Empty/null/malformed values become null. This API resolves already-equipped visual descriptors; it does not validate ownership, resource existence or equip eligibility.
- Output includes detached slot payloads and booleans `default_body`, `default_eyes`, `body_visible`, `eyes_visible`, `face_hair_visible`, `hair_visible`, `helmet_visible`, `boots_visible`, `bare_feet_visible`. Null body/eyes use default flags, not invented asset IDs. Bare starter is bald. Helmet hides hair unless its descriptor has strict boolean `allow_hair: true`; no hair is ever synthesized. Boots suppress bare feet. Removing helmet/boots restores only equipped hair / bare feet. Recompute from current slots; no hidden state.
- `SAVE_VERSION := 8` / `PROTOCOL_VERSION := 8` unchanged and asserted by tests. No save migration or LAN message changes.

## Validation evidence
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T038-tests` — exit 0, **33 passed, 0 failed** (32 Godot suites plus data validator), Godot `4.6.stable.official.89cea1439` with isolated user storage.
- New suite `ThsCharacterAppearanceTests`: **1628 assertions, 0 failures**. Checks all 636 skins / 81 cosmetics against source JSON, nested copy isolation, invalid sections and IDs, full hair/helmet/boots/allow-hair truth table, removal transitions, malformed slots, strict permissions and deterministic nonmutation.
- Recursive scan of retained gate logs for `SCRIPT ERROR:|Parse Error:` — **0 matches**.
- `git diff --check` — exit 0, no output.
- Existing harness diagnostics remain: negative-fixture JSON parse failures, ambiguous/missing catalog/item fixture errors, corrupt-save fallback/refused-snapshot warnings, missing HUD warnings, six ObjectDB leak warnings and one four-resources-at-exit error. All affected suites pass; new suite has none of these diagnostics.

## Risks / next stage
- Renderer/UI integration intentionally not performed; Worker 7 should consume these pure results without duplicating visibility rules. No visual fidelity claim or new asset contract.
- Worktree had unrelated deleted `.import` files and untracked artifacts at entry; left untouched and excluded from commit. “Clean commit” means only T038 authorized files, not a cleanup of pre-existing changes.
- Next: coordinator review and integration of the scoped commit; no further scope expansion needed.
