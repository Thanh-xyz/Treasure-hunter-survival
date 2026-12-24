class_name StartupGate
extends Control
## Authentic Treasure Hunter Title & Login Screen.
## Faithful reproduction of authentic login, server selection, and loading flow
## from docs/real screenshots, preserving 100% of offline and LAN multiplayer networking.

signal local_selected
signal mode_selected(mode: String)

const DESIGN_SIZE := Vector2(720, 1600)
const LOADING_SECONDS := 1.2
const LOADING_BAR_SIZE := Vector2(474, 12)
# Reserve navigation space without drawing a fake Android system bar.
const LOADING_BOTTOM_RESERVE := 72.0

const TEX_BG_LOADING := "res://assets/treasure_hunter/backgrounds/seasonal_banners/banner_halloween_1.png"
const TEX_BG_LOGIN := "res://assets/treasure_hunter/backgrounds/seasonal_banners/banner_server_0_968.png"
const TEX_LOGO := "res://assets/treasure_hunter/ui/title/treasure_hunter_logo.png"

var _design_root: Control
var _loading_layer: Control
var _menu_layer: Control
var _menu_main: Control
var _network_panel: Control

var _progress_fill: ColorRect
var _loading_label: Label
var _loading_phase_label: Label
var _loading_status_root: Control
var _local_button: Button
var _quick_login_button: Button
var _host_button: Button
var _join_button: Button
var _address_input: LineEdit
var _password_input: LineEdit
var _show_password_btn: Button
var _status_label: Label
var _addresses_label: Label

var _has_profile := false
var _opened_once := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	theme = UiTheme.get_theme()
	set_anchors_preset(Control.PRESET_TOP_LEFT)
	size = DESIGN_SIZE
	mouse_filter = Control.MOUSE_FILTER_STOP
	z_index = 100

	_design_root = Control.new()
	_design_root.name = "DesignLayout"
	_design_root.size = DESIGN_SIZE
	add_child(_design_root)

	resized.connect(_sync_design_scale)
	_sync_design_scale.call_deferred()

	_add_backdrop()
	_build_loading_layer()
	_build_menu_layer()

	LanSession.status_changed.connect(_on_lan_status)
	LanSession.session_ready.connect(_on_lan_ready)


func _sync_design_scale() -> void:
	if _design_root != null:
		_design_root.scale = Vector2(size.x / DESIGN_SIZE.x, size.y / DESIGN_SIZE.y)
	if _loading_status_root != null:
		var bottom_reserve := LOADING_BOTTOM_RESERVE
		if OS.has_feature("android"):
			var screen_size := DisplayServer.screen_get_size()
			var safe_area := DisplayServer.get_display_safe_area()
			if screen_size.y > 0 and safe_area.size.y > 0:
				var inset := screen_size.y - safe_area.end.y
				bottom_reserve = maxf(bottom_reserve, float(inset) * DESIGN_SIZE.y / screen_size.y)
		_loading_status_root.position.y = DESIGN_SIZE.y - bottom_reserve - 126.0


func configure(has_profile: bool) -> void:
	_has_profile = has_profile
	if _local_button != null:
		_local_button.text = "Tiếp tục" if _has_profile else "Đăng nhập"


func open() -> void:
	visible = true
	get_tree().paused = true
	if _opened_once:
		_show_menu()
		return
	_opened_once = true
	_show_loading()
	_finish_loading.call_deferred()


func _finish_loading() -> void:
	# The local interface and menu have been built in _ready(). Report that
	# completed work, not a fictional network download or timed percentage.
	_progress_fill.size.x = float(_progress_fill.get_meta("full_width"))
	_loading_phase_label.text = "Phase 2/2"
	_loading_label.text = "Local interface ready (100%)"
	# Preserve the existing brief title-screen dwell before opening the menu.
	await get_tree().create_timer(LOADING_SECONDS, true, false, true).timeout
	if is_inside_tree() and visible:
		_show_menu()


func _show_loading() -> void:
	_loading_layer.visible = true
	_menu_layer.visible = false


func _show_menu() -> void:
	_loading_layer.visible = false
	_menu_layer.visible = true


