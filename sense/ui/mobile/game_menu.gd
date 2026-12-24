class_name GameMenu
extends Control
## Right-side menu drawer and tabbed pages (portrait): Hero, Pet, Mount, Quest,
## Map, Village, System. Each page is rebuilt from GameState/QuestService when shown or when
## the underlying data changes. The world keeps simulating behind the overlay.

signal closed

const ThsPlayerStatsBridge := preload("res://sense/systems/player/ths_player_stats_bridge.gd")

const TABS := ["hero", "pet", "mount", "quest", "map", "village", "system"]
const ThsMetaPanelScript := preload("res://sense/ui/mobile/ths_meta_panel.gd")
const META_ROUTES := ThsMetaPanelScript.VIEWS
const TAB_TITLES := {
	"hero": "Character", "pet": "Pets", "mount": "Mounts", "quest": "Quests",
	"map": "World Map", "village": "Homestead", "system": "System",
	"arena": "Arena", "clan": "Clan", "final_war": "Final War", "viking": "Viking",
	"events": "Events / VIP", "collections": "Collections", "leaderboards": "Leaderboards",
	"companions": "Companions", "bestiary": "Bestiary",
	"economy": "Economy", "codex": "Codex",
	"gear": "Gear", "world": "World",
	"crafting": "Crafting", "appearance": "Appearance",
}
# Quest screen art comes from the original Ember UI kit (ArtCatalog IDs, ART_BIBLE.md §6).
const QUEST_ICON_SCALE := 3   # 16 px icons drawn at 48 px

# T010/T013 live drawer, measured at the 720 × 1600 logical viewport.
# Unsupported account routes stay disabled; meta routes expose reference data
# only, never pretend to provide live account services or ranking results.
const DRAWER_ROWS := [
	["CỬA HÀNG", ""], ["Bộ sưu tập", "collections"], ["Hộp Thư", ""], ["Chợ", ""],
	["Cái ví", ""], ["Bang hội", "clan"], ["Sự kiện", "events"], ["Nhiệm vụ", "quest"],
	["Bảng xếp hạng", "leaderboards"], ["Tự động hóa", ""], ["Bạn Bè", ""], ["Cài Đặt", "system"],
	["Giúp đỡ", ""], ["Đổi quà", ""], ["Cộng đồng", ""], ["Thoát an toàn", ""],
	["Companions", "companions"], ["Bestiary", "bestiary"],
	["Economy", "economy"], ["Codex", "codex"],
	["Gear", "gear"], ["World", "world"],
	["Crafting", "crafting"], ["Appearance", "appearance"],
]
const MENU_CHROME := preload("res://assets/treasure_hunter/ui/buttons/button_0_7104.png")
const MENU_CLOSE := preload("res://assets/treasure_hunter/ui/buttons/button_close_6576.png")
const MENU_BACK := preload("res://assets/treasure_hunter/ui/buttons/button_back_6069.png")
const MENU_ICON := preload("res://assets/treasure_hunter/ui/buttons/button_menu_6002.png")
const MENU_GOLD := Color("bba54b")

# Authentic Treasure Hunter UI Textures & Icons for Character Screen
const POWER_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_power_725.png")
const HEALTH_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_health.png")
const DAMAGE_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_damage.png")
const DEFENSE_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_defense.png")
const SPEED_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_speed.png")
const COOLDOWN_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_cool_down.png")
const CRITICAL_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_critical.png")
const CRITICAL_BONUS_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_critical_bonus.png")
const LIFE_STEAL_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_life_steal.png")
const COUNTERATTACK_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_counterattack.png")
const BLOCK_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_block.png")
const LUCK_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_luck.png")
const TITLE_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_title.png")

const SLOT_HELMET_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_helmet.png")
const SLOT_ARMOR_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_armor.png")
const SLOT_BOOTS_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_boot.png")
const SLOT_MOUNT_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_horse.png")
const SLOT_WEAPON_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_weapon.png")
const SLOT_BACK_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_back.png")
const SLOT_PET_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_pet.png")
const SLOT_TITLE_TEX := preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_title_6616.png")
const AVATAR_BG_TEX := preload("res://assets/treasure_hunter/animations/general/bg_avatar_6481.png")

# Authentic Treasure Hunter UI Textures & Icons for World Map
const MAP_MAIN_VILLAGE_ICON := preload("res://assets/treasure_hunter/animations/general/main_village.png")
const MAP_CAMPFIRE_ICON := preload("res://assets/treasure_hunter/animations/general/craft_5842.png")
const MAP_WATER_TEX := preload("res://assets/treasure_hunter/map/terrain/water_6590.png")
const MAP_GRASS_TILE := preload("res://assets/treasure_hunter/animations/general/grass_6328.png")
const MAP_GRASS_TUFT := preload("res://assets/treasure_hunter/animations/general/grass_5908.png")
const MAP_GRASS_PATCH := preload("res://assets/treasure_hunter/animations/general/grass0_7452.png")
const MAP_TOWN_HALL := preload("res://assets/treasure_hunter/map/buildings/town_hall_level1.png")
const MAP_PINE_TREE := preload("res://assets/treasure_hunter/map/nature/tree_pine_tall.png")
const MAP_LAKE_ROCK := preload("res://assets/treasure_hunter/map/nature/lake_rock_huge.png")
const MAP_FLOWER := preload("res://assets/treasure_hunter/map/nature/village_flower0_5358.png")
const MAP_ROCK := preload("res://assets/treasure_hunter/map/rocks/rock0_7122.png")
const MAP_ARROW_PIN := preload("res://assets/treasure_hunter/items/weapons/icon_arrow_5990.png")
const MAP_TARGET_PIN := preload("res://assets/treasure_hunter/ui/icons/icon_number_target_4972.png")
const MAP_BOSS_ICON := preload("res://assets/treasure_hunter/bosses/icons/green_dragon_icon.png")
const GOLD_ICON := preload("res://assets/treasure_hunter/ui/icons/icon_gold.png")

var current_tab: String = "hero"
var _content: VBoxContainer
var _title: Label
var _gold_label: Label
var _tab_buttons: Dictionary = {}
var _dirty: bool = false
var _generic_header: HBoxContainer
var _generic_tabs: GridContainer
var _quest_category: String = "main"
var _drawer: Control
var _drawer_visible: bool = false
var _page_panel: PanelContainer
var _dimmer: ColorRect

# World Map interactive state
var _map_filter_mode: String = "all"        # "all", "ingredient", "boss"
var _selected_map_target: String = "village" # "village", "greenwood", "campfire", "boss", "quarry", "forest", "herbs", "dig"
var _show_boss_drawer: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	theme = UiTheme.get_theme()
	if get_parent() is Control:
		anchor_left = 0.0
		anchor_top = 0.0
		anchor_right = 1.0
		anchor_bottom = 1.0
		offset_left = 0.0
		offset_top = 0.0
		offset_right = 0.0
		offset_bottom = 0.0
	else:
		set_anchors_preset(Control.PRESET_TOP_LEFT)
		size = get_viewport_rect().size
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	visible = false

	var dim := ColorRect.new()
	_dimmer = dim
	dim.color = Color(0, 0, 0, 0.6)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(_on_backdrop_input)
	add_child(dim)

	var panel := PanelContainer.new()
	_page_panel = panel
	panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	panel.offset_left = 34
	panel.offset_right = -34
	panel.offset_top = 126
	panel.offset_bottom = -146
	panel.add_theme_stylebox_override("panel", _menu_style(12))
	add_child(panel)

	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 10)
	panel.add_child(root)

	_generic_header = HBoxContainer.new()
	_generic_header.add_theme_constant_override("separation", 8)
	root.add_child(_generic_header)
	_generic_header.add_child(_menu_icon_button(MENU_BACK, "Menu", _show_drawer))
	_title = UiTheme.label("Menu", 28, MENU_GOLD)
	_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_generic_header.add_child(_title)
	_gold_label = UiTheme.label("", 18, MENU_GOLD)
	_generic_header.add_child(_gold_label)
	_generic_header.add_child(_menu_icon_button(MENU_CLOSE, "Close", close))

	_generic_tabs = GridContainer.new()
	_generic_tabs.columns = 7
	_generic_tabs.add_theme_constant_override("h_separation", 4)
	root.add_child(_generic_tabs)
	var tab_icons := {
		"hero": SLOT_HELMET_TEX, "pet": SLOT_PET_TEX, "mount": SLOT_MOUNT_TEX,
		"quest": TITLE_ICON, "map": MAP_MAIN_VILLAGE_ICON,
		"village": MAP_CAMPFIRE_ICON, "system": MENU_ICON,
	}
	var tab_labels := ["Character", "Pets", "Mounts", "Quests", "Map", "Home", "System"]
	for id in TABS:
		var b := Button.new()
		b.custom_minimum_size = Vector2(0, 76)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.tooltip_text = TAB_TITLES[id]
		b.focus_mode = Control.FOCUS_NONE
		for state in ["normal", "hover", "pressed", "hover_pressed"]:
			b.add_theme_stylebox_override(state, _menu_style())
		b.pressed.connect(open_tab.bind(id))
		var icon := _icon(tab_icons[id], 36)
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		icon.set_anchors_preset(Control.PRESET_CENTER_TOP)
		icon.position = Vector2(-18, 6)
		b.add_child(icon)
		var caption := UiTheme.label(tab_labels[TABS.find(id)], 16, Color("ccd8e4"))
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
		caption.offset_top = -28
		b.add_child(caption)
		_generic_tabs.add_child(b)
		_tab_buttons[id] = b

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	root.add_child(scroll)
	_content = VBoxContainer.new()
	_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_content.add_theme_constant_override("separation", 10)
	scroll.add_child(_content)
	_build_drawer()

	GameState.collection_changed.connect(_mark_dirty)
	GameState.buildings_changed.connect(_mark_dirty)
	GameState.stats_dirty.connect(_mark_dirty)
	if GameState.has_signal("meta_runtime_updated"):
		GameState.connect("meta_runtime_updated", _on_session_stats_updated)
	GameState.title_changed.connect(func(_t: int) -> void: _mark_dirty())
	QuestService.quests_changed.connect(_mark_dirty)
	_connect_inventory_signals()


func _connect_inventory_signals() -> void:
	var inv := GameState.get_inventory()
	if inv != null:
		if not inv.equipment_changed.is_connected(_on_equipment_changed):
			inv.equipment_changed.connect(_on_equipment_changed)
		if not inv.inventory_changed.is_connected(_mark_dirty):
			inv.inventory_changed.connect(_mark_dirty)


func _on_equipment_changed(_slot: String) -> void:
	_mark_dirty()


func _on_session_stats_updated(_summary: Dictionary) -> void:
	# Other pages own their runtime subscriptions; avoid rebuilding the drawer
	# or unrelated views on guard/dig ticks.
	if current_tab == "hero":
		_mark_dirty()


## Presentation-only base in native CharacterStats units, shared with MobileHud.
## Never feeds effective session values back into combat, saves or LAN state.
static func session_base_stats(player: Node) -> Dictionary:
	var stats: CharacterStats = player.get("stats") if is_instance_valid(player) else null
	if stats == null:
		return {}
	var inv: InventoryData = player.get_inventory()
	var modifiers: Dictionary = player.get_lan_combat_modifiers() if player.has_method("get_lan_combat_modifiers") else (inv.get_gem_stats() if inv else {})
	return {"max_hp": stats.max_health, "hp": stats.current_health,
		"atk": stats.attack_damage, "speed": stats.move_speed, "def": stats.defense,
		"dodge": modifiers.get("dodge", 0),
		"crit": float(modifiers.get("crit_chance", 0)) + stats.title_crit_bonus,
		"lifesteal": modifiers.get("life_steal", 0)}


func open(tab: String = "") -> void:
	if tab != "":
		current_tab = tab
	# MobileHUD's existing hamburger calls open("system"). Keep that API while
	# making the settings page a drawer destination via open_tab("system").
	_drawer_visible = tab.is_empty() or tab == "system"
	visible = true
	_connect_inventory_signals()
	_rebuild()


func close() -> void:
	# Settings and collection changes are local profile data; closing the menu is
	# a natural persistence boundary on mobile.
	SaveService.save_game()
	visible = false
	closed.emit()


func open_tab(tab: String) -> void:
	if tab not in TABS and tab not in META_ROUTES:
		return
	current_tab = tab
	_drawer_visible = false
	_rebuild()


