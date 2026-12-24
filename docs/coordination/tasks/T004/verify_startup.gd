extends SceneTree
## Standalone layout assertions; run after the project import has registered classes.

func _initialize() -> void:
	verify.call_deferred()

func verify() -> void:
	var gate := load("res://sense/ui/mobile/startup_gate.gd").new() as Control
	root.add_child(gate)
	await process_frame
	gate._sync_design_scale()
	var track: Control = gate.get_node("DesignLayout/LoadingLayer/LoadingStatus/ProgressTrack")
	assert(track.size == Vector2(474, 12))
	assert(track.global_position == Vector2(123, 1402))
	var fill: ColorRect = track.get_node("ProgressFill")
	for fraction in [0.0, 0.5, 1.0]:
		fill.size.x = 470.0 * fraction
		assert(fill.position == Vector2(2, 2))
		assert(fill.size == Vector2(470.0 * fraction, 8))
		assert(fill.position.x + fill.size.x <= track.size.x - 2)
	assert(gate._loading_phase_label.position == Vector2(40, 18))
	assert(gate._loading_label.position == Vector2(24, 55))
	assert(gate._loading_status_root.position.y + gate._loading_status_root.size.y <= 1528)
	var loading_logo: TextureRect = gate.get_node("DesignLayout/LoadingLayer").get_child(1)
	assert(loading_logo.size.is_equal_approx(Vector2(622.72, 355.84)))
	var menu_logo: TextureRect = gate.get_node("DesignLayout/MenuLayer").get_child(0)
	assert(menu_logo.size.is_equal_approx(Vector2(492.8, 281.6)))
	gate.size = Vector2(360, 800)
	gate._sync_design_scale()
	assert(gate._design_root.scale == Vector2(0.5, 0.5))
	print("PASS: startup geometry, empty/partial/full fill, status spacing, login logo unchanged, half-size layout")
	gate.queue_free()
	await process_frame
	quit(0)
