extends Node

const OUT := "res://docs/coordination/tasks/T083/"
var failures := 0
var assertions := 0
var cards := 0

func _ready() -> void:
	SaveService.enabled = false
	get_tree().root.size = Vector2i(720, 1600)
	run.call_deferred()

func check(ok: bool, message: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + message)

func settle() -> void:
	for i in range(8):
		await get_tree().process_frame

func click(button: Button) -> void:
	check(not button.disabled, "button enabled")
	for pressed in [true, false]:
		var event := InputEventMouseButton.new()
		event.position = button.get_global_rect().get_center()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = pressed
		Input.parse_input_event(event)
		await get_tree().process_frame
	await settle()

func labels(node: Node) -> String:
	var text := ""
	for label: Label in node.find_children("", "Label", true, false):
		text += label.text + "\n"
	return text

func dataset(panel: ThsMetaPanel, key: String) -> void:
	panel._dataset = key
	panel._page = 0
	(panel._root.get_node("DatasetSelector") as OptionButton).select(panel._datasets.keys().find(key))
	panel._build_filter()
	panel._refresh()
	await settle()

func capture(file: String) -> void:
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), "720x1600 " + file)
	check(image.save_png(OUT + file + ".png") == OK, "saved " + file)

func countable_page(panel: ThsMetaPanel) -> void:
	var rows: Array = panel._datasets.Quests
	for index in range(rows.size()):
		var evaluation := panel.QuestProgression.evaluate_quest_progress(rows[index].id, {"count": 0, "level_index": 0})
		if evaluation.ready is bool:
			panel._page = index / panel.PAGE_SIZE
			panel._refresh()
			await settle()
			return

func run() -> void:
	seed(83)
	GameState.reset_meta_runtime_controller()
	var panel := ThsMetaPanel.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.custom_minimum_size = Vector2(680, 0)
	add_child(panel)
	panel.show_view("codex")
	await countable_page(panel)
	var button := panel._body.find_child("QuestProgressButton", true, false) as Button
	check(button != null, "countable quest present")
	if button == null:
		get_tree().quit(1)
		return
	var action: HBoxContainer = button.get_parent()
	var id: int = action.get_meta("quest_id")
	var initial: Dictionary = action.get_meta("evaluation")
	var revision: int = GameState.get_meta_runtime_summary().revision
	panel._scroll.ensure_control_visible(button)
	await settle()
	await click(button)
	var summary: Dictionary = GameState.get_meta_runtime_summary()
	check(summary.revision == revision + 1, "click increments revision")
	check(summary.quest_progress_counts.tracked == 1, "one tracked quest")
	check(labels(panel._preview).contains("Session Quests · Tracked: 1 · Ready: %d" % summary.quest_progress_counts.ready), "header from runtime counts")
	check(panel._session_quests[str(id)].progress.count == 1, "absolute counter incremented")
	check(labels(panel._body).contains("Ready" if initial.target_count <= 1 else "In Progress (1/%s)" % str(int(initial.target_count))), "live badge")
	var first: Node = panel._body.get_child(0)
	GameState.dispatch_meta_command({"type": "tick_dig", "delta_sec": 1})
	check(first == panel._body.get_child(0), "unrelated ticks preserve cards")
	panel.show_view("events")
	panel.show_view("codex")
	await countable_page(panel)
	check(panel._session_quests[str(id)].progress.count == 1, "counter survives navigation")
	# A second click must use the latest counter rather than a stale closure.
	button = panel._body.find_child("QuestProgressButton", true, false) as Button
	panel._scroll.ensure_control_visible(button)
	await settle()
	await click(button)
	check(panel._session_quests[str(id)].progress.count == 2, "second click increments to two")
	# Reach a real published threshold through the same dispatch API.
	var progress: Dictionary = panel._session_quests[str(id)].progress.duplicate(true)
	progress.count = initial.target_count
	var reply: Dictionary = GameState.dispatch_meta_command({"type": "record_quest_progress", "quest_id": id, "progress": progress})
	check(reply.ok, "published threshold accepted")
	await settle()
	check(labels(panel._preview).contains("Tracked: 1 · Ready: 1"), "ready header reactive")
	check(labels(panel._body).contains("Ready"), "ready badge reactive")
	var tracked_button := panel._body.find_child("QuestProgressButton", true, false)
	var tracked_card := tracked_button.get_parent().get_parent().get_parent().get_parent() as Control
	panel._scroll.scroll_vertical = int(tracked_card.position.y)
	await settle()
	await capture("codex_quests")
	for view: String in ["clan", "events", "leaderboards", "codex", "collections", "bestiary", "viking", "final_war", "economy"]:
		panel.show_view(view)
		await settle()
		for key: String in panel._datasets:
			await dataset(panel, key)
			for card: Control in panel._body.get_children():
				if not card is PanelContainer:
					continue
				cards += 1
				var path: String = card.get_meta("icon_path", "")
				check(card.size.x >= 480, "wide card " + view + "/" + key)
				check(not path.is_empty() and path != panel.SpriteCatalog.FALLBACK and not path.contains("icon_question"), "non-question icon " + view + "/" + key)
				check(ResourceLoader.exists(path), "existing icon " + path)
				check((card.get_meta("icon_node") as TextureRect).texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "nearest art")
			if view == "clan" and key == "Entities":
				await capture("clan_icons")
			if view == "events" and key == "Daily activities":
				await capture("events_icons")
	# Ensure unresolved/stat objectives never expose a manual counter.
	panel.show_view("codex")
	await settle()
	for row: Dictionary in panel._datasets.Quests:
		var evaluation := panel.QuestProgression.evaluate_quest_progress(row.id, {"count": 0, "level_index": 0})
		if not evaluation.ready is bool:
			var holder := VBoxContainer.new()
			add_child(holder)
			panel._build_quest_action(holder, row)
			check(holder.find_child("QuestProgressButton", true, false) == null, "unresolved quest has no counter")
			holder.queue_free()
	check(not SaveService.enabled, "saves disabled")
	print("T083: %d assertions, %d cards, %d failures" % [assertions, cards, failures])
	get_tree().quit(1 if failures else 0)
