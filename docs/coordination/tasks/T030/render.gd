extends SceneTree
## Reuse the approved render fixtures without their out-of-scope output paths.
func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	var kind := args[0]
	var source := FileAccess.get_file_as_string("res://tests/%s_render_runner.gd" % kind)
	# The legacy fixtures predate the HUD CanvasLayer and local login gate.
	source = source.replace('main_scene._on_mode_selected("local")', 'main_scene.startup_gate.hide()\n\t\tget_tree().paused = false\n\t\tSaveService.enabled = false')
	source = source.replace('main_scene.get_node_or_null("MobileHUD")', 'main_scene.mobile_hud')
	var lines := source.split("\n")
	var rewritten := PackedStringArray()
	for line in lines:
		if "img.save_png(" in line:
			if "/home/thanh/" not in line:
				rewritten.append('\timg.save_png("%s")' % args[1])
		else:
			rewritten.append(line)
	var script := GDScript.new()
	script.source_code = "\n".join(rewritten)
	if script.reload() != OK:
		quit(1)
		return
	var fixture := load("res://tests/%s.tscn" % ("CharacterMenuRenderRunner" if kind == "character_menu" else "MapViewRenderRunner")).instantiate() as Node
	fixture.set_script(script)
	root.add_child.call_deferred(fixture)
