extends Node
const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const War = preload("res://sense/systems/final_war/ths_final_war_presentation_bridge.gd")
const Sprites = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const OUT := "res://docs/coordination/tasks/T091/"
var panel: PanelContainer
var failures := 0
var assertions := 0
var paths: Dictionary = {}

func check(ok: bool, message: String) -> void:
	assertions += 1
	if not ok:
		failures += 1
		push_error("T091 FAIL: " + message)

func frames() -> void:
	for i in range(6):
		await get_tree().process_frame

func capture(file: String) -> void:
	await RenderingServer.frame_post_draw
	check(get_viewport().get_texture().get_image().save_png(OUT + file) == OK, "capture " + file)

func texts(node: Node) -> String:
	var result: String = node.text + "\n" if node is Label else ""
	for child: Node in node.get_children():
		result += texts(child)
	return result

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
	check(panel.VIEWS.size() == 15, "15 views")
	var revision: int = GameState.get_meta_runtime_summary().revision
	var final_cards := 0
	var total := 0
	for view: String in ["final_war", "arena", "viking"]:
		panel.show_view(view)
		await frames()
		if view == "final_war":
			check(panel._datasets["Published cards"] == War.get_final_war_cards(), "all raw bridge cards unchanged")
			check(panel._summary.visible and panel._summary.text.contains("Event calendar, points and reward formulas: unpublished on wiki"), "honest summary")
		for dataset: String in panel._datasets:
			panel._dataset = dataset
			panel._page = 0
			panel._build_filter()
			panel._refresh()
			await frames()
			while true:
				for card: PanelContainer in panel._body.get_children():
					var icon: TextureRect = card.get_meta("icon_node")
					check(card.size.x >= 480 and card.size.x <= 696, "card width " + str(card.size.x))
					check(icon.texture is Texture2D, "Texture2D")
					var path: String = icon.texture.resource_path if icon.texture != null else ""
					check(path != Sprites.FALLBACK and path.begins_with(Sprites.ROOT) and ResourceLoader.exists(path), "licensed non-question icon " + path)
					check(icon.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "nearest filtering")
					paths[path] = true
					total += 1
					if view == "final_war":
						var source: Dictionary = War.get_final_war_cards()[panel._page * panel.PAGE_SIZE + card.get_index()]
						check(texts(card).contains(source.title) and texts(card).contains(source.subtitle), "bridge title/subtitle")
						for detail: String in source.details:
							check(texts(card).contains(detail), "exact bridge detail " + detail)
						if source.icon_path != Sprites.FALLBACK:
							check(path == source.icon_path, "preserve resolved bridge icon")
						final_cards += 1
				if dataset == panel._datasets.keys()[0]:
					await capture(view + ("" if panel._page == 0 else "_page" + str(panel._page + 1)) + ".png")
					panel._scroll.scroll_vertical = 100000
					await frames()
					await capture(view + "_page" + str(panel._page + 1) + "_bottom.png")
				if panel._next.disabled:
					break
				panel._turn_page(1)
				await frames()
	check(final_cards == 10, "all 10 Final War cards across both pages")
	check(GameState.get_meta_runtime_summary().revision == revision, "browsing does not mutate runtime")
	for view: String in panel.VIEWS:
		panel.show_view(view)
		await frames()
		check(panel._body.get_child_count() > 0, "preserved view " + view)
	panel.show_view("arena")
	await frames()
	for outcome: String in ["start", "win"]:
		check(not panel._arena_buttons[outcome].disabled, "arena control enabled " + outcome)
		panel._arena_buttons[outcome].pressed.emit()
		await frames()
	check(GameState.get_meta_runtime_summary().arena.wins == 1, "arena actions preserved")
	GameState.reset_meta_runtime_controller("client")
	panel.show_view("arena")
	await frames()
	for action: Button in panel._arena_buttons.values():
		check(action.disabled, "client guard")
	var file := FileAccess.open(OUT + "icon_paths.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(paths.keys(), "  ") + "\n")
	file.close()
	print("T091 assertions=", assertions, " cards=", total, " final_war_cards=", final_cards, " failures=", failures)
	get_tree().quit(0 if failures == 0 else 1)
