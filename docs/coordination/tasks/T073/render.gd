extends Node

const OUT := "res://docs/coordination/tasks/T073/"
var failures := 0
var assertions := 0
var cards := 0

class PreviewPlayer extends Node:
	var inventory := InventoryData.new()
	func get_inventory() -> InventoryData:
		return inventory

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
	check(not button.disabled, "enabled " + button.name)
	for pressed in [true, false]:
		var event := InputEventMouseButton.new()
		event.position = button.get_global_rect().get_center()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = pressed
		Input.parse_input_event(event)
		await get_tree().process_frame
	await settle()

func capture(file: String) -> void:
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	check(image.get_size() == Vector2i(720, 1600), file + " dimensions")
	check(image.save_png(OUT + file + ".png") == OK, file + " saved")

func labels(node: Node) -> String:
	var text := ""
	for label: Label in node.find_children("", "Label", true, false):
		text += label.text + "\n"
	return text

func dataset(panel: ThsMetaPanel, name: String) -> void:
	panel._dataset = name
	panel._page = 0
	(panel._root.get_node("DatasetSelector") as OptionButton).select(panel._datasets.keys().find(name))
	panel._build_filter()
	panel._refresh()
	await settle()

func run() -> void:
	seed(73)
	GameState.reset_meta_runtime_controller()
	var panel := ThsMetaPanel.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	panel.custom_minimum_size = Vector2(680, 0)
	add_child(panel)
	panel.show_view("appearance")
	await dataset(panel, "hair")
	await click(panel._body.get_child(0).find_child("AppearanceEquipButton", true, false))
	var strip := panel.find_child("AppearanceSpriteStrip", true, false)
	check(strip.get_child_count() > 0, "verified hair strip populated")
	var thumbnail := strip.get_node_or_null("AppearanceSprite_hair") as TextureRect
	check(thumbnail != null and thumbnail.texture is Texture2D, "hair Texture2D non-null")
	if thumbnail != null:
		check(thumbnail.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "nearest filtering")
		check(thumbnail.size == Vector2(48, 48), "48x48 thumbnail")
		var plan := panel.AppearanceBridge.build_render_plan_from_runtime_summary(GameState.get_meta_runtime_summary())
		check(thumbnail.texture.resource_path == plan.texture_paths.hair, "bridge texture matches")
	await capture("appearance_sprites")
	await click(panel._body.get_child(0).find_child("AppearanceEquipButton", true, false))
	check(panel.find_child("AppearanceSpriteStrip", true, false).get_child_count() == 0, "unequip reactively clears strip")
	panel.show_view("clan")
	await dataset(panel, "Entities")
	for role: String in ["Leader", "Co-leader", "Member"]:
		var card := panel._body.get_child(0)
		var selector := card.find_child("ClanRoleSelector", true, false) as OptionButton
		selector.select(["Leader", "Co-leader", "Member"].find(role))
		await click(card.find_child("ClanSelectButton", true, false))
		check(GameState.get_meta_runtime_summary().clan.role == role, role + " dispatch")
		check(labels(panel._preview).contains("Session Clan") and labels(panel._preview).contains(role), "reactive header")
		check(labels(panel._body.get_child(0)).contains("Selected"), "reactive Selected badge")
		if role == "Co-leader":
			await capture("clan_selected")
		var first: Node = panel._body.get_child(0)
		GameState.dispatch_meta_command({"type": "tick_dig", "delta_sec": 1})
		check(first == panel._body.get_child(0), "unrelated tick preserves clan cards")
		await click(first.find_child("ClanSelectButton", true, false))
		check(GameState.get_meta_runtime_summary().clan.is_empty(), "clear selection")
	panel.show_view("world")
	await settle()
	var player := PreviewPlayer.new()
	player.inventory.gold = 12347
	add_child(player)
	player.add_to_group("player")
	check(panel._body.get_child_count() == 4, "four world cards")
	var before: Dictionary = GameState.get_meta_runtime_summary()
	var gold := GameState.get_gold()
	for i in range(4):
		var card := panel._body.get_child(i)
		# Later cards can be below the viewport: scroll into view before clicking.
		panel._scroll.ensure_control_visible(card.find_child("WorldRiskButton", true, false))
		await settle()
		await click(card.find_child("WorldRiskButton", true, false))
		var risk := card.find_child("WorldRiskOutput", true, false) as Label
		var expected: Dictionary = GameState.get_meta_runtime_controller().evaluate_death_penalty(panel._datasets[panel._dataset][i], gold)
		check(risk.get_meta("outcome", {}) == expected, "exact risk output zone " + str(i))
		check(risk.text.contains(str(expected.gold_drop_amount)), "exact gold amount displayed")
		check(risk.text.contains("Ingredients: " + ("Yes" if expected.includes_ingredients else "No")), "ingredient risk")
	check(GameState.get_gold() == gold and GameState.get_meta_runtime_summary() == before, "risk preserves gold/revision/full summary")
	check(gold == 12347, "risk uses nonzero live inventory gold")
	panel._scroll.scroll_vertical = 0
	await settle()
	await capture("world_risk")
	for view: String in ThsMetaPanel.VIEWS:
		panel.show_view(view)
		await settle()
		for name: String in panel._datasets:
			await dataset(panel, name)
			for card: Control in panel._body.get_children():
				if card is PanelContainer:
					cards += 1
					check(card.size.x >= 480.0, "card width " + view + "/" + name)
	check(not SaveService.enabled, "saves disabled throughout harness")
	print("T073: %d assertions, %d cards across 15 views/all datasets, %d failures" % [assertions, cards, failures])
	get_tree().quit(1 if failures else 0)
