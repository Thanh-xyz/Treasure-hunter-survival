extends Node
## Local-only art preview. Does not add a gameplay Back slot or card mapping.

const INVENTORY_SCENE := preload("res://sense/ui/inventory/inventory_panel.tscn")
const FRAME := preload("res://assets/treasure_hunter/ui/reference/hotbar_frame.png")
const EMPTY_BACK := preload("res://assets/treasure_hunter/ui/reference/icon_back.png")
const SOURCE_ROOT := "/home/thanh/Documents/1.Projects/assets-ths"
const SOURCE_RELATIVE := "exports/TreasureHunter_UnityPy_images/addressables/sprites/CAB-1e180bb18490c9111462ded94bdb9675/Back_0__5107215105671248968.png"
const SOURCE_SHA256 := "b6239307ee7ea6c0e5db3f8b5c014addd99fce6db3929b1cd2fa50a94278fa92"
const DEFAULT_OUTPUT := "/tmp/th-art-loop-20261128/back-slot-preview"

var _failed := false
var _output := DEFAULT_OUTPUT


class BackVisual extends Control:

	var field: ColorRect
	var icon: TextureRect
	var level: Label


	func build(frame_texture: Texture2D, empty_texture: Texture2D) -> void:
		name = "BackSlotArtPreview"
		custom_minimum_size = InventorySlotUI.SLOT_SIZE
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		field = ColorRect.new()
		field.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		field.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(field)
		var frame := NinePatchRect.new()
		frame.texture = frame_texture
		frame.draw_center = false
		frame.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
		for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
			frame.set_patch_margin(side, 4)
		add_child(frame)
		icon = TextureRect.new()
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(icon)
		level = UiTheme.label("1", 20, UiTheme.C_TEXT)
		level.position = Vector2(44, 44)
		level.size = Vector2(20, 20)
		level.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(level)
		show_visual(empty_texture, false)


	func show_visual(texture: Texture2D, occupied: bool) -> void:
		field.color = InventorySlotUI.REFERENCE_FIELD_RARE if occupied else Color8(32, 32, 32)
		icon.texture = texture
		icon.self_modulate = Color.WHITE if occupied else Color8(143, 139, 143)
		icon.size = texture.get_size() * 2.0
		icon.position = (InventorySlotUI.SLOT_SIZE - icon.size) / 2.0
		level.visible = occupied


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	var configured_output := OS.get_environment("THS_ART_OUTPUT_DIR")
	if not configured_output.is_empty():
		_output = configured_output
	_check(DirAccess.make_dir_recursive_absolute(_output) == OK, "Cannot create preview output directory")
	var source_root := OS.get_environment("THS_SOURCE_ROOT")
	if source_root.is_empty():
		source_root = SOURCE_ROOT
	var source_path := source_root.path_join(SOURCE_RELATIVE)
	_check(FileAccess.get_sha256(source_path) == SOURCE_SHA256, "Back_0 source hash differs or is unavailable")
	if _failed:
		get_tree().quit(1)
		return
	var source_image := Image.load_from_file(source_path)
	_check(source_image != null and source_image.get_size() == Vector2i(26, 26), "Back_0 logical canvas changed")
	if _failed:
		get_tree().quit(1)
		return
	var back_texture := ImageTexture.create_from_image(source_image)

	var surface := Control.new()
	surface.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(surface)
	var panel := INVENTORY_SCENE.instantiate() as InventoryPanel
	surface.add_child(panel)
	var inventory := InventoryData.new()
	inventory.gold = 1000
	var weapon := ItemDatabase.get_item("fire_blade").duplicate() as ItemData
	_check(inventory.add_item(weapon, 1) == 0 and inventory.equip_item(0), "Cannot create the existing weapon fixture")
	panel.setup(inventory)
	panel.open_inventory()
	await _settle()
	var original_nodes := panel.equipment_slots.duplicate()
	var original_rects := {}
	for slot_id in original_nodes:
		original_rects[slot_id] = original_nodes[slot_id].get_global_rect()
	_save_capture("inventory-before-reflow.png")

	# Reparent live display nodes only in this fixture, after their real setup.
	var preview := panel.character_preview
	var parent := preview.get_parent()
	var preview_index := preview.get_index()
	var character_row := HBoxContainer.new()
	character_row.name = "CharacterRowArtPreview"
	character_row.alignment = BoxContainer.ALIGNMENT_CENTER
	character_row.add_theme_constant_override("separation", 8)
	parent.add_child(character_row)
	parent.move_child(character_row, preview_index)
	preview.reparent(character_row, false)
	var rail := VBoxContainer.new()
	rail.name = "RightEquipmentRailArtPreview"
	rail.add_theme_constant_override("separation", 8)
	character_row.add_child(rail)
	var weapon_slot: InventorySlotUI = original_nodes["weapon"]
	var old_weapon_index := weapon_slot.get_index()
	var spacer := Control.new()
	spacer.name = "WeaponSpacerArtPreview"
	spacer.custom_minimum_size = weapon_slot.custom_minimum_size
	weapon_slot.reparent(rail, false)
	panel.equip_grid.add_child(spacer)
	panel.equip_grid.move_child(spacer, old_weapon_index)
	var back_slot := BackVisual.new()
	rail.add_child(back_slot)
	back_slot.build(FRAME, EMPTY_BACK)
	await _settle()

	var back_rect := back_slot.get_global_rect()
	_check(weapon_slot.get_index() == 0 and back_slot.get_index() == 1, "Weapon/Back rail order changed")
	_check(back_rect.position.x >= preview.get_global_rect().end.x, "Back rail is not beside CharacterPreview")
	_check(back_rect.position.y > weapon_slot.get_global_rect().position.y, "Back is not below Weapon")
	_check(get_viewport().get_visible_rect().encloses(back_rect), "Back visual is outside the viewport")
	for slot_id in original_nodes:
		_check(panel.equipment_slots[slot_id] == original_nodes[slot_id], "An original equipment display was replaced: " + slot_id)
		if slot_id != "weapon":
			_check(original_nodes[slot_id].get_global_rect() == original_rects[slot_id], "An unrelated equipment slot moved: " + slot_id)
	_check(not panel.equipment_slots.has("back") and panel.equipment_slots.size() == 7, "Preview leaked into production slot wiring")
	_save_capture("back-empty.png")
	back_slot.show_visual(back_texture, true)
	await _settle()
	_check(back_slot.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "Back preview lost nearest filtering")
	_check(back_rect.encloses(back_slot.icon.get_global_rect()), "Back_0 extends outside its slot")
	_save_capture("back-equipped.png")
	back_slot.show_visual(EMPTY_BACK, false)
	await _settle()
	_save_capture("back-empty-restored.png")

	# The moved existing weapon must keep its actual detail callback.
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = false
	click.position = Vector2(20, 20)
	weapon_slot.gui_input.emit(click)
	await _settle()
	_check(panel.equipment_detail_panel.visible, "Reparenting broke the original weapon detail action")
	_check(panel.equipment_detail_panel.slot_type == "weapon", "Moved weapon action targeted a different slot")
	panel.equipment_detail_panel.close_panel()
	_check(inventory.gold == 1000 and inventory.get_equipped("weapon") == weapon, "Visual state changes mutated authoritative inventory")
	_check(inventory.get_equipped("back") == null, "Preview created unapproved Back equipment state")
	var receipt := {
		"source_sha256": SOURCE_SHA256,
		"distribution_scope": "local_only",
		"preview_only": true,
		"back_rect_logical": [back_rect.position.x, back_rect.position.y, back_rect.size.x, back_rect.size.y],
		"production_slot_count": panel.equipment_slots.size(),
		"passed": not _failed,
	}
	var receipt_file := FileAccess.open(_output.path_join("receipt.json"), FileAccess.WRITE)
	_check(receipt_file != null, "Cannot write preview receipt")
	if receipt_file:
		receipt_file.store_string(JSON.stringify(receipt, "\t") + "\n")
	print("[ART PREVIEW] ", "ALL PASSED" if not _failed else "FAILED", "; output=", _output)
	get_tree().quit(1 if _failed else 0)


func _settle() -> void:
	for _frame in range(4):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw


func _save_capture(filename: String) -> void:
	var image := get_viewport().get_texture().get_image()
	_check(image.save_png(_output.path_join(filename)) == OK, "Cannot save " + filename)


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failed = true
		push_error("[ART PREVIEW] " + message)
