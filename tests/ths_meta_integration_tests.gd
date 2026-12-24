extends Node
## Independent same-runtime integration checks. Wallets/IDs below are synthetic
## fixtures, not new balance data. No sockets, persistence, rewards or clock reads.
const Content = preload("res://sense/globals/ths_content_database.gd")
const Viking = preload("res://sense/systems/viking/ths_viking_service.gd")
const Clan = preload("res://sense/systems/clan/ths_clan_service.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_service.gd")
const Arena = preload("res://sense/systems/arena/ths_arena_service.gd")
const Events = preload("res://sense/systems/events/ths_events_vip_service.gd")
const Catalog = preload("res://sense/systems/collections/ths_collections_artifacts_service.gd")
const Save = preload("res://sense/globals/save_service.gd")
const Lan = preload("res://sense/network/lan_session.gd")
const Drops = preload("res://sense/systems/combat/ths_combat_drop_service.gd")
const Companions = preload("res://sense/systems/companions/ths_companions_service.gd")
const Economy = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const Gear = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const World = preload("res://sense/systems/world/ths_world_progression_service.gd")
const Crafting = preload("res://sense/systems/crafting/ths_crafting_upgrade_service.gd")
const Status = preload("res://sense/systems/combat/ths_status_combat_rules_service.gd")
const Authority = preload("res://sense/systems/lan/ths_lan_meta_authority.gd")
const Audio = preload("res://sense/globals/audio_service.gd")
const Progression = preload("res://sense/systems/progression/ths_leaderboards_progression_service.gd")
const MetaRuntime = preload("res://sense/systems/runtime/ths_meta_runtime_controller.gd")
const SpriteCatalog = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const Appearance = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const GearTransaction = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
const Encounter = preload("res://sense/systems/combat/ths_encounter_drop_bridge.gd")
const GuardDig = preload("res://sense/systems/combat/ths_guard_dig_action_service.gd")
const Envelope = preload("res://sense/systems/lan/ths_lan_sync_envelope_service.gd")
const SessionBridge = preload("res://sense/systems/lan/ths_lan_host_session_bridge.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const AppearanceBridge = preload("res://sense/systems/player/ths_player_appearance_bridge.gd")
const StatsBridge = preload("res://sense/systems/player/ths_player_stats_bridge.gd")
const AudioBridge = preload("res://sense/systems/audio/ths_audio_event_bridge.gd")
const ZoneBridge = preload("res://sense/systems/world/ths_overworld_zone_bridge.gd")
const VikingBridge = preload("res://sense/systems/viking/ths_viking_shop_bridge.gd")
const WarBridge = preload("res://sense/systems/final_war/ths_final_war_presentation_bridge.gd")
const CollectionsBridge = preload("res://sense/systems/collections/ths_collections_artifacts_bridge.gd")
var assertions := 0
var failures := 0
var mutation_cases := 0
var group := ""

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	var groups := [_coexistence, _registration, _schedules, _catalogs, _immutability, _reducers,
		_merged_catalogs, _merged_immutability, _authority_roles, _audio_contract,
		_t049_gear_sprites, _t049_runtime_end_to_end,
		_t060_gear_presentation, _t060_encounter_rules, _t060_facade_signal,
		_t068_guard_world, _t068_envelope_runtime, _t068_session_flow,
		_t074_appearance_lan, _t078_stats_runtime, _t078_audio_runtime, _t081_live_session_chain,
		_t087_zone_viking, _t087_two_peer_arena, _t090_final_war, _t093_collections]
	for i in groups.size():
		group = "M%02d" % (i + 1)
		var before := failures
		check(groups[i].call() == true, "group reached end without script errors")
		print("%s %s" % [group, "PASS" if failures == before else "FAILED"])
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 contracts survive all 15 services")
	print("Meta integration: %d groups, %d mutation cases, %d assertions, %d failures" % [groups.size(), mutation_cases, assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: %s %s" % [group, label])

## Canonicalize only the complete API result. No recursive serialization.
func _t068_json(value: Dictionary) -> Dictionary:
	var parsed: Dictionary = JSON.parse_string(JSON.stringify(value, "", true, true))
	# Normalize JSON int/float representation once at the root.
	check(JSON.stringify(parsed, "", true, true) == JSON.stringify(JSON.parse_string(JSON.stringify(value)), "", true, true), "T068 root JSON fidelity")
	return value

func _t068_guard_world() -> bool:
	var active := GuardDig.activate_guard(GuardDig.create_guard_state())
	check(active.policy_source == "local_provisional_default", "guard timing remains explicitly local")
	check(active.formatted_timer == Schedule.format_hms(int(ceil(active.remaining_sec))), "guard timer uses schedule formatter")
	var runtime := MetaRuntime.new()
	check(runtime.dispatch_command({"type": "activate_guard"}).ok, "runtime accepts guard activation")
	active.erase("ok")
	check(runtime.export_snapshot().guard == MetaRuntime._numbers(active), "runtime delegates exact guard transition")
	for zone: String in World.list_zones():
		var started := GuardDig.start_dig(GuardDig.create_dig_state(), zone)
		var completed := GuardDig.tick_dig(started, started.duration_sec, 68)
		var metadata: Dictionary = _t068_json(completed).dig_metadata
		check(metadata.zone_id == World.get_death_penalty(zone).zone_id, "dig/world canonical zone")
		check(metadata.grants.is_empty() and metadata.source_status == "provisional_overworld", "metadata is never loot settlement")
		for candidate: Dictionary in metadata.tile_candidates:
			check(candidate.definition == World.get_dig_tile(candidate.tile_id), "dig tile source parity")
			check(candidate.loot_table == World.get_loot_table(candidate.definition.get("loot", "")), "dig loot-table source parity")
		_isolated(GuardDig.tick_dig.bind(started, started.duration_sec, 68))
	return true

func _t068_envelope_runtime() -> bool:
	var runtime := MetaRuntime.new()
	check(runtime.dispatch_command({"type": "activate_guard"}).ok, "seed runtime guard")
	var state := runtime.export_snapshot()
	var packet := _t068_json(Envelope.pack_snapshot_envelope(state, 0))
	check(packet.ok, "runtime snapshot fits envelope")
	var decoded := _t068_json(Envelope.unpack_snapshot_envelope(packet.wire_json))
	var replica := MetaRuntime.new()
	check(decoded.ok and replica.import_snapshot(decoded.snapshot).ok, "decoded snapshot imports into independent runtime")
	check(replica.export_snapshot() == state, "runtime/envelope full facts equality")
	_poison(decoded)
	check(runtime.export_snapshot() == state and replica.export_snapshot() == state, "decoded mutation detached from both runtimes")
	var command := {"type": "tick_guard", "delta_sec": 0.5}
	var intent := _t068_json(Envelope.pack_intent_envelope(command, 0, 2))
	var unpacked := _t068_json(Envelope.unpack_intent_envelope(intent.wire_json, 2))
	check(runtime.dispatch_command(unpacked.intent).ok, "decoded command dispatches")
	var expected := GuardDig.tick_guard(state.guard, 0.5)
	expected.erase("ok")
	check(runtime.export_snapshot().guard == expected, "wire command and pure guard agree")
	return true

func _t068_session_flow() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var host := SessionBridge.create_host()
	var client := SessionBridge.create_client(2)
	var sibling := SessionBridge.create_client(3)
	var commands := [{"type": "activate_guard"}, {"type": "tick_guard", "delta_sec": 1.0},
		{"type": "start_dig", "zone_id": "greenwood"},
		{"type": "tick_dig", "delta_sec": 0.5},
		{"type": "tick_dig", "delta_sec": 10.0, "rng_seed": 71}]
	var revision := 0
	for command: Dictionary in commands:
		var wire := _t068_json(client.build_intent_wire(command))
		var reply := _t068_json(host.receive_client_intent_wire(2, wire.wire_json))
		revision += 1
		check(reply.ok and reply.revision == revision, "session commits exactly one revision: " + str(reply))
		if not reply.ok or not reply.get("broadcast", {}).has("wire_json"): return false
		for peer in [client, sibling]:
			check(peer.receive_host_snapshot_wire(reply.broadcast.wire_json).ok, "both replicas apply broadcast")
			check(peer.get_summary().meta_summary == host.get_summary().meta_summary, "all facts converge")
			check(peer.get_summary().meta_summary.dig == host.get_summary().meta_summary.dig, "dig facts replicate at every transition")
			check(peer.get_summary().meta_summary.guard == host.get_summary().meta_summary.guard, "guard facts replicate at every transition")
			var summary: Dictionary = peer.get_summary()
			check(peer.receive_host_snapshot_wire(reply.broadcast.wire_json).reason == "stale_seq", "snapshot replay rejected")
			check(peer.get_summary() == summary, "snapshot replay atomic")
		var summary := host.get_summary()
		check(host.receive_client_intent_wire(2, wire.wire_json).reason == "stale_seq", "intent replay rejected")
		check(host.get_summary() == summary, "intent replay atomic")
		_poison(reply)
		_poison(command)
		check(host.get_summary() == summary, "returned broadcast and caller command detached")
	check(client.get_summary().meta_summary.dig.completed, "completed dig broadcasts successfully")
	check(client.get_summary().meta_summary.dig.dig_metadata.grants.is_empty(), "replication does not invent dig rewards")
	# Exercise the public LanSession facade as well as the pure host bridge.
	var lan_host := Lan.new()
	var lan_client := Lan.new()
	lan_host.init_meta_bridge_for_role("host")
	var client_bridge := lan_client.init_meta_bridge_for_role("client", 2)
	for command: Dictionary in [{"type": "start_dig", "zone_id": "greenwood"},
		{"type": "tick_dig", "delta_sec": 0.5}, {"type": "activate_guard"},
		{"type": "tick_dig", "delta_sec": 10.0, "rng_seed": 71}]:
		var wire: Dictionary = client_bridge.build_intent_wire(command)
		check(wire.ok, "LanSession intent packs")
		if not wire.ok: break
		var reply := lan_host.handle_meta_intent_wire(2, wire.wire_json)
		check(reply.ok and reply.get("broadcast", {}).get("ok", false), "LanSession commits and broadcasts dig/guard")
		if not reply.ok: break
		check(lan_client.handle_meta_snapshot_wire(reply.broadcast.wire_json).ok, "LanSession client applies dig/guard")
		var facts: Dictionary = lan_host.get_meta_bridge_summary().meta_summary
		var replica: Dictionary = lan_client.get_meta_bridge_summary().meta_summary
		check(replica == facts and replica.dig == facts.dig and replica.guard == facts.guard, "LanSession full dig/guard state equality")
	lan_host.free()
	lan_client.free()
	check(client.get_summary().role == "client", "replicated host facts never promote bridge role")
	_isolated(host.get_summary)
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(JSON.stringify(before, "", true) == JSON.stringify(after, "", true), "entire session remains outside v8 save")
	return true

func _t060_gear_presentation() -> bool:
	# Synthetic rolled instances; catalog supplies identity/type/presentation only.
	var old := {"id": 1, "rolled_stats": {"0": 10, "1": 3}}
	var card := {"id": 2, "rolled_stats": {"0": 15, "5": 2}}
	var loadout := {"hair": old}
	var before := loadout.duplicate(true)
	var result := GearTransaction.equip_card(loadout, card)
	check(result.ok and result.slot == "hair", "gear equip succeeds using catalog slot")
	check(result.stats_after == GearTransaction.compute_loadout_stats(result.loadout), "equipped loadout matches computed total")
	check(result.stat_deltas == GearTransaction.compare_cards(old, card), "comparison and transaction deltas agree")
	check(result.stat_deltas.stats == {0: 5, 1: -3, 5: 2}, "added/removed/changed stat deltas exact")
	var source := Gear.get_card(result.equipped_card.id)
	var view := SpriteCatalog.get_card_presentation(source)
	check(view.id == result.equipped_card.id and not view.display_name.strip_edges().is_empty(), "equipped identity resolves clean name")
	check(view.equipment_label == SpriteCatalog.get_equipment_type_label(source.equipment_type), "equipment label matches catalog slot type")
	check(not view.icon_path.is_empty() and FileAccess.file_exists(view.icon_path), "equipped card resolves verified icon or explicit fallback")
	check(loadout == before and Gear.get_card(card.id) == source, "equip and presentation do not mutate caller/catalog")
	var removal := GearTransaction.unequip_slot(result.loadout, result.slot)
	check(removal.ok and removal.stats_after.stats.is_empty(), "unequip removes transient totals")
	return true

func _t060_encounter_rules() -> bool:
	for zone: String in ["town", "greenwood", "cinderwaste", "frostvale"]:
		var penalty := World.get_death_penalty(zone)
		var context := Encounter.resolve_encounter_context(zone, "slime_king", 0.3)
		check(context.zone.zone_id == penalty.zone_id, "encounter uses world canonical zone " + zone)
		check(context.danger_zone == World.is_danger_zone(zone) and context.pvp_enabled == penalty.pk_enabled, "encounter/world danger and PvP parity " + zone)
		check(context.boss_phase == Status.resolve_boss_phase("slime_king", 0.3), "encounter/status legacy phase boundary parity")
		check(context.source_status.boss_phase == "legacy_provisional", "legacy phase provenance retained")
		var death := Encounter.resolve_player_death_outcome(context.zone.zone_id, 1000, 3)
		check(death.ok and death.penalty == penalty, "death outcome reuses full world penalty")
		check(death.gold_dropped == 1000 * penalty.gold_drop_rate and death.gold_remaining + death.gold_dropped == 1000, "death conserves exact synthetic wallet")
		check(death.item_drop_count == penalty.item_drop_count and death.includes_ingredients == penalty.includes_ingredients, "death item rules match world")
		check(death.selected_item_slots == null, "death never invents item selection")
	var boss := Encounter.resolve_encounter_context("snow", "Red Trex", 0.3)
	check(boss.entity.boss_definition == Status.get_boss_definition(121), "THS boss definition joined without legacy substitution")
	check(boss.boss_phase == null and boss.source_status.boss_phase == "unpublished_on_wiki", "THS phases remain unpublished")
	check(Encounter.resolve_encounter_drops("Red Trex").grants.is_empty(), "encounter candidates grant no rewards")
	check(not Encounter.resolve_player_death_outcome("unknown", 1000).ok, "unknown zone cannot settle death")
	return true

func _t060_facade_signal() -> bool:
	GameState.reset_meta_runtime_controller("offline")
	var profile := GameState.to_dict().duplicate(true)
	var snapshot := SaveService.build_snapshot()
	snapshot.erase("saved_at")
	var received: Array = []
	var callback := func(summary: Dictionary) -> void:
		received.append(summary.duplicate(true))
		_poison(summary)
	GameState.meta_runtime_updated.connect(callback)
	var command := {"type": "equip_appearance", "slots": {"hair": Appearance.get_skins_by_section("hair")[0].id}}
	var result := GameState.dispatch_meta_command(command)
	check(result.ok and result.revision == 1, "facade dispatch commits one revision")
	check(received.size() == 1 and received[0] == GameState.get_meta_runtime_summary(), "one current summary signal; listener mutation isolated")
	check(GameState.get_meta_runtime_summary().active_loadout == MetaRuntime._numbers(command.slots), "facade orchestrates appearance service with normalized catalog IDs")
	check(GameState.dispatch_meta_command(command).reason == "unchanged" and received.size() == 1, "facade noop signal silent")
	var before := GameState.get_meta_runtime_summary()
	check(not GameState.dispatch_meta_command({"type": "unknown"}).ok, "facade rejects invalid command")
	check(GameState.get_meta_runtime_summary() == before and received.size() == 1, "rejection preserves revision and signals")
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(JSON.stringify(after, "", true) == JSON.stringify(snapshot, "", true), "facade/signal leave complete v8 snapshot invariant")
	check(GameState.to_dict() == profile and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "facade leaves persisted profile and v8 contracts invariant")
	GameState.meta_runtime_updated.disconnect(callback)
	GameState.reset_meta_runtime_controller("offline")
	return true

## Complete facade -> wire -> replica -> presentation flow, without sockets.
func _t074_appearance_lan() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var profile := GameState.to_dict().duplicate(true)
	GameState.reset_meta_runtime_controller("offline")
	var command := {"type": "equip_appearance", "slots": {"hair": Appearance.get_skins_by_section("hair")[0].id}}
	check(GameState.dispatch_meta_command(command).ok, "T074 GameState equips source hair")
	var summary := GameState.get_meta_runtime_summary()
	var plan := AppearanceBridge.build_render_plan_from_runtime_summary(summary)
	check(plan == AppearanceBridge.build_render_plan(summary.active_loadout), "T074 render plan delegates exact appearance")
	check(plan.visibility.hair_visible and AppearanceBridge.verify_plan_textures(plan).checked > 0 and AppearanceBridge.verify_plan_textures(plan).ok, "T074 equipped textures exist")
	var parsed: Dictionary = JSON.parse_string(JSON.stringify(summary))
	var rebuilt := AppearanceBridge.build_render_plan_from_runtime_summary(parsed)
	# JSON normalizes catalog integers to floats; compare once at each root.
	var canonical_plan := JSON.stringify(JSON.parse_string(JSON.stringify(plan)), "", true)
	check(JSON.stringify(JSON.parse_string(JSON.stringify(rebuilt)), "", true) == canonical_plan, "T074 summary JSON preserves render semantics")
	var parsed_plan: Dictionary = JSON.parse_string(JSON.stringify(plan))
	check(JSON.stringify(parsed_plan, "", true) == canonical_plan and AppearanceBridge.verify_plan_textures(parsed_plan).ok, "T074 plan JSON remains texture-verifiable")
	var host := Lan.new()
	var client := Lan.new()
	check(host.get_meta_session_bridge() == null and client.get_meta_bridge_summary().is_empty(), "T074 opt-in starts disabled")
	var hb := host.init_meta_bridge_for_role("host")
	var cb := client.init_meta_bridge_for_role("client", 2)
	check(client.handle_meta_snapshot_wire(hb.build_snapshot_broadcast().wire_json).ok, "T074 initial host snapshot")
	var wire: Dictionary = cb.build_intent_wire(command)
	var reply := host.handle_meta_intent_wire(2, wire.wire_json)
	check(reply.ok and reply.revision == 1, "T074 LanSession equips appearance at revision one")
	if reply.ok and reply.get("broadcast", {}).has("wire_json"):
		check(client.handle_meta_snapshot_wire(reply.broadcast.wire_json).ok, "T074 client imports appearance")
		var replica: Dictionary = client.get_meta_bridge_summary().meta_summary
		check(replica == host.get_meta_bridge_summary().meta_summary, "T074 two-node facts equal")
		check(AppearanceBridge.build_render_plan_from_runtime_summary(replica) == plan, "T074 replicated appearance matches offline facade plan")
		check(client.handle_meta_snapshot_wire(reply.broadcast.wire_json).reason == "stale_seq", "T074 snapshot replay rejected")
		_poison(replica)
		_poison(reply)
		check(AppearanceBridge.build_render_plan_from_runtime_summary(client.get_meta_bridge_summary().meta_summary) == plan, "T074 output mutation cannot poison replica")
	else:
		check(false, "T074 committed appearance must broadcast")
	check(host.handle_meta_intent_wire(2, wire.wire_json).reason == "stale_seq", "T074 intent replay rejected")
	for node in [host, client]:
		check(node.mode == Lan.Mode.OFFLINE and node.accepted_peers.is_empty() and not node.is_active(), "T074 legacy transport untouched")
		node.reset_meta_session_bridge()
		check(node.get_meta_session_bridge() == null, "T074 explicit reset disables")
		node.free()
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(JSON.stringify(before, "", true) == JSON.stringify(after, "", true) and GameState.to_dict() == profile, "T074 full v8 save/profile invariant")
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T074 save/protocol remain v8")
	GameState.reset_meta_runtime_controller("offline")
	return true

## Root-only JSON normalization: fixed passes, O(N) in the complete payload.
func _t078_json(value: Variant) -> String:
	return JSON.stringify(JSON.parse_string(JSON.stringify(value)), "", true)

func _t078_detached(query: Callable, inputs: Array) -> Variant:
	var before := _t078_json(inputs)
	var value: Variant = query.call()
	var parsed: Variant = JSON.parse_string(JSON.stringify(value))
	check(_t078_json(value) == _t078_json(parsed), "T078 complete result JSON round-trip")
	var expected: Variant = value.duplicate(true)
	_t078_poison(value)
	mutation_cases += 1
	check(_t078_json(inputs) == before, "T078 output mutation preserves nested inputs")
	check(_t078_json(query.call()) == _t078_json(expected), "T078 fresh output isolated")
	return expected

func _t078_poison(value: Variant) -> void:
	# Clear typed arrays without inserting an incompatible element.
	if value is Dictionary:
		for child: Variant in value.values(): _t078_poison(child)
		value.clear()
		value["t078_mutation"] = true
	elif value is Array:
		for child: Variant in value: _t078_poison(child)
		value.clear()

func _t078_stats_runtime() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var runtime := MetaRuntime.new()
	# Catalog identity with explicit test-only rolls; no inferred companion rolls.
	check(runtime.dispatch_command({"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20, "1": 3, "9": 1.5}}}).ok, "T078 runtime gear equipped")
	check(runtime.dispatch_command({"type": "equip_companions", "mount_id": 43, "pet_id": 38}).ok, "T078 runtime companions equipped")
	check(runtime.dispatch_command({"type": "activate_guard", "duration_sec": 5, "cooldown_sec": 10}).ok, "T078 runtime guard active")
	var state := runtime.export_snapshot()
	var summary := runtime.get_state_summary()
	var base := {"max_hp": 100, "hp": 60, "atk": 10, "speed": 2.5}
	var bundle: Dictionary = _t078_detached(StatsBridge.compute_effective_stats.bind(base, summary), [base, summary])
	check(bundle.effective_stats.max_hp == 120 and bundle.effective_stats.hp == 60 and bundle.effective_stats.atk == 13 and bundle.effective_stats.speed == 4, "T078 runtime gear maps exact canonical units without healing")
	check(bundle.shield_timer == summary.guard.formatted_timer and bundle.power_formula_status == "unpublished_on_wiki", "T078 guard timer and unpublished power preserved")
	for key: String in StatsBridge.STAT_KEYS:
		check(bundle.companion_bonus[key] == 0, "T078 published companion values, not bounds: " + key)
	var parsed_summary: Dictionary = JSON.parse_string(JSON.stringify(summary))
	check(_t078_json(StatsBridge.compute_effective_stats(base, parsed_summary)) == _t078_json(bundle), "T078 summary JSON preserves effective stats semantics")
	var rows: Array = _t078_detached(StatsBridge.format_hud_stat_rows.bind(bundle), [bundle])
	var parsed_bundle: Dictionary = JSON.parse_string(JSON.stringify(bundle))
	var rebuilt := StatsBridge.format_hud_stat_rows(parsed_bundle)
	check(rebuilt.size() == rows.size(), "T078 JSON bundle retains HUD row count")
	# JSON int -> float can change str(number) display (13 vs 13.0). This is
	# intentional engine formatting, not a unit/value change or rounding rule.
	for index in rows.size():
		check(rebuilt[index].key == rows[index].key and rebuilt[index].label == rows[index].label and rebuilt[index].value == rows[index].value, "T078 bundle JSON preserves HUD row semantics")
		var expected_text := str(rebuilt[index].value)
		if index == 0:
			check(rebuilt[index].max_value == rows[index].max_value, "T078 JSON HP capacity unchanged")
			expected_text += "/" + str(rebuilt[index].max_value)
		check(rebuilt[index].text == expected_text, "T078 JSON HUD uses engine numeric formatting")
	check(rows.size() == 8 and rows[0].text == "60/120" and rows[1].value == 13 and rows[7].text == "00:00:05", "T078 live runtime feeds eight HUD rows")
	var captured := _t078_json([bundle, rows])
	_t078_poison(summary)
	_t078_poison(base)
	check(_t078_json([bundle, rows]) == captured and runtime.export_snapshot() == state, "T078 input mutation isolated from captured presentation and runtime")
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before) and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T078 stats entire v8 snapshot invariant")
	return true

func _t078_audio_runtime() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var runtime := MetaRuntime.new()
	var audio := Audio.new()
	audio.playback_enabled = false
	var commands := [{"type": "start_dig", "zone_id": "greenwood", "duration_sec": 2.0},
		{"type": "tick_dig", "delta_sec": 1.0}, {"type": "tick_dig", "delta_sec": 1.0},
		{"type": "tick_dig", "delta_sec": 1.0}, {"type": "unknown"}]
	var expected := ["attack", "", "loot_pickup", "", ""]
	for index in commands.size():
		var command: Dictionary = commands[index]
		var reply := runtime.dispatch_command(command)
		if command.type == "tick_dig":
			if index == 2:
				check(AudioBridge.resolve_cue_for_command(command, reply).reason == "completion_context_required", "T078 raw reply cannot imply dig completion")
			reply.dig = runtime.get_state_summary().dig
		var state := runtime.export_snapshot()
		var cue: Dictionary = _t078_detached(AudioBridge.resolve_cue_for_command.bind(command, reply), [command, reply])
		check(cue.cue_id == expected[index] and cue.should_play == (expected[index] != ""), "T078 real dig transition cue/silence")
		var parsed_cue: Dictionary = JSON.parse_string(JSON.stringify(cue))
		var dispatched: Dictionary = _t078_detached(AudioBridge.dispatch_sfx.bind(audio, parsed_cue), [parsed_cue])
		check(dispatched.dispatched == cue.should_play, "T078 JSON resolution logical dispatch")
		check(runtime.export_snapshot() == state, "T078 audio never mutates runtime or revision")
	var receipt := {"applied": {"gold": 1, "items": []}, "unapplied": [{"diamonds": 99}]}
	var chest: Dictionary = _t078_detached(AudioBridge.resolve_cue_for_chest_receipt.bind(receipt), [receipt])
	check(chest.cue_id == "chest_open", "T078 applied receipt resolves chest cue")
	var event: Dictionary = _t078_detached(AudioBridge.dispatch_sfx_for_event.bind(audio, "chest_opened"), ["chest_opened"])
	check(event.dispatched and event.cue_id == chest.cue_id, "T078 established chest event and receipt agree")
	var history := audio.get_dispatch_history()
	check(history.size() == 6, "T078 two audible transitions plus chest, each probed twice")
	check(history[0].sound_id == &"attack" and history[2].sound_id == &"loot_pickup" and history[4].sound_id == &"chest_open", "T078 exact logical dispatch sequence")
	for record: Dictionary in history: check(not record.played, "T078 no playback required")
	var silent := AudioBridge.resolve_cue_for_chest_receipt({"unapplied": [{"gold": 99}]})
	check(not AudioBridge.dispatch_sfx(audio, silent).dispatched, "T078 unapplied receipt silent")
	check(not AudioBridge.dispatch_sfx_for_event(audio, "unknown").dispatched and audio.get_dispatch_history() == history, "T078 unsupported event adds no history")
	_t078_poison(event)
	_t078_poison(chest)
	_t078_poison(receipt)
	check(audio.get_dispatch_history() == history, "T078 bridge outputs/receipt detached from dispatch history")
	audio.free()
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before) and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T078 audio entire v8 snapshot invariant")
	return true

## Real facade/autoload chain: no manual audio bridge dispatch and no stub summary.
func _t081_live_session_chain() -> bool:
	var audio := get_node_or_null("/root/ThsAudioService") as AudioService
	check(audio != null, "T081 live audio autoload exists")
	if audio == null: return false
	var playback := audio.playback_enabled
	audio.playback_enabled = false
	audio.clear_dispatch_history()
	GameState.reset_meta_runtime_controller("offline")
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var profile := GameState.to_dict().duplicate(true)
	var summaries: Array = []
	var sounds: Array = []
	var on_summary := func(summary: Dictionary) -> void: summaries.append(summary.duplicate(true))
	var on_sound := func(record: Dictionary) -> void: sounds.append(record.duplicate(true))
	GameState.meta_runtime_updated.connect(on_summary)
	audio.sound_dispatched.connect(on_sound)
	# Catalog identity, test-only rolls/timings; not new gameplay balance.
	var hair_id: Variant = Appearance.get_skins_by_section("hair")[0].id
	var commands := [
		{"type": "equip_gear_card", "card": {"id": 1, "rolled_stats": {"0": 20, "1": 3, "9": 1.5}}},
		{"type": "equip_appearance", "slots": {"hair": hair_id}},
		{"type": "activate_guard", "duration_sec": 5, "cooldown_sec": 10},
		{"type": "start_dig", "zone_id": "greenwood", "duration_sec": 2.0},
		{"type": "tick_dig", "delta_sec": 1.0},
		{"type": "tick_dig", "delta_sec": 1.0, "rng_seed": 81}]
	var expected_cues := [&"upgrade", &"upgrade", &"upgrade", &"attack", &"loot_pickup"]
	var base := {"max_hp": 100, "hp": 60, "atk": 10, "speed": 2.5}
	for index in commands.size():
		var reply := GameState.dispatch_meta_command(commands[index])
		var summary := GameState.get_meta_runtime_summary()
		check(reply.ok and reply.reason == "applied" and reply.revision == index + 1, "T081 command commits once: " + commands[index].type)
		check(summaries.size() == index + 1 and summaries.back() == summary, "T081 live signal carries current facts")
		var stats := StatsBridge.compute_effective_stats(base, summary)
		check(stats.effective_stats.max_hp == 120 and stats.effective_stats.hp == 60 and stats.effective_stats.atk == 13 and stats.effective_stats.speed == 4, "T081 live gear feeds exact stats without healing")
		check(stats.shield_timer == summary.guard.formatted_timer and stats.power_formula_status == "unpublished_on_wiki", "T081 guard presentation/provenance preserved")
		if index >= 1:
			var plan := AppearanceBridge.build_render_plan_from_runtime_summary(summary)
			check(summary.active_loadout.hair == hair_id and plan == AppearanceBridge.build_render_plan(summary.active_loadout) and plan.visibility.hair_visible, "T081 live appearance feeds render plan")
			var verified := AppearanceBridge.verify_plan_textures(plan)
			check(verified.ok and verified.checked > 0, "T081 render plan textures verified")
		var expected_count := index + 1 if index < 4 else (4 if index == 4 else 5)
		var history := audio.get_dispatch_history()
		check(history.size() == expected_count and sounds == history, "T081 facade alone dispatches exact cues; partial dig silent")
		for sound_index in history.size():
			check(history[sound_index].sound_id == expected_cues[sound_index] and not history[sound_index].played, "T081 ordered logical SFX without playback")
		var after := SaveService.build_snapshot()
		after.erase("saved_at")
		check(_t078_json(after) == _t078_json(before) and GameState.to_dict() == profile and Save.SAVE_VERSION == 8 and after.version == 8, "T081 every transition leaves complete v8 save/profile invariant")
	var completed := GameState.get_meta_runtime_summary()
	check(completed.dig.completed and not completed.dig.channeling and completed.dig.dig_metadata.grants.is_empty(), "T081 dig completes without fabricated settlement")
	for command: Dictionary in [commands[1], commands.back(), {"type": "unknown"}]:
		var reply := GameState.dispatch_meta_command(command)
		check(not reply.ok or reply.reason == "unchanged", "T081 repeat/rejection is not applied")
		check(GameState.get_meta_runtime_summary() == completed and summaries.size() == 6 and sounds.size() == 5, "T081 repeat/rejection leaves facts, revision and SFX unchanged")
	GameState.meta_runtime_updated.disconnect(on_summary)
	audio.sound_dispatched.disconnect(on_sound)
	audio.clear_dispatch_history()
	audio.playback_enabled = playback
	GameState.reset_meta_runtime_controller("offline")
	return true

func _t087_zone_viking() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var previous := "village"
	for ring: Array in World.get_overworld().rings:
		var x := int(ring[1])
		var zone: Dictionary = _t078_detached(ZoneBridge.resolve_zone_at_tile.bind(x, 0), [x, 0])
		var transition: Dictionary = _t078_detached(ZoneBridge.evaluate_zone_transition.bind(previous, x, 0), [previous, x, 0])
		check(zone.zone_id == ring[0] and zone.death_penalty == World.get_death_penalty(zone.zone_id), "T087 zone joins exact progression penalty")
		check(transition.current_zone == zone and transition.to_zone == zone.zone_id and transition.entering_danger == zone.danger_zone, "T087 successive rings preserve danger transition")
		previous = zone.zone_id
	var safe := ZoneBridge.evaluate_zone_transition(previous, 0, 0)
	check(safe.entering_safe and safe.to_zone == "village", "T087 danger to village safety banner")
	var overview: Dictionary = _t078_detached(VikingBridge.get_viking_overview, [])
	var cards: Array = _t078_detached(VikingBridge.get_viking_presentation_cards, [])
	var icons: Dictionary = _t078_detached(VikingBridge.verify_viking_icons, [])
	check(overview.location == Viking.get_rules().location and overview.levels == Viking.get_rules().viking_levels, "T087 Viking overview exact service rules")
	check(overview.entity_count == Viking.get_entities().size() and cards.size() == overview.entity_count + 1, "T087 every Viking entity has a presentation card")
	check(overview.unlock_requirements == null and overview.summon_scroll_cost == null and overview.price_status == "unpublished_on_wiki", "T087 no fabricated Viking access/prices")
	check(icons.ok and icons.total == cards.size() and icons.missing.is_empty(), "T087 Viking icons all verified")
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before), "T087 bridge integration leaves complete v8 save invariant")
	return true

## In-process authenticated delivery, not sockets. Client sends start through the
## public LanSession facade; settlement uses the public host bridge dispatch.
func _t087_two_peer_arena() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var host := Lan.new()
	var client := Lan.new()
	var hb := host.init_meta_bridge_for_role("host")
	var cb := client.init_meta_bridge_for_role("client", 2)
	var signals: Array = []
	client.meta_snapshot_synced.connect(func(summary: Dictionary) -> void: signals.append(summary.duplicate(true)))
	var initial: Dictionary = hb.build_snapshot_broadcast()
	check(client.handle_meta_snapshot_wire(initial.wire_json).ok, "T087 initial host snapshot imports")
	var command := {"type": "start_arena_match"}
	var intent: Dictionary = cb.build_intent_wire(command)
	check(intent.ok, "T087 client start_arena_match wire packs")
	var reply := host.handle_meta_intent_wire(2, intent.wire_json)
	check(reply.ok and reply.revision == 1 and reply.get("broadcast", {}).get("ok", false), "T087 host commits start and broadcasts revision one")
	if reply.ok and reply.get("broadcast", {}).get("ok", false):
		check(client.handle_meta_snapshot_wire(reply.broadcast.wire_json).ok, "T087 client imports active match")
		var active: Dictionary = client.get_meta_bridge_summary().meta_summary.arena
		check(active.match_active and active.score == Content.get_arena_rules().pvp_arena.starting_points and active.wins == 0, "T087 client sees exact starting scoreboard")
		var settle := {"type": "record_arena_result", "actor_id": active.actor_id, "request_id": "t087-win",
			"result": {"match_id": active.match_id, "mode": "pvp", "winner_id": active.actor_id},
			"policy": {"coin_points_basis": "pre_result"}}
		var applied: Dictionary = hb.dispatch_host_command(settle)
		check(applied.ok and applied.revision == 2, "T087 host locally settles win exactly once")
		var broadcast: Dictionary = applied.broadcast
		var decoded: Dictionary = Envelope.unpack_snapshot_envelope(broadcast.wire_json)
		check(broadcast.ok and decoded.ok and decoded.snapshot.revision == 2, "T087 settled v8 checksum envelope validates")
		check(client.handle_meta_snapshot_wire(broadcast.wire_json).ok, "T087 client imports settled host broadcast")
		var facts: Dictionary = host.get_meta_bridge_summary().meta_summary
		var replica: Dictionary = client.get_meta_bridge_summary().meta_summary
		check(replica == facts and replica.arena.score == 12 and replica.arena.wins == 1 and not replica.arena.match_active, "T087 exact replicated win: score 12, wins 1, inactive")
		check(signals.size() == 3 and signals.back().meta_summary == facts, "T087 initial/start/settlement client signals carry exact facts")
		check(client.get_meta_bridge_summary().role == "client", "T087 host facts never promote replica authority")
		check(client.handle_meta_snapshot_wire(broadcast.wire_json).reason == "stale_seq", "T087 settled broadcast replay rejected")
		check(host.handle_meta_intent_wire(2, intent.wire_json).reason == "stale_seq", "T087 start intent replay rejected")
		var settled_summary: Dictionary = hb.get_summary()
		var replay: Dictionary = hb.dispatch_host_command(settle)
		check(replay.ok and replay.broadcast.is_empty() and hb.get_summary() == settled_summary, "T090 public host settlement replay idempotent without broadcast")
		_t078_poison(replica)
		_t078_poison(decoded)
		check(client.get_meta_bridge_summary().meta_summary == facts and host.get_meta_bridge_summary().meta_summary == facts, "T087 wire/summary mutations detached from both peers")
	else:
		check(false, "T087 Arena start must produce broadcast")
	host.free()
	client.free()
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before) and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T087 Arena session remains transient with v8 save/protocol")
	return true

## Root-only serialization, linear typed-safe mutation; no per-child JSON work.
func _t090_final_war() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var rules := War.get_rules()
	var names := []
	var script: Script = WarBridge
	for method: Dictionary in script.get_script_method_list():
		if not str(method.name).begins_with("_"): names.append(str(method.name))
	names.sort()
	check(names == ["get_final_war_cards", "get_final_war_overview", "verify_final_war_icons"], "T090 exact Final War public API sweep")
	var overview: Dictionary = _t078_detached(WarBridge.get_final_war_overview, [])
	var cards: Array = _t078_detached(WarBridge.get_final_war_cards, [])
	var icons: Dictionary = _t078_detached(WarBridge.verify_final_war_icons, [])
	check(overview.rules == rules and overview.provenance == rules.provenance, "T090 Final War presentation delegates exact rules/provenance")
	check(overview.phase_count == rules.phases.size() and overview.bracket_count == rules.rewards.size() and overview.tier_count == rules.rewards.size(), "T090 published group counts, not participant counts")
	check(overview.event_calendar == null and overview.schedule_status == War.UNKNOWN and overview.points_status == War.UNKNOWN and overview.reward_formula_status == War.UNKNOWN, "T090 no invented calendar/points/reward formula")
	var indexed := {}
	for card: Dictionary in cards:
		check(not indexed.has(card.id) and card.source_status == "published_wiki", "T090 unique source-tagged presentation card")
		indexed[card.id] = card
	for phase: Dictionary in rules.phases:
		var card: Dictionary = indexed["phase_" + str(phase.phase).to_snake_case()]
		check(card.title == phase.phase and card.subtitle.begins_with(phase.time_window_utc + " UTC") and card.details == [phase.description], "T090 exact phase description/window without event date")
	for tier: String in rules.rewards:
		var details: Array = indexed["rewards_" + tier].details
		check(details.slice(2, details.size() - 1) == rules.rewards[tier], "T090 exact reward IDs/order without grants or inferred quantities")
	check(cards.size() == 5 + rules.phases.size() + rules.rewards.size() and icons.ok and icons.total == cards.size() and icons.missing.is_empty(), "T090 all Final War cards have verified icons")
	check(War.get_rules() == rules, "T090 presentation mutation never changes source rules")
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before) and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T090 full v8 snapshot/protocol invariance")
	return true

