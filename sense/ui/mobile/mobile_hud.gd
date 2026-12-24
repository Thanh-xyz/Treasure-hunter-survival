class_name MobileHUD
extends Control
const ThsPlayerStatsBridge := preload("res://sense/systems/player/ths_player_stats_bridge.gd")
const ThsOverworldZoneBridge := preload("res://sense/systems/world/ths_overworld_zone_bridge.gd")
## Portrait mobile HUD layered on top of the legacy HUD CanvasLayer.
##
## Regions (720x1600 logical), checked against SM_A047F live capture T010:
##   top-left    square portrait and nine-row stat stack
##   top-right   map/system buttons and seven-row world/resource stack
##   side rails  four square navigation buttons on each side
##   right       quest tracker and world-boss timer
##   top         boss bar (when a boss is engaged)
##   lower field fixed compass joystick
##   bottom      eight compatible action bindings in a bottom-flush 110 px tray
##   overlays    toasts, death panel, GameMenu

const BTN_ICONS := {
	"bag": "bag", "hero": "helmet_horned", "pet": "heart", "mount": "boot_green",
	"quest": "scroll", "map": "gem_green", "village": "wood", "system": "gamepad",
}
const HUD_ICON_SCALE := 3
const HUD_ICON_SIZE := 48.0
const RAIL_ICON_TINT := Color.WHITE
const GUIDE_NAME := "Winbee"
const WorldSchedule = preload("res://sense/systems/world/ths_world_schedule_service.gd")

# Authentic Treasure Hunter UI Textures
var AVATAR_BORDER: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/border_avatar_5893.png")
var AVATAR_BG: Texture2D = preload("res://assets/treasure_hunter/animations/general/bg_avatar_6481.png")
var SLOT_FRAME: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/frame_default_0.png")
const STAT_PANEL := preload("res://assets/treasure_hunter/ui/icons/panel_stats_5844.png")

var MINIMIZE_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/buttons/button_minimize_mode_1.png")
var MENU_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/buttons/button_menu_6002.png")
var POWER_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_power_725.png")
var HEALTH_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_health.png")
var DAMAGE_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_damage.png")
var SPEED_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_speed.png")
var GOLD_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_gold.png")
var MAP_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_inactive_server_5840.png")
var QUEST_DIG_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/icons/icon_damage.png")
var QUEST_GUIDE: Texture2D = preload("res://assets/treasure_hunter/animations/general/winbee_6001.png")

var CHAT_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_chat_6165.png")
var HELMET_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_helmet.png")
var ARMOR_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_armor.png")
var BOOTS_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_boot.png")
var MOUNT_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_horse.png")

var WEAPON_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_weapon.png")
var PET_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_pet.png")
var SKILL_ICON: Texture2D = preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_skill_6658.png")

var legacy_hud: CanvasLayer = null
var player: Node = null

var game_menu: GameMenu
var joystick: VirtualJoystick
var attack_btn: ActionButton
var auto_farm_btn: ActionButton
var gear_btn: ActionButton
var _gear_slots: Dictionary = {}       ## slot id -> HudGearSlot
var _portrait_menu: PanelContainer = null
var potion_btn: ActionButton
var mount_btn: ActionButton
var interact_btn: ActionButton
var _hotbar_slots: Array[ActionButton] = []
var _hotbar_fill: ColorRect
var _hotbar_frame: Panel

var _hp_bar: ProgressBar
var _hp_label: Label
var _en_bar: ProgressBar
var _name_label: Label
var _attack_label: Label
var _speed_label: Label
var _world_time_label: Label
var _world_coord_label: Label
var _world_gold_label: Label
var _diamond_label: Label
var _defense_label: Label
var _crit_label: Label
var _dodge_label: Label
var _lifesteal_label: Label
var _protection_label: Label
var _portrait: TextureRect
var _boss_timer_label: Label
var _arena_timer_label: Label
var _chest_timer_label: Label
var _schedule_tick: float = 1.0
var _boss_deadline_ms: int = -1
var _boss_panel: PanelContainer
var _boss_bar: ProgressBar
var _boss_label: Label
var _toast_box: VBoxContainer
var _death_panel: Control
var _death_button: Button
var _quest_tracker: Control
var _quest_title_label: Label
var _quest_progress_label: Label
var _quest_icon: TextureRect
var _tracked_quest_id: String = ""
var _tracked_quest_ready: bool = false
var _quest_available: bool = false
var _fold_button: Button
var _hud_collapsed: bool = false
var _death_timer: float = 0.0
var _controls: Array[Control] = []
var _foldable_controls: Array[Control] = []
var _quest_btn_badge_t: float = 0.0
var _world_info_t: float = 0.0
var _shield_button: Button
var _guard_tick_elapsed := 0.0
var _guard_visual_state := ""
var _dig_button: Button
var _dig_progress: ProgressBar
var _dig_tick_elapsed := 0.0
var _dig_was_channeling := false
var _last_overworld_zone_id := ""
var _last_overworld_tile: Variant = null


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	theme = UiTheme.get_theme()
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_hud_collapsed = bool(GameState.settings.get("compact_hud", false))
	# This node is parented directly to a CanvasLayer, so use an explicit logical
	# viewport rect rather than full-rect anchors with no Control parent.
	set_anchors_preset(Control.PRESET_TOP_LEFT)
	size = get_viewport_rect().size
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_player_card()
	_build_left_panel()
	_build_boss_bar()
	_build_menu_rail()
	_build_controls()
	_build_toasts()
	_build_death_panel()
	if GameState.has_signal("meta_runtime_updated"):
		GameState.connect("meta_runtime_updated", _on_meta_runtime_updated)
	_refresh_guard()
	_refresh_dig()
	game_menu = GameMenu.new()
	add_child(game_menu)

	GameEvent.toast.connect(show_toast)
	GameEvent.open_menu.connect(func(id: String) -> void: open_menu(id))
	GameEvent.player_died.connect(_on_player_died)
	GameEvent.player_respawned.connect(func() -> void: _death_panel.visible = false)
	GameEvent.boss_state_changed.connect(_on_boss_state)
	GameEvent.world_boss_timer.connect(_on_world_boss_timer)
	GameEvent.zone_entered.connect(_on_zone_entered)
	GameState.stats_dirty.connect(_refresh_card)
	GameState.pet_changed.connect(func(_p: String) -> void: _refresh_gear_slots())
	GameState.mount_changed.connect(func(_m: String, _r: bool) -> void: _refresh_gear_slots())
	GameState.collection_changed.connect(_refresh_gear_slots)
	GameEvent.appearance_changed.connect(func(_o: String) -> void: _portrait.texture = GameMenu.hero_portrait())
	GameState.mount_changed.connect(func(_m: String, _r: bool) -> void: _refresh_controls())
	QuestService.quests_changed.connect(_refresh_quests)
	QuestService.quest_completed.connect(func(_id: String, qname: String) -> void: show_toast("Reward claimed: %s" % qname, UiTheme.C_GOLD))


