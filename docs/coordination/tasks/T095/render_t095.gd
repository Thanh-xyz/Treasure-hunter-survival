extends Node
const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const Collections = preload("res://sense/systems/collections/ths_collections_artifacts_bridge.gd")
const OUT := "res://docs/coordination/tasks/T095/"
var panel: PanelContainer
var failures := 0
var checked := 0
var verified: Dictionary = {}

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		print("FAIL: " + message)

func settle() -> void:
	for i in range(3):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw

func select_dataset(key: String) -> void:
	var selector := panel.find_child("DatasetSelector", true, false) as OptionButton
	var index: int = panel._datasets.keys().find(key)
	check(index >= 0, "dataset " + key)
	selector.select(index)
	selector.item_selected.emit(index)
	await settle()

func verify_cards() -> void:
	for card: PanelContainer in panel._body.get_children():
		check(card.size.x >= 480, "card >=480px")
		check(card.get_global_rect().end.x <= 720, "no horizontal overflow")
		var icon := card.get_meta("icon_node") as TextureRect
		check(icon.texture != null, "Texture2D")
		var path := icon.texture.resource_path if icon.texture != null else ""
		check(not path.contains("question") and verified.has(path), "verified non-question artwork " + path)
		var value: Dictionary = card.get_meta("bridge_card")
		if value.has("rarity"):
			check(card.get_theme_stylebox("panel").border_color == Color(value.rarity.border_hex), "bridge rarity border")
		checked += 1

func _ready() -> void:
	get_window().size = Vector2i(720, 1600)
	get_tree().root.content_scale_size = Vector2i(720, 1600)
	var manifest: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://docs/architecture/asset-manifest.json"))
	for entry: Dictionary in manifest.assets:
		if entry.get("provenance", {}).get("status") == "verified" and entry.provenance.get("commercial_use") == "yes":
			verified["res://" + str(entry.target_path)] = true
	panel = MetaPanel.new()
	panel.position = Vector2(16, 16)
	panel.size = Vector2(688, 1568)
	panel.current_view = "collections"
	add_child(panel)
	await settle()
	check(panel._tabs.size() == 15, "15 views retained")
	check(panel.find_child("CollectionsOverview", true, false) != null, "collections overview")
	for section_index in range(7):
		panel._filter.select(section_index)
		panel._filter.item_selected.emit(section_index)
		await settle()
		var expected := Collections.get_collection_cards_page(1, 8, str(panel._filter_values[section_index]))
		check(panel._body.get_child_count() == expected.items.size(), "section page count")
		for i in range(expected.items.size()):
			check(panel._body.get_child(i).get_meta("bridge_card") == expected.items[i], "exact section projection")
		verify_cards()
		if expected.total_pages > 1:
			panel._next.pressed.emit()
			await settle()
			check(panel._page == 1, "next page")
			verify_cards()
			panel._previous.pressed.emit()
			await settle()
			check(panel._page == 0, "previous page")
	panel._filter.select(0)
	panel._filter.item_selected.emit(0)
	await settle()
	get_viewport().get_texture().get_image().save_png(OUT + "collections.png")
	await select_dataset("Artifact cards")
	verify_cards()
	get_viewport().get_texture().get_image().save_png(OUT + "artifacts.png")
	for i in range(1, ceili(float(Collections.get_artifact_cards().size()) / 8)):
		panel._next.pressed.emit()
		await settle()
		verify_cards()
	panel.show_view("events")
	await settle()
	var label: Label = panel._events_countdown
	var overview: Dictionary = label.get_meta("overview")
	var regex := RegEx.new()
	regex.compile("UTC Daily Reset  ·  [0-9]{2}:[0-9]{2}:[0-9]{2}")
	check(regex.search(label.text) != null, "HH:MM:SS UTC banner")
	check(label.text.contains("Next World Event"), "world countdown")
	var first_card: int = panel._body.get_child(0).get_instance_id()
	panel._scroll.scroll_vertical = 20
	await get_tree().create_timer(1.2).timeout
	check(label.get_meta("overview").daily_reset.remaining_sec != overview.daily_reset.remaining_sec, "live second tick")
	check(panel._body.get_child(0).get_instance_id() == first_card, "tick never rebuilds cards")
	check(panel._scroll.scroll_vertical == 20, "tick preserves scroll")
	panel._scroll.scroll_vertical = 0
	await settle()
	get_viewport().get_texture().get_image().save_png(OUT + "events.png")
	for category: String in ["daily", "game", "season", "vip"]:
		await select_dataset(category)
		check(panel._body.get_child_count() > 0, category + " nonempty")
		var pages := maxi(1, ceili(float(EventsBridgeCount(category)) / 8))
		for page in range(pages):
			verify_cards()
			if page < pages - 1:
				panel._next.pressed.emit()
				await settle()
		get_viewport().get_texture().get_image().save_png(OUT + category + ".png")
	for view: String in panel.VIEWS:
		panel.show_view(view)
		await settle()
		check(panel._tabs.size() == 15, "view navigation " + view)
	print("T095: %d cards verified; %d failures; 15 views navigated" % [checked, failures])
	get_tree().quit(0 if failures == 0 else 1)

func EventsBridgeCount(category: String) -> int:
	return preload("res://sense/systems/events/ths_events_vip_presentation_bridge.gd").get_event_cards(category).size()