## Full catalogs in a single page avoid repeated catalog scans per item/page.
## Helpers serialize roots only and mutate typed containers in linear time.
func _t093_collections() -> bool:
	var before := SaveService.build_snapshot()
	before.erase("saved_at")
	var collections := Catalog.get_all_collections()
	var source_artifacts := Catalog.get_all_artifacts()
	var names := []
	var script: Script = CollectionsBridge
	for method: Dictionary in script.get_script_method_list():
		if not str(method.name).begins_with("_"): names.append(str(method.name))
	names.sort()
	check(names == ["get_artifact_cards", "get_collection_cards_page", "get_collections_overview", "verify_collection_icons"], "T093 exact Collections public API sweep 4/4")
	var overview: Dictionary = _t078_detached(CollectionsBridge.get_collections_overview, [])
	var size := maxi(1, collections.size())
	var page: Dictionary = _t078_detached(CollectionsBridge.get_collection_cards_page.bind(1, size), [1, size])
	var artifacts: Array = _t078_detached(CollectionsBridge.get_artifact_cards, [])
	var icons: Dictionary = _t078_detached(CollectionsBridge.verify_collection_icons, [])
	check(overview.collection_count == collections.size() and overview.artifact_count == source_artifacts.size() and overview.provenance.size() == 2, "T093 exact source counts and both provenance records")
	check(page.total_items == collections.size() and page.items.size() == collections.size() and artifacts.size() == source_artifacts.size(), "T093 full catalog presentation non-vacuous")
	var paths := {}
	for pair: Array in [[page.items, collections], [artifacts, source_artifacts]]:
		for index in pair[0].size():
			var card: Dictionary = pair[0][index]
			check(card.id == int(pair[1][index].id) and card.source_status == "config_only", "T093 source identity/order/status retained")
			check(card.details.has("Set bonuses, activation costs and drop rates: unpublished_on_wiki."), "T093 unknown mechanics never fabricated")
			paths[card.icon_path] = true
	check(icons.ok and icons.checked == paths.size() and icons.checked > 0 and icons.missing.is_empty(), "T093 verification counts unique paths across both complete catalogs")
	var empty: Dictionary = _t078_detached(CollectionsBridge.get_collection_cards_page.bind(999, 0, "invalid"), [999, 0, "invalid"])
	check(empty.page == 1 and empty.page_size == 1 and empty.total_pages == 0 and empty.items.is_empty(), "T093 empty filter/page boundaries")
	check(Catalog.get_all_collections() == collections and Catalog.get_all_artifacts() == source_artifacts, "T093 presentation mutations leave source catalogs intact")
	var after := SaveService.build_snapshot()
	after.erase("saved_at")
	check(_t078_json(after) == _t078_json(before) and Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "T093 full v8 save/protocol invariant")
	return true

