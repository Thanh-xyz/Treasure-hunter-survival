class_name ThsOverworldZoneBridge
extends RefCounted
## Stateless nominal-square HUD bridge, NOT WorldLayout's wobbled admission rule.
## Bounds are inclusive. Beyond the outer ring returns zone_id="", never Snow
## or a safe-zone authorization. All dictionaries are fresh, detached snapshots.
const Progression = preload("res://sense/systems/world/ths_world_progression_service.gd")

static func resolve_zone_at_tile(tile_x: int, tile_y: int) -> Dictionary:
	var distance := maxi(absi(tile_x), absi(tile_y))
	var world := Progression.get_overworld()
	var zone_id := ""
	var extent := 0
	# absi(INT64_MIN) cannot be represented; treat it as outside the world.
	if absi(tile_x) >= 0 and absi(tile_y) >= 0:
		if world.has("village_half") and distance <= int(world.village_half):
			zone_id = "village"
			extent = int(world.village_half)
		else:
			for row: Array in world.get("rings", []):
				if distance <= int(row[1]):
					zone_id = str(row[0])
					extent = int(row[1])
					break
	var penalty := Progression.get_death_penalty(zone_id)
	return {"zone_id": zone_id, "display_name": zone_id.capitalize(),
		"tile_x": tile_x, "tile_y": tile_y, "ring_distance": distance,
		"outer_half_extent": extent, "pvp_enabled": bool(penalty.get("pk_enabled", false)),
		"danger_zone": Progression.is_danger_zone(zone_id),
		"death_penalty": penalty.duplicate(true),
		"geometry_status": "nominal_square_half_extent"}

## Legacy previous IDs canonicalize through the public penalty descriptor.
## Unknown/empty previous IDs mean first observation. A changed danger destination
## always warns (including Ash -> Snow). entering_safe means Village, NOT Meadow.
## An out-of-world destination can change the ID but never emits a safety banner.
static func evaluate_zone_transition(previous_zone_id: String, tile_x: int, tile_y: int) -> Dictionary:
	var previous := Progression.get_death_penalty(previous_zone_id)
	var from_zone := str(previous.get("zone_id", ""))
	var current := resolve_zone_at_tile(tile_x, tile_y)
	var to_zone := str(current.zone_id)
	var changed := from_zone != to_zone
	var entering_danger := changed and bool(current.danger_zone)
	var entering_safe: bool = changed and current.death_penalty.get("category", "") == "safe"
	var banner := ""
	if changed and not to_zone.is_empty():
		var category := "PvP Danger Zone" if current.danger_zone else (
			"PvP Neutral Zone" if current.pvp_enabled else "Safe Zone")
		banner = "Entered %s — %s (%d%% Gold drop)" % [current.display_name,
			category, roundi(float(current.death_penalty.gold_drop_rate) * 100.0)]
	return {"changed": changed, "from_zone": from_zone, "to_zone": to_zone,
		"entering_danger": entering_danger, "entering_safe": entering_safe,
		"banner_text": banner, "current_zone": current.duplicate(true)}