## Called by Main once the player exists
func bind_player(p: Node, hud: CanvasLayer) -> void:
	player = p
	legacy_hud = hud
	_adapt_legacy_hud()
	var stats: CharacterStats = p.get("stats")
	stats.health_changed.connect(_on_hp_changed)
	stats.stamina_changed.connect(_on_stamina_changed)
	_on_hp_changed(stats.current_health, stats.max_health)
	_on_stamina_changed(stats.current_stamina, stats.max_stamina)
	var inv: InventoryData = p.get_inventory()
	inv.gold_changed.connect(_on_gold_changed)
	_on_gold_changed(inv.gold)
	inv.equipment_changed.connect(func(_s: String) -> void: _refresh_gear_slots())
	_portrait.texture = GameMenu.hero_portrait()
	_refresh_gear_slots()
	_refresh_card()
	_refresh_controls()
	_refresh_quests()


func _on_hp_changed(c: int, m: int) -> void:
	_hp_bar.max_value = m
	_hp_bar.value = c
	_hp_label.text = "%d/%d" % [c, m]
	_refresh_card()


func _on_stamina_changed(c: float, m: float) -> void:
	if _en_bar:
		_en_bar.max_value = m
		_en_bar.value = c


func _on_gold_changed(g: int) -> void:
	if _world_gold_label:
		_world_gold_label.text = str(g)


# =============================================================================
# LEGACY HUD ADAPTATION
# =============================================================================

func _adapt_legacy_hud() -> void:
	if legacy_hud == null:
		return
	# The captured mobile HUD has no legacy landscape bars, minimap or feed.
	for path in ["MarginContainer", "MinimapContainer", "FeedContainer", "HotbarAnchor"]:
		var n := legacy_hud.get_node_or_null(path) as CanvasItem
		if n:
			n.visible = false
	var icons := legacy_hud.get_node_or_null("StatusIconsContainer") as Control
	if icons:
		icons.visible = false
	# Fit legacy popups (designed for 1280x720) into the portrait screen
	legacy_hud.child_entered_tree.connect(_on_legacy_child_added)
	for c in legacy_hud.get_children():
		_on_legacy_child_added(c)


func _on_legacy_child_added(node: Node) -> void:
	if node == self or not node is Control:
		return
	var known := ["MarginContainer", "StatusIconsContainer", "MinimapContainer", "FeedContainer", "HotbarAnchor"]
	if known.has(String(node.name)):
		return
	_fit_legacy_popup.call_deferred(node)


## Scale a full-rect legacy popup so its 1280-wide layout fits the screen
func _fit_legacy_popup(node) -> void:
	if not is_instance_valid(node):
		return
	var c := node as Control
	if c == null:
		return
	var vp := get_viewport_rect().size
	var design_w := 1280.0
	if c.name == "InventoryPanel" or c is GemPanel:
		design_w = 760.0
	var s := minf(1.0, vp.x / design_w)
	if s >= 1.0:
		return
	c.set_anchors_preset(Control.PRESET_TOP_LEFT)
	c.position = Vector2.ZERO
	c.size = vp / s
	c.scale = Vector2(s, s)


func _legacy_overlay_open() -> bool:
	if legacy_hud == null:
		return false
	var vp := get_viewport_rect().size
	for c in legacy_hud.get_children():
		if c == self or not c is Control:
			continue
		var ctrl := c as Control
		if not ctrl.visible:
			continue
		if ["MarginContainer", "StatusIconsContainer", "MinimapContainer", "FeedContainer", "HotbarAnchor"].has(String(ctrl.name)):
			continue
		var area := ctrl.size * ctrl.scale
		if area.x * area.y >= vp.x * vp.y * 0.4:
			return true
	return false


# =============================================================================
# BUILD
# =============================================================================

func _panel(rect: Rect2) -> PanelContainer:
	var p := PanelContainer.new()
	p.position = rect.position
	p.size = rect.size
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(p)
	return p


func _build_player_card() -> void:
	var frame := Button.new()
	frame.position = Vector2(18, 18)
	frame.size = Vector2(98, 98)
	frame.focus_mode = Control.FOCUS_NONE
	frame.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	for state in ["normal", "hover", "pressed", "disabled"]:
		frame.add_theme_stylebox_override(state, StyleBoxEmpty.new())
	frame.pressed.connect(_toggle_portrait_menu)
	add_child(frame)

	var bg_rect := TextureRect.new()
	bg_rect.texture = AVATAR_BG
	bg_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg_rect.offset_left = 6
	bg_rect.offset_top = 6
	bg_rect.offset_right = -6
	bg_rect.offset_bottom = -6
	bg_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg_rect.stretch_mode = TextureRect.STRETCH_SCALE
	bg_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	bg_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.add_child(bg_rect)

	_portrait = TextureRect.new()
	_portrait.texture = GameMenu.hero_portrait()
	_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_portrait.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_portrait.set_anchors_preset(Control.PRESET_FULL_RECT)
	_portrait.offset_left = 10
	_portrait.offset_top = 10
	_portrait.offset_right = -10
	_portrait.offset_bottom = -10
	_portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.add_child(_portrait)

	var border_style := StyleBoxTexture.new()
	border_style.texture = AVATAR_BORDER
	border_style.texture_margin_left = 8.0
	border_style.texture_margin_top = 8.0
	border_style.texture_margin_right = 8.0
	border_style.texture_margin_bottom = 8.0
	var border_panel := Panel.new()
	border_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	border_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	border_panel.add_theme_stylebox_override("panel", border_style)
	frame.add_child(border_panel)

	# Live panel starts below the portrait, not directly underneath it.
	var stats := _panel(Rect2(8, 154, 180, 459))
	stats.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 0)
	stats.add_child(col)
	var level_row := _hud_value_row(col, POWER_ICON)
	_name_label = UiTheme.label("0", 24, UiTheme.C_GOLD)
	_name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	level_row.add_child(_name_label)

	var hp_row := _hud_value_row(col, HEALTH_ICON)
	var hp_value := Control.new()
	hp_value.custom_minimum_size = Vector2(0, 51)
	hp_value.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hp_row.add_child(hp_value)
	_hp_bar = UiTheme.bar(Color(0.85, 0.12, 0.12), 26)
	_hp_bar.position = Vector2(0, 11)
	_hp_bar.size = Vector2(110, 26)
	# The live HUD uses a text-only HP cell. Keep the backing bar for existing
	# health bindings, without the unobserved red progress-strip decoration.
	_hp_bar.visible = false
	hp_value.add_child(_hp_bar)
	_hp_label = UiTheme.label("0/0", 24)
	_hp_label.position = Vector2.ZERO
	_hp_label.size = Vector2(120, 51)
	_hp_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hp_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hp_value.add_child(_hp_label)

	var energy_row := _hud_value_row(col, DAMAGE_ICON)
	_attack_label = UiTheme.label("0", 24, UiTheme.C_TEXT)
	_attack_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_attack_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	energy_row.add_child(_attack_label)

	var speed_row := _hud_value_row(col, SPEED_ICON)
	_speed_label = UiTheme.label("0", 24, UiTheme.C_TEXT)
	_speed_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_speed_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	speed_row.add_child(_speed_label)
	_defense_label = _stat_value(col, preload("res://assets/treasure_hunter/ui/icons/icon_defense.png"), "Defense")
	_dodge_label = _stat_value(col, preload("res://assets/treasure_hunter/ui/icons/stat_stat_dodge.png"), "Dodge")
	_crit_label = _stat_value(col, preload("res://assets/treasure_hunter/ui/icons/icon_critical.png"), "Critical chance")
	_lifesteal_label = _stat_value(col, preload("res://assets/treasure_hunter/ui/icons/icon_life_steal.png"), "Lifesteal")
	_protection_label = _stat_value(col, preload("res://assets/treasure_hunter/ui/icons/icon_protected_6565.png"), "Shield / Guard timer")
	_protection_label.text = "00:00:00"
	_protection_label.add_theme_font_size_override("font_size", 22)