func _rules() -> Dictionary:
	var rules := Content.get_arena_rules()
	rules.event_schedules = Content.get_arena_event_schedules()
	return rules

func _coexistence() -> bool:
	check(Save.SAVE_VERSION == 8, "SAVE_VERSION pinned to 8")
	check(Lan.PROTOCOL_VERSION == 8, "PROTOCOL_VERSION pinned to 8")
	var scripts := [Content, Viking, Clan, War, Arena, Events, Catalog]
	var names := ["ThsContentDatabase", "ThsVikingService", "ThsClanService", "ThsFinalWarService", "ThsArenaService", "ThsEventsVipService", "ThsCollectionsArtifactsService"]
	var live: Array = []
	for i in scripts.size():
		var matches := 0
		for entry in ProjectSettings.get_global_class_list():
			if entry["class"] == names[i]:
				matches += 1
				check(entry.path == scripts[i].resource_path, "global name resolves to expected script: " + names[i])
		check(matches == 1, "exactly one global registration: " + names[i])
		live.append(scripts[i].new())
		live.append(scripts[i].new())
	check(live.size() == 14, "two live instances of all seven classes coexist")
	# Exercise class_name resolution as well as explicit preloads.
	check(ThsVikingService.get_rules() == Viking.get_rules(), "Viking global class")
	check(ThsClanService.get_rules() == Clan.get_rules(), "Clan global class")
	check(ThsFinalWarService.get_rules() == War.get_rules(), "Final War global class")
	check(ThsArenaService.validate_rules(_rules(), Arena.wiki_rules()).ok, "Arena global class")
	check(ThsEventsVipService.get_vip_data() == Events.get_vip_data(), "VIP global class")
	check(ThsCollectionsArtifactsService.get_all_collections() == ThsContentDatabase.get_all_collections(), "catalog global class")
	check(Content.get_clan_rules().has("trap_rules") == false, "Clan supplements do not leak into DB")
	check(Content.get_final_war_data().has("unpublished") == false, "War supplements do not leak into DB")
	return true