func _show_drawer() -> void:
	_drawer_visible = true
	_rebuild()


func _on_backdrop_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		close()
		accept_event()


func _menu_style(padding: int = 0) -> StyleBoxTexture:
	var style := StyleBoxTexture.new()
	style.texture = MENU_CHROME
	for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
		style.set_texture_margin(side, 3)
		style.set_content_margin(side, padding)
	return style


func _menu_icon_button(tex: Texture2D, caption: String, action: Callable) -> Button:
	var button := Button.new()
	button.custom_minimum_size = Vector2(56, 56)
	button.tooltip_text = caption
	button.focus_mode = Control.FOCUS_NONE
	var style := StyleBoxTexture.new()
	style.texture = tex
	for state in ["normal", "hover", "pressed", "hover_pressed"]:
		button.add_theme_stylebox_override(state, style)
	button.pressed.connect(action)
	return button


func _build_drawer() -> void:
	_drawer = Control.new()
	_drawer.name = "MenuDrawer"
	_drawer.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_drawer.position = Vector2(-264, 126)
	_drawer.size = Vector2(252, minf(DRAWER_ROWS.size() * 65.25, get_viewport_rect().size.y - 146))
	add_child(_drawer)
	# Keep appended reference routes reachable on the portrait viewport.
	var scroll := ScrollContainer.new()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_drawer.add_child(scroll)
	var rows := Control.new()
	rows.custom_minimum_size = Vector2(236, DRAWER_ROWS.size() * 65.25)
	rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(rows)
	for i in range(DRAWER_ROWS.size()):
		var row: Array = DRAWER_ROWS[i]
		var button := Button.new()
		button.name = "DrawerRow%d" % i
		button.position = Vector2(0, i * 65.25)
		button.size = Vector2(236, 65)
		button.focus_mode = Control.FOCUS_NONE
		button.disabled = str(row[1]).is_empty()
		button.tooltip_text = "%s — not available in this build" % row[0] if button.disabled else TAB_TITLES[row[1]]
		for state in ["normal", "hover", "pressed", "hover_pressed", "disabled"]:
			button.add_theme_stylebox_override(state, _menu_style())
		if not button.disabled:
			button.pressed.connect(open_tab.bind(str(row[1])))
		var label := UiTheme.label(str(row[0]), 26, MENU_GOLD)
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		label.position = Vector2(12, 4)
		label.size = Vector2(190, 40)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.add_theme_color_override("font_shadow_color", Color("242025"))
		label.add_theme_constant_override("shadow_offset_x", 2)
		label.add_theme_constant_override("shadow_offset_y", 2)
		button.add_child(label)
		if str(row[0]) in ["Nhiệm vụ", "Cộng đồng", "Sự kiện"]:
			var badge := Panel.new()
			badge.name = "NotificationBadge"
			badge.position = Vector2(202, 17)
			badge.size = Vector2(24, 24)
			var badge_style := StyleBoxFlat.new()
			badge_style.bg_color = Color("d92932")
			badge_style.border_color = Color("ffb1a9")
			badge_style.set_border_width_all(1)
			badge_style.set_corner_radius_all(12)
			badge.add_theme_stylebox_override("panel", badge_style)
			badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var mark := UiTheme.label("!", 18, Color.WHITE)
			mark.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			mark.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			mark.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			badge.add_child(mark)
			button.add_child(badge)
		rows.add_child(button)


func _mark_dirty() -> void:
	_dirty = true


func _process(_delta: float) -> void:
	if visible and _dirty:
		_dirty = false
		_rebuild()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel"):
		if _drawer_visible:
			close()
		else:
			_show_drawer()
		get_viewport().set_input_as_handled()


# =============================================================================
# BUILD
# =============================================================================

func _rebuild() -> void:
	if _generic_header == null or _generic_tabs == null or _title == null or _content == null:
		return
	_drawer.visible = _drawer_visible
	_page_panel.visible = not _drawer_visible
	# The live drawer leaves the world undimmed; full pages retain a scrim.
	_dimmer.color.a = 0.0 if _drawer_visible else 0.6
	if _drawer_visible:
		return
	var quest_mode := current_tab == "quest"
	# Keep the licensed inset frame local to these two pages; legacy/meta routes
	# retain their existing theme and navigation contracts.
	if current_tab in ["hero", "map"]:
		GemPanel.apply_panel_chrome(_page_panel)
	else:
		_page_panel.theme = null
		_page_panel.add_theme_stylebox_override("panel", _menu_style(12))
	_generic_header.visible = not quest_mode
	_generic_tabs.visible = not quest_mode
	_title.text = TAB_TITLES.get(current_tab, "Menu")
	_gold_label.text = "Gold %d  " % GameState.get_gold()
	for id in _tab_buttons:
		(_tab_buttons[id] as Button).modulate = Color(1, 0.9, 0.5) if id == current_tab else Color(1, 1, 1)
	for c in _content.get_children():
		_content.remove_child(c)
		c.queue_free()
	if current_tab in META_ROUTES:
		_generic_tabs.hide()
		var meta = ThsMetaPanelScript.new()
		meta.current_view = current_tab
		meta.view_changed.connect(func(view: String) -> void:
			current_tab = view
			_title.text = TAB_TITLES[view]
		)
		_content.add_child(meta)
		return
	match current_tab:
		"hero":
			_build_heroes()
		"pet":
			_build_pets()
		"mount":
			_build_mounts()
		"quest":
			_build_quests()
		"map":
			_build_map()
		"village":
			_build_village()
		"system":
			_build_system()


func _card(licensed_chrome: bool = false) -> VBoxContainer:
	var pc := PanelContainer.new()
	if licensed_chrome:
		GemPanel.apply_panel_chrome(pc)
	else:
		pc.add_theme_stylebox_override("panel", UiTheme.box(UiTheme.C_PANEL_LIGHT, UiTheme.C_TRIM.darkened(0.3), 2))
	_content.add_child(pc)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	pc.add_child(v)
	return v


func _row(parent: Control) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	parent.add_child(h)
	return h


func _icon(tex: Texture2D, size_px: int = 72, tint: Color = Color.WHITE) -> TextureRect:
	var tr := TextureRect.new()
	tr.texture = tex
	tr.custom_minimum_size = Vector2(size_px, size_px)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	tr.self_modulate = tint
	return tr


## The Kindler's face in the outfit they wear now (PlayerAppearance).
static func hero_portrait() -> Texture2D:
	var player := (Engine.get_main_loop() as SceneTree).get_first_node_in_group("player") if Engine.get_main_loop() is SceneTree else null
	var outfit := str(player.get("current_outfit")) if player != null and player.get("current_outfit") != null else ""
	return PlayerAppearance.portrait(outfit if not outfit.is_empty() else str(PlayerAppearance.data().get("default_outfit", "Boy")))


func _act(ok: bool, fail_msg: String) -> void:
	if not ok:
		GameEvent.toast.emit(fail_msg, UiTheme.C_BAD)
	_rebuild()


# --- Character ----------------------------------------------------------------
## Reconstructed authentic Treasure Hunter Character Profile (owner approved 2026-11-14).
## Displays live 2D paperdoll viewport, 8 surrounding equipment slots with rarity frames,
## Combat Power score, active Title badge, and a 2-column detailed attribute breakdown.
func _build_heroes() -> void:
	var player := GameState.get_player()
	var stats: CharacterStats = player.get("stats") if player != null else null
	var inv := GameState.get_inventory()
	var gem_stats: Dictionary = inv.get_gem_stats() if inv != null else {}

	# 1. Stage Card: Title + Surrounding Slots + Live Paperdoll + Combat Power
	var stage_card := _card(true)
	stage_card.add_theme_constant_override("separation", 10)

	# Active Title Banner Button
	var active_title_id := GameState.active_title
	var title_text := "Kindler"
	var title_color := UiTheme.C_GOLD
	if active_title_id > 0:
		var title_def := ThsTitleDatabase.get_title(active_title_id)
		if not title_def.is_empty():
			title_text = str(title_def.get("name", "Kindler"))
			title_color = ThsTitleDatabase.get_rarity_color(int(title_def.get("rare_type", 0)))

	var title_btn := Button.new()
	title_btn.custom_minimum_size = Vector2(340, 44)
	title_btn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	title_btn.focus_mode = Control.FOCUS_NONE
	for state in ["normal", "hover", "pressed", "disabled"]:
		title_btn.add_theme_stylebox_override(state, UiTheme.box(Color(0.12, 0.1, 0.15, 0.85), title_color, 2))
	title_btn.pressed.connect(_open_title_picker)
	stage_card.add_child(title_btn)

	var title_row := HBoxContainer.new()
	title_row.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	title_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_row.add_theme_constant_override("separation", 8)
	title_row.alignment = BoxContainer.ALIGNMENT_CENTER
	title_btn.add_child(title_row)

	var title_ico := TextureRect.new()
	title_ico.texture = TITLE_ICON
	title_ico.custom_minimum_size = Vector2(24, 24)
	title_ico.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	title_ico.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	title_ico.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	title_row.add_child(title_ico)

	var title_lbl := UiTheme.label(" [ %s ] " % title_text, 20, title_color)
	title_row.add_child(title_lbl)

	# Center Stage HBox: Left Slots + Paperdoll + Right Slots
	var stage_row := HBoxContainer.new()
	stage_row.add_theme_constant_override("separation", 14)
	stage_row.alignment = BoxContainer.ALIGNMENT_CENTER
	stage_card.add_child(stage_row)

	# Left Column: Helmet, Armor, Boots, Mount
	var left_col := VBoxContainer.new()
	left_col.add_theme_constant_override("separation", 6)
	stage_row.add_child(left_col)
	left_col.add_child(_build_hero_gear_slot("helmet", "Nón", SLOT_HELMET_TEX))
	left_col.add_child(_build_hero_gear_slot("armor", "Áo Giáp", SLOT_ARMOR_TEX))
	left_col.add_child(_build_hero_gear_slot("boots", "Giày", SLOT_BOOTS_TEX))
	left_col.add_child(_build_hero_gear_slot("mount", "Thú Cưỡi", SLOT_MOUNT_TEX))

	# Center: Paperdoll Frame
	var vp_panel := PanelContainer.new()
	vp_panel.custom_minimum_size = Vector2(240, 378)
	vp_panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	stage_row.add_child(vp_panel)

	var vp_cont := SubViewportContainer.new()
	vp_cont.custom_minimum_size = Vector2(236, 374)
	vp_cont.stretch = true
	vp_cont.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	vp_panel.add_child(vp_cont)

	var vp := SubViewport.new()
	vp.size = Vector2i(236, 374)
	vp.transparent_bg = true
	vp.handle_input_locally = false
	vp_cont.add_child(vp)

	var pedestal := TextureRect.new()
	pedestal.texture = AVATAR_BG_TEX
	pedestal.custom_minimum_size = Vector2(180, 75)
	pedestal.position = Vector2(28, 255)
	pedestal.modulate = Color(1, 1, 1, 0.35)
	pedestal.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pedestal.stretch_mode = TextureRect.STRETCH_SCALE
	vp.add_child(pedestal)

	var rig_scene := load("res://sense/entities/player/character_paperdoll.tscn") as PackedScene
	if rig_scene != null:
		var rig: CharacterPaperdoll = rig_scene.instantiate() as CharacterPaperdoll
		rig.position = Vector2(118, 255)
		rig.scale = Vector2(4, 4)
		rig.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		vp.add_child(rig)
		_apply_paperdoll_gear(rig)
		rig.play("idle_down")

	# Right Column: Weapon, Back, Pet, Title
	var right_col := VBoxContainer.new()
	right_col.add_theme_constant_override("separation", 6)
	stage_row.add_child(right_col)
	right_col.add_child(_build_hero_gear_slot("weapon", "Vũ Khí", SLOT_WEAPON_TEX))
	right_col.add_child(_build_hero_gear_slot("back", "Áo Choàng", SLOT_BACK_TEX))
	right_col.add_child(_build_hero_gear_slot("pet", "Thú Cưng", SLOT_PET_TEX))
	right_col.add_child(_build_hero_gear_slot("title", "Cổ Vật", SLOT_TITLE_TEX))

	# Combat Power Row
	var power_panel := PanelContainer.new()
	GemPanel.apply_panel_chrome(power_panel)
	power_panel.custom_minimum_size = Vector2(340, 48)
	power_panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	stage_card.add_child(power_panel)

	var power_row := HBoxContainer.new()
	power_row.alignment = BoxContainer.ALIGNMENT_CENTER
	power_row.add_theme_constant_override("separation", 10)
	power_panel.add_child(power_row)

	var power_ico := TextureRect.new()
	power_ico.texture = POWER_ICON
	power_ico.custom_minimum_size = Vector2(30, 30)
	power_ico.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	power_ico.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	power_ico.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	power_row.add_child(power_ico)

	var power_val := compute_combat_power(stats, gem_stats)
	var power_lbl := UiTheme.label("Điểm Chiến Lực: %s" % _format_number(power_val), 22, UiTheme.C_GOLD)
	power_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	power_row.add_child(power_lbl)

	# 2. Detailed Attribute Sheet Card (Lower Half)
	var attr_card := _card(true)
	attr_card.add_theme_constant_override("separation", 8)

	var head := HBoxContainer.new()
	attr_card.add_child(head)
	var head_lbl := UiTheme.label("Thuộc Tính Nhân Vật", 22, UiTheme.C_GOLD)
	head_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(head_lbl)
	var class_lbl := UiTheme.label("Kindler (Chiến Binh)", 18, UiTheme.C_MUTED)
	head.add_child(class_lbl)

	var div := ColorRect.new()
	div.color = UiTheme.C_TRIM.darkened(0.3)
	div.custom_minimum_size = Vector2(0, 2)
	attr_card.add_child(div)

	var runtime: Dictionary = GameState.get_meta_runtime_summary() if GameState.has_method("get_meta_runtime_summary") else {}
	var bundle := ThsPlayerStatsBridge.compute_effective_stats(session_base_stats(player), runtime)
	_build_session_stat_bonus(attr_card, bundle)

	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 6)
	attr_card.add_child(grid)

	var effective: Dictionary = bundle.effective_stats
	var cur_hp: int = int(effective.hp)
	var max_hp: int = int(effective.max_hp)
	var atk: int = int(effective.atk)
	var def: int = int(effective.def)
	var spd: int = int(effective.speed)
	var crit_rate: float = float(effective.crit)
	var crit_dmg := float(gem_stats.get("crit_damage", 150.0))
	var life_steal := float(effective.lifesteal)
	var counter := float(gem_stats.get("reflection", 0.0))
	var block_red := GemCatalog.mitigate(100, def)
	var reduction_pct := (1.0 - (float(block_red) / 100.0)) * 100.0 if def > 0 else 0.0
	var luck := float(gem_stats.get("regeneration", 0.0))

	# Row 1
	grid.add_child(_stat_cell(HEALTH_ICON, "Sinh Lực (HP)", "%d / %d" % [cur_hp, max_hp], Color(0.95, 0.4, 0.4)))
	grid.add_child(_stat_cell(CRITICAL_ICON, "Tỉ Lệ Bạo Kích", "%.1f%%" % crit_rate, Color(1.0, 0.85, 0.35)))

	# Row 2
	grid.add_child(_stat_cell(DAMAGE_ICON, "Tấn Công (ATK)", "%d" % atk, Color(1.0, 0.6, 0.2)))
	grid.add_child(_stat_cell(CRITICAL_BONUS_ICON, "Sát Thương Bạo", "%.1f%%" % crit_dmg, Color(1.0, 0.75, 0.25)))

	# Row 3
	grid.add_child(_stat_cell(DEFENSE_ICON, "Phòng Ngự (DEF)", "%d" % def, Color(0.4, 0.7, 1.0)))
	grid.add_child(_stat_cell(LIFE_STEAL_ICON, "Hút Máu", "%.1f%%" % life_steal, Color(0.95, 0.45, 0.6)))

	# Row 4
	grid.add_child(_stat_cell(SPEED_ICON, "Tốc Độ Chạy", "%d" % spd, Color(0.6, 0.9, 0.6)))
	grid.add_child(_stat_cell(COUNTERATTACK_ICON, "Phản Đòn", "%.1f%%" % counter, Color(0.85, 0.65, 0.95)))

	# Row 5
	grid.add_child(_stat_cell(COOLDOWN_ICON, "Tốc Độ Đánh", "1.0s", Color(0.7, 0.85, 0.95)))
	grid.add_child(_stat_cell(BLOCK_ICON, "Giảm Sát Thương", "%.1f%%" % reduction_pct, Color(0.5, 0.85, 0.75)))

	# Row 6
	grid.add_child(_stat_cell(LUCK_ICON, "May Mắn", "%.1f%%" % luck, Color(1.0, 0.9, 0.4)))
	grid.add_child(_stat_cell(TITLE_ICON, "Danh Hiệu", title_text, title_color))