func _stat_value(parent: VBoxContainer, icon: Texture2D, caption: String) -> Label:
	var row := _hud_value_row(parent, icon)
	row.tooltip_text = caption
	var value := UiTheme.label("0", 24)
	value.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	value.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	row.add_child(value)
	return value


func _hud_value_row(parent: VBoxContainer, icon_texture: Texture2D) -> HBoxContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 51)
	panel.add_theme_stylebox_override("panel", _row_style())
	parent.add_child(panel)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 0)
	panel.add_child(row)
	var icon := TextureRect.new()
	icon.texture = icon_texture
	icon.custom_minimum_size = Vector2(54, 45)
	icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	row.add_child(icon)
	row.add_child(_divider(Vector2(2, 51)))
	return row


func _build_left_panel() -> void:
	_quest_tracker = Control.new()
	_quest_tracker.position = Vector2(488, 536)
	_quest_tracker.size = Vector2(232, 292)
	_quest_tracker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_quest_tracker.visible = false
	add_child(_quest_tracker)

	var popup := _kit_panel("ui.panel.dark")
	popup.position = Vector2(0, 12)
	popup.size = Vector2(176, 70)
	popup.z_index = 0
	_quest_tracker.add_child(popup)

	_quest_icon = TextureRect.new()
	_quest_icon.texture = QUEST_DIG_ICON
	_quest_icon.position = Vector2(9, 23)
	_quest_icon.size = Vector2(HUD_ICON_SIZE, HUD_ICON_SIZE)
	_quest_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_quest_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_quest_icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_quest_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_quest_icon.z_index = 2
	_quest_tracker.add_child(_quest_icon)

	_quest_title_label = UiTheme.label("", 22, UiTheme.C_TEXT)
	_quest_title_label.position = Vector2(66, 18)
	_quest_title_label.size = Vector2(106, 30)
	_quest_title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_quest_title_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_quest_title_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_quest_title_label.z_index = 2
	_quest_tracker.add_child(_quest_title_label)

	_quest_progress_label = UiTheme.label("", 22, UiTheme.C_TEXT)
	_quest_progress_label.position = Vector2(9, 50)
	_quest_progress_label.size = Vector2(82, 30)
	_quest_progress_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_quest_progress_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_quest_progress_label.z_index = 2
	_quest_tracker.add_child(_quest_progress_label)

	var guide := TextureRect.new()
	guide.texture = QUEST_GUIDE
	guide.position = Vector2(104, 151)
	guide.size = Vector2(128, 112)
	guide.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	guide.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	guide.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	guide.mouse_filter = Control.MOUSE_FILTER_IGNORE
	guide.z_index = 1
	_quest_tracker.add_child(guide)

	var guide_name := UiTheme.label(GUIDE_NAME, 21, UiTheme.C_GOLD)
	guide_name.position = Vector2(132, 263)
	guide_name.size = Vector2(98, 27)
	guide_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	guide_name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	guide_name.z_index = 2
	_quest_tracker.add_child(guide_name)

	var open_button := Button.new()
	open_button.position = Vector2(0, 12)
	open_button.size = Vector2(176, 70)
	open_button.focus_mode = Control.FOCUS_NONE
	open_button.tooltip_text = "Quest"
	for state in ["normal", "hover", "pressed", "disabled", "focus"]:
		open_button.add_theme_stylebox_override(state, StyleBoxEmpty.new())
	open_button.pressed.connect(_on_tracked_quest_pressed)
	_quest_tracker.add_child(open_button)


func _build_boss_bar() -> void:
	_boss_panel = _panel(Rect2(200, 112, 320, 48))
	_boss_panel.visible = false
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	_boss_panel.add_child(v)
	_boss_label = UiTheme.label("Boss", 16, Color(1, 0.5, 0.35))
	_boss_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_boss_label.custom_minimum_size.x = 300
	_boss_label.clip_text = true
	v.add_child(_boss_label)
	_boss_bar = UiTheme.bar(Color(0.75, 0.15, 0.2), 14)
	v.add_child(_boss_bar)