func _t049_gear_sprites() -> bool:
	var checked := 0
	for card: Dictionary in Gear.get_all_cards():
		if not card.get("can_equip", false): continue
		var view := SpriteCatalog.get_card_presentation(card)
		check(view.id == card.id and not view.display_name.strip_edges().is_empty(), "gear card presentation " + str(card.id))
		check(FileAccess.file_exists(view.icon_path) or ResourceLoader.exists(view.icon_path), "verified gear icon " + str(card.id))
		checked += 1
		if checked >= 24: break
	check(checked >= 3, "representative gear cards presented")
	check(SpriteCatalog.verify_all_icon_paths().missing.is_empty(), "sprite catalog path audit clean")
	return true

func _t049_runtime_end_to_end() -> bool:
	var runtime := MetaRuntime.new()
	var skin: Dictionary = Appearance.get_skins_by_section("hair")[0]
	var quest_id: Variant = null
	var quest_progress := {}
	for quest: Dictionary in Progression.get_all_quests():
		var levels: Array = quest.get("levels", [])
		if levels.is_empty() or not levels[0].get("stats", []).is_empty(): continue
		var low: Variant = levels[0].get("min_num")
		var high: Variant = levels[0].get("max_num")
		if not (low is int or low is float) or not (high is int or high is float): continue
		quest_id = quest.id
		quest_progress = {"level_index": 0, "target_count": low, "count": low}
		if Progression.evaluate_quest_progress(quest_id, quest_progress).ready is bool: break
	var commands := [
		{"type": "equip_appearance", "slots": {"hair": skin.id}},
		{"type": "equip_companions", "mount_id": Companions.get_all_mounts()[0].id, "pet_id": Companions.get_all_pets()[0].id},
		{"type": "record_quest_progress", "quest_id": quest_id, "progress": quest_progress},
		{"type": "set_clan_selection", "selection": {"entity_name": Clan.get_entities()[0].name, "role": "Leader"}},
		{"type": "record_arena_result", "actor_id": "qa", "request_id": "qa", "result": {}, "policy": {}}
	]
	for command: Dictionary in commands:
		var before := runtime.export_snapshot()
		var reply := runtime.dispatch_command(command)
		if command.type == "record_arena_result":
			check(not reply.ok and runtime.export_snapshot() == before, "invalid Arena command atomically rolls back")
		else:
			check(reply.ok, "runtime command accepted: " + command.type + " / " + reply.reason)
			check(runtime.export_snapshot().revision == before.revision + 1, "runtime revision advances atomically")
	var state := runtime.export_snapshot()
	check(state.appearance.has("hair") and not state.companions.stats.is_empty(), "runtime orchestrates appearance and companions")
	check(not state.quests.is_empty() and not state.clan.is_empty(), "runtime orchestrates progression quest and clan selection")
	var before_invalid := state.duplicate(true)
	var bad := runtime.dispatch_command({"type": "set_clan_selection", "selection": {"entity_name": "unknown", "role": "Leader"}})
	check(not bad.ok and runtime.export_snapshot() == before_invalid, "invalid command state/revision rollback")
	return true

