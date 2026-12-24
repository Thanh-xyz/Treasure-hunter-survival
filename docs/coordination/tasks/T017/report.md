# T017 — AudioService

## Scope and workflow evidence
- SCOUT: inspected worker contract, system-port skill, coordination rules, GameEvent signals, existing test scene conventions and unified runner. Branch confirmed `worker/logic/base`.
- BRAINSTORM/PLAN: select a local Node service with configurable logical registry, per-channel player gain/mute (never mutate shared Master bus), bounded dispatch records and opt-in event wiring. Missing audio is intentionally silent rather than substituting unlicensed assets.
- HUMAN APPROVAL: T017 implement contract authorizes these five paths and a commit. No autoload, shared gameplay event declarations, data, save or protocol changes.
- IMPLEMENT: class `AudioService`, independent of autoloads; logical event mapping; opt-in GameEvent wiring; real AudioStreamPlayer playback when a configured resource exists; BGM replacement and channel stopping.
- TEST: full gate and focused suite evidence below.
- REVIEW: scope/diff review; no balance values or new save fields; unrelated pre-existing deleted `.import` files and untracked artifacts are left untouched. Coordinator review/integration remains the next stage; no push/PR performed.

## Stable integration contract
- `signal sound_dispatched(event: Dictionary)` fires once per recognized logical dispatch, even if assets are absent or playback is disabled. Unknown IDs are no-ops returning `{}`.
- `register_sound(sound_id: StringName, channel: StringName, path: String = "") -> bool` adds/replaces registry entries. Channels: `bgm`, `sfx`, `ui`. Default paths are empty. Default `bgm` ID uses `bgm`; `button_click` uses `ui`; other default sounds use `sfx`.
- `set_channel_bus(channel, bus)`, `set_channel_volume(channel, volume)`, `set_channel_muted(channel, muted) -> bool`: invalid channels return false. Volume clamps to [0,1]; nonfinite values become zero. Bus is configurable; nonexistent bus resolves to Master. Controls affect existing and future players without changing shared bus state.
- `get_channel_state(channel) -> Dictionary`: copied `{bus, resolved_bus, volume, volume_db, muted}` or `{}`. `volume_to_db(volume: float) -> float` is static; finite floor `SILENCE_DB = -80.0`; zero/muted players are paused for absolute silence. Mute preserves configured volume.
- `play_sound(sound_id, event_id = &"") -> Dictionary`, `dispatch_event(event_id) -> Dictionary`: record `{sound_id, event_id, channel, bus, volume_db, muted, asset_missing, played}`. `played` means a player was started, not proof of audible output (bus/device may be muted). `playback_enabled = false` suppresses new physical players, not existing voices; use `stop_channel(channel)` to stop those.
- `get_dispatch_history() -> Array[Dictionary]` returns defensive copies, capped at `HISTORY_LIMIT = 128`; `clear_dispatch_history()` clears it. Records are ephemeral, never serialized/replicated.
- `EVENT_SOUNDS`: attack→attack, hit→hit, loot_pickup→loot_pickup, chest_open/chest_opened→chest_open, level_up→level_up, upgrade/equipment_upgraded→upgrade, button_click→button_click, boss_spawn/boss_spawned→boss_spawn, death/player_died→death, respawn/player_respawned→respawn.
- `connect_game_events(source: Node)` replaces prior bindings, connects only matching signals, ignores their payloads; `disconnect_game_events()` removes them. Automatically disconnects on tree exit; weak source references tolerate source deletion. No automatic autoload registration or connections. Attack/hit/loot/level/UI callers should explicitly dispatch; do not infer these from unrelated signals.
- Node lifetime owns players; BGM dispatch replaces previous BGM voice; SFX/UI may overlap. Asset streams determine looping. Service accepts AudioStream resources; corrupt resources are outside the missing-file guarantee.

## Validation evidence
- Focused isolated Godot 4.6 suite: `AudioServiceTests: 83 checks, 0 failures`, exit 0. Tests cover every channel, clamping/nonfinite values, mute restoration, custom/missing buses, missing assets with playback enabled, required event mappings, optional hooks with payloads/idempotence/disconnect, bounded/copy-safe history, logical signals, and a generated AudioStreamGenerator resource exercising actual player routing/control/stop without licensed assets.
- Known focused harness warning: `ObjectDB instances leaked at exit` after actual headless audio playback. No assertion failures or resource-in-use errors in final focused run. No audible-output claim.
- `./tools/run_all_tests.sh`: **22 passed, 0 failed**, exit 0 (data validator + 21 Godot scenes including AudioServiceTests). Final rerun recorded in `gate.log`.
- `git diff --check`: exit 0.
- SaveService `SAVE_VERSION := 8` and LanSession `PROTOCOL_VERSION := 8` verified unchanged.

## Remaining integration work
Coordinator registers an autoload under a name that does not collide with `class_name AudioService`, configures licensed resource paths/buses, and opts into event wiring. No production sounds supplied or audible/visual fidelity asserted by this core task.