# --- Layout Components --------------------------------------------------------

func _add_backdrop() -> void:
	# Menu/Login background (authentic dark village with thatched cottages & towers)
	var bg := TextureRect.new()
	bg.name = "LoginBackground"
	if ResourceLoader.exists(TEX_BG_LOGIN):
		bg.texture = load(TEX_BG_LOGIN)
	bg.size = DESIGN_SIZE
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_design_root.add_child(bg)


func _build_loading_layer() -> void:
	_loading_layer = _layer("LoadingLayer")

	# Halloween loading background with pumpkin lantern traveler & moon
	var bg := TextureRect.new()
	bg.name = "LoadingBG"
	if ResourceLoader.exists(TEX_BG_LOADING):
		bg.texture = load(TEX_BG_LOADING)
	bg.size = DESIGN_SIZE
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_loading_layer.add_child(bg)

	# Logo at top
	_add_title_logo(_loading_layer, 110.0, 2.78)

	_loading_status_root = Control.new()
	_loading_status_root.name = "LoadingStatus"
	_loading_status_root.position = Vector2(0, 1402)
	_loading_status_root.size = Vector2(720, 85)
	_loading_status_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_loading_layer.add_child(_loading_status_root)

	# Native 720x1600 capture: x=123..596, y=1402..1413.
	var bar_frame := _create_styled_panel(Rect2(Vector2(123, 0), LOADING_BAR_SIZE), Color(0.13, 0.14, 0.17), Color(0.05, 0.06, 0.08), 0)
	bar_frame.name = "ProgressTrack"
	_loading_status_root.add_child(bar_frame)

	_progress_fill = ColorRect.new()
	_progress_fill.name = "ProgressFill"
	_progress_fill.color = Color(0.86, 0.87, 0.89)
	_progress_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_progress_fill.position = Vector2(2, 2)
	_progress_fill.size = Vector2(0, 8)
	_progress_fill.set_meta("full_width", 470.0)
	bar_frame.add_child(_progress_fill)

	_loading_phase_label = _add_label(
		_loading_status_root,
		"Phase 1/2",
		Rect2(40, 18, 640, 30),
		19,
		Color(0.85, 0.88, 0.92)
	)
	_loading_label = _add_label(
		_loading_status_root,
		"Preparing local interface...",
		Rect2(24, 55, 672, 30),
		19,
		Color(0.85, 0.88, 0.92)
	)
	_loading_label.clip_text = true
	_loading_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	# No tip overlay during local startup; the live manifest step has none.