func _build_session_stat_bonus(parent: Control, bundle: Dictionary) -> void:
	var lines: PackedStringArray = []
	var captions := {"max_hp": "HP capacity", "atk": "ATK", "speed": "Speed", "def": "DEF", "dodge": "Dodge", "crit": "Crit", "lifesteal": "Lifesteal"}
	var has_companion := false
	for key: String in captions:
		var gear: Variant = bundle.gear_bonus[key]
		var companion: Variant = bundle.companion_bonus[key]
		if gear == 0 and companion == 0:
			continue
		has_companion = has_companion or companion != 0
		var terms := "%s + (%s)" % [str(bundle.base_stats[key]), str(gear)]
		if companion != 0:
			terms += " + (%s)" % str(companion)
		lines.append("%s: %s = %s" % [captions[key], terms, str(bundle.effective_stats[key])])
	if lines.is_empty():
		return
	var box := VBoxContainer.new()
	box.name = "SessionStatBonus"
	box.add_theme_constant_override("separation", 3)
	parent.add_child(box)
	box.add_child(UiTheme.label("Session Stat Bonus", 20, UiTheme.C_GOLD))
	box.add_child(UiTheme.label("Base + Gear Bonus" + (" + Companion Bonus" if has_companion else "") + " = Effective", 16, UiTheme.C_MUTED))
	var values := UiTheme.label("\n".join(lines), 18, UiTheme.C_TEXT)
	values.name = "Values"
	values.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(values)


func _build_hero_gear_slot(slot_id: String, caption: String, placeholder: Texture2D) -> Control:
	var slot := HudGearSlot.new()
	slot.setup(slot_id, caption, placeholder)
	var inv := GameState.get_inventory()
	match slot_id:
		"helmet", "armor", "boots", "weapon", "back":
			var item := inv.get_equipped(slot_id) if inv != null else null
			if item != null:
				slot.show_item(item.get_icon(), item.get_rarity_color(), "Lv.%d" % item.enhancement_level)
			else:
				slot.show_empty(caption)
			slot.pressed.connect(_open_gear_slot_panel.bind(slot_id))
		"pet":
			if GameState.active_pet != "":
				var p := CompanionCatalog.parse_pet_key(GameState.active_pet)
				slot.show_item(_first_frame(str(CompanionCatalog.species(p["species"]).get("art", ""))), CompanionCatalog.quality_color(p["quality"]), "Lv.%d" % GameState.pet_level(GameState.active_pet))
			else:
				slot.show_empty("Thú Cưng")
			slot.pressed.connect(open_tab.bind("pet"))
		"mount":
			if GameState.active_mount != "":
				var look := MountVisual.describe(GameState.active_mount, GameState.mount_skin(GameState.active_mount), GameState.mount_form(GameState.active_mount))
				slot.show_item(_first_frame(str(look["art"])), Color(1.0, 0.85, 0.35) if GameState.mounted else Color(0.6, 0.6, 0.65), "Đang Cưỡi" if GameState.mounted else "Thú Cưỡi", look["modulate"])
			else:
				slot.show_empty("Thú Cưỡi")
			slot.pressed.connect(open_tab.bind("mount"))
		"title":
			var active_tid := GameState.active_title
			if active_tid > 0:
				var tdef := ThsTitleDatabase.get_title(active_tid)
				slot.show_item(TITLE_ICON, ThsTitleDatabase.get_rarity_color(int(tdef.get("rare_type", 0))), str(tdef.get("name", "")).substr(0, 7))
			else:
				slot.show_empty("Danh Hiệu")
			slot.pressed.connect(_open_title_picker)
	return slot


func _apply_paperdoll_gear(rig: CharacterPaperdoll) -> void:
	if rig == null:
		return
	var inv := GameState.get_inventory()
	var armor: ItemData = inv.get_equipped("armor") if inv != null else null
	var weapon: ItemData = inv.get_equipped("weapon") if inv != null else null
	var helmet: ItemData = inv.get_equipped("helmet") if inv != null else null

	var cloth_path := ""
	if armor != null:
		match armor.equipment_line:
			"tank":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_8.png"
			"damage":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_4.png"
			"balanced":
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_1.png"
			_:
				cloth_path = "res://assets/treasure_hunter/character/cloth/cloth_0.png"
	rig.set_cloth(cloth_path)

	if helmet != null:
		var hpath := "res://assets/treasure_hunter/character/helmet/helmet_0.png"
		match helmet.equipment_line:
			"tank": hpath = "res://assets/treasure_hunter/character/helmet/helmet_1.png"
			"damage": hpath = "res://assets/treasure_hunter/character/helmet/helmet_0.png"
			_: hpath = "res://assets/treasure_hunter/character/helmet/helmet_knight.png"
		rig.set_helmet(hpath)
	else:
		rig.set_helmet("")
	rig.set_hair("")

	var weapon_path := ""
	if weapon != null:
		match weapon.equipment_line:
			"axe":
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_29_weapons_1.png"
			"dagger":
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_30_weapons_2.png"
			_:
				weapon_path = "res://assets/treasure_hunter/items/weapons/card_28_weapons_0.png"
	rig.set_weapon(weapon_path)
	var boots: ItemData = inv.get_equipped("boots") if inv != null else null
	var boots_path := ""
	if boots != null:
		match boots.equipment_line:
			"tank": boots_path = "res://assets/treasure_hunter/character/boots/boot_2.png"
			"damage": boots_path = "res://assets/treasure_hunter/character/boots/boot_1.png"
			_: boots_path = "res://assets/treasure_hunter/character/boots/boot_0.png"
	rig.set_boots(boots_path)
	var back: ItemData = inv.get_equipped("back") if inv != null else null
	var back_path := ""
	if back != null:
		match back.equipment_line:
			"tank": back_path = "res://assets/treasure_hunter/character/back/back_2.png"
			"damage": back_path = "res://assets/treasure_hunter/character/back/back_0.png"
			_: back_path = "res://assets/treasure_hunter/character/back/back_1.png"
	rig.set_back(back_path)


func _open_gear_slot_panel(slot_id: String) -> void:
	var existing := get_node_or_null("GearSlotPanel")
	if existing != null:
		existing.queue_free()
	var inv := GameState.get_inventory()
	if inv == null:
		return
	var panel := GearSlotPanel.new()
	panel.name = "GearSlotPanel"
	add_child(panel)
	panel.setup(inv, slot_id)
	panel.position = Vector2(50, 300)
	panel.closed.connect(func() -> void:
		_rebuild()
	)