## M07-M10 extend, rather than replace, the original six integration groups.
func _merged_catalogs() -> bool:
	var scripts := [Drops, Companions, Economy, Gear, World, Crafting, Status, Authority, Audio]
	var names := ["ThsCombatDropService", "ThsCompanionsService", "ThsEconomyBoxesService",
		"ThsGearProgressionService", "ThsWorldProgressionService", "ThsCraftingUpgradeService",
		"ThsStatusCombatRulesService", "ThsLanMetaAuthority", "AudioService"]
	# Keep all original and merged services live simultaneously with the DB.
	var live: Array = []
	for script in [Content, Viking, Clan, War, Arena, Events, Catalog] + scripts:
		live.append(script.new())
	for i in scripts.size():
		var matches := 0
		for entry in ProjectSettings.get_global_class_list():
			if entry["class"] == names[i]:
				matches += 1
				check(entry.path == scripts[i].resource_path, "merged class path " + names[i])
		check(matches == 1, "unique merged registration " + names[i])
	check(live.size() == 16, "15 services plus content DB coexist")
	var cards := Gear.get_all_cards()
	var raw: Array = _raw("res://data/cards/ths_cards.json")
	check(cards.size() == 3752 and raw.size() == 3752, "3752 gear/source cards")
	var indexed := {}
	for card: Dictionary in cards:
		check(not indexed.has(int(card.id)), "unique gear card " + str(card.id))
		indexed[int(card.id)] = card
		check(card == Content.get_card(int(card.id)), "gear/DB complete card equality " + str(card.id))
	check(cards == raw, "full gear/source order and schema equality")
	for spec: Array in [[Companions.get_all_mounts(), Content.get_all_mounts(), 84],
		[Companions.get_all_pets(), Content.get_all_pets(), 124]]:
		check(spec[0].size() == spec[2] and spec[0] == spec[1], "companion count and DB parity")
		for companion: Dictionary in spec[0]:
			var id := int(companion.id)
			check(indexed.has(id), "companion exists in gear " + str(id))
			check(Gear.get_card_stat_bounds(id) == companion.stats, "companion/gear source bounds " + str(id))
	var ingredients := Drops.get_all_ingredients()
	check(ingredients.size() == 30, "all 30 ingredients")
	check(ingredients == Crafting.get_all_ingredients() and ingredients == Content.get_all_ingredients(), "drops/crafting/DB ingredients exact")
	for ingredient: Dictionary in ingredients:
		var id := int(ingredient.card_id)
		check(indexed.has(id), "ingredient exists in gear " + str(id))
		check(Drops.get_ingredient_by_card_id(id) == Crafting.get_ingredient(id), "ingredient lookup parity " + str(id))
		check(Gear.get_card(id) == Content.get_card(id), "ingredient gear/DB card " + str(id))
	for index in range(9):
		var block := World.get_square_block(index)
		check(not block.is_empty(), "square block exists " + str(index))
		check(block == Drops.get_square_block(index) and block == Content.get_world_block(index), "world/drop/DB square block " + str(index))
	check(Economy.get_all_items() == Content.get_all_items(), "economy/DB items")
	check(Economy.get_all_boxes() == Content.get_all_boxes(), "economy/DB boxes")
	check(Status.get_boss_schedules().ths.is_empty(), "no invented THS boss schedule")
	check(not Status.get_all_statuses().is_empty(), "status rules load with all catalogs")
	# Audio is a Node, unlike the RefCounted rule services.
	live.back().free()
	return true

