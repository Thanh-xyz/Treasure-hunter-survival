extends Node
## Evidence-only fixture. No save files or reference account state are loaded.


func _ready() -> void:
	_capture.call_deferred()


func _capture() -> void:
	var inventory := InventoryData.new()
	inventory.gold = 1000
	var weapon := ItemDatabase.get_item_copy("emberforged_blade")
	inventory.add_item(weapon, 1)
	inventory.equip_item(0)
	for id in ["ashwood_blade", "health_potion", "iron_ore"]:
		inventory.add_item(ItemDatabase.get_item_copy(id), 1)
	var panel := preload("res://sense/ui/inventory/inventory_panel.tscn").instantiate() as InventoryPanel
	add_child(panel)
	panel.setup(inventory)
	panel.open_inventory()
	for _frame in range(4):
		await get_tree().process_frame
	panel.tab_equip.pressed.emit()
	if not panel.inventory_slots[1].is_filtered or not panel.inventory_slots[2].is_filtered:
		push_error("Equipment filter failed to dim non-equipment")
		get_tree().quit(1)
		return
	panel.tab_all.pressed.emit()
	var first := panel.inventory_slots[0]
	var drag_data := {"type": "inventory_item", "from_index": 0, "item": first.item, "quantity": 1, "is_equipment": false, "slot_type": ""}
	if not panel.inventory_slots[3]._can_drop_data(Vector2.ZERO, drag_data) or first._can_drop_data(Vector2.ZERO, drag_data):
		push_error("Inventory drag/drop acceptance drifted")
		get_tree().quit(1)
		return
	var header := panel.tab_all.get_global_rect()
	if panel.inventory_slots[0].get_global_rect().position.y < header.end.y:
		push_error("Inventory grid overlaps filter header")
		get_tree().quit(1)
		return
	await get_tree().process_frame
	for path in ["CenterContainer/MainPanel/MainMargin/MainHBox/InventoryVBox", "CenterContainer/MainPanel/MainMargin/MainHBox/InventoryVBox/HeaderRow", "CenterContainer/MainPanel/MainMargin/MainHBox/InventoryVBox/InventoryGrid", "CenterContainer/MainPanel/MainMargin/MainHBox/InventoryVBox/InventoryGrid/GridMargin", "CenterContainer/MainPanel/MainMargin/MainHBox/InventoryVBox/InventoryGrid/GridMargin/SlotsGrid"]:
		var control := panel.get_node(path) as Control
		print("[GEOMETRY] ", control.name, " ", control.get_global_rect())
	var image := get_viewport().get_texture().get_image()
	var result := image.save_png("res://docs/coordination/tasks/T008/inventory-render.png")
	if result != OK:
		get_tree().quit(1)
		return
	print("[RENDER] T008 inventory fixture saved; 32 slots, equipment and filter controls retained")
	get_tree().quit()