func _build_menu_layer() -> void:
	_menu_layer = _layer("MenuLayer")
	_menu_layer.visible = false

	# Title Logo at top (Screenshot 2: Treasure Hunter sword & dragon logo)
	_add_title_logo(_menu_layer, 130.0)

	_menu_main = Control.new()
	_menu_main.name = "MainMenu"
	_menu_main.size = DESIGN_SIZE
	_menu_main.mouse_filter = Control.MOUSE_FILTER_PASS
	_menu_layer.add_child(_menu_main)

	# Center Login Dialog Box (Screenshot 2: rounded panel with rivets & tabs)
	var box_rect := Rect2(90, 480, 540, 720)
	var dialog := _create_styled_panel(box_rect, Color(0.18, 0.19, 0.23, 0.96), Color(0.42, 0.45, 0.52), 10)
	_menu_main.add_child(dialog)

	# Tabs: "Đăng nhập" (active) and "Đăng ký"
	var tab_login := _create_styled_panel(Rect2(24, 20, 240, 58), Color(0.24, 0.25, 0.3), Color(0.92, 0.72, 0.2), 6)
	dialog.add_child(tab_login)
	_add_label(tab_login, "Đăng nhập", Rect2(0, 0, 240, 58), 24, Color(1, 1, 1))

	var tab_reg := _create_styled_panel(Rect2(276, 20, 240, 58), Color(0.16, 0.17, 0.2), Color(0.28, 0.3, 0.35), 6)
	dialog.add_child(tab_reg)
	_add_label(tab_reg, "Đăng ký", Rect2(0, 0, 240, 58), 24, Color(0.55, 0.58, 0.65))

	# Server title (Asia8)
	_add_label(dialog, "Asia8", Rect2(0, 95, 540, 36), 26, Color(0.96, 0.78, 0.28))

	# Input Field 1: Account
	var acc_input := LineEdit.new()
	acc_input.position = Vector2(36, 145)
	acc_input.size = Vector2(468, 64)
	acc_input.text = "s2yuus1"
	acc_input.placeholder_text = "Tên tài khoản"
	acc_input.add_theme_font_size_override("font_size", 22)
	acc_input.add_theme_color_override("font_color", Color(1, 1, 1))
	acc_input.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.1, 0.1, 0.12), Color(0.3, 0.32, 0.38), 6))
	dialog.add_child(acc_input)

	# Input Field 2: Password with "Hiện" button
	_password_input = LineEdit.new()
	_password_input.position = Vector2(36, 225)
	_password_input.size = Vector2(368, 64)
	_password_input.text = "123456"
	_password_input.secret = true
	_password_input.secret_character = "•"
	_password_input.placeholder_text = "Mật khẩu"
	_password_input.add_theme_font_size_override("font_size", 22)
	_password_input.add_theme_color_override("font_color", Color(1, 1, 1))
	_password_input.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.1, 0.1, 0.12), Color(0.3, 0.32, 0.38), 6))
	dialog.add_child(_password_input)

	_show_password_btn = Button.new()
	_show_password_btn.text = "Hiện"
	_show_password_btn.position = Vector2(414, 225)
	_show_password_btn.size = Vector2(90, 64)
	_show_password_btn.focus_mode = Control.FOCUS_NONE
	_show_password_btn.add_theme_font_size_override("font_size", 20)
	_show_password_btn.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.55, 0.32, 0.12), Color(0.75, 0.45, 0.18), 6))
	_show_password_btn.pressed.connect(func():
		_password_input.secret = not _password_input.secret
		_show_password_btn.text = "Ẩn" if not _password_input.secret else "Hiện"
	)
	dialog.add_child(_show_password_btn)

	# Button "Đăng nhập" (Screenshot 2: Blue primary button)
	_local_button = Button.new()
	_local_button.text = "Đăng nhập"
	_local_button.position = Vector2(90, 315)
	_local_button.size = Vector2(360, 68)
	_local_button.focus_mode = Control.FOCUS_NONE
	_local_button.add_theme_font_size_override("font_size", 26)
	_local_button.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.12, 0.44, 0.78), Color(0.25, 0.62, 0.98), 8))
	_local_button.pressed.connect(_choose_local)
	dialog.add_child(_local_button)

	# Link: "Quên mật khẩu"
	var forgot_lbl := _add_label(dialog, "Quên mật khẩu", Rect2(90, 395, 360, 32), 19, Color(0.9, 0.72, 0.28))

	# Button "Đăng nhập nhanh" (Screenshot 2: Brown/Orange quick play button)
	_quick_login_button = Button.new()
	_quick_login_button.text = "Đăng nhập nhanh"
	_quick_login_button.position = Vector2(90, 445)
	_quick_login_button.size = Vector2(360, 68)
	_quick_login_button.focus_mode = Control.FOCUS_NONE
	_quick_login_button.add_theme_font_size_override("font_size", 24)
	_quick_login_button.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.6, 0.32, 0.12), Color(0.85, 0.48, 0.18), 8))
	_quick_login_button.pressed.connect(_choose_local)
	dialog.add_child(_quick_login_button)

	# Button "Chơi LAN (Wi-Fi)" (Preserves all LAN multiplayer networking!)
	var lan_btn := Button.new()
	lan_btn.text = "Chơi Mạng LAN (Wi-Fi)"
	lan_btn.position = Vector2(90, 535)
	lan_btn.size = Vector2(360, 64)
	lan_btn.focus_mode = Control.FOCUS_NONE
	lan_btn.add_theme_font_size_override("font_size", 22)
	lan_btn.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.24, 0.28, 0.36), Color(0.45, 0.52, 0.65), 8))
	lan_btn.pressed.connect(_toggle_network_panel)
	dialog.add_child(lan_btn)

	# Bottom Version String (Screenshot 2 & 3: 4.3.8-1392)
	_add_label(_menu_layer, "4.3.8-1392", Rect2(0, 1530, 720, 32), 18, Color(0.55, 0.58, 0.65))

	_build_network_panel()