func _merged_snapshot() -> Array:
	return _snapshot() + [Gear.get_all_cards(), Content.get_all_mounts(), Content.get_all_pets(),
		Content.get_all_ingredients(), Content.get_all_items(), Content.get_all_boxes(),
		World.get_objects(), World.get_overworld(), Status.get_all_statuses(), Status.get_boss_schedules()]

func _merged_immutability() -> bool:
	var before := _merged_snapshot().duplicate(true)
	var queries := [Drops.get_all_mobs, Drops.get_all_major_bosses, Drops.get_all_boss_cards,
		Drops.get_all_square_blocks, Drops.get_all_ingredients, Companions.get_all_mounts,
		Companions.get_all_pets, Companions.collection_progress.bind([]),
		Economy.get_all_items, Economy.get_all_currencies, Economy.get_all_boxes,
		Economy.get_all_quests, Economy.get_quest_summary, Economy.get_all_titles,
		Economy.summarize_unlocked_titles.bind([]), Gear.get_all_cards, Gear.filter_cards,
		World.get_overworld, World.get_dig_tiles, World.get_loot_tables, World.get_objects,
		World.list_zones, Crafting.get_equipment_balance, Crafting.get_all_equipment_templates,
		Crafting.get_all_gems, Crafting.get_all_ingredients, Status.get_all_statuses,
		Status.get_status_ids, Status.get_spawn_rules, Status.get_boss_schedules,
		Status.get_source_metadata, Authority.new_state]
	for companion: Dictionary in Companions.get_all_mounts():
		queries.append(Companions.get_mount.bind(companion.id))
	for companion: Dictionary in Companions.get_all_pets():
		queries.append(Companions.get_pet.bind(companion.id))
	for ingredient: Dictionary in Drops.get_all_ingredients():
		queries.append(Drops.get_ingredient_by_card_id.bind(ingredient.card_id))
		queries.append(Crafting.get_ingredient.bind(ingredient.card_id))
		queries.append(Gear.get_card.bind(ingredient.card_id))
	for index in range(9):
		queries.append(World.get_square_block.bind(index))
		queries.append(Drops.get_square_block.bind(index))
	for id: String in Status.get_status_ids():
		queries.append(Status.get_status.bind(id))
	var mount: Dictionary = Companions.get_all_mounts()[0]
	var pet: Dictionary = Companions.get_all_pets()[0]
	queries.append(Companions.compute_companion_stats.bind(mount.id, pet.id))
	queries.append(Gear.get_card_stat_bounds.bind(mount.id))
	for query: Callable in queries:
		_isolated(query)
	check(_merged_snapshot() == before, "all shared catalogs unchanged after merged mutation sweep")
	return true

func _authority_roles() -> bool:
	var roles := [["Leader", "Leader", "leader"], ["leader", "Leader", "leader"],
		["Co-leader", "Co-leader", "co_leader"], ["co_leader", "Co-leader", "co_leader"],
		["Member", "Member", "member"], ["member", "Member", "member"],
		["Elder", "", ""], ["", "", ""], [null, "", ""], [7, "", ""], ["LEADER", "", ""]]
	for row: Array in roles:
		check(Authority.normalize_clan_role(row[0]) == row[1], "authority wiki role " + str(row[0]))
		check(Authority.to_arena_role(row[0]) == row[2], "authority Arena role " + str(row[0]))
		for balance in [0, 9, 10, 11]:
			var allowed := Clan.can_register_clan_arena(row[1], balance)
			var request := _request()
			request.request_id = "qa-adapter"
			var direct := Arena.registration_plan(_state(row[2], balance), request, _rules(), Arena.wiki_rules(), _admission())
			check(direct.ok == allowed, "normalized Clan/Arena parity")
			var arena := _state("", balance)
			arena.players.a.clan_role = row[0]
			var state := Authority.new_state(arena)
			var intent := {"operation": "arena_register", "request_id": "qa-adapter", "expected_revision": 0, "mode": "clan"}
			var host := {"is_host": true, "actor_id": "a", "admission": _admission()}
			var inputs := [state, intent, host]
			var before := inputs.duplicate(true)
			var result := Authority.dispatch_intent(state, intent, host)
			check(result.ok == allowed, "actual LAN adapter/Clan admission parity")
			check(inputs == before, "LAN adapter never mutates caller inputs")
			if result.ok:
				_isolated(Authority.dispatch_intent.bind(state, intent, host))
				check(result.value.next_state.arena == direct.value.next_state, "LAN/direct Arena next-state equality")
				check(result.value.effects.wallet_debits == direct.value.wallet_debits, "LAN/direct wallet debit parity")
				var committed: Dictionary = result.value.next_state
				var replay := Authority.dispatch_intent(committed, intent, host)
				check(replay.ok and replay.code == "replay" and replay.value.effects.is_empty(), "LAN retry never repeats debit")
				_isolated(Authority.dispatch_intent.bind(committed, intent, host))
				check(inputs == before, "LAN plan output deep isolation")
	var arena := _state()
	var before := arena.duplicate(true)
	_isolated(Authority.new_state.bind(arena))
	check(arena == before, "LAN new_state isolates supplied Arena state")
	var state := Authority.new_state(arena)
	state.final_war = {"phase": "Siege", "eliminated": ["qa-eliminated"]}
	before = state.duplicate(true)
	_isolated(Authority.build_meta_snapshot.bind(state))
	check(state == before, "LAN snapshot isolates nested host state")
	check(not Authority.build_meta_snapshot(state).has("receipts"), "LAN projection excludes private receipts")
	return true

func _audio_contract() -> bool:
	var audio := get_node_or_null("/root/ThsAudioService") as AudioService
	check(audio != null, "ThsAudioService autoload exists at exact root path")
	if audio == null:
		return false
	check(audio.get_script() == Audio, "autoload resolves expected audio script")
	var before := _merged_snapshot().duplicate(true)
	var playback := audio.playback_enabled
	audio.playback_enabled = false
	audio.clear_dispatch_history()
	var received: Array = []
	var callback := func(event: Dictionary) -> void: received.append(event)
	audio.sound_dispatched.connect(callback)
	for event_id: StringName in Audio.EVENT_SOUNDS:
		var result := audio.dispatch_event(event_id)
		check(result.get("event_id") == event_id and result.get("sound_id") == Audio.EVENT_SOUNDS[event_id], "logical audio mapping " + str(event_id))
		check(result.get("played") == false, "headless logical dispatch has no playback")
		var expected := audio.get_dispatch_history().duplicate(true)
		_poison(result)
		_poison(received.back())
		check(audio.get_dispatch_history() == expected, "audio output and signal cannot poison history")
	check(received.size() == Audio.EVENT_SOUNDS.size(), "one signal per logical event")
	var history := audio.get_dispatch_history()
	var sibling := audio.get_dispatch_history()
	_poison(history[0])
	history.clear()
	check(audio.get_dispatch_history() == sibling, "audio history nested and outer copy isolation")
	for channel: StringName in Audio.CHANNELS:
		_isolated(audio.get_channel_state.bind(channel))
	var count := audio.get_dispatch_history().size()
	check(audio.dispatch_event(&"qa-unknown").is_empty(), "unknown audio event fails cleanly")
	check(audio.get_dispatch_history().size() == count, "unknown event adds no history")
	var events := get_node_or_null("/root/GameEvent")
	check(events != null, "GameEvent coexists with audio autoload")
	if events != null:
		events.emit_signal("chest_opened", 0, Vector2.ZERO)
		var hooked := audio.get_dispatch_history()
		check(hooked.size() == count + 1 and hooked.back().event_id == &"chest_opened", "real GameEvent bridge dispatches once")
	audio.sound_dispatched.disconnect(callback)
	audio.clear_dispatch_history()
	audio.playback_enabled = playback
	check(_merged_snapshot() == before, "audio presentation never mutates gameplay catalogs")
	return true