func _open_title_picker() -> void:
	var existing := get_node_or_null("TitlePickerModal")
	if existing != null:
		existing.queue_free()
		return

	var modal := PanelContainer.new()
	modal.name = "TitlePickerModal"
	modal.custom_minimum_size = Vector2(600, 750)
	modal.add_theme_stylebox_override("panel", UiTheme.box(Color(0.08, 0.07, 0.1, 0.98), UiTheme.C_GOLD, 3))
	modal.position = Vector2(44, 30)
	add_child(modal)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	modal.add_child(vb)

	var head := HBoxContainer.new()
	vb.add_child(head)
	var title_lbl := UiTheme.label("Danh Hiệu Nhân Vật (Titles)", 24, UiTheme.C_GOLD)
	title_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(title_lbl)
	head.add_child(UiTheme.button("  X  ", modal.queue_free, Vector2(56, 44)))

	var sub_lbl := UiTheme.label("Chọn danh hiệu để kích hoạt hiệu ứng thuộc tính cộng thêm.", 16, UiTheme.C_MUTED)
	vb.add_child(sub_lbl)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(560, 600)
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	vb.add_child(scroll)

	var list_box := VBoxContainer.new()
	list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_box.add_theme_constant_override("separation", 8)
	scroll.add_child(list_box)

	var stat_name_map := {
		ThsEnums.StatType.HEALTH: "Sinh Lực",
		ThsEnums.StatType.DAMAGE: "Tấn Công",
		ThsEnums.StatType.DEFENSE: "Phòng Ngự",
		ThsEnums.StatType.CRITICAL: "Bạo Kích",
		ThsEnums.StatType.CRITICAL_BONUS: "ST Bạo",
		ThsEnums.StatType.MOVE_SPEED: "Tốc Độ",
		ThsEnums.StatType.ATTACK_SPEED: "Tốc Đánh",
		ThsEnums.StatType.LIFE_STEAL: "Hút Máu",
		ThsEnums.StatType.COUNTERATTACK: "Phản Đòn",
		ThsEnums.StatType.DODGE: "Né Tránh",
		ThsEnums.StatType.LUCK: "May Mắn",
		ThsEnums.StatType.FIRE_STAT: "Hỏa Công",
		ThsEnums.StatType.FREEZE_STAT: "Băng Công",
		ThsEnums.StatType.POISON_STAT: "Độc Công",
	}

	var all_titles := ThsTitleDatabase.get_all_titles()
	for t in all_titles:
		var tid: int = int(t.get("id", 0))
		if tid == 0:
			continue
		var is_active := (tid == GameState.active_title)
		var card := PanelContainer.new()
		var bg_color := Color(0.14, 0.12, 0.18, 0.9) if is_active else Color(0.06, 0.05, 0.08, 0.8)
		var border_color := UiTheme.C_GOLD if is_active else Color(0.25, 0.25, 0.3)
		card.add_theme_stylebox_override("panel", UiTheme.box(bg_color, border_color, 2 if is_active else 1))
		list_box.add_child(card)

		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		card.add_child(row)

		var tinfo := VBoxContainer.new()
		tinfo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(tinfo)

		var rtype := int(t.get("rare_type", 0))
		var rcolor := ThsTitleDatabase.get_rarity_color(rtype)
		var name_str: String = str(t.get("name", "Title %d" % tid))
		tinfo.add_child(UiTheme.label(name_str, 20, rcolor))

		var stats_arr: Array = t.get("stats", [])
		var s_parts: Array[String] = []
		for s: Dictionary in stats_arr:
			var stype := int(s.get("stat_type", 0))
			var min_v := float(s.get("min_value", 0.0))
			var max_v := float(s.get("max_value", 0.0))
			var s_name: String = stat_name_map.get(stype, "Thuộc tính %d" % stype)
			s_parts.append("%s +%.0f~%.0f" % [s_name, min_v, max_v])
		var stats_desc := ", ".join(s_parts) if not s_parts.is_empty() else "Cộng chỉ số cơ bản"
		tinfo.add_child(UiTheme.label(stats_desc, 15, UiTheme.C_MUTED))

		if is_active:
			var active_tag := UiTheme.label("[ Đang Dùng ]", 17, UiTheme.C_GOLD)
			active_tag.custom_minimum_size = Vector2(90, 40)
			active_tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			row.add_child(active_tag)
			var unequip_btn := UiTheme.button("Tháo", func() -> void:
				GameState.set_active_title(0)
				modal.queue_free()
				_rebuild()
			, Vector2(68, 40))
			row.add_child(unequip_btn)
		else:
			var equip_btn := UiTheme.button("Dùng", func() -> void:
				GameState.set_active_title(tid)
				modal.queue_free()
				_rebuild()
			, Vector2(76, 40))
			row.add_child(equip_btn)


func _stat_cell(icon_tex: Texture2D, name_str: String, val_str: String, val_color: Color = UiTheme.C_TEXT) -> Control:
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", UiTheme.box(Color(0.08, 0.07, 0.1, 0.7), Color(0.25, 0.22, 0.3, 0.6), 1))
	panel.custom_minimum_size = Vector2(0, 46)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	panel.add_child(row)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 6)
	margin.add_theme_constant_override("margin_right", 4)
	row.add_child(margin)

	var icon := TextureRect.new()
	icon.texture = icon_tex
	icon.custom_minimum_size = Vector2(26, 26)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	margin.add_child(icon)

	var name_lbl := UiTheme.label(name_str, 17, UiTheme.C_MUTED)
	name_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_lbl.clip_text = true
	name_lbl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	name_lbl.tooltip_text = name_str
	row.add_child(name_lbl)

	var val_margin := MarginContainer.new()
	val_margin.add_theme_constant_override("margin_right", 8)
	row.add_child(val_margin)

	var val_lbl := UiTheme.label(val_str, 18, val_color)
	val_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	val_margin.add_child(val_lbl)

	return panel


func _first_frame(asset_id: String) -> Texture2D:
	var frames := MonsterVisualCatalog.get_frames(asset_id)
	if frames == null:
		return null
	for n: String in ["idle_down", "idle", "move"]:
		if frames.has_animation(n) and frames.get_frame_count(n) > 0:
			return frames.get_frame_texture(n, 0)
	return null


static func _format_number(val: int) -> String:
	var s := str(val)
	var res := ""
	var count := 0
	for i in range(s.length() - 1, -1, -1):
		res = s[i] + res
		count += 1
		if count % 3 == 0 and i > 0 and s[i - 1] != "-":
			res = "," + res
	return res


static func compute_combat_power(stats: CharacterStats, gem_stats: Dictionary) -> int:
	if stats == null:
		return 0
	var hp := float(stats.max_health)
	var atk := float(stats.attack_damage)
	var def := float(stats.defense)
	var spd := float(stats.move_speed)
	var crit_rate := float(gem_stats.get("crit_chance", 0.0)) + (stats.title_crit_bonus if stats != null else 0.0)
	var crit_dmg := float(gem_stats.get("crit_damage", 150.0))
	var life_steal := float(gem_stats.get("life_steal", 0.0))
	var counter := float(gem_stats.get("reflection", 0.0))
	var dodge := float(gem_stats.get("dodge", 0.0))
	var regen := float(gem_stats.get("regeneration", 0.0))

	var power := (hp * 0.2) + (atk * 2.0) + (def * 1.5) + (spd * 0.5) \
		+ (crit_rate * 10.0) + (crit_dmg * 5.0) + (life_steal * 8.0) \
		+ (counter * 8.0) + (dodge * 8.0) + (regen * 5.0)
	return int(round(power))



# --- Pets ---------------------------------------------------------------------
## Pets (sheet 03): stat-only, 4 qualities, diamond levels, 8 stones, hatched from eggs.
func _build_pets() -> void:
	_content.add_child(_wrapped(UiTheme.label("Pets add stats only. One active pet. Duplicates turn into diamonds.", 20, UiTheme.C_MUTED)))
	_content.add_child(UiTheme.label("Diamonds: %d" % GameState.get_diamonds(), 20, UiTheme.C_GOLD))
	# Eggs: price, stock and the hatch odds (sheet 03 §4: the UI must show the rates)
	for egg_id: String in CompanionCatalog.egg_ids():
		var e := CompanionCatalog.egg(egg_id)
		var v := _card()
		v.add_child(UiTheme.label("%s  (%s)  - you have %d" % [e.get("name", egg_id), e.get("region", ""), _count(egg_id)], 24, UiTheme.C_GOLD))
		var odds := CompanionCatalog.egg_odds(egg_id)
		var sp_parts: Array[String] = []
		for row: Dictionary in odds["species"]:
			sp_parts.append("%s %.0f%%" % [CompanionCatalog.species(row["id"]).get("name", row["id"]), float(row["percent"])])
		var q_parts: Array[String] = []
		for row: Dictionary in odds["quality"]:
			q_parts.append("%s %.0f%%" % [String(row["id"]).capitalize(), float(row["percent"])])
		v.add_child(_wrapped(UiTheme.label(", ".join(sp_parts), 17, UiTheme.C_MUTED)))
		v.add_child(_wrapped(UiTheme.label(", ".join(q_parts), 17, UiTheme.C_MUTED)))
		var actions := _row(v)
		actions.add_child(UiTheme.button("Buy (%s)" % GameState.format_cost(e.get("price", {})),
			func() -> void: _act(GameState.buy_egg(egg_id), "Not enough gold / diamonds or bag full")))
		if _count(egg_id) > 0:
			actions.add_child(UiTheme.button("Hatch", _hatch.bind(egg_id)))
	# Collection: every species, owned qualities first
	for species_id: String in CompanionCatalog.species_ids():
		var sp := CompanionCatalog.species(species_id)
		var owned_any := false
		for q: String in CompanionCatalog.qualities():
			var key := CompanionCatalog.pet_key(species_id, q)
			if GameState.pets.has(key):
				owned_any = true
				_pet_card(key)
		if not owned_any:
			var v := _card()
			var row := _row(v)
			row.add_child(_icon(_actor_icon(str(sp.get("art", ""))), 64, Color(0.3, 0.3, 0.3)))
			row.add_child(UiTheme.label("%s - not owned (%s)" % [sp.get("name", species_id), sp.get("focus", "")], 20, UiTheme.C_MUTED))


func _pet_card(key: String) -> void:
	var parsed := CompanionCatalog.parse_pet_key(key)
	var sp := CompanionCatalog.species(parsed["species"])
	var lv := GameState.pet_level(key)
	var v := _card()
	var row := _row(v)
	row.add_child(_icon(_actor_icon(str(sp.get("art", ""))), 72))
	var info := VBoxContainer.new()
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(info)
	info.add_child(UiTheme.label("%s  Lv.%d/%d" % [CompanionCatalog.pet_name(key), lv, CompanionCatalog.pet_max_level()], 24, CompanionCatalog.quality_color(parsed["quality"])))
	info.add_child(UiTheme.label(_stat_text(CompanionCatalog.pet_stats(key, lv)), 18, Color(0.75, 0.85, 1)))
	var art_status := str(sp.get("art_status", ""))
	if not art_status.is_empty():
		info.add_child(UiTheme.label("Art: placeholder", 14, UiTheme.C_MUTED))
	var actions := _row(v)
	if GameState.active_pet == key:
		actions.add_child(UiTheme.button("Unequip", _equip_pet.bind("")))
	else:
		actions.add_child(UiTheme.button("Equip", _equip_pet.bind(key)))
	var cost := CompanionCatalog.pet_level_cost(lv)
	if cost > 0:
		actions.add_child(UiTheme.button("Level up (%d diamonds)" % cost, _confirm_spend.bind(
			"Spend %d diamonds to raise %s to Lv.%d?" % [cost, CompanionCatalog.pet_name(key), lv + 1],
			func() -> bool: return GameState.level_up_pet(key), "Not enough diamonds")))
	actions.add_child(UiTheme.button("Stones", _open_companion_stones.bind("pet", key)))


# --- Mounts -------------------------------------------------------------------
## Mounts (sheet 04): diamond levels, 8 stones (socketing can evolve the form), shared stomp.
func _build_mounts() -> void:
	_content.add_child(_wrapped(UiTheme.label("Every mount can fight: attacks play the stomp. Socketing a stone may evolve the mount.", 20, UiTheme.C_MUTED)))
	_content.add_child(UiTheme.label("Diamonds: %d" % GameState.get_diamonds(), 20, UiTheme.C_GOLD))
	for id: String in CompanionCatalog.mount_ids():
		var m := CompanionCatalog.mount(id)
		var owned := GameState.mounts.has(id)
		var v := _card()
		var row := _row(v)
		var look := MountVisual.describe(id, GameState.mount_skin(id) if owned else {}, GameState.mount_form(id))
		row.add_child(_icon(_actor_icon(str(look["art"])), 80, look["modulate"] if owned else Color(0.35, 0.35, 0.35)))
		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(info)
		var title := "%s  [%s]" % [m.get("name", id), String(m.get("category", "")).to_upper()]
		if owned:
			title += "  Lv.%d  %s" % [GameState.mount_level(id), CompanionCatalog.form_name(GameState.mount_form(id))]
		info.add_child(UiTheme.label(title, 24, UiTheme.C_GOLD))
		var lv := maxi(GameState.mount_level(id), 1)
		var stats_text := "Speed x%.2f" % CompanionCatalog.mount_speed_mult(id, GameState.mount_form(id))
		var extra := _stat_text(CompanionCatalog.mount_stats(id, lv, GameState.mount_form(id)))
		info.add_child(UiTheme.label(stats_text + ("  " + extra if not extra.is_empty() else ""), 18, Color(0.75, 0.85, 1)))
		if not str(m.get("art_status", "")).is_empty():
			info.add_child(UiTheme.label("Art: placeholder", 14, UiTheme.C_MUTED))
		var actions := _row(v)
		if not owned:
			actions.add_child(UiTheme.button("Claim (%s)" % GameState.format_cost(m.get("unlock", {})),
				func() -> void: _act(GameState.unlock_mount(id), "Not enough gold / diamonds")))
			continue
		if GameState.active_mount == id:
			actions.add_child(UiTheme.button("Dismount" if GameState.mounted else "Ride", _toggle_ride))
		else:
			actions.add_child(UiTheme.button("Select", _select_mount.bind(id)))
		var cost := CompanionCatalog.mount_level_cost(GameState.mount_level(id))
		if cost > 0:
			actions.add_child(UiTheme.button("Train (%d diamonds)" % cost, _confirm_spend.bind(
				"Spend %d diamonds to train %s to Lv.%d?" % [cost, m.get("name", id), GameState.mount_level(id) + 1],
				func() -> bool: return GameState.level_up_mount(id), "Not enough diamonds")))
		actions.add_child(UiTheme.button("Stones", _open_companion_stones.bind("mount", id)))
		var skins: Array = m.get("skins", [])
		if skins.size() > 1:
			var skin_row := HFlowContainer.new()
			skin_row.add_theme_constant_override("h_separation", 8)
			skin_row.add_theme_constant_override("v_separation", 6)
			v.add_child(skin_row)
			skin_row.add_child(UiTheme.label("Skins:", 20))
			for i in range(skins.size()):
				var skin: Dictionary = skins[i]
				var owned_skin := false
				for s_i: Variant in GameState.mounts[id]["skins"]:
					owned_skin = owned_skin or int(s_i) == i
				var label := str(skin.get("name", "Skin %d" % (i + 1)))
				if not owned_skin:
					label += " (%dg)" % int(skin.get("cost", 0))
				var skin_index := i
				var skin_btn := UiTheme.button(label, func() -> void: _act(GameState.buy_or_select_skin(id, skin_index), "Not enough gold"), Vector2(0, 48))
				skin_row.add_child(skin_btn)