func _build_network_panel() -> void:
	_network_panel = Control.new()
	_network_panel.name = "LanOptions"
	_network_panel.position = Vector2(80, 420)
	_network_panel.size = Vector2(560, 840)
	_network_panel.visible = false
	_menu_layer.add_child(_network_panel)

	# Panel Frame (Screenshot 3: Server selection dialog)
	var frame := _create_styled_panel(Rect2(Vector2.ZERO, _network_panel.size), Color(0.16, 0.17, 0.22, 0.98), Color(0.4, 0.43, 0.5), 10)
	_network_panel.add_child(frame)

	# Header: "Chọn máy chủ của bạn" with skull icon
	_add_label(_network_panel, "⚔  Chọn máy chủ của bạn  ⚔", Rect2(20, 24, 520, 46), 26, Color(0.96, 0.78, 0.25))

	# Server option buttons (Screenshot 3 style)
	var servers := ["Asia 26 [NEW]", "EU 16 [NEW]", "US 16 [NEW]"]
	for i in range(servers.size()):
		var s_btn := Button.new()
		s_btn.text = servers[i]
		s_btn.position = Vector2(40 + (i % 2) * 250, 84 + int(i / 2) * 76)
		s_btn.size = Vector2(230, 64)
		s_btn.focus_mode = Control.FOCUS_NONE
		s_btn.add_theme_font_size_override("font_size", 20)
		s_btn.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.22, 0.24, 0.3), Color(0.45, 0.48, 0.58), 6))
		s_btn.pressed.connect(_choose_local)
		_network_panel.add_child(s_btn)

	# Divider line
	var div := ColorRect.new()
	div.color = Color(0.35, 0.38, 0.46)
	div.position = Vector2(40, 250)
	div.size = Vector2(480, 2)
	_network_panel.add_child(div)

	# LAN Connection Settings (Unchanged networking functionality)
	_add_label(_network_panel, "KẾT NỐI MẠNG NỘI BỘ (LAN)", Rect2(20, 266, 520, 40), 22, Color(0.92, 0.72, 0.2))

	_address_input = LineEdit.new()
	_address_input.position = Vector2(40, 316)
	_address_input.size = Vector2(320, 68)
	_address_input.text = "127.0.0.1"
	_address_input.placeholder_text = "IP máy chủ"
	_address_input.add_theme_font_size_override("font_size", 22)
	_address_input.add_theme_color_override("font_color", Color(1, 1, 1))
	_address_input.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.1, 0.1, 0.12), Color(0.3, 0.32, 0.38), 6))
	_network_panel.add_child(_address_input)

	_join_button = Button.new()
	_join_button.text = "Vào"
	_join_button.position = Vector2(380, 316)
	_join_button.size = Vector2(140, 68)
	_join_button.focus_mode = Control.FOCUS_NONE
	_join_button.add_theme_font_size_override("font_size", 24)
	_join_button.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.15, 0.48, 0.82), Color(0.3, 0.65, 0.98), 8))
	_join_button.pressed.connect(_choose_join)
	_network_panel.add_child(_join_button)

	_host_button = Button.new()
	_host_button.text = "Làm máy chủ (Host)"
	_host_button.position = Vector2(40, 404)
	_host_button.size = Vector2(320, 68)
	_host_button.focus_mode = Control.FOCUS_NONE
	_host_button.add_theme_font_size_override("font_size", 22)
	_host_button.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.2, 0.55, 0.28), Color(0.35, 0.75, 0.45), 8))
	_host_button.pressed.connect(_choose_host)
	_network_panel.add_child(_host_button)

	var close_btn := Button.new()
	close_btn.text = "Đóng"
	close_btn.position = Vector2(380, 404)
	close_btn.size = Vector2(140, 68)
	close_btn.focus_mode = Control.FOCUS_NONE
	close_btn.add_theme_font_size_override("font_size", 22)
	close_btn.add_theme_stylebox_override("normal", _create_flat_stylebox(Color(0.3, 0.32, 0.38), Color(0.5, 0.54, 0.62), 8))
	close_btn.pressed.connect(_toggle_network_panel)
	_network_panel.add_child(close_btn)

	_status_label = _add_label(
		_network_panel,
		"Máy chủ quản lý quái, máu và hồi sinh.",
		Rect2(40, 495, 480, 60),
		18,
		Color(0.7, 0.75, 0.82)
	)
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	_addresses_label = _add_label(
		_network_panel,
		"UDP %d • IP: %s" % [LanSession.PORT, LanSession.local_addresses_text()],
		Rect2(40, 565, 480, 50),
		16,
		Color(0.4, 0.8, 0.95)
	)
	_addresses_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_addresses_label.clip_text = true
	_addresses_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS


