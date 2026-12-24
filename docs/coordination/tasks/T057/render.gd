extends Node

const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const Schedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")
const OUT := "res://docs/coordination/tasks/T057/"
var failures := 0
var cards := 0

func _ready() -> void:
	SaveService.enabled = false
	get_tree().root.size = Vector2i(720, 1600)
	run.call_deferred()

func check(ok: bool, description: String) -> void:
	if not ok:
		failures += 1
		push_error("FAIL: " + description)

func settle() -> void:
	for i in range(8):
		await get_tree().process_frame

func capture(name_text: String) -> void:
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), name_text + " dimensions")
	check(image.save_png(OUT + name_text + ".png") == OK, "save " + name_text)

func inspect(panel: Control, context: String) -> void:
	for card in panel._body.get_children():
		if not card is PanelContainer or card.is_queued_for_deletion():
			continue
		cards += 1
		check(card.size.x >= 480.0, "%s width %.1f" % [context, card.size.x])
		var labels := ""
		for label: Label in card.find_children("", "Label", true, false):
			labels += label.text + "\n"
			check(not label.text.contains("res://"), context + " path leaked")
			if panel.current_view == "companions":
				check(not label.text.contains("0.0:"), context + " numeric stat label")
		var icon: TextureRect = card.get_meta("icon_node")
		check(icon.texture != null, context + " texture")
		if panel.current_view == "companions" or labels.contains("Ironbark Greaves") or labels.contains("Ember Treads"):
			check(icon.texture.resource_path != MetaPanel.SpriteCatalog.FALLBACK, context + " question icon")
		check(icon.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, context + " nearest filter")

func run() -> void:
	seed(57)
	var backdrop := ColorRect.new()
	backdrop.color = Color("192128")
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(backdrop)
	var panel := MetaPanel.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.custom_minimum_size = Vector2(680, 0)
	add_child(panel)
	await settle()
	for view: String in MetaPanel.VIEWS:
		panel.show_view(view)
		await settle()
		if view in ["crafting", "companions"]:
			await capture(view)
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._build_filter()
			panel._refresh()
			await settle()
			inspect(panel, view + "/" + dataset)
			# Every companion page, not only the first eight catalog entries.
			if view == "companions":
				while not panel._next.disabled:
					panel._turn_page(1)
					await settle()
					inspect(panel, view + "/" + dataset)
		print("PASS view/datasets: " + view)
	panel.queue_free()
	backdrop.queue_free()
	await settle()
	var main := preload("res://sense/Main.tscn").instantiate()
	add_child(main)
	await settle()
	main.startup_gate._choose_local()
	await settle()
	var hud: MobileHUD = main.mobile_hud
	main.process_mode = Node.PROCESS_MODE_DISABLED
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	hud._on_world_boss_timer(GameState.current_zone, INF)
	hud._refresh_schedule_timers()
	var regex := RegEx.new()
	regex.compile("^[0-9]{2,}:[0-9]{2}:[0-9]{2}$")
	check(regex.search(hud._arena_timer_label.text) != null, "Arena HH:MM:SS")
	check(hud._chest_timer_label.text == "--:--:--", "unpublished chest")
	check(hud._chest_timer_label.tooltip_text.contains("UTC boundary only"), "honest reset tooltip")
	hud._on_world_boss_timer("not-current-zone", -99.0)
	check(hud._boss_deadline_ms == -1, "foreign zone ignored")
	hud._on_world_boss_timer(GameState.current_zone, -120.0)
	hud._refresh_schedule_timers()
	check(hud._boss_timer_label.text == "00:02:00", "active boss precedence")
	# Monotonic deadline keeps ticking even if no new spawner signal arrives.
	hud._boss_deadline_ms -= 1000
	hud._refresh_schedule_timers()
	check(hud._boss_timer_label.text == "00:01:59", "boss decremented")
	hud._on_zone_entered(GameState.current_zone)
	check(hud._boss_deadline_ms == -1, "zone clears live override")
	var now := int(Time.get_unix_time_from_system())
	check(hud._boss_timer_label.text == Schedule.resolve_hud_event_timers(now).boss.formatted, "scheduled fallback")
	# Exercise the real 1 Hz path while the game is paused/disabled.
	hud._arena_timer_label.text = "sentinel"
	hud._schedule_tick = 0.0
	hud._process(0.01)
	check(regex.search(hud._arena_timer_label.text) != null, "tick refresh")
	hud._arena_timer_label.text = "sentinel"
	hud._process(0.1)
	check(hud._arena_timer_label.text == "sentinel", "throttled below 1 Hz")
	hud._refresh_schedule_timers()
	await capture("hud")
	print("T057: 15 views/all datasets/all companion pages, %d cards, %d failures" % [cards, failures])
	get_tree().quit(1 if failures else 0)