func _wrapped(label: Label) -> Label:
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size.x = 1
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label


func _stat_text(stats: Dictionary) -> String:
	var parts: Array[String] = []
	for k: String in stats:
		var value := float(stats[k])
		if k == "gold_pct":
			parts.append("gold +%d%%" % roundi(value * 100.0))
		else:
			parts.append("%s +%s" % [k.replace("_", " "), ("%d" % roundi(value)) if absf(value) >= 10.0 else ("%.1f" % value)])
	return ", ".join(parts)


## First frame of an actor sheet, for list icons.
func _actor_icon(asset_id: String) -> Texture2D:
	var frames := MonsterVisualCatalog.get_frames(asset_id)
	if frames == null:
		return null
	for name: String in ["idle_down", "idle"]:
		if frames.has_animation(name) and frames.get_frame_count(name) > 0:
			return frames.get_frame_texture(name, 0)
	return null


func _hatch(egg_id: String) -> void:
	var result := GameState.hatch_egg(egg_id)
	if result.is_empty():
		GameEvent.toast.emit("Could not hatch the egg", UiTheme.C_BAD)
	elif bool(result["duplicate"]):
		GameEvent.toast.emit("Duplicate %s: +%d diamonds" % [CompanionCatalog.pet_name(result["key"]), int(result["diamonds"])], UiTheme.C_GOLD)
	else:
		GameEvent.toast.emit("New pet: %s!" % CompanionCatalog.pet_name(result["key"]), UiTheme.C_GOOD)
	_rebuild()


## Every diamond spend asks first (sheet 03 §5 Pet Upgrade).
func _confirm_spend(message: String, action: Callable, fail_msg: String) -> void:
	ConfirmDialog.show_confirm(message, func() -> void: _act(bool(action.call()), fail_msg))


func _open_companion_stones(kind: String, id: String) -> void:
	var existing := get_node_or_null("GemPanel")
	if existing:
		existing.queue_free()
	var panel: GemPanel = preload("res://sense/ui/gems/GemPanel.tscn").instantiate()
	panel.name = "GemPanel"
	add_child(panel)
	panel.setup_companion(GameState.get_inventory(), kind, id, GameState.get_player() as Node2D)
	panel.position = Vector2(40, 260)
	panel.panel_closed.connect(_rebuild)


# --- Quests -------------------------------------------------------------------
func _build_quests() -> void:
	_build_quest_tabs()
	var heading := "NHIỆM VỤ CHÍNH" if _quest_category == "main" else "NHIỆM VỤ HẰNG NGÀY"
	_content.add_child(_quest_heading(heading))
	if _quest_category == "main":
		_build_main_quest_page()
	else:
		_build_daily_quest_page()


func _build_quest_tabs() -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	_content.add_child(row)
	row.add_child(_quest_back_button())
	row.add_child(_quest_tab_button(ArtCatalog.texture("ui.icon.quest_main", QUEST_ICON_SCALE), "main", true))
	row.add_child(_quest_tab_button(ArtCatalog.texture("ui.icon.quest_daily", QUEST_ICON_SCALE), "daily", true))
	row.add_child(_quest_tab_button(ArtCatalog.texture("ui.icon.login", QUEST_ICON_SCALE), "login", false))
	row.add_child(_quest_tab_button(ArtCatalog.texture("ui.icon.quest_achievement", QUEST_ICON_SCALE), "achievement", false))


func _quest_back_button() -> Button:
	var button := Button.new()
	button.custom_minimum_size = Vector2(76, 76)
	button.focus_mode = Control.FOCUS_NONE
	button.tooltip_text = "Back"
	button.icon = ArtCatalog.texture("ui.icon.back", QUEST_ICON_SCALE)
	button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.add_theme_stylebox_override("normal", _kit_style("ui.button.secondary"))
	button.add_theme_stylebox_override("hover", _kit_style("ui.button.secondary.hover"))
	button.add_theme_stylebox_override("pressed", _kit_style("ui.button.secondary.pressed"))
	button.add_theme_stylebox_override("hover_pressed", _kit_style("ui.button.secondary.pressed"))
	button.pressed.connect(close)
	return button


func _quest_tab_button(icon: Texture2D, category: String, enabled: bool) -> Button:
	var button := Button.new()
	button.custom_minimum_size = Vector2(140, 76)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.focus_mode = Control.FOCUS_NONE
	button.icon = icon
	button.expand_icon = false
	button.disabled = not enabled
	var active := category == _quest_category
	var normal_style := _kit_style("ui.tab.active" if active else "ui.tab.inactive")
	var pressed_style := _kit_style("ui.tab.active")
	button.add_theme_stylebox_override("normal", normal_style)
	button.add_theme_stylebox_override("hover", pressed_style if enabled else normal_style)
	button.add_theme_stylebox_override("pressed", pressed_style)
	button.add_theme_stylebox_override("hover_pressed", pressed_style)
	button.add_theme_stylebox_override("disabled", normal_style)
	button.add_theme_color_override("icon_normal_color", Color.WHITE)
	button.add_theme_color_override("icon_disabled_color", Color(0.55, 0.55, 0.55, 0.7))
	if enabled:
		button.pressed.connect(_set_quest_category.bind(category))
	return button


func _set_quest_category(category: String) -> void:
	if category != "main" and category != "daily":
		return
	_quest_category = category
	_rebuild()


func _quest_heading(text: String) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 62)
	panel.add_theme_stylebox_override("panel", UiTheme.box(Color(0.10, 0.09, 0.12, 0.98), Color(0.05, 0.05, 0.06), 3, 10))
	var label := UiTheme.label(text, 30, Color(0.82, 0.80, 0.76))
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	panel.add_child(label)
	return panel


func _build_main_quest_page() -> void:
	var main := QuestService.get_main_quest()
	if main.is_empty():
		_content.add_child(UiTheme.label("Đã hoàn thành toàn bộ nhiệm vụ chính.", 24, UiTheme.C_GOOD))
		_build_completed_quest_list()
		return
	var main_row := {
		"id": main["id"],
		"name": main["name"],
		"desc": main["desc"],
		"progress": QuestService.main_progress,
		"count": int(main["obj"]["count"]),
		"ready": QuestService.main_ready,
		"claimed": false,
	}
	_content.add_child(_quest_card(main_row, main, true))

	var next_quests: Array = []
	for i in range(QuestService.main_index + 1, min(QuestService.main_index + 3, GameContent.MAIN_QUESTS.size())):
		next_quests.append(GameContent.MAIN_QUESTS[i])
	if not next_quests.is_empty():
		_content.add_child(_quest_section("Nhiệm vụ tiếp theo"))
		var list := _quest_list()
		_content.add_child(list["panel"])
		for quest in next_quests:
			list["content"].add_child(_quest_card({
				"id": quest["id"], "name": quest["name"], "desc": quest["desc"],
				"progress": 0, "count": int(quest["obj"]["count"]),
				"ready": false, "claimed": false,
			}, quest, false))

	_build_completed_quest_list()


func _build_completed_quest_list() -> void:
	if QuestService.main_index <= 0:
		return
	_content.add_child(_quest_section("Nhiệm vụ đã hoàn thành"))
	var completed_list := _quest_list()
	_content.add_child(completed_list["panel"])
	var completed_count: int = min(QuestService.main_index, GameContent.MAIN_QUESTS.size())
	var first_completed: int = max(0, completed_count - 2)
	for i in range(first_completed, completed_count):
		var quest: Dictionary = GameContent.MAIN_QUESTS[i]
		completed_list["content"].add_child(_quest_card({
			"id": quest["id"], "name": quest["name"], "desc": quest["desc"],
			"progress": int(quest["obj"]["count"]), "count": int(quest["obj"]["count"]),
			"ready": false, "claimed": true,
		}, quest, false))


func _build_daily_quest_page() -> void:
	var rows := QuestService.get_tracker_rows().filter(func(row: Dictionary) -> bool: return bool(row["daily"]))
	if rows.is_empty():
		_content.add_child(UiTheme.label("Không có nhiệm vụ hằng ngày.", 24, UiTheme.C_MUTED))
		return
	for row_data in rows:
		var quest := QuestService.get_quest_def(row_data["id"])
		_content.add_child(_quest_card(row_data, quest, true))


func _quest_section(text: String) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 72)
	var style := _kit_style("ui.panel.dark")
	panel.add_theme_stylebox_override("panel", style)
	var label := UiTheme.label(text, 28, UiTheme.C_GOLD)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", UiTheme.C_GOLD)
	panel.add_child(label)
	return panel


func _quest_list() -> Dictionary:
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _kit_style("ui.panel.dark"))
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	panel.add_child(content)
	return {"panel": panel, "content": content}


func _quest_card(row_data: Dictionary, quest: Dictionary, interactive: bool) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 176)
	var style_id := "ui.panel.highlight" if bool(row_data["ready"]) else "ui.panel.default"
	panel.add_theme_stylebox_override("panel", _kit_style(style_id))
	panel.modulate = Color(1, 1, 1, 0.58) if bool(row_data["claimed"]) else Color.WHITE
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 6)
	panel.add_child(content)
	var title := UiTheme.label(String(row_data["name"]), 27, UiTheme.C_TEXT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(title)
	var desc := UiTheme.label(String(row_data["desc"]), 19, Color(0.82, 0.80, 0.78))
	desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(desc)
	var progress := UiTheme.bar(Color(0.08, 0.48, 0.65), 15)
	progress.max_value = max(1, int(row_data["count"]))
	progress.value = int(row_data["progress"])
	progress.add_theme_stylebox_override("background", UiTheme.box(Color(0.03, 0.03, 0.03), Color(0.02, 0.02, 0.02), 2))
	content.add_child(progress)
	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", 10)
	content.add_child(footer)
	var reward := UiTheme.label(_reward_text(quest), 19, UiTheme.C_GOLD)
	reward.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	footer.add_child(reward)
	footer.add_child(UiTheme.label("%d/%d" % [row_data["progress"], row_data["count"]], 23, UiTheme.C_GOLD))
	if interactive and bool(row_data["ready"]) and not bool(row_data["claimed"]):
		var quest_id: String = row_data["id"]
		footer.add_child(UiTheme.button("Nhận", func() -> void: _act(QuestService.claim(quest_id), ""), Vector2(92, 44)))
	return panel


## A per-control copy of a kit style with the quest screen's content padding.
func _kit_style(id: String) -> StyleBox:
	var style := ArtCatalog.stylebox(id).duplicate() as StyleBox
	style.content_margin_left = 12
	style.content_margin_top = 10
	style.content_margin_right = 12
	style.content_margin_bottom = 10
	return style


func _reward_text(quest: Dictionary) -> String:
	var preview := str(quest.get("reward_preview", ""))
	if not preview.is_empty():
		return preview
	var r := quest.get("reward", {}) as Dictionary
	var parts: Array[String] = []
	if r.has("gold"):
		parts.append("%d gold" % int(r["gold"]))
	var items: Dictionary = r.get("items", {})
	for id in items:
		var it: ItemData = ItemDatabase.get_item(id)
		parts.append("%d %s" % [int(items[id]), it.name if it else id])
	return ", ".join(parts)


# --- World map ----------------------------------------------------------------
## Reconstructed authentic Treasure Hunter Survival World Map (owner approved 2026-11-14).
## Displays authentic Green Zone continent, Main Village, Campfire crafting, resource nodes,
## live player pin, THS filter tabs, Land Information panel, and instant fast-travel teleportation.
func _build_map() -> void:
	# Current Location status pill
	var cur_zone_name: String = GameContent.ZONES.get(GameState.current_zone, {}).get("name", GameState.current_zone)
	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 10)
	_content.add_child(header)

	var loc_icon := _icon(MAP_ARROW_PIN, 24, UiTheme.C_GOLD)
	header.add_child(loc_icon)
	var loc_lbl := UiTheme.label("VỊ TRÍ HIỆN TẠI: %s" % cur_zone_name.to_upper(), 20, UiTheme.C_GOLD)
	loc_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(loc_lbl)

	# 1. Filter Category Tabs (All / Ingredient / Boss)
	_build_map_filter_bar()

	# 2. Authentic Map Canvas Viewport
	_build_map_canvas()

	# 3. Bottom Zone & Land Information Card (LandImformationPanel)
	_build_land_information_panel()

	# 4. Boss Timetable and Summon Cards Drawer
	if _show_boss_drawer or _map_filter_mode == "boss":
		_build_world_boss_card()
		_build_boss_cards()


