# T059 — Guard/Shield and Dig pure action rules

## Stage and authorization

SCOUT → policy selection/PLAN → IMPLEMENT followed by TEST and self-REVIEW.
The supplied implement contract is standing approval for this five-file scope on
`worker/logic/base`; no UI, data, save, networking, or runner changes are included.
Coordinator review/integration remains the next workflow stage, not a claimed PR.

## Inspected evidence

- `.opencode/worker-contract.md`, role instructions, system-port skill and multi-worker guide.
- `ths_world_progression_service.gd`, `ths_world_schedule_service.gd`,
  `ths_encounter_drop_bridge.gd` inspected before implementation.
- `data/world/overworld.json`, `data/world/dig_tiles.json`, encounter bridge tests,
  and the strict unified runner.

## Implementation and stable contracts

New class `ThsGuardDigActionService` in
`sense/systems/combat/ths_guard_dig_action_service.gd` extends `RefCounted`.
All APIs are static. No signals, scene dependencies, global RNG changes,
clock reads, persistence, reward grants, damage application, or LAN writes.
`SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` are untouched.

- `create_guard_state()` returns the exact requested initial guard dictionary.
- `activate_guard(state, duration_sec=5.0, cooldown_sec=12.0)` returns next state;
  active or cooling-down states reject. Positive finite guard duration must also
  fit the schedule formatter's signed integer seconds. Cooldown may be zero.
- `tick_guard(state, delta_sec)` counts duration and cooldown **concurrently from
  activation**, clamps at zero, deactivates at zero, and formats ceiling seconds
  with `ThsWorldScheduleService.format_hms` (remaining guard time, not cooldown).
- `create_dig_state()` returns the exact requested initial dig dictionary.
- `start_dig(state, zone_id, duration_sec=2.5)` validates through the world service,
  accepts its canonical/legacy aliases, stores canonical IDs, rejects active
  reentry and invalid durations, resets prior completion/interruption metadata.
- `tick_dig(state, delta_sec, rng_seed=1)` clamps elapsed to duration, completes
  once, attaches `dig_metadata`; subsequent idle/completed ticks are no-ops.
- `interrupt_dig(state, reason="damaged")` stops active channeling, retains elapsed
  and zone context, records `interrupt_reason`, never completes. Idle/completed
  interruption is a no-op. Restart requires `start_dig`.

Transition results ARE the detached next-state dictionary, with `ok: bool` and
optional `error: String` (not a `{state: ...}` envelope). Errors preserve the
input's gameplay fields in a deep copy. Valid later transitions clear stale errors.
Error codes: `invalid_state`, `invalid_duration`, `already_active`, `on_cooldown`,
`invalid_delta`, `unknown_zone`, `already_channeling`.

Guard outputs and started dig states carry
`policy_source: "local_provisional_default"`. These timings, concurrent cooldown,
reentry and interruption policies are LOCAL, not published THS values.

`dig_metadata` contains `zone_id`, `rng_seed`,
`source_status: "provisional_overworld"`, `source`, `slice_source`,
`tile_candidates: [{tile_id, definition, loot_table}]`, `stone_chance`,
`stone_tiers`, `stone_pool`, and empty `grants`. Candidates/loot tables and stone
metadata come directly from world-service getters. Village is a valid zone but
has no dig candidates or stone chance (`null`), not an invented reward.
Seed is retained as deterministic caller context; there is intentionally **no
random roll**: no tile/location input exists to authorize a particular outcome.
HUD/controller must not treat completion metadata as inventory entitlement.

## Validation

- Targeted isolated Godot 4.6 run: **98 checks, 0 failures**, process exit 0;
  `/tmp/opencode/T059-target/target.log`; no script/parse errors.
- `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T059-tests`: exit 0,
  **39 passed, 0 failed**. Full log scan: **0 `SCRIPT ERROR:`, 0 `Parse Error:`**.
- `git diff --check`: exit 0, no whitespace errors.
- Existing full-suite diagnostics (not suppressed): ObjectDB leaks / four
  resources still in use; missing HUD fallback; corrupt-save backup and invalid
  snapshot warnings; duplicate/ambiguous/unknown catalog and box discriminator
  fixtures; invalid catalog root/row/parallel-season fixtures; malformed JSON
  fixtures; missing shop item; Dictionary insertion into TypedArray[String]
  (`push_back` validation) fixture errors. These are not script/parse errors,
  and the strict runner passed all suites. Targeted suite has none of them.

## Self-review and remaining integration work

Deep copies cover nested success, rejection and completed no-op paths. Tests
exercise defaults, aliases/all zones, exact/overshoot completion, split ticks,
cooldown boundaries, interrupts/restarts, nonfinite/negative times, malformed
states, source metadata equality, deterministic replay and global RNG isolation.
No change outside the five authorized paths will be staged. Pre-existing deleted
`.import` files and unrelated untracked files are left untouched.

Coordinator must register this suite alongside T056/T057/T058 suites later;
the authorized scope explicitly forbids editing `tools/run_all_tests.sh`.
UI/player and LAN host wiring remain sibling work, not part of this pure service.
