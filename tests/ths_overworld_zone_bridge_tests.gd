extends Node
const Bridge = preload("res://sense/systems/world/ths_overworld_zone_bridge.gd")
const Progression = preload("res://sense/systems/world/ths_world_progression_service.gd")

# Exercise the production adapter/ticker without constructing unrelated menus.
class ZoneHud extends "res://sense/ui/mobile/mobile_hud.gd":
	func _ready() -> void:
		_build_toasts()
	func _process(_delta: float) -> void:
		pass

var assertions := 0
var failures := 0

func check(ok: bool, label: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		print("FAIL: ", label)

func _ready() -> void:
	var save := get_node_or_null("/root/SaveService")
	if save != null:
		save.enabled = false
		save.set_process(false)
		for child in save.get_children():
			if child is Timer:
				child.stop()
	test_coordinates()
	test_transitions()
	test_detachment()
	test_mobile_hud()
	print("Overworld zone bridge: %d assertions, %d failures" % [assertions, failures])
	get_tree().quit(0 if failures == 0 else 1)

func test_coordinates() -> void:
	for row: Array in [[0, 0, "village", 14], [14, 14, "village", 14],
		[15, 0, "meadow", 100], [100, 100, "meadow", 100],
		[101, 0, "ash", 200], [200, 200, "ash", 200],
		[201, 0, "snow", 300], [300, 300, "snow", 300],
		[400, 0, "", 0], [-150, 80, "ash", 200], [0, -301, "", 0]]:
		for signs: Vector2i in [Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)]:
			var x: int = row[0] * signs.x
			var y: int = row[1] * signs.y
			var zone := Bridge.resolve_zone_at_tile(x, y)
			check(zone.zone_id == row[2], "inclusive nominal ring %s" % [row])
			check(zone.display_name == str(row[2]).capitalize(), "display name")
			check(zone.tile_x == x and zone.tile_y == y, "input preserved")
			check(zone.ring_distance == maxi(absi(x), absi(y)), "Chebyshev not Euclidean")
			check(zone.outer_half_extent == row[3], "extent from progression data")
			check(zone.geometry_status == "nominal_square_half_extent", "honest geometry")
			var penalty := Progression.get_death_penalty(row[2])
			check(zone.death_penalty == penalty, "full exact penalty descriptor")
			check(zone.pvp_enabled == penalty.get("pk_enabled", false), "PvP from rules")
			check(zone.danger_zone == Progression.is_danger_zone(row[2]), "danger from rules")

func test_transitions() -> void:
	for row: Array in [["village", 15, "meadow", false, false],
		["meadow", 101, "ash", true, false], ["ash", 201, "snow", true, false],
		["snow", 0, "village", false, true], ["ash", 50, "meadow", false, false],
		["", 101, "ash", true, false], ["unknown", 0, "village", false, true]]:
		var result := Bridge.evaluate_zone_transition(row[0], row[1], 0)
		check(result.changed and result.to_zone == row[2], "zone changed")
		check(result.entering_danger == row[3] and result.entering_safe == row[4], "crossing flags")
		check(not result.banner_text.is_empty(), "changed known destination banner")
		check(result.current_zone == Bridge.resolve_zone_at_tile(row[1], 0), "nested snapshot")
	check(Bridge.evaluate_zone_transition("meadow", 101, 0).banner_text ==
		"Entered Ash — PvP Danger Zone (30% Gold drop)", "exact Ash ticker")
	check(Bridge.evaluate_zone_transition("ash", 201, 0).banner_text ==
		"Entered Snow — PvP Danger Zone (30% Gold drop)", "exact Snow ticker")
	for row: Array in [["village", 0, "village"], ["town", 14, "village"],
		["greenwood", 100, "meadow"], ["cinderwaste", 200, "ash"], ["frostvale", 300, "snow"]]:
		var result := Bridge.evaluate_zone_transition(row[0], row[1], 0)
		check(not result.changed and result.from_zone == row[2] and result.to_zone == row[2], "canonical no-op")
		check(not result.entering_danger and not result.entering_safe and result.banner_text == "", "no repeated alerts")
	var outside := Bridge.evaluate_zone_transition("ash", 400, 0)
	check(outside.changed and outside.from_zone == "ash" and outside.to_zone == "", "out-of-world explicit")
	check(not outside.entering_safe and not outside.entering_danger and outside.banner_text == "", "unknown never safe")