func _build_menu_rail() -> void:
	_fold_button = _reference_icon_button(MINIMIZE_ICON, "Hide controls", _toggle_hud_chrome, Color.WHITE, Vector2(72, 72))
	_fold_button.position = Vector2(540, 18)
	var system_button := _reference_icon_button(MENU_ICON, "Menu", func() -> void: _on_menu_button("system"), Color.WHITE, Vector2(72, 72))
	system_button.position = Vector2(622, 18)

	var ping_label := UiTheme.label("92ms", 18, Color(0.2, 0.95, 0.2))
	ping_label.position = Vector2(608, 90)
	ping_label.size = Vector2(72, 26)
	ping_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ping_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	ping_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ping_label)

	var resources := _panel(Rect2(532, 154, 180, 357))
	resources.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	var rv := VBoxContainer.new()
	rv.add_theme_constant_override("separation", 0)
	resources.add_child(rv)
	_world_time_label = _world_info_row(rv, null, "[S1-B1] 00:00:00", UiTheme.C_TEXT)
	_world_time_label.add_theme_font_size_override("font_size", 18)
	_world_coord_label = _world_info_row(rv, MAP_ICON, "45,21", UiTheme.C_TEXT)
	var coord_parent := _world_coord_label.get_parent()
	if coord_parent is Control:
		var coord_btn := Button.new()
		coord_btn.set_anchors_preset(Control.PRESET_FULL_RECT)
		coord_btn.focus_mode = Control.FOCUS_NONE
		for st in ["normal", "hover", "pressed", "disabled"]:
			coord_btn.add_theme_stylebox_override(st, StyleBoxEmpty.new())
		coord_btn.pressed.connect(func() -> void: open_menu("map"))
		coord_parent.add_child(coord_btn)
	_world_gold_label = _world_info_row(rv, GOLD_ICON, "0", UiTheme.C_GOLD)
	_diamond_label = _world_info_row(rv, preload("res://assets/treasure_hunter/items/materials/icon_diamond.png"), "0", Color("56cfff"))
	_arena_timer_label = _world_info_row(rv, preload("res://assets/treasure_hunter/ui/icons/icon_arena_survival.png"), "--:--:--", UiTheme.C_TEXT)
	_boss_timer_label = _world_info_row(rv, preload("res://assets/treasure_hunter/bosses/icons/boss_icon.png"), "--:--:--", UiTheme.C_TEXT)
	_boss_timer_label.tooltip_text = "World boss"
	_chest_timer_label = _world_info_row(rv, preload("res://assets/treasure_hunter/map/chests/icon_chest_0_6130.png"), "--:--:--", UiTheme.C_TEXT)
	_refresh_schedule_timers()
	_refresh_world_info()

	# Chat button on left rail (above gear slots)
	var chat_button := Button.new()
	chat_button.position = Vector2(12, 866)
	chat_button.size = Vector2(72, 72)
	chat_button.custom_minimum_size = Vector2(72, 72)
	chat_button.focus_mode = Control.FOCUS_NONE
	for state in ["normal", "hover", "pressed", "disabled"]:
		chat_button.add_theme_stylebox_override(state, StyleBoxEmpty.new())
	var chat_bg := ColorRect.new()
	chat_bg.color = Color(0.04, 0.04, 0.05, 0.85)
	chat_bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	chat_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chat_button.add_child(chat_bg)
	var chat_border := Panel.new()
	chat_border.set_anchors_preset(Control.PRESET_FULL_RECT)
	chat_border.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var chat_border_style := StyleBoxTexture.new()
	chat_border_style.texture = SLOT_FRAME
	chat_border_style.texture_margin_left = 7.0
	chat_border_style.texture_margin_top = 7.0
	chat_border_style.texture_margin_right = 7.0
	chat_border_style.texture_margin_bottom = 7.0
	chat_border.add_theme_stylebox_override("panel", chat_border_style)
	chat_button.add_child(chat_border)
	var chat_icon := TextureRect.new()
	chat_icon.texture = CHAT_ICON
	chat_icon.set_anchors_preset(Control.PRESET_FULL_RECT)
	chat_icon.offset_left = 16
	chat_icon.offset_top = 16
	chat_icon.offset_right = -16
	chat_icon.offset_bottom = -16
	chat_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chat_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	chat_icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	chat_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chat_button.add_child(chat_icon)
	chat_button.pressed.connect(func() -> void: show_toast("Chat: connecting...", UiTheme.C_TEXT))
	add_child(chat_button)
	_foldable_controls.append(chat_button)

	# Left rail gear slots: helmet, armor, boots, mount
	var left_gear := [
		["helmet", "Helmet", HELMET_ICON, 0],
		["armor", "Armor", ARMOR_ICON, 1],
		["boots", "Boots", BOOTS_ICON, 2],
		["mount", "Mount", MOUNT_ICON, 3]
	]
	for g: Array in left_gear:
		var slot := HudGearSlot.new().setup(str(g[0]), str(g[1]), g[2] as Texture2D)
		slot.position = Vector2(12, 958 + int(g[3]) * 102)
		slot.pressed.connect(_on_gear_slot.bind(str(g[0])))
		add_child(slot)
		_gear_slots[str(g[0])] = slot
		_foldable_controls.append(slot)

	# Right rail action slots: weapon, interact/skill, pet, special skill
	# Slot 0: Weapon / Primary Attack
	attack_btn = _action_btn("character_attack", Vector2(618 + 45, 958 + 45), 45.0, "")
	attack_btn.icon = WEAPON_ICON
	_foldable_controls.append(attack_btn)

	# Slot 1: Secondary Action / Interact
	interact_btn = _action_btn("character_interact", Vector2(618 + 45, 1060 + 45), 45.0, "")
	interact_btn.icon = SKILL_ICON
	_foldable_controls.append(interact_btn)

	# Slot 2: Pet
	var pet_slot := HudGearSlot.new().setup("pet", "Pet", PET_ICON)
	pet_slot.position = Vector2(618, 1162)
	pet_slot.pressed.connect(_on_gear_slot.bind("pet"))
	add_child(pet_slot)
	_gear_slots["pet"] = pet_slot
	_foldable_controls.append(pet_slot)

	# Slot 3: Special Skill
	var special_slot := HudGearSlot.new().setup("special", "Skill", SKILL_ICON)
	special_slot.position = Vector2(618, 1264)
	special_slot.pressed.connect(_on_gear_slot.bind("special"))
	add_child(special_slot)
	_gear_slots["special"] = special_slot
	_foldable_controls.append(special_slot)

	# Inner columns leave the joystick's touch region unobstructed.
	_inner_button(preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_setting_nomal_5823.png"), "Settings", Vector2(124, 1156), func() -> void:
		open_menu("system")
		game_menu.open_tab("system"))
	_inner_button(preload("res://assets/treasure_hunter/ui/icons/icon_bag.png"), "Inventory", Vector2(124, 1230), func() -> void: _on_menu_button("bag"))
	_inner_button(preload("res://assets/treasure_hunter/ui/icons/icon_send_gift_6040.png"), "Gifts / Events", Vector2(124, 1304), func() -> void: open_menu("events"))
	_dig_button = _inner_button(QUEST_DIG_ICON, "Dig · session preview", Vector2(524, 1230), _start_dig)
	_dig_button.name = "DigButton"
	_dig_progress = ProgressBar.new()
	_dig_progress.name = "DigChannelProgress"
	_dig_progress.position = Vector2(4, 60)
	_dig_progress.size = Vector2(64, 8)
	_dig_progress.show_percentage = false
	_dig_progress.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_dig_progress.visible = false
	_dig_button.add_child(_dig_progress)
	_shield_button = _inner_button(preload("res://assets/treasure_hunter/ui/icons/icon_protected_6565.png"), "Shield / Guard", Vector2(524, 1304), _activate_guard)
	_shield_button.name = "ShieldButton"


func _inner_button(icon: Texture2D, caption: String, origin: Vector2, callback: Callable) -> Button:
	var b := _reference_icon_button(icon, caption, callback, Color.WHITE, Vector2(72, 72))
	b.position = origin
	for state in ["normal", "hover", "pressed", "disabled"]:
		b.add_theme_stylebox_override(state, _row_style())
	var image := b.get_child(0) as TextureRect
	image.offset_left = 10
	image.offset_top = 10
	image.offset_right = -10
	image.offset_bottom = -10
	_foldable_controls.append(b)
	return b


func _nav_button(id: String, caption: String) -> Button:
	return _icon_button(BTN_ICONS[id], caption, func() -> void: _on_menu_button(id))


func _world_info_row(parent: VBoxContainer, icon_texture: Texture2D, initial_text: String, color: Color) -> Label:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 51)
	panel.add_theme_stylebox_override("panel", _row_style())
	parent.add_child(panel)
	var row := Control.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(row)
	if icon_texture != null:
		var icon := TextureRect.new()
		icon.texture = icon_texture
		icon.position = Vector2(5, 3)
		icon.size = Vector2(45, 45)
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(icon)
		var line := _divider(Vector2(2, 51))
		line.position = Vector2(52, 0)
		row.add_child(line)
	var value := UiTheme.label(initial_text, 22, color)
	value.position = Vector2(54, 0) if icon_texture != null else Vector2(4, 0)
	value.size = Vector2(126, 51) if icon_texture != null else Vector2(172, 51)
	value.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	value.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(value)
	return value


func _icon_button(icon_name: String, caption: String, callback: Callable) -> Button:
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(72, 72)
	b.size = Vector2(72, 72)
	b.text = ""
	b.tooltip_text = caption
	for state in ["normal", "hover", "pressed", "disabled"]:
		b.add_theme_stylebox_override(state, StyleBoxEmpty.new())

	var background := ColorRect.new()
	background.color = UiTheme.C_PANEL
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(background)

	var frame := _kit_panel("ui.frame.action")
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	b.add_child(frame)

	var icon := TextureRect.new()
	icon.texture = ItemIconAtlas.get_named_icon(icon_name)
	icon.set_anchors_preset(Control.PRESET_FULL_RECT)
	icon.offset_left = 13
	icon.offset_top = 13
	icon.offset_right = -13
	icon.offset_bottom = -13
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(icon)

	b.pressed.connect(callback)
	add_child(b)
	_controls.append(b)
	return b