func _build_map_filter_bar() -> void:
	var tabs_row := HBoxContainer.new()
	tabs_row.add_theme_constant_override("separation", 8)
	_content.add_child(tabs_row)

	var tabs := [
		{"id": "all", "label": "TẤT CẢ", "icon": MAP_MAIN_VILLAGE_ICON},
		{"id": "ingredient", "label": "NGUYÊN LIỆU", "icon": MAP_ROCK},
		{"id": "boss", "label": "THỦ LĨNH", "icon": MAP_BOSS_ICON}
	]

	for t in tabs:
		var tid: String = t["id"]
		var is_active := (_map_filter_mode == tid)
		var btn := Button.new()
		btn.text = t["label"]
		btn.icon = t["icon"]
		btn.expand_icon = true
		btn.add_theme_constant_override("icon_max_width", 24)
		btn.focus_mode = Control.FOCUS_NONE
		btn.custom_minimum_size = Vector2(0, 46)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.add_theme_font_size_override("font_size", 16)

		var style := InventorySlotUI.licensed_ui_style("th.ui.buttons.button1_0_6916", 10)
		if is_active:
			style.modulate_color = Color(1.2, 1.08, 0.7)
			btn.add_theme_color_override("font_color", UiTheme.C_GOLD)
		else:
			btn.add_theme_color_override("font_color", Color(0.78, 0.82, 0.88))

		btn.add_theme_stylebox_override("normal", style)
		btn.add_theme_stylebox_override("hover", style)
		btn.add_theme_stylebox_override("pressed", style)

		btn.pressed.connect(func() -> void:
			_map_filter_mode = tid
			_rebuild()
		)
		tabs_row.add_child(btn)


func _build_map_canvas() -> void:
	var frame := PanelContainer.new()
	frame.custom_minimum_size = Vector2(0, 500)
	GemPanel.apply_panel_chrome(frame)
	_content.add_child(frame)

	# Pins keep their stable 650 × 514 coordinate system, but the canvas must
	# not force the enclosing portrait panel past the right edge of the screen.
	var map_area := Control.new()
	map_area.custom_minimum_size = Vector2(0, 468)
	map_area.clip_contents = true
	frame.add_child(map_area)
	var canvas := Control.new()
	canvas.size = Vector2(650, 514)
	canvas.clip_contents = true
	map_area.add_child(canvas)
	map_area.resized.connect(func() -> void:
		var fit := minf(map_area.size.x / 650.0, map_area.size.y / 514.0)
		canvas.scale = Vector2(fit, fit)
		canvas.position = ((map_area.size - Vector2(650, 514) * fit) * 0.5).floor()
	)

	# --- Ocean Base with Tiled Water Textures ---
	var ocean_bg := ColorRect.new()
	ocean_bg.color = Color(0.06, 0.14, 0.24)
	ocean_bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	canvas.add_child(ocean_bg)

	# Faint pixel wave texture grid
	for wy in range(0, 520, 36):
		for wx in range(0, 650, 68):
			var water_tile := TextureRect.new()
			water_tile.texture = MAP_WATER_TEX
			water_tile.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			water_tile.position = Vector2(wx, wy)
			water_tile.size = Vector2(34, 36)
			water_tile.modulate = Color(1.0, 1.0, 1.0, 0.12)
			water_tile.mouse_filter = Control.MOUSE_FILTER_IGNORE
			canvas.add_child(water_tile)

	# --- Snow Zone Northern Ridge (Vùng Tuyết) ---
	var snow_ridge := Panel.new()
	snow_ridge.position = Vector2(130, 4)
	snow_ridge.size = Vector2(390, 42)
	var snow_style := StyleBoxFlat.new()
	snow_style.bg_color = Color(0.82, 0.90, 0.96)
	snow_style.border_color = Color(0.45, 0.72, 0.92)
	snow_style.set_border_width_all(2)
	snow_style.set_corner_radius_all(8)
	snow_ridge.add_theme_stylebox_override("panel", snow_style)
	snow_ridge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(snow_ridge)

	var snow_lbl := UiTheme.label("❄️ SNOW ZONE (KHU TUYẾT - LV.30+)", 15, Color(0.12, 0.25, 0.45))
	snow_lbl.position = Vector2(0, 8)
	snow_lbl.size = Vector2(390, 24)
	snow_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	snow_ridge.add_child(snow_lbl)

	# --- Undead East Coastline (Vùng Tro Tàn) ---
	var ash_ridge := Panel.new()
	ash_ridge.position = Vector2(582, 130)
	ash_ridge.size = Vector2(64, 250)
	var ash_style := StyleBoxFlat.new()
	ash_style.bg_color = Color(0.24, 0.18, 0.20)
	ash_style.border_color = Color(0.68, 0.22, 0.18)
	ash_style.set_border_width_all(2)
	ash_style.set_corner_radius_all(8)
	ash_ridge.add_theme_stylebox_override("panel", ash_style)
	ash_ridge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(ash_ridge)

	var ash_lbl := UiTheme.label("🌋\nU\nN\nD\nE\nA\nD", 14, Color(0.9, 0.4, 0.3))
	ash_lbl.position = Vector2(0, 30)
	ash_lbl.size = Vector2(64, 180)
	ash_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ash_ridge.add_child(ash_lbl)

	# --- Green Zone Continent (Khu Vực Đồng Cỏ - Trung tâm) ---
	var green_continent := Panel.new()
	green_continent.position = Vector2(34, 52)
	green_continent.size = Vector2(538, 410)
	var green_style := StyleBoxFlat.new()
	green_style.bg_color = Color(0.13, 0.48, 0.25)
	green_style.border_color = Color(0.22, 0.36, 0.18)
	green_style.set_border_width_all(6)
	green_style.set_corner_radius_all(24)
	green_continent.add_theme_stylebox_override("panel", green_style)
	green_continent.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(green_continent)

	# Continent Title Banner
	var banner := PanelContainer.new()
	banner.position = Vector2(46, 62)
	var banner_style := StyleBoxFlat.new()
	banner_style.bg_color = Color(0.04, 0.12, 0.08, 0.85)
	banner_style.border_color = Color(0.2, 0.75, 0.35)
	banner_style.set_border_width_all(1)
	banner_style.set_corner_radius_all(6)
	banner.add_theme_stylebox_override("panel", banner_style)
	canvas.add_child(banner)

	var b_margin := MarginContainer.new()
	b_margin.add_theme_constant_override("margin_left", 8)
	b_margin.add_theme_constant_override("margin_right", 8)
	b_margin.add_theme_constant_override("margin_top", 4)
	b_margin.add_theme_constant_override("margin_bottom", 4)
	banner.add_child(b_margin)

	var b_text := UiTheme.label("🌲 GREEN ZONE (VÙNG ĐỒNG CỎ)  |  LV. 1 - 15  |  🛡️ SAFE PVE", 15, Color(0.4, 0.95, 0.5))
	b_margin.add_child(b_text)

	# Lake in Green Zone
	var lake := Panel.new()
	lake.position = Vector2(95, 175)
	lake.size = Vector2(90, 60)
	var lake_style := StyleBoxFlat.new()
	lake_style.bg_color = Color(0.08, 0.24, 0.40)
	lake_style.border_color = Color(0.2, 0.45, 0.35)
	lake_style.set_border_width_all(3)
	lake_style.set_corner_radius_all(16)
	lake.add_theme_stylebox_override("panel", lake_style)
	lake.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(lake)

	var lake_rock := TextureRect.new()
	lake_rock.texture = MAP_LAKE_ROCK
	lake_rock.position = Vector2(165, 195)
	lake_rock.size = Vector2(40, 36)
	lake_rock.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	lake_rock.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	lake_rock.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	lake_rock.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(lake_rock)

	# Decorative pine trees in East forest
	for tp in [Vector2(460, 145), Vector2(485, 165), Vector2(440, 180), Vector2(470, 205)]:
		var tree := TextureRect.new()
		tree.texture = MAP_PINE_TREE
		tree.position = tp
		tree.size = Vector2(24, 38)
		tree.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tree.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tree.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		tree.mouse_filter = Control.MOUSE_FILTER_IGNORE
		canvas.add_child(tree)

	# Decorative quarry rocks in North-West
	for rp in [Vector2(180, 140), Vector2(205, 155), Vector2(170, 165)]:
		var rock := TextureRect.new()
		rock.texture = MAP_ROCK
		rock.position = rp
		rock.size = Vector2(20, 20)
		rock.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rock.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		rock.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		rock.mouse_filter = Control.MOUSE_FILTER_IGNORE
		canvas.add_child(rock)

	# Decorative wildflowers near Village
	for fp in [Vector2(265, 275), Vector2(365, 275)]:
		var flower := TextureRect.new()
		flower.texture = MAP_FLOWER
		flower.position = fp
		flower.size = Vector2(16, 16)
		flower.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		flower.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		flower.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		flower.mouse_filter = Control.MOUSE_FILTER_IGNORE
		canvas.add_child(flower)

	# --- Interactive Pins ---
	# 1. Main Village (Làng Chính - 0, 0)
	_build_map_pin(canvas, "village", Vector2(305, 245), MAP_MAIN_VILLAGE_ICON, Vector2(46, 50), "Làng Chính (0, 0)", "🛡️ An Toàn", Color(0.2, 0.95, 0.4))

	# 2. Campfire Crafting (Bếp Lửa - 45, 20)
	_build_map_pin(canvas, "campfire", Vector2(415, 285), MAP_CAMPFIRE_ICON, Vector2(38, 40), "Bếp Lửa (45, 20)", "🔥 Chế Tạo", Color(1.0, 0.65, 0.2))

	# 3. World Boss Altar (Đài Mire King - -80, 50) - visible in all & boss
	if _map_filter_mode in ["all", "boss"]:
		_build_map_pin(canvas, "boss", Vector2(120, 335), MAP_BOSS_ICON, Vector2(36, 36), "Mire King (-80, 50)", "👑 World Boss", Color(0.95, 0.35, 0.35))

	# 4. Resource Nodes - visible in all & ingredient
	if _map_filter_mode in ["all", "ingredient"]:
		_build_map_pin(canvas, "quarry", Vector2(195, 145), MAP_ROCK, Vector2(28, 28), "Mỏ Quặng (-55, 35)", "⛏️ Đá & Đồng", Color(0.7, 0.8, 0.9))
		_build_map_pin(canvas, "forest", Vector2(465, 145), MAP_PINE_TREE, Vector2(26, 34), "Rừng Gỗ (65, 40)", "🌲 Gỗ Ashwood", Color(0.4, 0.85, 0.4))
		_build_map_pin(canvas, "herbs", Vector2(225, 365), MAP_FLOWER, Vector2(26, 26), "Vườn Dược (-40, -60)", "🌿 Thảo Dược", Color(0.5, 0.95, 0.6))
		_build_map_pin(canvas, "dig", Vector2(470, 365), MAP_TARGET_PIN, Vector2(28, 28), "Di Tích (75, -65)", "💎 Mảnh Cổ Vật", Color(0.9, 0.75, 1.0))

	# 5. Live Player Marker Pin (MyPos)
	_build_player_map_marker(canvas)


