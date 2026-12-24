# T051 — WorldChest reward application regression fix

## Outcome

Implemented in `worker/meta/base`. `WorldChest` now applies Gold/Diamonds with the existing `GameState.grant()` wallet transaction, preserving current wallet and transaction behavior. It stores already-rolled THS card instances directly in `GameState.ths_cards`, emitting `stats_dirty`; it never calls `grant_ths_card()` for those instances. Generic unsupported items and currency packs are surfaced in an application receipt instead of being presented as successfully granted. `rewards_applied(result)` provides the structured receipt and `last_application_result` retains it for inspection. Existing `chest_opened(box_id, reward)` is unchanged.

`_resolve_reward()` mirrors the resolver's unambiguous-box selection and RNG ordering while retaining unsupported currency entries discarded by `ThsBoxResolver`. The existing resolver remains unchanged. Key lookup/removal uses `GameState.get_inventory()` and the actual `InventoryData` item API.

## Regression coverage

- Runs complete channeling for Gold box 276 and Diamond box 282 and asserts exact wallet deltas.
- Reopening an opened chest does not apply rewards twice.
- Seeded box 149 comparison checks resolver output, emitted reward, stored card instance and receipt for exact rolled-field preservation.
- Box 56 explicitly reports Shard currency (class 4, ID 3) as unsupported with count 10.
- Direct application tests cover unsupported generic items and a missing-wallet `unapplied` result.
- Across all 833 unambiguous source boxes and two fixed seeds, chest-local resolution matches the resolver and ends at identical RNG state (unsupported records intentionally retained separately).
- Existing channel damage-cancel tests remain active.

## Validation

- Targeted isolated `ThsLogicTests.tscn`: **20 passed, 0 failed**, `0 SCRIPT ERROR:`, `0 Parse Error:`.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T051/gate`: **exit 0, 37 passed, 0 failed**.
- All retained suite logs scanned: **0 `SCRIPT ERROR:` and 0 `Parse Error:`**.
- `SAVE_VERSION := 8`; `PROTOCOL_VERSION := 8` unchanged.
- `git diff --check`: pass.
- Validator is included in the full 37-check gate and passes.

## Risks / limitations

Application is intentionally partial, not atomic across wallet and card collection: if wallet grant fails, card instances may still be applied and the receipt reports the wallet amount as unapplied. Unsupported entries remain in the emitted source reward and application receipt, but there is no inventory implementation for arbitrary THS item/currency IDs in the authorized write scope. Chest selection code duplicates a small amount of resolver selection behavior because the resolver's current return shape drops unsupported currency information; the exhaustive 833-box/two-seed regression guard is intended to prevent drift. No save fields, save version, or LAN protocol changes were made.

## Files changed

- `sense/maps/world/world_chest.gd`
- `tests/ths_logic_tests.gd`
- `docs/coordination/tasks/T051/report.md`
- `docs/coordination/tasks/T051/result.json`