func _reference_icon_button(texture: Texture2D, caption: String, callback: Callable, tint: Color = Color.WHITE, btn_size: Vector2 = Vector2(48, 48)) -> Button:
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = btn_size
	b.size = btn_size
	b.tooltip_text = caption
	for state in ["normal", "hover", "pressed", "disabled"]:
		b.add_theme_stylebox_override(state, StyleBoxEmpty.new())

	var icon := TextureRect.new()
	icon.texture = texture
	icon.modulate = tint
	icon.set_anchors_preset(Control.PRESET_FULL_RECT)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(icon)

	b.pressed.connect(callback)
	add_child(b)
	_controls.append(b)
	return b


func _build_controls() -> void:
	joystick = VirtualJoystick.new()
	# Center joystick in portrait resolution at (360, 1123)
	joystick.position = Vector2(241, 958)
	joystick.size = Vector2(238, 300)
	add_child(joystick)

	# Fill to the application edge; Android navigation chrome is not reserved here.
	var hotbar_top := get_viewport_rect().size.y - 110.0
	_hotbar_fill = ColorRect.new()
	_hotbar_fill.color = Color(0.025, 0.025, 0.03, 0.96)
	_hotbar_fill.position = Vector2(0, hotbar_top)
	_hotbar_fill.size = Vector2(720, 110)
	_hotbar_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_hotbar_fill)
	_controls.append(_hotbar_fill)
	_hotbar_frame = Panel.new()
	_hotbar_frame.position = _hotbar_fill.position
	_hotbar_frame.size = _hotbar_fill.size
	_hotbar_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hotbar_frame.add_theme_stylebox_override("panel", _row_style())
	add_child(_hotbar_frame)
	_controls.append(_hotbar_frame)

	for i in range(8):
		var slot_center := Vector2(66 + i * 84, hotbar_top + 54)
		var slot := _action_btn("hotbar_%d" % (i + 1), slot_center, 38.0, "")
		slot.locked = true
		_hotbar_slots.append(slot)


func _action_btn(action: String, center: Vector2, r: float, caption: String) -> ActionButton:
	var b := ActionButton.new()
	b.action = action
	b.radius = r
	b.caption = caption
	b.position = center - Vector2(r, r)
	add_child(b)
	_controls.append(b)
	return b


func _build_toasts() -> void:
	# Central clear lane between the stat rails; never stack over the player.
	var ticker := PanelContainer.new()
	ticker.name = "WorldTicker"
	ticker.position = Vector2(200, 174)
	ticker.custom_minimum_size = Vector2(320, 0)
	ticker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var frame := StyleBoxFlat.new()
	frame.bg_color = Color("171b20ee")
	frame.border_color = Color("796344")
	frame.set_border_width_all(2)
	frame.content_margin_left = 8
	frame.content_margin_right = 8
	frame.content_margin_top = 4
	frame.content_margin_bottom = 4
	ticker.add_theme_stylebox_override("panel", frame)
	add_child(ticker)
	_toast_box = VBoxContainer.new()
	_toast_box.add_theme_constant_override("separation", 2)
	_toast_box.alignment = BoxContainer.ALIGNMENT_BEGIN
	_toast_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ticker.add_child(_toast_box)
	ticker.visible = false
	_toast_box.child_entered_tree.connect(func(_child: Node) -> void: ticker.show())
	_toast_box.child_exiting_tree.connect(func(_child: Node) -> void:
		if _toast_box.get_child_count() <= 1:
			ticker.hide()
	)


func _build_death_panel() -> void:
	_death_panel = Control.new()
	_death_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	_death_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_death_panel.visible = false
	add_child(_death_panel)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_death_panel.add_child(dim)
	_death_button = UiTheme.button("Hồi sinh làng", _respawn_town, Vector2(254, 80))
	_death_button.position = Vector2(233, 1192)
	_death_button.size = Vector2(254, 80)
	_death_button.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_death_button.add_theme_stylebox_override("normal", _revive_button_style(Color.WHITE))
	_death_button.add_theme_stylebox_override("hover", _revive_button_style(Color8(245, 245, 245)))
	_death_button.add_theme_stylebox_override("pressed", _revive_button_style(Color8(200, 200, 200)))
	_death_button.add_theme_stylebox_override("hover_pressed", _revive_button_style(Color8(200, 200, 200)))
	_death_button.add_theme_stylebox_override("disabled", _revive_button_style(Color8(200, 200, 200, 128)))
	_death_button.add_theme_font_size_override("font_size", 34)
	_death_button.add_theme_color_override("font_color", UiTheme.C_GOLD)
	_death_button.add_theme_color_override("font_hover_color", UiTheme.C_GOLD)
	_death_button.add_theme_color_override("font_pressed_color", UiTheme.C_GOLD)
	_death_button.add_theme_color_override("font_hover_pressed_color", UiTheme.C_GOLD)
	_death_button.add_theme_color_override("font_disabled_color", UiTheme.C_GOLD)
	_death_panel.add_child(_death_button)


func _revive_button_style(tint: Color) -> StyleBoxTexture:
	var style := ArtCatalog.stylebox("ui.button.primary").duplicate() as StyleBoxTexture
	style.modulate_color = tint
	return style


## A non-interactive Panel drawn with a kit 9-slice style.
func _kit_panel(style_id: String) -> Panel:
	var panel := Panel.new()
	panel.add_theme_stylebox_override("panel", ArtCatalog.stylebox(style_id))
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return panel


## HUD stat/info row background with no content padding.
func _row_style() -> StyleBox:
	# Verified asset ID: th.ui.icons.panel_stats_5844. The live frame has a
	# grey outer edge, black inner edge and translucent black fill (not purple).
	var style := StyleBoxTexture.new()
	style.texture = STAT_PANEL
	style.texture_margin_left = 2.0
	style.texture_margin_top = 2.0
	style.texture_margin_right = 2.0
	style.texture_margin_bottom = 2.0
	style.content_margin_left = 0.0
	style.content_margin_top = 0.0
	style.content_margin_right = 0.0
	style.content_margin_bottom = 0.0
	return style


## Thin vertical divider between an icon and its value.
func _divider(min_size: Vector2) -> Control:
	var holder := Control.new()
	holder.custom_minimum_size = min_size
	holder.size = min_size
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var bar := ColorRect.new()
	bar.color = Color8(173, 175, 184)
	bar.size = Vector2(1, min_size.y)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	holder.add_child(bar)
	return holder


# =============================================================================
# RUNTIME
# =============================================================================