# --- Helper Methods -----------------------------------------------------------

func _add_title_logo(parent: Control, y_pos: float, scale_factor: float = 2.2) -> TextureRect:
	var logo_rect := TextureRect.new()
	if ResourceLoader.exists(TEX_LOGO):
		var tex := load(TEX_LOGO) as Texture2D
		logo_rect.texture = tex
		var w: float = tex.get_width() * scale_factor
		var h: float = tex.get_height() * scale_factor
		logo_rect.position = Vector2((DESIGN_SIZE.x - w) * 0.5, y_pos)
		logo_rect.size = Vector2(w, h)
	else:
		logo_rect.position = Vector2(160, y_pos)
		logo_rect.size = Vector2(400, 200)

	logo_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	logo_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	logo_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(logo_rect)
	return logo_rect


func _layer(layer_name: String) -> Control:
	var layer := Control.new()
	layer.name = layer_name
	layer.size = DESIGN_SIZE
	layer.mouse_filter = Control.MOUSE_FILTER_PASS
	_design_root.add_child(layer)
	return layer


func _create_styled_panel(rect: Rect2, bg_col: Color, border_col: Color, radius: int) -> Panel:
	var panel := Panel.new()
	panel.position = rect.position
	panel.size = rect.size
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override("panel", _create_flat_stylebox(bg_col, border_col, radius))
	return panel


func _create_flat_stylebox(bg_col: Color, border_col: Color, radius: int) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg_col
	sb.border_color = border_col
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(radius)
	return sb


func _add_label(parent: Control, text: String, rect: Rect2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.position = rect.position
	label.size = rect.size
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


# --- Actions (Unchanged Networking Behaviour) ----------------------------------

func _toggle_network_panel() -> void:
	_network_panel.visible = not _network_panel.visible
	_menu_main.visible = not _network_panel.visible


func _choose_local() -> void:
	LanSession.stop(false)
	visible = false
	get_tree().paused = false
	local_selected.emit()
	mode_selected.emit("local")


func _choose_host() -> void:
	_set_connecting(true)
	var err := LanSession.start_host()
	if err != OK:
		_set_connecting(false)


func _choose_join() -> void:
	_set_connecting(true)
	var err := LanSession.join_host(_address_input.text)
	if err != OK:
		_set_connecting(false)


func _on_lan_ready(role: String, _zone_id: String) -> void:
	visible = false
	get_tree().paused = false
	_set_connecting(false)
	mode_selected.emit(role)


func _on_lan_status(text: String, is_error: bool) -> void:
	if _status_label == null:
		return
	_status_label.text = text
	_status_label.add_theme_color_override("font_color", Color(0.9, 0.3, 0.3) if is_error else Color(0.3, 0.85, 0.4))
	if is_error:
		_set_connecting(false)


func _set_connecting(connecting: bool) -> void:
	if _local_button:
		_local_button.disabled = connecting
	if _quick_login_button:
		_quick_login_button.disabled = connecting
	if _host_button:
		_host_button.disabled = connecting
	if _join_button:
		_join_button.disabled = connecting
		_join_button.text = "Đang kết nối..." if connecting else "Vào"
	if _address_input:
		_address_input.editable = not connecting