func _state(role: String = "leader", balance: int = 10) -> Dictionary:
	return {"season_id": "qa-season", "phase_id": "phase_1", "revision": 0,
		"players": {"a": {"player_points": 10, "arena_coin": 0, "season_matches": 0,
			"diamonds": 100, "power": 150, "alive": true, "in_zone": true,
			"achievement_eligible": false, "achievement_claimed": false,
			"clan_id": "qa-clan", "clan_role": role}},
		"clans": {"qa-clan": {"clan_points": 0, "clan_diamonds": balance}},
		"tickets": {}, "matches": {}, "registration_receipts": {},
		"settlement_receipts": {}, "phase_reward_receipts": {}}

func _request() -> Dictionary:
	return {"request_id": "qa-register", "actor_id": "a", "mode": "clan", "clan_id": "qa-clan"}

func _admission() -> Dictionary:
	return {"scheduled_open": true, "registration_open": true, "phase_id": "phase_1"}

func _registration() -> bool:
	var rules := _rules()
	check(rules.clan_arena.entry_fee_clan_diamonds == 10, "Arena published fee 10")
	check(Clan.get_rules().event_trophy_rewards.Clan_Arena.reg_cost_clan_diamond == 10, "Clan published fee 10")
	# Intentional boundary adapter: Clan exposes wiki labels; Arena uses internal IDs.
	var roles := {"Leader": "leader", "Co-leader": "co_leader", "Member": "member", "": "", "Elder": "elder"}
	for label: String in roles:
		for balance in [-1, 0, 9, 10, 11, 100]:
			var state := _state(roles[label], balance)
			var before := state.duplicate(true)
			var result := Arena.registration_plan(state, _request(), rules, Arena.wiki_rules(), _admission())
			var allowed := Clan.can_register_clan_arena(label, balance)
			check(result.ok == allowed, "Clan/Arena admission parity %s/%d" % [label, balance])
			check(state == before, "registration never mutates host input")
			if result.ok:
				check(result.value.wallet_debits == [{"owner_id": "qa-clan", "currency": "clan_diamond", "amount": 10}], "one clan-owned debit")
				check(result.value.next_state.clans["qa-clan"].clan_diamonds == balance - 10, "exact fee debit")
				check(result.value.next_state.players.a.diamonds == 100, "personal wallet unchanged")
	check(Clan.get_rules().final_hit_allowed_roles == ["Leader", "Co-leader"], "wiki role labels exact")
	check(Arena.wiki_rules().clan_roles == ["leader", "co_leader"], "internal role IDs exact")
	check(not Clan.can_register_clan_arena("leader", 10), "no implicit wiki label normalization")
	check(not Arena.registration_plan(_state("Leader"), _request(), rules, Arena.wiki_rules(), _admission()).ok, "adapter required in Arena too")
	var first := Arena.registration_plan(_state(), _request(), rules, Arena.wiki_rules(), _admission())
	var replay := Arena.registration_plan(first.value.next_state, _request(), rules, Arena.wiki_rules(), _admission())
	check(replay.ok and replay.code == "replay" and replay.value.wallet_debits.is_empty(), "retry never pays twice")
	return true

func _schedules() -> bool:
	var all := Events.get_all_daily_activities()
	check(all.size() == Content.get_all_daily_activities().size(), "daily rows preserved")
	for source: Dictionary in Content.get_all_daily_activities():
		var row := Events.get_daily_activity(source.name)
		for key: String in source:
			check(row.get(key) == source[key], "verbatim daily field " + source.name + "/" + key)
	var aliases := {"PvP Arena": "PvP 1-1", "Clan Arena": "Clan Arena"}
	for arena_name: String in aliases:
		var daily := Events.get_daily_activity(aliases[arena_name])
		var schedules := Content.get_arena_event_schedules(arena_name)
		check(schedules.size() == 2, arena_name + " two phases")
		var start := 9 if arena_name == "PvP Arena" else 10
		check(daily.day_start_display == start, "daily/Arena first start day " + arena_name)
		check(not Events.is_daily_activity_active_on_day(daily.name, start - 1), "day before unlock")
		check(Events.is_daily_activity_active_on_day(daily.name, start), "first unlock day")
		for phase: Dictionary in schedules:
			for region in ["asia_utc", "eu_us_utc"]:
				for window: String in phase[region]:
					check(window in daily.utc_asia, "daily raw mixed-region text contains " + window)
		# Daily's broad from-day gate is NOT the Arena phase calendar.
		var query := {"mode": "pvp" if arena_name == "PvP Arena" else "clan", "region": "asia", "year": 2026, "month": 12, "day": 18, "utc_second_of_day": 36000}
		check(Events.is_daily_activity_active_on_day(daily.name, 18), "broad daily from-day gate")
		check(not Arena.event_window(query, _rules()).value.scheduled_open, "Arena gap must override daily gate")
	var trophy_names := {"Area_Clash": "Area Clash", "Clan_Arena": "Clan Arena", "Clan_Merchandise": "Clan Merchandise", "Clan_Raid": "Clan Raid", "Undead_TRex": "Undead Trex", "Viking_Rush": "Viking Rush"}
	check(Clan.get_rules().event_trophy_rewards.size() == trophy_names.size(), "all trophy event aliases covered")
	for key: String in trophy_names:
		check(Clan.get_rules().event_trophy_rewards.has(key) and not Events.get_daily_activity(trophy_names[key]).is_empty(), "published Clan daily alias " + key)
	check(Events.get_daily_activity("ORC Village").day_start_display == Clan.get_rules().unlock_day, "village/Clan unlock day 7")
	# No Final War row/calendar is published in daily activities. War Faction is
	# a DIFFERENT activity, not an alias. Do not fabricate an alignment.
	check(Events.get_daily_activity("Final War").is_empty(), "Final War absent from daily table")
	check(not Events.get_daily_activity("War Faction").is_empty(), "War Faction exists independently")
	check(War.get_rules().unpublished.event_calendar == null, "Final War calendar explicitly unknown")
	check(War.resolve_phase(17, 0) == "Preparation" and War.resolve_phase(19, 0) == "Siege" and War.resolve_phase(22, 0) == "Rewards", "Final War time-of-day phases only")
	return true

func _raw(path: String) -> Variant:
	return JSON.parse_string(FileAccess.get_file_as_string(path))

func _catalogs() -> bool:
	var catalogs := [
		["artifacts", Content.ARTIFACTS_PATH, Catalog.get_all_artifacts(), Content.get_all_artifacts(), 103],
		["collections", Content.COLLECTIONS_PATH, Catalog.get_all_collections(), Content.get_all_collections(), 2159],
		["leaderboards", Content.LEADERBOARDS_PATH, Catalog.get_all_leaderboards(), Content.get_all_leaderboards(), 44],
		["game events", Content.GAME_EVENTS_PATH, Events.get_all_game_events(), Content.get_all_game_events(), 98],
		["season events", Content.SEASON_EVENTS_PATH, Events.get_all_season_events(), Content.get_all_season_events(), 8]]
	for row: Array in catalogs:
		check(row[2].size() == row[4], "pinned source count " + row[0])
		check(row[2] == row[3] and row[2] == _raw(row[1]), "full raw/DB/service equality " + row[0])
	var sections := {"body": 112, "eyes": 146, "face_hair": 128, "hair": 250, "avatar_frames": 65, "emojis": 16}
	for section: String in sections:
		var skin: bool = section in Catalog.SKIN_SECTIONS
		var rows: Array = Catalog.get_skins(section) if skin else Catalog.get_cosmetics(section)
		var db: Array = Content.get_skins(section) if skin else Content.get_cosmetics(section)
		var raw: Dictionary = _raw(Content.SKINS_PATH if skin else Content.COSMETICS_PATH)
		check(rows.size() == sections[section], "pinned section count " + section)
		check(rows == db and rows == raw[section], "full raw/DB/service equality " + section)
		for row: Dictionary in rows:
			var single: Dictionary = Catalog.get_skin(section, row.id) if skin else Catalog.get_cosmetic(section, row.id)
			check(single == row, "section lookup ID %s/%s" % [section, str(row.id)])
	var owned := []
	for row: Dictionary in Content.get_all_collections():
		owned.append(row.id)
		check(Catalog.get_collection(row.id) == row, "collection lookup " + str(row.id))
	var summary := Catalog.collection_summary(owned)
	check(summary.total == 2159 and summary.unlocked_count == 2159 and summary.complete, "complete ownership uses all Wave 2 rows")
	check(Catalog.collection_summary([]).missing_count == 2159, "empty ownership preserves denominator")
	return true

## Poison EVERY nested container and scalar slot, not just the outer return.
## Separate sibling result + fresh read detect cached and cross-call aliasing.
func _poison(value: Variant) -> void:
	if value is Dictionary:
		for key: Variant in value.keys():
			if value[key] is Dictionary or value[key] is Array:
				_poison(value[key])
			else:
				value[key] = "qa-mutated"
		value["__qa_mutation__"] = true
	elif value is Array:
		for i in value.size():
			if value[i] is Dictionary or value[i] is Array:
				_poison(value[i])
			else:
				value[i] = "qa-mutated"
		value.append("qa-appended")