func _build_map_pin(parent: Control, target_id: String, pos: Vector2, icon_tex: Texture2D, icon_size: Vector2, pin_name: String, _tag: String, color: Color) -> void:
	var is_selected := (_selected_map_target == target_id)
	var container := Control.new()
	container.position = pos
	container.custom_minimum_size = Vector2(80, 80)
	parent.add_child(container)

	# Selection highlight ring
	if is_selected:
		var ring := Panel.new()
		ring.position = Vector2(-12, -10)
		ring.size = icon_size + Vector2(24, 20)
		var ring_style := StyleBoxFlat.new()
		ring_style.bg_color = Color(color.r, color.g, color.b, 0.25)
		ring_style.border_color = color
		ring_style.set_border_width_all(2)
		ring_style.set_corner_radius_all(8)
		ring.add_theme_stylebox_override("panel", ring_style)
		ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
		container.add_child(ring)

	# Icon
	var icon := TextureRect.new()
	icon.texture = icon_tex
	icon.position = Vector2(0, 0)
	icon.size = icon_size
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(icon)

	# Label pill below
	var pill := PanelContainer.new()
	pill.position = Vector2(icon_size.x * 0.5 - 65, icon_size.y + 4)
	pill.custom_minimum_size = Vector2(130, 24)
	var p_style := StyleBoxFlat.new()
	p_style.bg_color = Color(0.04, 0.06, 0.08, 0.88)
	p_style.border_color = color if is_selected else Color(0.25, 0.3, 0.35)
	p_style.set_border_width_all(1)
	p_style.set_corner_radius_all(6)
	pill.add_theme_stylebox_override("panel", p_style)
	pill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(pill)

	var p_margin := MarginContainer.new()
	p_margin.add_theme_constant_override("margin_left", 4)
	p_margin.add_theme_constant_override("margin_right", 4)
	p_margin.add_theme_constant_override("margin_top", 2)
	p_margin.add_theme_constant_override("margin_bottom", 2)
	pill.add_child(p_margin)

	var p_lbl := UiTheme.label(pin_name, 13, Color.WHITE if is_selected else Color(0.8, 0.85, 0.9))
	p_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p_margin.add_child(p_lbl)

	# Transparent tap button
	var btn := Button.new()
	btn.position = Vector2(-15, -10)
	btn.size = Vector2(130, icon_size.y + 36)
	btn.focus_mode = Control.FOCUS_NONE
	for s in ["normal", "hover", "pressed", "disabled"]:
		btn.add_theme_stylebox_override(s, StyleBoxEmpty.new())
	btn.pressed.connect(func() -> void:
		_selected_map_target = target_id
		_rebuild()
	)
	container.add_child(btn)


func _build_player_map_marker(parent: Control) -> void:
	var marker_pos := Vector2(305, 205)
	var player_node := (Engine.get_main_loop() as SceneTree).get_first_node_in_group("player") if Engine.get_main_loop() is SceneTree else null
	var coord_str := "(0, 0)"
	if player_node is Node2D:
		var p: Vector2 = (player_node as Node2D).global_position / 16.0
		coord_str = "(%d, %d)" % [roundi(p.x), roundi(p.y)]
		if GameState.current_zone != "homestead":
			marker_pos = Vector2(305 + clampf(p.x * 0.8, -180, 180), 205 + clampf(p.y * 0.8, -120, 140))

	var marker := Control.new()
	marker.position = marker_pos
	marker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(marker)

	# Golden pin icon pointing down
	var arrow := TextureRect.new()
	arrow.texture = MAP_ARROW_PIN
	arrow.position = Vector2(-12, -26)
	arrow.size = Vector2(24, 24)
	arrow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	arrow.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	arrow.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	arrow.modulate = Color(1.0, 0.85, 0.2)
	arrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	marker.add_child(arrow)

	# Badge "BẠN (0, 0)"
	var pill := PanelContainer.new()
	pill.position = Vector2(-55, -50)
	pill.custom_minimum_size = Vector2(110, 20)
	var p_style := StyleBoxFlat.new()
	p_style.bg_color = Color(0.9, 0.65, 0.1, 0.95)
	p_style.border_color = Color(1.0, 0.9, 0.5)
	p_style.set_border_width_all(1)
	p_style.set_corner_radius_all(5)
	pill.add_theme_stylebox_override("panel", p_style)
	pill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	marker.add_child(pill)

	var p_lbl := UiTheme.label("BẠN %s" % coord_str, 13, Color(0.1, 0.08, 0.02))
	p_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	pill.add_child(p_lbl)


func _build_land_information_panel() -> void:
	var info_data := _get_target_land_data(_selected_map_target)

	var card := _card(true)

	# 1. Header Row
	var head_row := _row(card)
	var icon := _icon(info_data["icon"], 48)
	head_row.add_child(icon)

	var title_box := VBoxContainer.new()
	title_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head_row.add_child(title_box)

	var t_row := VBoxContainer.new()
	t_row.add_theme_constant_override("separation", 8)
	title_box.add_child(t_row)

	var title_lbl := _wrapped(UiTheme.label(info_data["name"], 24, UiTheme.C_GOLD))
	t_row.add_child(title_lbl)

	var tag_pill := PanelContainer.new()
	tag_pill.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	var tag_style := StyleBoxFlat.new()
	tag_style.bg_color = info_data["tag_bg"]
	tag_style.set_corner_radius_all(4)
	tag_pill.add_theme_stylebox_override("panel", tag_style)
	t_row.add_child(tag_pill)

	var tag_margin := MarginContainer.new()
	tag_margin.add_theme_constant_override("margin_left", 6)
	tag_margin.add_theme_constant_override("margin_right", 6)
	tag_margin.add_theme_constant_override("margin_top", 1)
	tag_margin.add_theme_constant_override("margin_bottom", 1)
	tag_pill.add_child(tag_margin)
	tag_margin.add_child(UiTheme.label(info_data["tag"], 14, info_data["tag_color"]))

	title_box.add_child(UiTheme.label(info_data["coords_label"], 16, UiTheme.C_MUTED))

	# 2. Description Paragraph (THS Dialog)
	card.add_child(_wrapped(UiTheme.label(info_data["desc"], 17, Color(0.85, 0.88, 0.92))))

	# 3. Penalty Rules & Attributes (Dialog 880 / 881 / 10)
	var stats_box := PanelContainer.new()
	var sb_style := StyleBoxFlat.new()
	sb_style.bg_color = Color(0.06, 0.08, 0.12)
	sb_style.border_color = Color(0.2, 0.25, 0.32)
	sb_style.set_border_width_all(1)
	sb_style.set_corner_radius_all(6)
	stats_box.add_theme_stylebox_override("panel", sb_style)
	card.add_child(stats_box)

	var stats_row := HBoxContainer.new()
	stats_row.add_theme_constant_override("separation", 16)
	stats_box.add_child(stats_row)

	# Gold Loss
	var g_box := HBoxContainer.new()
	g_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	g_box.add_child(_icon(GOLD_ICON, 24))
	g_box.add_child(UiTheme.label("Mất vàng: %s" % info_data["gold_loss"], 16, UiTheme.C_GOLD))
	stats_row.add_child(g_box)

	# Equipment Loss
	var a_box := HBoxContainer.new()
	a_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	a_box.add_child(_icon(SLOT_ARMOR_TEX, 24))
	a_box.add_child(UiTheme.label("Rơi đồ: %s" % info_data["equip_loss"], 16, UiTheme.C_GOOD if info_data["equip_loss"] == "Không rơi" else UiTheme.C_BAD))
	stats_row.add_child(a_box)

	# 4. Action Buttons (Teleport & Boss Timetable)
	var act_row := _row(card)

	var tele_btn := UiTheme.button("DI CHUYỂN", func() -> void:
		_execute_teleport(info_data["target_zone"], info_data["spawn_coords"])
	, Vector2(0, 52))
	tele_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	act_row.add_child(tele_btn)

	var boss_btn := UiTheme.button("LỊCH BOSS (%s)" % ("ẨN" if _show_boss_drawer else "XEM"), func() -> void:
		_show_boss_drawer = not _show_boss_drawer
		_rebuild()
	, Vector2(170, 52))
	act_row.add_child(boss_btn)


func _get_target_land_data(target_id: String) -> Dictionary:
	match target_id:
		"village":
			return {
				"name": "Làng Chính (Main Village)",
				"icon": MAP_MAIN_VILLAGE_ICON,
				"tag": "🛡️ AN TOÀN TUYỆT ĐỐI",
				"tag_bg": Color(0.1, 0.45, 0.2),
				"tag_color": Color(0.4, 1.0, 0.6),
				"coords_label": "Toạ độ trung tâm: (0, 0) | Cấp độ yêu cầu: 1+",
				"desc": "Khu vực trung tâm tân thủ: Chế độ PK bị vô hiệu hóa hoàn toàn. Người chơi tử vong không bị rơi trang bị và không mất vàng.",
				"gold_loss": "0%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2.ZERO
			}
		"campfire":
			return {
				"name": "Bếp Lửa Dã Ngoại (Campfire)",
				"icon": MAP_CAMPFIRE_ICON,
				"tag": "🔥 BÀN CHẾ TẠO",
				"tag_bg": Color(0.5, 0.25, 0.05),
				"tag_color": Color(1.0, 0.75, 0.3),
				"coords_label": "Toạ độ: (45, 20) | Trạm chế tác trang bị",
				"desc": "Bếp lửa dã ngoại: Vùng an toàn nơi thợ săn đúc và nâng cấp trang bị bằng quặng, chế tạo thức ăn hồi phục sinh lực và bùa hộ mệnh.",
				"gold_loss": "0%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(45 * 16, 20 * 16)
			}
		"boss":
			return {
				"name": "Đài Triệu Hồi Mire King",
				"icon": MAP_BOSS_ICON,
				"tag": "👑 WORLD BOSS ALTAR",
				"tag_bg": Color(0.45, 0.1, 0.1),
				"tag_color": Color(1.0, 0.4, 0.4),
				"coords_label": "Toạ độ: (-80, 50) | Cấp độ Boss: 5 | Lịch: 09:00 & 18:00",
				"desc": "Bàn thờ đầm lầy cổ đại: Nơi xuất hiện Boss Thế Giới Mire King theo giờ máy chủ. Người chơi gây ≥ 2% sát thương sẽ nhận thưởng nguyên liệu quý và mảnh thẻ.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(-80 * 16, 50 * 16)
			}
		"quarry":
			return {
				"name": "Mỏ Đá & Quặng Đồng (Quarry)",
				"icon": MAP_ROCK,
				"tag": "⛏️ KHAI THÁC",
				"tag_bg": Color(0.2, 0.3, 0.45),
				"tag_color": Color(0.6, 0.85, 1.0),
				"coords_label": "Toạ độ: (-55, 35) | Yêu cầu: Cuốc đá / Cuốc sắt",
				"desc": "Mỏ đá lộ thiên giàu quặng đồng và đá tảng. Dùng cuốc đào để thu thập quặng rèn giáp và nâng cấp công trình làng.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(-55 * 16, 35 * 16)
			}
		"forest":
			return {
				"name": "Rừng Cây Ashwood (Timber Grove)",
				"icon": MAP_PINE_TREE,
				"tag": "🌲 LÂM TRƯỜNG",
				"tag_bg": Color(0.15, 0.38, 0.15),
				"tag_color": Color(0.5, 0.95, 0.5),
				"coords_label": "Toạ độ: (65, 40) | Yêu cầu: Rìu đốn gỗ",
				"desc": "Khu rừng thông Ashwood bạt ngàn. Chặt hạ cây để thu thập gỗ tròn và củi đun phục vụ nâng cấp xưởng xẻ gỗ và nấu ăn.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(65 * 16, 40 * 16)
			}
		"herbs":
			return {
				"name": "Vườn Dược Liệu & Nấm (Herb Glade)",
				"icon": MAP_FLOWER,
				"tag": "🌿 THU HÁI",
				"tag_bg": Color(0.15, 0.4, 0.28),
				"tag_color": Color(0.5, 1.0, 0.7),
				"coords_label": "Toạ độ: (-40, -60) | Cây cỏ dược thảo",
				"desc": "Bụi cây và thảo dược xanh tốt. Thu hái để chế tạo bình máu, thuốc giải độc và thuốc tăng tốc độ di chuyển.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(-40 * 16, -60 * 16)
			}
		"dig":
			return {
				"name": "Di Tích Khảo Cổ & Rương Cổ Đại",
				"icon": MAP_TARGET_PIN,
				"tag": "💎 KHẢO CỔ",
				"tag_bg": Color(0.4, 0.2, 0.45),
				"tag_color": Color(0.9, 0.6, 1.0),
				"coords_label": "Toạ độ: (75, -65) | Ô di tích cổ xưa",
				"desc": "Khu vực tàn tích cổ đại chôn vùi nhiều rương kho báu thế giới (World Chest), đá quý và mảnh thẻ triệu hồi hiếm.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2(75 * 16, -65 * 16)
			}
		_:
			return {
				"name": "Vùng Xanh (Green Zone)",
				"icon": MAP_GRASS_TILE,
				"tag": "🛡️ PVE PROTECTED",
				"tag_bg": Color(0.12, 0.45, 0.2),
				"tag_color": Color(0.4, 0.95, 0.5),
				"coords_label": "Toạ độ tổng quan | Cấp quái: 1 - 15",
				"desc": "Vùng đồng cỏ tân thủ: Chế độ PK hạn chế, quái vật không chủ động tấn công diện rộng. Khi chết chỉ mất 10% vàng và không rơi trang bị.",
				"gold_loss": "10%",
				"equip_loss": "Không rơi",
				"target_zone": "town",
				"spawn_coords": Vector2.ZERO
			}