func _process(delta: float) -> void:
	_refresh_overworld_zone()
	_process_guard(delta)
	_process_dig(delta)
	_schedule_tick -= delta
	if _schedule_tick <= 0.0:
		_schedule_tick = 1.0
		_refresh_schedule_timers()
	_world_info_t -= delta
	if _world_info_t <= 0.0:
		_world_info_t = 0.5
		_refresh_world_info()
	_hud_collapsed = bool(GameState.settings.get("compact_hud", _hud_collapsed))
	var blocked := game_menu.visible or _legacy_overlay_open()
	var dead := _death_panel.visible
	joystick.enabled = not blocked
	for c in _controls:
		c.visible = not blocked
	if not blocked:
		for c in _foldable_controls:
			c.visible = not _hud_collapsed and not dead
	joystick.visible = not blocked and not _hud_collapsed
	if _quest_tracker:
		_quest_tracker.visible = _quest_available and not blocked and not _hud_collapsed and not dead
	if _boss_timer_label:
		_boss_timer_label.visible = not _boss_timer_label.text.is_empty() and not blocked and not _hud_collapsed and not dead
	if _death_panel.visible:
		_death_timer -= delta
		_death_button.disabled = _death_timer > 0.0
		_death_button.text = "Hồi sinh (%d)" % ceili(_death_timer) if _death_timer > 0.0 else "Hồi sinh làng"
	# Context interact button: highlight when something is in range
	var im := get_node_or_null("/root/InteractionManager")
	var areas: Variant = im.get("active_areas") if im != null else null
	var has_target: bool = (areas is Array and not areas.is_empty()) or _has_chest_in_range()
	if interact_btn:
		interact_btn.locked = not has_target
	_quest_btn_badge_t -= delta
	if _quest_btn_badge_t <= 0.0:
		_quest_btn_badge_t = 0.5
		_refresh_controls()


func _refresh_card() -> void:
	if player:
		var stats: CharacterStats = player.get("stats")
		if stats:
			var inv: InventoryData = player.get_inventory()
			var gems: Dictionary = inv.get_gem_stats() if inv else {}
			# Power remains caller-owned and unchanged; the bridge has no formula.
			_name_label.text = str(GameMenu.compute_combat_power(stats, gems))
			var summary: Dictionary = GameState.get_meta_runtime_summary() if GameState.has_method("get_meta_runtime_summary") else {}
			var bundle := ThsPlayerStatsBridge.compute_effective_stats(GameMenu.session_base_stats(player), summary)
			var labels := [_hp_label, _attack_label, _speed_label, _defense_label, _dodge_label, _crit_label, _lifesteal_label, _protection_label]
			var rows := ThsPlayerStatsBridge.format_hud_stat_rows(bundle)
			for index: int in rows.size():
				if is_instance_valid(labels[index]):
					labels[index].text = rows[index].text
			_hp_bar.max_value = bundle.effective_stats.max_hp
			_hp_bar.value = bundle.effective_stats.hp


func _refresh_world_info() -> void:
	if _world_time_label:
		_world_time_label.text = "[S1-B1] %s" % Time.get_time_string_from_system()
	if _diamond_label and player:
		var inv: InventoryData = player.get_inventory()
		_diamond_label.text = str(inv.diamonds) if inv else "0"
	_refresh_card()
	_refresh_overworld_zone()


## Presentation adapter only: the bridge owns all zone and danger rules.
func _update_overworld_zone(tile_x: int, tile_y: int) -> Dictionary:
	var transition := ThsOverworldZoneBridge.evaluate_zone_transition(_last_overworld_zone_id, tile_x, tile_y)
	_last_overworld_tile = Vector2i(tile_x, tile_y)
	_last_overworld_zone_id = transition.to_zone
	if _world_coord_label:
		_world_coord_label.text = "%d,%d" % [tile_x, tile_y]
	if transition.changed and not transition.banner_text.is_empty() and is_instance_valid(_toast_box):
		show_toast(transition.banner_text)
	return transition


func _refresh_overworld_zone() -> void:
	if not is_instance_valid(player) or not player is Node2D:
		_last_overworld_tile = null
		_last_overworld_zone_id = ""
		return
	# Keep the existing displayed tile convention (16 px, nearest tile).
	var p := (player as Node2D).global_position / 16.0
	var tile := Vector2i(roundi(p.x), roundi(p.y))
	if _last_overworld_tile == null or tile != _last_overworld_tile:
		_update_overworld_zone(tile.x, tile.y)


func _resolve_dig_zone() -> String:
	# Resolve at click time too: movement may occur after the last HUD frame.
	_refresh_overworld_zone()
	return _last_overworld_zone_id if not _last_overworld_zone_id.is_empty() else "village"


func _activate_guard() -> void:
	if GameState.has_method("dispatch_meta_command"):
		var result: Dictionary = GameState.dispatch_meta_command({"type": "activate_guard"})
		if result.get("ok", false):
			_guard_tick_elapsed = 0.0
	_refresh_guard()


func _on_meta_runtime_updated(_summary: Dictionary) -> void:
	_refresh_card()
	_refresh_guard()
	_refresh_dig()


func _start_dig() -> void:
	var zone := _resolve_dig_zone()
	_dig_tick_elapsed = 0.0
	var result: Dictionary = GameState.dispatch_meta_command({"type": "start_dig", "zone_id": zone})
	if not result.get("ok", false):
		show_toast("Dig unavailable · session preview", UiTheme.C_MUTED)
	_refresh_dig()


func _dig_zone_unknown(zone: String) -> bool:
	return preload("res://sense/systems/world/ths_world_progression_service.gd").get_death_penalty(zone).is_empty()


func _process_dig(delta: float) -> void:
	var dig: Dictionary = GameState.get_meta_runtime_summary().get("dig", {})
	if dig.get("channeling", false):
		# Binary-exact ticks keep snapshots JSON-stable; interpolate only the bar.
		_dig_tick_elapsed += delta
		if _dig_tick_elapsed >= 0.125:
			var step := floorf(_dig_tick_elapsed / 0.125) * 0.125
			_dig_tick_elapsed -= step
			GameState.dispatch_meta_command({"type": "tick_dig", "delta_sec": step})
	else:
		_dig_tick_elapsed = 0.0
	_refresh_dig()


func _refresh_dig() -> void:
	if not _dig_button:
		return
	var summary: Dictionary = GameState.get_meta_runtime_summary()
	var dig: Dictionary = summary.get("dig", {})
	var active: bool = dig.get("channeling", false)
	_dig_button.disabled = active or summary.get("role", "client") == "client"
	_dig_button.modulate = Color("72e7ff") if active else Color.WHITE
	_dig_button.tooltip_text = "Dig channeling · session preview" if active else "Dig · session preview (no inventory grants)"
	_dig_progress.visible = active
	_dig_progress.max_value = maxf(0.001, float(dig.get("duration_sec", 0.0)))
	_dig_progress.value = float(dig.get("elapsed_sec", 0.0)) + _dig_tick_elapsed
	if _dig_was_channeling and dig.get("completed", false):
		show_toast("Dig complete · preview only, no items granted", UiTheme.C_GOLD)
	_dig_was_channeling = active


func _process_guard(delta: float) -> void:
	if not GameState.has_method("get_meta_runtime_summary") or not GameState.has_method("dispatch_meta_command"):
		return
	var guard: Dictionary = GameState.get_meta_runtime_summary().get("guard", {})
	if guard.get("active", false) or float(guard.get("cooldown_sec", 0.0)) > 0.0:
		# Integer-second commits avoid per-frame revisions/signals and preserve
		# the controller's strict JSON roundtrip precision contract.
		_guard_tick_elapsed += delta
		if _guard_tick_elapsed >= 1.0:
			var seconds := int(floor(_guard_tick_elapsed))
			_guard_tick_elapsed -= seconds
			GameState.dispatch_meta_command({"type": "tick_guard", "delta_sec": seconds})
	else:
		_guard_tick_elapsed = 0.0
	_refresh_guard()