func _isolated(query: Callable) -> void:
	var baseline: Variant = query.call()
	check(baseline is Array or baseline is Dictionary, "container API: " + str(query))
	if baseline is Dictionary and baseline.has("ok"):
		check(baseline.ok == true, "valid fixture succeeds: " + str(query))
	var expected: Variant = baseline.duplicate(true)
	var sibling: Variant = query.call()
	_poison(baseline)
	mutation_cases += 1
	check(baseline != expected, "mutation probe effective: " + str(query))
	check(sibling == expected, "existing sibling isolated: " + str(query))
	check(query.call() == expected, "fresh read isolated: " + str(query))

func _snapshot() -> Array:
	return [Content.get_clan_rules(), Content.get_arena_rules(), Content.get_viking_data(), Content.get_final_war_data(), Content.get_vip_data(), Content.get_all_daily_activities(), Content.get_all_artifacts(), Content.get_all_collections(), Content.get_skins_data(), Content.get_cosmetics_data(), Content.get_all_game_events(), Content.get_all_season_events(), Content.get_all_leaderboards()]

func _immutability() -> bool:
	var before := _snapshot().duplicate(true)
	var queries := [Viking.get_rules, Viking.get_entities, Clan.get_rules, Clan.get_entities,
		Clan.new_royalty_state, Clan.village_plunder.bind(100.0),
		Clan.main_building_trophies.bind(40, 40, true), Clan.self_destroy_trophies.bind(100, "Leader"),
		War.get_rules, War.get_rewards.bind(1), War.get_rewards.bind(2), Arena.wiki_rules,
		Content.get_arena_rules, Content.get_arena_event_schedules, Content.get_clan_rules,
		Content.get_viking_data, Content.get_final_war_data, Content.get_vip_data,
		Content.get_skins_data, Content.get_cosmetics_data, Events.get_all_daily_activities,
		Events.get_all_game_events, Events.filter_game_events, Events.get_all_season_events,
		Events.filter_season_events, Events.get_vip_data, Events.get_vip_rules,
		Events.get_vip_reward_categories, Events.get_daily_vip_tier_rewards,
		Catalog.get_all_artifacts, Catalog.get_all_collections, Catalog.get_all_leaderboards,
		Catalog.collection_summary.bind([])]
	for level: String in Viking.get_rules().viking_levels:
		queries.append(Viking.get_raid_structure.bind(level))
		var roster := Viking.get_raid_structure(level)
		if not roster.units.is_empty():
			queries.append(Viking.validate_entity.bind(roster.units[0].name, level))
	for section in ["buildings", "units", "all_entities"]:
		queries.append(Viking.get_entities.bind(section))
	for entity: Dictionary in Viking.get_entities():
		queries.append(Viking.get_entity.bind(entity.name))
	for section in ["buildings", "traps", "siege_units"]:
		queries.append(Clan.get_entities.bind(section))
	for entity: Dictionary in Clan.get_entities():
		queries.append(Clan.get_entity.bind(entity.name))
	for activity: Dictionary in Events.get_all_daily_activities():
		queries.append(Events.get_daily_activity.bind(activity.name))
	queries.append(Events.get_daily_activities_active_on_day.bind(12, 6, false))
	for spec: Array in [[Events.get_game_event, Events.get_all_game_events()], [Events.get_season_event, Events.get_all_season_events()], [Catalog.get_artifact, Catalog.get_all_artifacts()], [Catalog.get_collection, Catalog.get_all_collections()], [Catalog.get_leaderboard, Catalog.get_all_leaderboards()]]:
		queries.append(spec[0].bind(spec[1][0].id))
	for category in ["Personal", "Clan"]:
		queries.append(Catalog.get_artifacts_by_category.bind(category))
	queries.append(Catalog.get_collections_by_equipment_type.bind(Catalog.get_all_collections()[0].equipmentType))
	queries.append(Catalog.get_leaderboards_by_type.bind(Catalog.get_all_leaderboards()[0].leaderboardType))
	for section: String in Catalog.SKIN_SECTIONS:
		queries.append(Catalog.get_skins.bind(section))
		queries.append(Catalog.get_skin.bind(section, Catalog.get_skins(section)[0].id))
	for section: String in Catalog.COSMETIC_SECTIONS:
		queries.append(Catalog.get_cosmetics.bind(section))
		queries.append(Catalog.get_cosmetic.bind(section, Catalog.get_cosmetics(section)[0].id))
	for query: Callable in queries:
		_isolated(query)
	check(_snapshot() == before, "all 13 shared DB catalogs unchanged after interleaved mutation sweep")
	check(Arena.validate_rules(_rules(), Arena.wiki_rules()).ok, "Arena remains valid after all services exercised")
	return true

func _reducers() -> bool:
	var state := _state()
	var request := _request()
	var rules := _rules()
	var wiki := Arena.wiki_rules()
	var admission := _admission()
	var inputs := [state, request, rules, wiki, admission]
	var before := inputs.duplicate(true)
	var query := Arena.registration_plan.bind(state, request, rules, wiki, admission)
	_isolated(query)
	check(inputs == before, "Arena plan output does not alias any caller input")
	var planned: Dictionary = query.call()
	var committed: Dictionary = planned.value.next_state
	var committed_before := committed.duplicate(true)
	_isolated(Arena.registration_plan.bind(committed, request, rules, wiki, admission))
	check(committed == committed_before, "Arena replay output isolated from committed state")
	var battle := _state()
	battle.players["b"] = battle.players.a.duplicate(true)
	var match_request := {"match_id": "qa-match", "mode": "pvp", "sides": [
		{"id": "a", "ticket_id": "ta", "participants": ["a"]},
		{"id": "b", "ticket_id": "tb", "participants": ["b"]}]}
	for id in ["a", "b"]:
		battle.tickets["t" + id] = {"owner_id": id, "mode": "pvp", "consumed": false, "division_id": "arena_1"}
	var match_admission := {"start_allowed": true, "matchmaking_approved": true}
	var battle_before := battle.duplicate(true)
	check(Arena.validate_rules(rules, wiki).ok, "rules before match valid")
	_isolated(Arena.match_plan.bind(battle, match_request, rules, match_admission))
	check(battle == battle_before, "match plan preserves fighters and nested tickets")
	var match_plan := Arena.match_plan(battle, match_request, rules, match_admission)
	check(match_plan.ok, "synthetic match must succeed: " + str(match_plan))
	if not match_plan.ok:
		return false
	var matched: Dictionary = match_plan.value.next_state
	var matched_before := matched.duplicate(true)
	var outcome := {"match_id": "qa-match", "mode": "pvp", "winner_id": "a"}
	_isolated(Arena.settlement_plan.bind(matched, outcome, rules, wiki, {"coin_points_basis": "pre_result"}))
	check(matched == matched_before, "settlement preserves match and ledger input")
	var resolved := Arena.settlement_plan(matched, outcome, rules, wiki, {"coin_points_basis": "pre_result"})
	check(resolved.ok, "synthetic settlement must succeed: " + str(resolved.code))
	if not resolved.ok:
		return false
	var settled: Dictionary = resolved.value.next_state
	var settled_before := settled.duplicate(true)
	_isolated(Arena.settlement_plan.bind(settled, outcome, rules, wiki, {"coin_points_basis": "pre_result"}))
	check(settled == settled_before, "settlement replay deep-copy isolation")
	var paid := {"receipt_id": "qa-paid", "paid": true, "season_id": settled.season_id, "phase_id": settled.phase_id}
	_isolated(Arena.phase_reset_plan.bind(settled, paid))
	_isolated(Arena.season_reset_plan.bind(settled, "qa-next-season"))
	check(settled == settled_before, "reset outputs preserve settled state")
	var observation := {"elapsed_ms": 120000, "hp": {"a": 50, "b": 40}, "max_hp": {"a": 100, "b": 100}, "defeated_ids": []}
	_isolated(Arena.resolve_pvp.bind(matched.matches["qa-match"], observation, rules))
	_isolated(Arena.validate_rules.bind(rules, wiki))
	_isolated(Arena.division.bind(10, 150, rules))
	_isolated(Arena.event_window.bind({"mode": "clan", "region": "asia", "year": 2026, "month": 12, "day": 10, "utc_second_of_day": 36000}, rules))
	var clan_match := {"match_id": "qa-clan-match", "mode": "clan", "sides": [
		{"id": "red", "participants": ["a"]}, {"id": "blue", "participants": ["b"]}]}
	var clan_observation := {"elapsed_ms": 180000, "defeated_ids": [], "totems": {"red": [100, 100], "blue": [90, 100]}}
	_isolated(Arena.resolve_clan.bind(clan_match, clan_observation, rules, {"totem_hp_comparison": "authoritative_comparison", "comparison": 1}))
	var royalty := Clan.new_royalty_state()
	royalty["qa_nested"] = {"list": [1, {"value": 2}]}
	var royalty_before := royalty.duplicate(true)
	_isolated(Clan.recover_royalty.bind(royalty, 1.0))
	_isolated(Clan.hit_main_building.bind(royalty, 5000, "Leader"))
	check(royalty == royalty_before, "Clan nested transition inputs preserved")
	var eliminated := ["qa-eliminated"]
	_isolated(War.capture_fortress.bind("qa-old", "qa-new", eliminated, "Siege"))
	check(eliminated == ["qa-eliminated"], "Final War elimination input preserved")
	var owned := [int(Catalog.get_all_collections()[0].id)]
	var owned_before := owned.duplicate(true)
	_isolated(Catalog.collection_summary.bind(owned))
	check(owned == owned_before, "collection summary ownership input preserved")
	check(Viking.get_rules().unlock_requirements == null and Events.get_daily_vip_tier_rewards().amounts == null, "unknown Viking/VIP values stay unknown")
	check(Save.SAVE_VERSION == 8 and Lan.PROTOCOL_VERSION == 8, "v8 constants unchanged after integration")
	return true
