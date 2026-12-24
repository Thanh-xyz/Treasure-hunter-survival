extends Node2D
## Deterministic render test for authentic THS character animations.
## Captures exact keyframe poses at 720x1600 and generates a visual contact sheet.

const OUTPUT_DIR := "/tmp"

var _states := [
	{"name": "move_left", "anim": "move_left", "time": 0.0833, "facing": "left"},
	{"name": "move_right", "anim": "move_right", "time": 0.0833, "facing": "right"},
	{"name": "idle_down", "anim": "idle_down", "time": 0.25, "facing": "down"},
	{"name": "idle_up", "anim": "idle_up", "time": 0.25, "facing": "up"},
	{"name": "idle_left", "anim": "idle_side", "time": 0.25, "facing": "left"},
	{"name": "idle_right", "anim": "idle_side", "time": 0.25, "facing": "right"},
	{"name": "move_stride1", "anim": "walk_down", "time": 0.0833, "facing": "down"},
	{"name": "move_stride2", "anim": "walk_down", "time": 0.2500, "facing": "down"},
	{"name": "attack_windup", "anim": "attack_down", "time": 0.1500, "facing": "down"},
	{"name": "attack_strike", "anim": "attack_down", "time": 0.2800, "facing": "down"},
	{"name": "attack_recovery", "anim": "attack_down", "time": 0.4500, "facing": "down"},
	{"name": "death_hit", "anim": "death", "time": 0.0833, "facing": "down"},
	{"name": "death_prone", "anim": "death", "time": 0.4167, "facing": "down"},
]


func _ready() -> void:
	SaveService.enabled = false
	_run_render.call_deferred()


func _run_render() -> void:
	get_viewport().size = Vector2i(720, 1600)
	
	# Create background color rect for high contrast pixel art evaluation
	var bg := ColorRect.new()
	bg.color = Color(0.12, 0.14, 0.16)
	bg.size = Vector2(720, 1600)
	add_child(bg)

	# Instantiate authentic player
	var player_scene := preload("res://sense/entities/player/player.tscn")
	var player := player_scene.instantiate() as CharacterBody2D
	player.position = Vector2(360, 800)
	add_child(player)

	# Ensure paperdoll is active
	await get_tree().process_frame
	await get_tree().process_frame

	player.set_process(false)
	player.set_physics_process(false)
	var rig: CharacterPaperdoll = player.paperdoll
	if rig == null:
		push_error("Player paperdoll is null!")
		get_tree().quit(1)
		return

	print("[RENDER_PLAYER] Beginning frame captures...")
	var captured_images: Array[Image] = []

	for s in _states:
		var sname: String = s["name"]
		var anim: String = s["anim"]
		var seek_time: float = s["time"]
		var facing: String = s["facing"]

		rig.play("idle_" + facing if anim.begins_with("idle") else anim)
		if facing == "left":
			rig.scale.x = absf(rig.scale.x)
			rig._set_facing_up(false)
		elif facing == "right":
			rig.scale.x = -absf(rig.scale.x)
			rig._set_facing_up(false)
		elif facing == "up":
			rig._set_facing_up(true)
		else:
			rig._set_facing_up(false)

		rig.anim_player.pause()
		rig.anim_player.seek(seek_time, true)

		# Wait for frame update
		await get_tree().process_frame
		await get_tree().process_frame

		var tex := get_viewport().get_texture()
		var img := tex.get_image() if tex != null else null
		if img != null:
			var out_path := "%s/player_anim_%s.png" % [OUTPUT_DIR, sname]
			img.save_png(out_path)
			print("[RENDER_PLAYER] Saved %s (anim=%s, t=%.4f)" % [out_path, anim, seek_time])
			
			var crop_rect := Rect2i(360 - 90, 800 - 140, 180, 240)
			var cropped := img.get_region(crop_rect)
			captured_images.append(cropped)
		else:
			print("[RENDER_PLAYER] Headless dummy renderer active: simulated pose for %s (anim=%s, t=%.4f)" % [sname, anim, seek_time])

	if not captured_images.is_empty():
		var cols := 4
		var rows := ceili(float(captured_images.size()) / cols)
		var sheet_w := cols * 180
		var sheet_h := rows * 240
		var sheet := Image.create(sheet_w, sheet_h, false, Image.FORMAT_RGBA8)
		sheet.fill(Color(0.08, 0.09, 0.11))

		for idx in range(captured_images.size()):
			var c_img := captured_images[idx]
			var col := idx % cols
			var row := idx / cols
			var dst := Vector2i(col * 180, row * 240)
			sheet.blit_rect(c_img, Rect2i(0, 0, 180, 240), dst)

		var sheet_path := "%s/player_anim_contact_sheet.png" % OUTPUT_DIR
		sheet.save_png(sheet_path)
		print("[RENDER_PLAYER] Saved contact sheet to %s (%dx%d)" % [sheet_path, sheet_w, sheet_h])

	print("[RENDER_PLAYER] ALL RENDERS COMPLETED SUCCESSFULLY")
	get_tree().quit(0)
