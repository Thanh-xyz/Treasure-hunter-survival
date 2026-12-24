extends Node
## Deterministic secondary proof for the other two approved presenters.

func _ready() -> void:
	_render.call_deferred()


func _render() -> void:
	var bg := ColorRect.new()
	bg.color = Color("1f1c22")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var inv := InventoryData.new()
	inv.add_item(ItemDatabase.get_item("emberforged_blade"), 1)
	inv.equip_item(0)
	var crafting := CraftingPanel.new()
	crafting.position = Vector2(20, 40)
	crafting.size = Vector2(680, 850)
	bg.add_child(crafting)
	crafting.set_player_inventory(inv)
	var recipes := RecipeDatabase.get_all_recipes()
	assert(not recipes.is_empty())
	crafting._on_recipe_selected(recipes[0])
	var gear := GearSlotPanel.new()
	gear.position = Vector2(40, 950)
	gear.size.x = 640
	bg.add_child(gear)
	gear.setup(inv, "weapon")
	for i in range(5):
		await get_tree().process_frame
	assert(crafting.selected_recipe == recipes[0])
	assert(crafting.craft_button.disabled)
	assert(gear.inventory.get_equipped("weapon") != null)
	var err := get_viewport().get_texture().get_image().save_png("res://docs/coordination/tasks/T009/crafting-gear-render.png")
	print("[T009] crafting selection, unavailable craft and worn item: PASS; render: ", error_string(err))
	get_tree().quit(0 if err == OK else 1)