func test_detachment() -> void:
	var zone := Bridge.resolve_zone_at_tile(150, 0)
	var pristine := zone.duplicate(true)
	zone.death_penalty.gold_drop_rate = 99
	zone.zone_id = "village"
	check(Bridge.resolve_zone_at_tile(150, 0) == pristine, "resolve deep isolation")
	var transition := Bridge.evaluate_zone_transition("meadow", 150, 0)
	var expected := transition.duplicate(true)
	transition.current_zone.death_penalty.clear()
	transition.current_zone.clear()
	check(Bridge.evaluate_zone_transition("meadow", 150, 0) == expected, "transition deep isolation")
	check(Progression.get_death_penalty("ash") == pristine.death_penalty, "upstream unchanged")

func test_mobile_hud() -> void:
	var hud := ZoneHud.new()
	add_child(hud)
	var actor := Node2D.new()
	add_child(actor)
	hud.player = actor
	hud._world_coord_label = Label.new()
	hud.add_child(hud._world_coord_label)
	var original_zone := GameState.current_zone
	GameState.current_zone = "town"
	for row: Array in [[0, "village"], [15, "meadow"], [101, "ash"], [201, "snow"], [-101, "ash"]]:
		actor.position = Vector2(row[0] * 16, 0)
		hud._refresh_overworld_zone()
		check(hud._last_overworld_zone_id == row[1], "HUD live tile zone %s" % row[1])
		check(hud._world_coord_label.text == "%d,0" % row[0], "HUD coords match resolved tile")
		check(hud._resolve_dig_zone() == row[1], "Dig ignores stale GameState zone")
		var expected: String = Bridge.evaluate_zone_transition("", row[0], 0).banner_text
		var latest := hud._toast_box.get_child(hud._toast_box.get_child_count() - 1) as Label
		check(latest.text == expected and latest.tooltip_text == expected, "exact bridge banner in ticker")
		check(hud.get_node("WorldTicker").visible, "ticker shown on crossing")
		var count := hud._toast_box.get_child_count()
		var unchanged := hud._update_overworld_zone(row[0], 0)
		check(not unchanged.changed and hud._toast_box.get_child_count() == count, "no duplicate ticker on same zone")
		check(hud._toast_box.get_child_count() <= 2, "existing bounded ticker preserved")
	# A new tile in the same ring must not re-announce the zone.
	actor.position = Vector2(-102 * 16, 0)
	var previous_label := hud._toast_box.get_child(hud._toast_box.get_child_count() - 1)
	hud._refresh_overworld_zone()
	check(hud._toast_box.get_child(hud._toast_box.get_child_count() - 1) == previous_label, "same ring movement silent")
	actor.position = Vector2(400 * 16, 0)
	check(hud._resolve_dig_zone() == "village" and hud._last_overworld_zone_id == "", "out-of-world Dig fallback only")
	check(hud._toast_box.get_child(hud._toast_box.get_child_count() - 1) == previous_label, "outside emits no false safe banner")
	# Click-time resolution does not depend on the periodic world-info refresh.
	actor.position = Vector2(0, -201 * 16)
	check(hud._resolve_dig_zone() == "snow", "Dig resolves fresh negative Y coordinate at click time")
	actor.position = Vector2(14.49 * 16, 0)
	check(hud._resolve_dig_zone() == "village", "existing nearest-tile convention below boundary")
	actor.position = Vector2(14.51 * 16, 0)
	check(hud._resolve_dig_zone() == "meadow", "existing nearest-tile convention above boundary")
	hud.player = null
	check(hud._resolve_dig_zone() == "village" and hud._last_overworld_zone_id == "", "missing player clears stale zone")
	check(GameState.current_zone == "town", "HUD never mutates authoritative world zone")
	GameState.current_zone = original_zone
	hud.free()
	actor.free()
