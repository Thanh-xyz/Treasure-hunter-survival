extends SceneTree
## Fixed local-complete loading state; no wall-clock or network progress.

func _initialize() -> void:
	capture.call_deferred()

func capture() -> void:
	root.size = Vector2i(720, 1600)
	var gate := load("res://sense/ui/mobile/startup_gate.gd").new() as Control
	root.add_child(gate)
	gate._sync_design_scale()
	gate._show_loading()
	gate._progress_fill.size.x = 470.0
	gate._loading_phase_label.text = "Phase 2/2"
	gate._loading_label.text = "Local interface ready (100%)"
	await process_frame
	await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	var err := image.save_png("res://docs/coordination/tasks/T004/startup-loading.png")
	assert(err == OK)
	print("PASS: deterministic 720x1600 startup-loading.png saved")
	gate.queue_free()
	await process_frame
	quit(0)
