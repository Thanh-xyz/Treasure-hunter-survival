extends Node

const MetaPanel = preload("res://sense/ui/mobile/ths_meta_panel.gd")
const OUT := "res://docs/coordination/tasks/T050/"

func _ready() -> void:
	get_viewport().size = Vector2i(720, 1600)
	run.call_deferred()

func run() -> void:
	print("T050 harness start")
	for view: String in ["gear", "world", "arena", "crafting"]:
		print("T050 building " + view)
		var backdrop := ColorRect.new()
		backdrop.color = Color("192128")
		backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		add_child(backdrop)
		var panel := MetaPanel.new()
		panel.name = "RenderedMetaPanel"
		panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		panel.custom_minimum_size = Vector2(680, 0)
		add_child(panel)
		for i in range(12):
			await get_tree().process_frame
		panel.show_view(view)
		print("T050 view created " + view)
		for i in range(12):
			await get_tree().process_frame
		for card in panel._body.get_children():
			if card is PanelContainer:
				assert(card.size.x >= 480.0, "%s card width %.1f" % [view, card.size.x])
				var labels := card.find_children("", "Label", true, false)
				for label: Label in labels:
					assert(label.size.x >= 350.0, "%s label width %.1f" % [view, label.size.x])
		await RenderingServer.frame_post_draw
		print("T050 saving " + view)
		get_viewport().get_texture().get_image().save_png(OUT + view + ".png")
		panel.queue_free()
		backdrop.queue_free()
		await get_tree().process_frame
	print("T050 render/layout assertions PASS: gear, world, arena, crafting")
	get_tree().quit()
