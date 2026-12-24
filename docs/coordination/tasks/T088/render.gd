extends Node
const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const Bridge = preload("res://sense/systems/viking/ths_viking_shop_bridge.gd")
var panel: PanelContainer
var failures := 0
var assertions := 0

func check(ok: bool, message: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		push_error("T088 FAIL: " + message)

func frames() -> void:
	for i in range(5):
		await get_tree().process_frame

func click(node: Control) -> void:
	check(node != null and not node.disabled, "click enabled: " + node.name)
	var position := node.get_global_rect().get_center()
	for down: bool in [true, false]:
		var event := InputEventMouseButton.new()
		event.position = position
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = down
		Input.parse_input_event(event)
		await get_tree().process_frame
	await frames()

func capture(file: String) -> void:
	await RenderingServer.frame_post_draw
	check(get_viewport().get_texture().get_image().save_png("res://docs/coordination/tasks/T088/" + file) == OK, "capture " + file)

func _ready() -> void:
	get_window().size = Vector2i(720, 1600)
	GameState.reset_meta_runtime_controller()
	var bg := ColorRect.new()
	bg.color = Color("10151c")
	bg.size = Vector2(720, 1600)
	add_child(bg)
	panel = MetaPanel.new()
	panel.position = Vector2(12, 14)
	panel.size = Vector2(696, 1572)
	add_child(panel)
	await frames()
	check(panel.VIEWS.size() == 15, "15 views preserved")
	var revision: int = GameState.get_meta_runtime_summary().revision
	check(panel.get_node_or_null("missing") == null, "scene ready")
	for outcome: String in ["win", "draw", "loss"]:
		for key: String in ["win", "draw", "loss"]:
			check(panel._arena_buttons[key].disabled, "result disabled without match")
		await click(panel._arena_buttons.start)
		var started: Dictionary = GameState.get_meta_runtime_summary()
		revision += 1
		check(started.revision == revision and started.arena.match_active, "start revision and active")
		check(panel._arena_buttons.start.disabled, "start disabled when active")
		check(panel._arena_status.text.contains("Match active"), "reactive active header")
		await click(panel._arena_buttons[outcome])
		var settled: Dictionary = GameState.get_meta_runtime_summary()
		revision += 1
		check(settled.revision == revision and not settled.arena.match_active, "settle revision and inactive")
		check(settled.arena.wins == 1, "win count")
		check(settled.arena.draws == (0 if outcome == "win" else 1), "draw count")
		check(settled.arena.losses == (1 if outcome == "loss" else 0), "loss count")
		check(panel._arena_status.text.contains("Score: %d" % settled.arena.score), "reactive score")
		check(panel._arena_status.text.contains("Wins: %d · Losses: %d · Draws: %d" % [settled.arena.wins, settled.arena.losses, settled.arena.draws]), "reactive counters")
		check(panel._arena_status.text.contains("No active match"), "reactive inactive header")
		print("T088 ", outcome, " revision=", revision, " score=", settled.arena.score, " W/L/D=", settled.arena.wins, "/", settled.arena.losses, "/", settled.arena.draws)
	await capture("arena_scoreboard.png")
	panel.show_view("viking")
	await frames()
	check(Bridge.verify_viking_icons().ok, "bridge verification")
	check(panel._datasets.Overview == Bridge.get_viking_overview(), "overview from bridge")
	var verified := 0
	while true:
		for card: PanelContainer in panel._body.get_children():
			check(card.size.x >= 480 and card.size.x <= 696, "full width card " + str(card.size.x))
			var icon: TextureRect = card.get_meta("icon_node")
			check(icon.texture is Texture2D, "non-null Texture2D")
			var index: int = panel._page * panel.PAGE_SIZE + card.get_index()
			check(icon.texture.resource_path == Bridge.get_viking_presentation_cards()[index].icon_path, "exact bridge icon")
			verified += 1
		if panel._page == 0:
			await capture("viking_cards.png")
		if panel._next.disabled:
			break
		panel._turn_page(1)
		await frames()
	check(verified == Bridge.get_viking_presentation_cards().size(), "all cards verified")
	print("T088 verified cards=", verified)
	for view: String in panel.VIEWS:
		panel.show_view(view)
		await frames()
		check(panel.current_view == view and panel._body.get_child_count() > 0, "preserved view " + view)
	GameState.reset_meta_runtime_controller("client")
	panel.show_view("arena")
	await frames()
	for action: Button in panel._arena_buttons.values():
		check(action.disabled, "client cannot dispatch")
	print("T088 assertions=", assertions, " failures=", failures)
	get_tree().quit(0 if failures == 0 else 1)