func _refresh_guard() -> void:
	var summary: Dictionary = GameState.get_meta_runtime_summary() if GameState.has_method("get_meta_runtime_summary") else {}
	var guard: Dictionary = summary.get("guard", {})
	var active: bool = guard.get("active", false)
	var cooldown := float(guard.get("cooldown_sec", 0.0))
	if _protection_label:
		_protection_label.text = ThsPlayerStatsBridge.compute_effective_stats({}, summary).shield_timer
	if _shield_button:
		_shield_button.disabled = active or cooldown > 0.0 or summary.get("role", "client") == "client"
		var visual_state := "active" if active else "cooldown" if cooldown > 0.0 else "ready"
		if visual_state != _guard_visual_state:
			_guard_visual_state = visual_state
			_shield_button.modulate = Color("72e7ff") if active else Color("727985") if cooldown > 0.0 else Color.WHITE
			var style: StyleBox = _row_style()
			if active:
				var highlight := StyleBoxFlat.new()
				highlight.bg_color = Color("163c48")
				highlight.border_color = UiTheme.C_GOLD
				highlight.set_border_width_all(3)
				style = highlight
			for state in ["normal", "hover", "pressed", "disabled"]:
				_shield_button.add_theme_stylebox_override(state, style)
		_shield_button.tooltip_text = "Guard active · " + _protection_label.text if active else "Guard cooldown · " + _clock(cooldown) if cooldown > 0.0 else "Activate Guard · session preview"


func _stat_number(value: float) -> String:
	return str(int(value)) if is_equal_approx(value, roundf(value)) else ("%.1f" % value).replace(".", ",")


func _clock(seconds: float) -> String:
	var t := maxi(0, ceili(seconds))
	return "%02d:%02d:%02d" % [t / 3600, (t / 60) % 60, t % 60]


func _refresh_controls() -> void:
	if player == null:
		return
	var sc: SkillComponent = player.get("skill_component")
	if gear_btn:
		gear_btn.locked = sc == null or sc.available_skills.is_empty()
		if sc and not sc.available_skills.is_empty():
			var s0: Dictionary = sc.available_skills[0]
			var cd0: float = s0.get("current_cooldown", 0.0)
			gear_btn.cooldown_ratio = cd0 / maxf(float(s0.get("cooldown", 1.0)), 0.01)
			gear_btn.cooldown_text = str(ceili(cd0)) if cd0 > 0.0 else ""
		else:
			gear_btn.cooldown_ratio = 0.0
	var inv: InventoryData = player.get_inventory()
	var potions := inv.get_item_count("health_potion") + inv.get_item_count("large_health_potion") if inv else 0
	if potion_btn:
		potion_btn.badge = str(potions)
		potion_btn.locked = potions <= 0
	if mount_btn:
		mount_btn.locked = GameState.active_mount == ""
		mount_btn.caption = "Off" if GameState.mounted else "Ride"
		if GameState.active_mount != "":
			var mount_frames := MonsterVisualCatalog.get_frames(str(MountVisual.describe(GameState.active_mount, GameState.mount_skin(GameState.active_mount), 0)["art"]))
			if mount_frames != null:
				mount_btn.icon = mount_frames.get_frame_texture(mount_frames.get_animation_names()[0], 0)
			mount_btn.caption = "Off" if GameState.mounted else ""
	if auto_farm_btn:
		var auto_on := bool(player.get("auto_farm_enabled"))
		auto_farm_btn.base_color = Color(0.33, 0.18, 0.05) if auto_on else Color(0.08, 0.08, 0.09)
		auto_farm_btn.queue_redraw()


func _toggle_auto_farm() -> void:
	if player == null or not player.has_method("toggle_auto_farm"):
		return
	player.toggle_auto_farm()
	_refresh_controls()


func _refresh_quests() -> void:
	var quest := QuestService.get_main_quest()
	_quest_available = not quest.is_empty()
	if not _quest_available:
		_tracked_quest_id = ""
		_tracked_quest_ready = false
		_quest_tracker.visible = false
		return
	_tracked_quest_id = String(quest["id"])
	_tracked_quest_ready = QuestService.main_ready
	var q_name := String(quest["name"])
	if _tracked_quest_id == "q01":
		q_name = "Đào đất"
	_quest_title_label.text = q_name
	_quest_progress_label.text = "%d/%d" % [QuestService.main_progress, int(quest["obj"]["count"])]
	_quest_icon.visible = true
	_quest_title_label.position.x = 66 if _quest_icon.visible else 9


func _on_tracked_quest_pressed() -> void:
	if _tracked_quest_ready:
		QuestService.claim(_tracked_quest_id)
	else:
		open_menu("quest")


func _on_menu_button(id: String) -> void:
	if id == "bag":
		if player and player.get("inventory_panel"):
			player.inventory_panel.toggle_inventory()
		return
	open_menu(id)


func _toggle_hud_chrome() -> void:
	_hud_collapsed = not _hud_collapsed
	GameState.settings["compact_hud"] = _hud_collapsed
	_fold_button.tooltip_text = "Show controls" if _hud_collapsed else "Hide controls"
	_fold_button.modulate = Color(1.0, 0.72, 0.2) if _hud_collapsed else Color.WHITE


func open_menu(id: String) -> void:
	game_menu.open(id)


func show_toast(text: String, color: Color = Color.WHITE) -> void:
	var concise := text.replace("An elite ", "Elite: ").replace(" prowls nearby", " nearby").replace("World boss ", "Boss: ").replace(" has risen", " active")
	var l := UiTheme.label(concise.replace("\n", " · "), 18, color)
	l.tooltip_text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size = Vector2(300, 24)
	l.clip_text = true
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_toast_box.add_child(l)
	while _toast_box.get_child_count() > 2:
		var first := _toast_box.get_child(0)
		_toast_box.remove_child(first)
		first.queue_free()
	var tw := l.create_tween()
	tw.tween_interval(1.8)
	tw.tween_property(l, "modulate:a", 0.0, 0.6)
	tw.tween_callback(l.queue_free)


func _on_zone_entered(_zone_id: String) -> void:
	_boss_deadline_ms = -1
	_refresh_schedule_timers()
	_boss_panel.visible = false


func _on_world_boss_timer(zone_id: String, seconds_left: float) -> void:
	if zone_id != GameState.current_zone:
		return
	# FieldMap: negative = boss up with |seconds| left, positive = next arrival here, INF = none
	_boss_deadline_ms = Time.get_ticks_msec() + int(absf(seconds_left) * 1000.0) if is_finite(seconds_left) else -1
	# Projection happens on the 1 Hz HUD tick, not on every spawner signal.