func _execute_teleport(target_zone: String, spawn_coords: Vector2) -> void:
	close()
	if GameState.current_zone == target_zone and spawn_coords == Vector2.ZERO:
		GameEvent.toast.emit("Bạn đã ở khu vực này!", UiTheme.C_GOOD)
		return

	# Transition to zone
	SceneTransitionService.go_to(target_zone)

	# If specific coords on the map, relocate player
	if spawn_coords != Vector2.ZERO:
		var tree := Engine.get_main_loop() as SceneTree
		if tree:
			var player_node := tree.get_first_node_in_group("player")
			if player_node is Node2D:
				(player_node as Node2D).global_position = spawn_coords

	GameEvent.toast.emit("Dịch chuyển thành công!", UiTheme.C_GOOD)


## World boss timetable (sheet 06 §6): what is up now and what comes next, host clock.
func _build_world_boss_card() -> void:
	var v := _card()
	v.add_child(UiTheme.label("WORLD BOSSES", 24, UiTheme.C_GOLD))
	var status := WorldBossSchedule.status_at(Time.get_datetime_dict_from_system())
	if bool(status["active"]):
		var left := int(status["seconds_left"])
		v.add_child(_wrapped(UiTheme.label("Now: %s at %s (%d:%02d left)" % [GameContent.MONSTERS[status["boss_id"]]["name"], GameContent.ZONES[status["zone"]]["name"], left / 60, left % 60], 19, UiTheme.C_GOOD)))
	var wait := int(status["seconds_to_next"])
	v.add_child(_wrapped(UiTheme.label("Next: %s at %s in %dh %02dm" % [GameContent.MONSTERS.get(str(status["next_boss"]), {}).get("name", ""), GameContent.ZONES.get(str(status["next_zone"]), {}).get("name", ""), wait / 3600, (wait % 3600) / 60], 19, UiTheme.C_MUTED)))
	var slots: Array[String] = []
	for slot: Array in WorldBossSchedule.config().get("slots", []):
		slots.append("%02d:00 %s" % [int(slot[0]), GameContent.MONSTERS[str(slot[1])]["name"]])
	v.add_child(_wrapped(UiTheme.label(", ".join(slots), 16, UiTheme.C_MUTED)))


## Boss Summon Cards and fragments (sheet 06 §7).
func _build_boss_cards() -> void:
	var v := _card()
	v.add_child(UiTheme.label("BOSS CARDS", 24, UiTheme.C_GOLD))
	var any := false
	for card_id: String in BossCatalog.cards():
		var c := BossCatalog.card(card_id)
		var have := _count(card_id)
		var frag := str(c.get("fragment", ""))
		var frags := _count(frag) if not frag.is_empty() else 0
		if have <= 0 and frags <= 0:
			continue
		any = true
		var row := _row(v)
		var info := "%s x%d  (%s, %s)" % [c.get("name", card_id), have, GameContent.MONSTERS[str(c["boss"])]["name"], "/".join(c.get("regions", []))]
		if not frag.is_empty():
			info += "  fragments %d/%d" % [frags, int(c.get("fragments_needed", 0))]
		row.add_child(_wrapped(UiTheme.label(info, 18)))
		if have > 0:
			row.add_child(UiTheme.button("Summon", _use_card.bind(card_id), Vector2(120, 48)))
		if not frag.is_empty() and frags >= int(c.get("fragments_needed", 0)):
			row.add_child(UiTheme.button("Combine", func() -> void: _act(GameState.combine_card_fragments(frag), "Bag full"), Vector2(120, 48)))
	if not any:
		v.add_child(_wrapped(UiTheme.label("No cards yet. Fragments drop from bosses and rare digs.", 18, UiTheme.C_MUTED)))


func _use_card(card_id: String) -> void:
	var reason := GameState.use_boss_card(card_id)
	if reason.is_empty():
		close()
	else:
		GameEvent.toast.emit(reason, UiTheme.C_BAD)
		_rebuild()


# --- Village ------------------------------------------------------------------
func _build_village() -> void:
	_content.add_child(UiTheme.label("Wood %d   Stone %d   — producers fill up for %dh" % [_count("wood"), _count("stone"), int(GameContent.BUILDING_STORAGE_HOURS)], 20, UiTheme.C_MUTED))
	_content.add_child(UiTheme.button("Collect all", _collect_all))
	for i in range(GameState.plots.size()):
		var p: Dictionary = GameState.plots[i]
		var v := _card()
		if p.is_empty():
			v.add_child(UiTheme.label("Plot %d — empty" % (i + 1), 24, UiTheme.C_GOLD))
			var grid := GridContainer.new()
			grid.columns = 2
			v.add_child(grid)
			for bid in GameContent.BUILDINGS:
				if GameState.building_level(bid) > 0:
					continue
				var b: Dictionary = GameContent.BUILDINGS[bid]
				var cost: Dictionary = b["cost"][1]
				var plot_index := i
				var btn := UiTheme.button("%s\n%s" % [b["name"], GameState.format_cost(cost)],
					_build_on_plot.bind(plot_index, String(bid)), Vector2(0, 70))
				btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				btn.add_theme_font_size_override("font_size", 18)
				grid.add_child(btn)
		else:
			var b: Dictionary = GameContent.BUILDINGS[p["id"]]
			var lv: int = int(p["level"])
			v.add_child(UiTheme.label("Plot %d — %s Lv.%d" % [i + 1, b["name"], lv], 24, UiTheme.C_GOLD))
			v.add_child(UiTheme.label(b["desc"], 18, UiTheme.C_MUTED))
			var actions := _row(v)
			var plot_index := i
			if b.has("produces"):
				var pending := GameState.building_pending(i)
				actions.add_child(UiTheme.label("Stored: %d" % pending, 20))
				actions.add_child(UiTheme.button("Collect", _collect_plot.bind(plot_index)))
			if lv < GameContent.BUILDING_MAX_LEVEL:
				var cost := GameState.build_cost(i, p["id"])
				actions.add_child(UiTheme.button("Upgrade (%s)" % GameState.format_cost(cost),
					_build_on_plot.bind(plot_index, String(p["id"]))))
			else:
				actions.add_child(UiTheme.label("MAX", 20, UiTheme.C_GOOD))
	_content.add_child(UiTheme.button("Travel to Homestead", _travel.bind("homestead")))


# --- System -------------------------------------------------------------------
func _build_system() -> void:
	var v := _card()
	v.add_child(UiTheme.label("SETTINGS", 30, UiTheme.C_GOLD))
	v.add_child(UiTheme.label("Profile: %d kills, bosses: %s" % [GameState.kills_total, str(GameState.boss_kills)], 18, UiTheme.C_MUTED))
	v.add_child(UiTheme.label("Session: %s" % LanSession.role_text(), 18, UiTheme.C_MUTED))
	if LanSession.is_active():
		v.add_child(UiTheme.button("Disconnect Wi-Fi", func() -> void:
			close()
			LanSession.stop(true)
		))
	v.add_child(UiTheme.button("Save game", _save))
	var fps_row := _row(v)
	fps_row.add_child(UiTheme.label("Frame rate", 20))
	var fps_picker := OptionButton.new()
	fps_picker.custom_minimum_size = Vector2(220, 50)
	for cap in [30, 60, 120]:
		fps_picker.add_item("%d FPS" % cap, cap)
	var current_fps := int(GameState.settings.get("max_fps", 60))
	for i in range(fps_picker.item_count):
		if fps_picker.get_item_id(i) == current_fps:
			fps_picker.select(i)
			break
	fps_picker.item_selected.connect(func(index: int) -> void:
		var cap := fps_picker.get_item_id(index)
		GameState.settings["max_fps"] = cap
		Engine.max_fps = cap
	)
	fps_row.add_child(fps_picker)
	var opacity_row := _row(v)
	opacity_row.add_child(UiTheme.label("Controls opacity", 20))
	var slider := HSlider.new()
	slider.min_value = 0.2
	slider.max_value = 1.0
	slider.step = 0.05
	slider.value = float(GameState.settings.get("joystick_opacity", 0.7))
	slider.custom_minimum_size = Vector2(260, 40)
	slider.value_changed.connect(func(val: float) -> void: GameState.settings["joystick_opacity"] = val)
	opacity_row.add_child(slider)
	var dn := CheckButton.new()
	dn.text = "Damage numbers"
	dn.button_pressed = bool(GameState.settings.get("damage_numbers", true))
	dn.toggled.connect(func(on: bool) -> void: GameState.settings["damage_numbers"] = on)
	v.add_child(dn)
	var compact := CheckButton.new()
	compact.text = "Compact HUD"
	compact.button_pressed = bool(GameState.settings.get("compact_hud", false))
	compact.toggled.connect(func(on: bool) -> void: GameState.settings["compact_hud"] = on)
	v.add_child(compact)
	var danger := _card()
	danger.add_child(UiTheme.label("Danger zone", 22, UiTheme.C_BAD))
	danger.add_child(UiTheme.button("Start a new game (deletes save)", _new_game))


func _count(item_id: String) -> int:
	var inv := GameState.get_inventory()
	return inv.get_item_count(item_id) if inv else 0


# =============================================================================
# BUTTON HANDLERS
# =============================================================================

func _equip_pet(id: String) -> void:
	GameState.equip_pet(id)
	_rebuild()


func _toggle_ride() -> void:
	GameState.set_mounted(not GameState.mounted)
	_rebuild()


func _select_mount(id: String) -> void:
	GameState.select_mount(id)
	_rebuild()


func _travel(zone_id: String) -> void:
	close()
	SceneTransitionService.go_to(zone_id)


func _collect_all() -> void:
	var total := 0
	for i in range(GameState.plots.size()):
		total += GameState.collect_building(i)
	if total > 0:
		GameEvent.toast.emit("Collected %d resources" % total, UiTheme.C_GOOD)
	else:
		GameEvent.toast.emit("Nothing to collect yet", UiTheme.C_MUTED)
	_rebuild()


func _collect_plot(plot_index: int) -> void:
	GameState.collect_building(plot_index)
	_rebuild()


func _save() -> void:
	if SaveService.save_game():
		GameEvent.toast.emit("Game saved", UiTheme.C_GOOD)
	else:
		GameEvent.toast.emit("Save failed", UiTheme.C_BAD)


func _new_game() -> void:
	SaveService.delete_save()
	SaveService.enabled = false  # Main re-enables after the fresh profile is ready
	get_tree().paused = false
	get_tree().reload_current_scene()


func _build_on_plot(plot_index: int, building_id: String) -> void:
	_act(GameState.build_or_upgrade(plot_index, building_id), "Not enough resources")
