extends Node

const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const OUT := "res://docs/coordination/tasks/T052/"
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

func inspect(panel: Control, context: String) -> void:
	for card in panel._body.get_children():
		if not card is PanelContainer or card.is_queued_for_deletion():
			continue
		cards += 1
		check(card.size.x >= 480.0, "%s width %.1f" % [context, card.size.x])
		for label: Label in card.find_children("", "Label", true, false):
			check(not label.text.contains("res://"), context + " resource path in label")
		var icon: TextureRect = card.get_meta("icon_node")
		check(icon.texture != null, context + " missing texture")
		check(icon.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, context + " texture filter")

func run() -> void:
	seed(52)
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
		inspect(panel, view)
		if view in ["crafting", "companions", "appearance"]:
			await RenderingServer.frame_post_draw
			check(get_viewport().get_texture().get_image().save_png(OUT + view + ".png") == OK, "save " + view)
		# Secondary datasets share the same card builder; exercise each explicitly.
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._build_filter()
			panel._refresh()
			await settle()
			inspect(panel, view + "/" + dataset)
			if view == "crafting" and dataset.begins_with("Equipment templates"):
				var first: PanelContainer = panel._body.get_child(0)
				check((first.get_meta("icon_node") as TextureRect).texture.resource_path == "res://assets/gridwright/Icons/helmet_iron.png", "actual template icon loaded")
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
	check(hud.player != null, "real player bound")
	main.process_mode = Node.PROCESS_MODE_DISABLED
	hud.process_mode = Node.PROCESS_MODE_DISABLED
	hud.show_toast("An elite Alpha Bristle Boar prowls nearby", Color.YELLOW)
	hud.show_toast("An elite Bramble Snake prowls nearby", Color.YELLOW)
	hud.show_toast("World boss Mire King has risen in the wilds!", Color.YELLOW)
	await settle()
	check(hud._toast_box.get_child_count() == 2, "ticker bounded to two lines")
	var ticker: PanelContainer = hud._toast_box.get_parent()
	check(ticker.visible, "ticker visible with notices")
	check(ticker.position.y >= 160 and ticker.get_rect().end.y < 300, "ticker below buttons and above player")
	check(ticker.position.x >= 190 and ticker.get_rect().end.x <= 530, "ticker clear of side stats")
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), "full resolution HUD")
	check(image.save_png(OUT + "hud.png") == OK, "save HUD")
	# Allow normal tween expiry and assert that the empty frame disappears.
	hud.process_mode = Node.PROCESS_MODE_ALWAYS
	await get_tree().create_timer(2.6).timeout
	check(hud._toast_box.get_child_count() == 0 and not ticker.visible, "empty ticker hidden after expiry")
	print("T052: 15 views/all datasets, %d cards checked, %d failures" % [cards, failures])
	get_tree().quit(1 if failures else 0)