func _refresh_schedule_timers() -> void:
	var active_boss_remaining_sec: Variant = null
	if _boss_deadline_ms >= 0:
		active_boss_remaining_sec = maxi(0, ceili(float(_boss_deadline_ms - Time.get_ticks_msec()) / 1000.0))
	var timers := WorldSchedule.resolve_hud_event_timers(int(Time.get_unix_time_from_system()), active_boss_remaining_sec)
	_arena_timer_label.text = timers.arena.formatted
	_arena_timer_label.tooltip_text = "%s · next window across Asia / EU-US (UTC)" % timers.arena.event_name
	_boss_timer_label.text = timers.boss.formatted
	_boss_timer_label.tooltip_text = "%s · %s" % [timers.boss.event_name, timers.boss.source_status]
	_chest_timer_label.text = timers.chest.formatted
	_chest_timer_label.tooltip_text = "Chest recurrence unpublished · Daily Reset (UTC boundary only): %s" % timers.daily_reset.formatted


func _on_boss_state(boss_id: String, hp: int, max_hp: int, phase: int) -> void:
	_boss_panel.visible = hp > 0
	_boss_bar.max_value = max_hp
	_boss_bar.value = hp
	var bname: String = GameContent.MONSTERS.get(boss_id, {}).get("name", boss_id)
	var phases := BossCatalog.phases(boss_id)
	var pname := str((phases[phase - 1] as Dictionary).get("name", "")) if phase >= 1 and phase <= phases.size() else ""
	_boss_label.text = "%s  [%d/%d %s]  %d/%d" % [bname, phase, maxi(phases.size(), 1), pname, hp, max_hp]


func _on_player_died() -> void:
	_death_timer = 0.0
	_death_panel.visible = true
	_quest_tracker.visible = false
	_boss_timer_label.visible = false


func _respawn_here() -> void:
	if _death_timer > 0.0:
		return
	if LanSession.mode == LanSession.Mode.CLIENT:
		LanSession.request_player_respawn()
		return
	if player and player.has_method("respawn"):
		player.respawn()
		var map := SceneTransitionService.get_active_map_node()
		if map and map.has_method("get_spawn_position"):
			(player as Node2D).global_position = map.get_spawn_position()


func _respawn_town() -> void:
	if _death_timer > 0.0:
		return
	if LanSession.mode == LanSession.Mode.CLIENT:
		LanSession.request_player_respawn()
		return
	if player and player.has_method("respawn"):
		player.respawn()
		if SceneTransitionService.get_active_map() != "town":
			SceneTransitionService.go_to("town")


# =============================================================================
# GEAR RAILS AND PORTRAIT MENU (owner request 2026-11-09)
# =============================================================================

func _refresh_gear_slots() -> void:
	if player == null or _gear_slots.is_empty():
		return
	var inv: InventoryData = player.get_inventory()
	for slot_type: String in InventoryData.EQUIPMENT_SLOTS:
		var slot: HudGearSlot = _gear_slots.get(slot_type)
		var item := inv.get_equipped(slot_type) if inv else null
		if slot == null:
			continue
		if item != null:
			slot.show_item(item.get_icon(), item.get_rarity_color(), "Lv.%d" % item.enhancement_level)
		else:
			slot.show_empty()
	var pet_slot: HudGearSlot = _gear_slots.get("pet")
	if pet_slot:
		if GameState.active_pet != "":
			var p := CompanionCatalog.parse_pet_key(GameState.active_pet)
			pet_slot.show_item(_first_frame(str(CompanionCatalog.species(p["species"]).get("art", ""))), CompanionCatalog.quality_color(p["quality"]), "Lv.%d" % GameState.pet_level(GameState.active_pet))
		else:
			pet_slot.show_empty()
	var mount_slot: HudGearSlot = _gear_slots.get("mount")
	if mount_slot:
		if GameState.active_mount != "":
			var look := MountVisual.describe(GameState.active_mount, GameState.mount_skin(GameState.active_mount), GameState.mount_form(GameState.active_mount))
			mount_slot.show_item(_first_frame(str(look["art"])), Color(1.0, 0.85, 0.35) if GameState.mounted else Color(0.6, 0.6, 0.65), "Off" if GameState.mounted else "Ride", look["modulate"])
		else:
			mount_slot.show_empty()
	var special: HudGearSlot = _gear_slots.get("special")
	if special:
		special.show_empty("", true)
	if attack_btn and inv:
		var weapon := inv.get_equipped("weapon")
		if weapon != null:
			attack_btn.icon = weapon.get_icon()
		else:
			attack_btn.icon = WEAPON_ICON


func _first_frame(asset_id: String) -> Texture2D:
	var frames := MonsterVisualCatalog.get_frames(asset_id)
	if frames == null:
		return null
	for n: String in ["idle_down", "idle", "move"]:
		if frames.has_animation(n) and frames.get_frame_count(n) > 0:
			return frames.get_frame_texture(n, 0)
	return null


func _on_gear_slot(slot_id: String) -> void:
	match slot_id:
		"pet":
			open_menu("pet")
		"mount":
			if GameState.active_mount == "":
				open_menu("mount")
			else:
				GameState.set_mounted(not GameState.mounted)
		"special":
			show_toast("Special skills unlock in a later update.", UiTheme.C_MUTED)
		_:
			var existing := get_node_or_null("GearSlotPanel")
			if existing:
				existing.queue_free()
			var panel := GearSlotPanel.new()
			panel.name = "GearSlotPanel"
			add_child(panel)
			panel.setup(player.get_inventory(), slot_id)
			panel.position = Vector2(80, 420)


## Tapping the portrait: bag, auto attack, auto dig (owner request 2026-11-09).
func _toggle_portrait_menu() -> void:
	if _portrait_menu != null and is_instance_valid(_portrait_menu):
		_portrait_menu.queue_free()
		_portrait_menu = null
		return
	_portrait_menu = PanelContainer.new()
	_portrait_menu.name = "PortraitMenu"
	_portrait_menu.add_theme_stylebox_override("panel", UiTheme.box(UiTheme.C_PANEL, UiTheme.C_TRIM, 3))
	_portrait_menu.position = Vector2(126, 18)
	add_child(_portrait_menu)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	_portrait_menu.add_child(v)
	var auto_attack := bool(player.get("auto_farm_enabled")) if player else false
	var auto_dig := bool(player.get("auto_dig_enabled")) if player else false
	v.add_child(UiTheme.button("Bag", _portrait_action.bind("bag"), Vector2(260, 56)))
	v.add_child(UiTheme.button("Auto attack: %s" % ("ON" if auto_attack else "off"), _portrait_action.bind("attack"), Vector2(260, 56)))
	v.add_child(UiTheme.button("Auto dig: %s" % ("ON" if auto_dig else "off"), _portrait_action.bind("dig"), Vector2(260, 56)))


func _portrait_action(action: String) -> void:
	match action:
		"bag":
			_on_menu_button("bag")
		"attack":
			if player and player.has_method("set_auto_farm"):
				player.set_auto_farm(not bool(player.get("auto_farm_enabled")))
		"dig":
			if player and player.has_method("set_auto_dig"):
				player.set_auto_dig(not bool(player.get("auto_dig_enabled")))
	if _portrait_menu != null and is_instance_valid(_portrait_menu):
		_portrait_menu.queue_free()
		_portrait_menu = null


func _has_chest_in_range() -> bool:
	if player == null:
		return false
	for chest in get_tree().get_nodes_in_group("world_chest"):
		var c := chest as WorldChest
		if c != null and not c.is_opened and c.global_position.distance_to(player.global_position) <= 48.0:
			return true
	return false
