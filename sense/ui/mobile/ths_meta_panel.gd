class_name ThsMetaPanel
extends PanelContainer
## Service browser with transient session gear preview; never spends or persists.
signal view_changed(view: String)

const ThsCompanionsService = preload("res://sense/systems/companions/ths_companions_service.gd")
const ThsCombatDropService = preload("res://sense/systems/combat/ths_combat_drop_service.gd")
const ThsEconomyBoxesService = preload("res://sense/systems/economy/ths_economy_boxes_service.gd")
const GearService = preload("res://sense/systems/gear/ths_gear_progression_service.gd")
const WorldService = preload("res://sense/systems/world/ths_world_progression_service.gd")
const CraftingService = preload("res://sense/systems/crafting/ths_crafting_upgrade_service.gd")
const AppearanceService = preload("res://sense/systems/player/ths_character_appearance_service.gd")
const AppearanceBridge = preload("res://sense/systems/player/ths_player_appearance_bridge.gd")
const SpriteCatalog = preload("res://sense/systems/assets/ths_sprite_catalog_service.gd")
const QuestProgression = preload("res://sense/systems/progression/ths_leaderboards_progression_service.gd")
const GearTransaction = preload("res://sense/systems/gear/ths_gear_transaction_service.gd")
const VikingBridge = preload("res://sense/systems/viking/ths_viking_shop_bridge.gd")
const FinalWarBridge = preload("res://sense/systems/final_war/ths_final_war_presentation_bridge.gd")
const CollectionsBridge = preload("res://sense/systems/collections/ths_collections_artifacts_bridge.gd")
const EventsBridge = preload("res://sense/systems/events/ths_events_vip_presentation_bridge.gd")
const VIEWS := ["arena", "clan", "final_war", "viking", "events", "collections", "leaderboards", "companions", "bestiary", "economy", "codex", "gear", "world", "crafting", "appearance"]
const TITLES := ["Arena", "Clan", "Final War", "Viking", "Events / VIP", "Collections", "Leaderboards", "Companions", "Bestiary", "Economy", "Codex", "Gear", "World", "Crafting", "Appearance"]
const PAGE_SIZE := 8
const UNKNOWN := "Unpublished"
const RARITY_COLORS := [Color("8d969e"), Color("66bf75"), Color("589ee8"), Color("b781e8"), Color("e6b955"), Color("e36961")]
# Existing licensed feature icons, already covered by asset-manifest.json.
# These identify a feature, not an asserted item-to-sprite mapping.
const FEATURE_ICONS := {
	"gear": preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_weapon.png"),
	"companions": preload("res://assets/treasure_hunter/ui/badges_rarity/icon_slot_pet.png"),
	"economy": preload("res://assets/treasure_hunter/ui/icons/icon_gold.png"),
	"crafting": preload("res://assets/treasure_hunter/animations/general/craft_5842.png"),
	"appearance": preload("res://assets/treasure_hunter/ui/icons/icon_title.png"),
	"collections": preload("res://assets/treasure_hunter/ui/icons/icon_title.png"),
	"bestiary": preload("res://assets/treasure_hunter/bosses/icons/green_dragon_icon.png"),
	"world": preload("res://assets/treasure_hunter/animations/general/main_village.png"),
}
# Semantic feature art only; never claim an undocumented entity-to-sprite match.
# All paths already have verified commercial-use provenance in asset-manifest.json.
const META_FEATURE_PATHS := {
	"arena": "res://assets/treasure_hunter/ui/icons/icon_trophy.png",
	"clan": "res://assets/treasure_hunter/ui/icons/icon_clan_trophy.png",
	"events": "res://assets/treasure_hunter/ui/icons/icon_crown.png",
	"leaderboards": "res://assets/treasure_hunter/ui/icons/icon_trophy.png",
	"collections": "res://assets/treasure_hunter/ui/icons/icon_title.png",
	"bestiary": "res://assets/treasure_hunter/bosses/icons/green_dragon_icon.png",
	"viking": "res://assets/treasure_hunter/ui/icons/icon_clan_trophy.png",
	"final_war": "res://assets/treasure_hunter/ui/icons/icon_crown.png",
	"economy": "res://assets/treasure_hunter/ui/icons/icon_gold.png",
	"codex": "res://assets/treasure_hunter/ui/icons/icon_title.png",
}
var _tabs: Dictionary = {}
var _tab_scroll: ScrollContainer
var current_view := "arena"
var _datasets: Dictionary
var _dataset: String
var _page := 0
var _root: VBoxContainer
var _body: VBoxContainer
var _scroll: ScrollContainer
var _pager: Label
var _previous: Button
var _next: Button
var _filter: OptionButton
var _filter_values: Array = []
var _summary: Label
var _rarity_filter: OptionButton
var _rarity_values: Array = []
var _preview: VBoxContainer
var _session_gear: Dictionary = {}
var _session_stats: Dictionary = {}
var _session_companions: Dictionary = {}
var _session_appearance: Dictionary = {}
var _session_clan: Dictionary = {}
var _session_quests: Dictionary = {}
static var _arena_request_serial := 0
var _arena_status: Label
var _arena_feedback: Label
var _arena_buttons: Dictionary = {}
var _events_countdown: Label
var _events_clock_second := -1


func _process(_delta: float) -> void:
	if current_view != "events" or not is_instance_valid(_events_countdown):
		return
	var now := int(Time.get_unix_time_from_system())
	if now != _events_clock_second:
		_update_events_countdown(now)


func _update_events_countdown(now: int) -> void:
	_events_clock_second = now
	var overview := EventsBridge.get_events_vip_overview(now)
	var world: Dictionary = overview.next_world_event
	_events_countdown.text = "UTC Daily Reset  ·  %s\nNext World Event  ·  %s%s\n%s\nDaily %d · Game %d · Season %d · VIP %d" % [overview.daily_reset.formatted, world.formatted, " · Active now" if world.get("active_now", false) else "", world.event_name, overview.daily_count, overview.game_event_count, overview.season_event_count, overview.vip_rule_count]
	_events_countdown.set_meta("overview", overview)


func _ready() -> void:
	GemPanel.apply_panel_chrome(self)
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_root = VBoxContainer.new()
	_root.add_theme_constant_override("separation", 8)
	add_child(_root)
	_tab_scroll = ScrollContainer.new()
	_tab_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_tab_scroll.name = "ViewTabStrip"
	_tab_scroll.custom_minimum_size.y = 62
	_tab_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_root.add_child(_tab_scroll)
	var nav := HBoxContainer.new()
	nav.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nav.add_theme_constant_override("separation", 6)
	_tab_scroll.add_child(nav)
	for i in range(VIEWS.size()):
		var button := _button(TITLES[i], show_view.bind(VIEWS[i]))
		_tabs[VIEWS[i]] = button
		nav.add_child(button)
	if GameState.has_signal("meta_runtime_updated"):
		GameState.connect("meta_runtime_updated", _on_meta_runtime_updated)
	_sync_session_gear()
	show_view(current_view)


func show_view(view: String) -> void:
	if view not in VIEWS:
		return
	current_view = view
	_events_countdown = null
	view_changed.emit(view)
	if not is_node_ready():
		return
	while _root.get_child_count() > 1:
		var child := _root.get_child(1)
		_root.remove_child(child)
		child.queue_free()
	for id: String in _tabs:
		var active: bool = id == view
		_tabs[id].add_theme_stylebox_override("normal", _frame(Color("493626") if active else Color("181e25"), UiTheme.C_GOLD if active else Color("48515c"), 2))
	_tab_scroll.ensure_control_visible.call_deferred(_tabs[view])
	_datasets = _service_datasets(view)
	var selector := OptionButton.new()
	selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	selector.name = "DatasetSelector"
	selector.custom_minimum_size.y = 56
	for key: String in _datasets:
		selector.add_item("%s (%d)" % [_friendly(key), _datasets[key].size()])
	selector.item_selected.connect(func(index: int) -> void:
		_dataset = _datasets.keys()[index]
		_page = 0
		_build_filter()
		_refresh()
	)
	_root.add_child(selector)
	_filter = OptionButton.new()
	_filter.name = "CatalogFilter"
	_filter.custom_minimum_size.y = 52
	_filter.item_selected.connect(func(_index: int) -> void:
		_page = 0
		_refresh()
	)
	var filters := HBoxContainer.new()
	filters.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_root.add_child(filters)
	_filter.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_filter.fit_to_longest_item = false
	filters.add_child(_filter)
	_rarity_filter = OptionButton.new()
	_rarity_filter.name = "GearRarityFilter"
	_rarity_filter.custom_minimum_size.y = 52
	_rarity_filter.item_selected.connect(func(_index: int) -> void:
		_page = 0
		_refresh()
	)
	_rarity_filter.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_rarity_filter.fit_to_longest_item = false
	filters.add_child(_rarity_filter)
	_summary = UiTheme.label("", 18, UiTheme.C_MUTED)
	_summary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_summary.custom_minimum_size.x = 1
	_root.add_child(_summary)
	_preview = VBoxContainer.new()
	_preview.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_preview.name = "ServicePreview"
	_root.add_child(_preview)
	var paging := HBoxContainer.new()
	paging.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_root.add_child(paging)
	_previous = _button("‹ Previous", _turn_page.bind(-1))
	paging.add_child(_previous)
	_pager = UiTheme.label("", 18, UiTheme.C_MUTED)
	_pager.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_pager.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	paging.add_child(_pager)
	_next = _button("Next ›", _turn_page.bind(1))
	paging.add_child(_next)
	_scroll = ScrollContainer.new()
	_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_scroll.custom_minimum_size.y = 910
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_root.add_child(_scroll)
	_body = VBoxContainer.new()
	_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_body.add_theme_constant_override("separation", 12)
	_scroll.add_child(_body)
	_dataset = _datasets.keys()[0]
	_page = 0
	_build_filter()
	_refresh()


func _service_datasets(view: String) -> Dictionary:
	match view:
		"crafting":
			return {"Equipment templates (provisional)": CraftingService.get_all_equipment_templates(), "Gem fusion (provisional)": CraftingService.get_all_gems(), "THS ingredients": CraftingService.get_all_ingredients(), "Enhancement rules (provisional)": CraftingService.get_equipment_balance()}
		"appearance":
			var result: Dictionary = {}
			for section: String in ["body", "eyes", "face_hair", "hair"]:
				result[section] = AppearanceService.get_skins_by_section(section)
			for section: String in ["avatar_frames", "emojis"]:
				result[section] = AppearanceService.get_cosmetics_by_section(section)
			return result
		"gear":
			var cards := GearService.get_all_cards()
			# Deterministic hypothetical loadout: first valid card in each slot.
			# Never read or reinterpret the player's legacy inventory IDs.
			var slots: Dictionary = {}
			for card: Dictionary in cards:
				var slot: int = card.equipment_type
				if not slots.has(slot) and GearService.validate_card_slot(card.id, slot):
					slots[slot] = card.id
			return {"Cards": cards, "Sample loadout": {"sample_card_ids_by_equipment_type": slots, "unrolled_bounds": GearService.summarize_loadout_bounds(slots)}}
		"world":
			return {"Overworld rings": WorldService.list_zones(), "Dig tiles (provisional)": WorldService.get_dig_tiles().get("tiles", {}), "Loot tables (provisional)": WorldService.get_loot_tables().get("tables", {}), "Death penalties (Dialog 10)": _world_penalties()}
		"economy":
			return {"Items": ThsEconomyBoxesService.get_all_items(), "Currencies": ThsEconomyBoxesService.get_all_currencies(), "Boxes": ThsEconomyBoxesService.get_all_boxes()}
		"codex":
			return {"Quests": ThsEconomyBoxesService.get_all_quests(), "Titles": ThsEconomyBoxesService.get_all_titles()}
		"companions":
			return {"Mounts": ThsCompanionsService.get_all_mounts(), "Pets": ThsCompanionsService.get_all_pets()}
		"bestiary":
			return {"Mobs": ThsCombatDropService.get_all_mobs(), "Major Bosses": ThsCombatDropService.get_all_major_bosses(), "Boss Cards": ThsCombatDropService.get_all_boss_cards(), "Square Blocks": ThsCombatDropService.get_all_square_blocks(), "Ingredients": ThsCombatDropService.get_all_ingredients()}
		"arena":
			var rules := ThsContentDatabase.get_arena_rules()
			rules["event_schedules"] = ThsContentDatabase.get_arena_event_schedules()
			var validation := ThsArenaService.validate_rules(rules, ThsArenaService.wiki_rules())
			if not validation.ok:
				return {"Service unavailable": {"status": validation.code}}
			return {"Rules / UTC schedules": rules, "Coin / role rules": ThsArenaService.wiki_rules()}
		"clan":
			return {"Rules": ThsClanService.get_rules(), "Entities": ThsClanService.get_entities()}
		"final_war":
			return {"Published cards": FinalWarBridge.get_final_war_cards()}
		"viking":
			var result := {"Village cards": VikingBridge.get_viking_presentation_cards(), "Overview": VikingBridge.get_viking_overview(), "Rules": ThsVikingService.get_rules(), "Units": ThsVikingService.get_entities("units"), "Buildings": ThsVikingService.get_entities("buildings")}
			for level: String in ThsVikingService.get_rules().viking_levels:
				result[level + " roster"] = ThsVikingService.get_raid_structure(level)
			return result
		"events":
			return {"daily": EventsBridge.get_event_cards("daily"), "game": EventsBridge.get_event_cards("game"), "season": EventsBridge.get_event_cards("season"), "vip": EventsBridge.get_event_cards("vip"), "Daily activities": ThsEventsVipService.get_all_daily_activities(), "Game events": ThsEventsVipService.filter_game_events(), "Season events": ThsEventsVipService.filter_season_events(), "VIP rules": ThsEventsVipService.get_vip_rules(), "VIP rewards": ThsEventsVipService.get_daily_vip_tier_rewards()}
		"collections":
			var result := {"Collection cards": ThsCollectionsArtifactsService.get_all_collections(), "Artifact cards": CollectionsBridge.get_artifact_cards(), "Catalog totals": {"Artifacts": ThsCollectionsArtifactsService.get_all_artifacts().size(), "Collections": ThsCollectionsArtifactsService.get_all_collections().size()}, "Artifacts": ThsCollectionsArtifactsService.get_all_artifacts(), "Collections": ThsCollectionsArtifactsService.get_all_collections()}
			var skins := 0
			for section: String in ThsCollectionsArtifactsService.SKIN_SECTIONS:
				var rows := ThsCollectionsArtifactsService.get_skins(section)
				skins += rows.size()
				result[section + " skins"] = rows
			var cosmetics := 0
			for section: String in ThsCollectionsArtifactsService.COSMETIC_SECTIONS:
				var rows := ThsCollectionsArtifactsService.get_cosmetics(section)
				cosmetics += rows.size()
				result[section] = rows
			result["Catalog totals"]["Skins"] = skins
			result["Catalog totals"]["Cosmetics"] = cosmetics
			result["Catalog totals"]["Leaderboards"] = ThsCollectionsArtifactsService.get_all_leaderboards().size()
			return result
		"leaderboards":
			return {"Definitions (not live rankings)": ThsCollectionsArtifactsService.get_all_leaderboards()}
	return {}


func _build_filter() -> void:
	_filter.clear()
	_filter_values = [null]
	_rarity_filter.clear()
	_rarity_values = [-1]
	_rarity_filter.visible = current_view == "gear" and _dataset == "Cards"
	var rows: Variant = _datasets[_dataset]
	_filter.visible = _rarity_filter.visible or current_view == "companions" or (current_view == "bestiary" and _dataset == "Mobs") or (current_view == "codex" and _dataset == "Quests")
	_summary.visible = current_view in ["companions", "bestiary", "economy", "codex", "gear", "world", "final_war"]
	if _is_bridge_catalog():
		_summary.visible = true
		_filter.visible = current_view == "collections" and _dataset == "Collection cards"
		if _filter.visible:
			_filter_values = ["", "23", "24", "25", "33", "34", "35"]
			for section: String in _filter_values:
				_filter.add_item("All sections" if section.is_empty() else "Section " + section)
			_filter.select(0)
		return
	if current_view in ["crafting", "appearance"]:
		_summary.visible = true
		_filter.visible = rows is Array
		if _filter.visible:
			var field := _catalog_filter_field()
			_filter.add_item("All %s (%d)" % [_friendly(field), rows.size()])
			for row: Dictionary in rows:
				var value: Variant = row.get(field)
				if value not in _filter_values:
					_filter_values.append(value)
					_filter.add_item("%s: %s" % [_friendly(field), _describe(value)])
			# A null tier is not zero or a published tier; keep it selectable.
			if rows.any(func(row: Dictionary) -> bool: return row.get(field) == null):
				_filter_values.append({"missing": true})
				_filter.add_item(_friendly(field) + ": " + UNKNOWN)
			_filter.select(0)
		return
	if not _filter.visible:
		return
	if current_view == "gear":
		_filter_values = [-1]
		_filter.add_item("All equipment (%d)" % rows.size())
		_rarity_filter.add_item("All rarities")
		for row: Dictionary in rows:
			if row.equipment_type not in _filter_values:
				_filter_values.append(row.equipment_type)
				_filter.add_item("Slot %s" % _describe(row.equipment_type))
			if row.rare_type not in _rarity_values:
				_rarity_values.append(row.rare_type)
				_rarity_filter.add_item("Rarity %s" % _describe(row.rare_type))
		_filter.select(0)
		_rarity_filter.select(0)
		return
	if current_view == "codex":
		var summary := ThsEconomyBoxesService.get_quest_summary()
		_filter.add_item("All quests (%d)" % int(summary.quest_count))
		for group: String in ["categories", "types"]:
			for key: Variant in summary[group]:
				_filter_values.append({"group": group, "id": key})
				_filter.add_item("%s %s (%d)" % ["Category" if group == "categories" else "Type", str(key), int(summary[group][key].count)])
		_filter.select(0)
		return
	_filter.add_item("All rarities (%d)" % rows.size() if current_view == "companions" else "All zones (%d)" % rows.size())
	var field := "rare_type" if current_view == "companions" else "zone"
	for row: Dictionary in rows:
		var value: Variant = row.get(field)
		if value != null and value not in _filter_values:
			_filter_values.append(value)
	for i in range(1, _filter_values.size()):
		var value: Variant = _filter_values[i]
		var matches := _filtered_rows(value)
		var caption := "Rarity %s" % str(value) if current_view == "companions" else str(value)
		_filter.add_item("%s (%d)" % [caption, matches.size()])
	_filter.select(0)


func _filtered_rows(value: Variant) -> Array:
	if current_view in ["crafting", "appearance"]:
		var rows: Array = _datasets[_dataset]
		if value == null:
			return rows
		var result: Array = []
		for row: Dictionary in rows:
			if row.get(_catalog_filter_field()) == (null if value is Dictionary else value):
				result.append(row)
		return result
	if current_view == "gear" and _dataset == "Cards":
		return GearService.filter_cards(value, _rarity_values[_rarity_filter.selected])
	if current_view == "codex" and _dataset == "Quests" and value != null:
		return ThsEconomyBoxesService.get_quests_by_category(value.id) if value.group == "categories" else ThsEconomyBoxesService.get_quests_by_type(value.id)
	if current_view == "companions":
		if value == null:
			return _datasets[_dataset]
		return ThsCompanionsService.get_mounts_by_rarity(value) if _dataset == "Mounts" else ThsCompanionsService.get_pets_by_rarity(value)
	if value != null and _dataset == "Mobs":
		return ThsCombatDropService.get_mobs_by_zone(str(value))
	return _datasets[_dataset]


func _turn_page(delta: int) -> void:
	_page += delta
	_refresh()


func _refresh() -> void:
	_events_countdown = null
	for child in _preview.get_children():
		_preview.remove_child(child)
		child.queue_free()
	if current_view == "arena":
		_build_arena_preview()
	elif current_view == "crafting":
		_build_crafting_preview()
	elif current_view == "appearance":
		_build_layer_preview()
	elif current_view == "gear":
		_build_session_loadout()
	elif current_view == "codex" and _dataset == "Quests":
		var counts: Dictionary = GameState.get_meta_runtime_summary().get("quest_progress_counts", {})
		var bar := PanelContainer.new()
		bar.name = "SessionQuests"
		bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
		_preview.add_child(bar)
		_label(bar, "Session Quests · Tracked: %d · Ready: %d\nSession preview only · no rewards granted" % [counts.get("tracked", 0), counts.get("ready", 0)], Color("a8e8ef"), 18)
	elif current_view == "clan":
		var bar := PanelContainer.new()
		bar.name = "SessionClan"
		bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
		_preview.add_child(bar)
		_label(bar, "Session Clan · %s · %s\nTransient selection · no save writes" % [_session_clan.get("entity_name", "None"), _session_clan.get("role", "—")], Color("a8e8ef"), 18)
	elif current_view == "companions":
		var bar := PanelContainer.new()
		bar.name = "SessionCompanions"
		bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
		_preview.add_child(bar)
		_label(bar, "Session Companions\nMount: %s · Pet: %s\nTransient preview · no ownership or stat grants" % [_session_companions.get("mount_id", "—"), _session_companions.get("pet_id", "—")], Color("a8e8ef"), 18)
	for child in _body.get_children():
		_body.remove_child(child)
		child.queue_free()
	_scroll.scroll_vertical = 0
	if _is_bridge_catalog():
		_refresh_bridge_catalog()
		return
	var data: Variant = _datasets[_dataset]
	if _filter.visible:
		data = _filtered_rows(_filter_values[_filter.selected])
	var count: int = data.size()
	_summary.text = "%d / %d entries" % [count, _datasets[_dataset].size()]
	if current_view == "gear":
		_summary.text = "%d / %d equipment entries · Stats show published ranges" % [count, _datasets[_dataset].size()]
	elif current_view == "world":
		_summary.text = "Explore the rings · Unpublished values are shown as —"
	elif current_view == "crafting":
		_summary.text = "Recipes and success rates: Unpublished"
	elif current_view == "appearance":
		_summary.text = "%d appearance entries" % count
	elif current_view == "final_war":
		var overview := FinalWarBridge.get_final_war_overview()
		_summary.text = "%s · %d phases · %d reward brackets\nEvent calendar, points and reward formulas: %s\nRead-only published rules · section icons are presentation markers" % [overview.title, overview.phase_count, overview.bracket_count, _describe(overview.schedule_status)]
	if current_view in ["economy", "codex"]:
		_summary.text = "%d / %d entries" % [count, _datasets[_dataset].size()]
		if current_view == "economy":
			var variants: PackedStringArray = []
			for currency: Dictionary in ThsEconomyBoxesService.get_currencies_by_id(22):
				variants.append(str(currency.name))
			_summary.text += "\n" + " / ".join(variants)
			if _dataset == "Boxes":
				for rarity: int in [0, 1]:
					var loot := ThsEconomyBoxesService.get_box_loot_summary(38, rarity)
					_summary.text += "\nBox 38 · %d packs · rates %s" % [int(loot.get("pack_count", 0)), _describe(loot.get("total_chance"))]
	if current_view == "companions":
		# Legacy CompanionCatalog IDs are not THS card IDs. Never invent ownership.
		var progress := ThsCompanionsService.collection_progress([])
		_summary.text = "%d companions · Mounts %d/%d · Pets %d/%d" % [count, progress.mounts.owned_count, progress.mounts.total, progress.pets.owned_count, progress.pets.total]
	var pages := maxi(1, ceili(float(count) / PAGE_SIZE))
	_page = clampi(_page, 0, pages - 1)
	_pager.text = "%d / %d" % [_page + 1, pages]
	_previous.disabled = _page == 0
	_next.disabled = _page >= pages - 1
	if count == 0:
		_label(_body, UNKNOWN, UiTheme.C_MUTED)
	for index in range(_page * PAGE_SIZE, mini(count, (_page + 1) * PAGE_SIZE)):
		var key: Variant = data.keys()[index] if data is Dictionary else index
		var value: Variant = data[key]
		var card := _feature_card(value, index)
		_body.add_child(card)
		var content := VBoxContainer.new()
		content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		content.add_theme_constant_override("separation", 6)
		(card.get_child(0) as HBoxContainer).add_child(content)
		var caption := str(key).capitalize() if data is Dictionary else "Entry %d" % (index + 1)
		if value is Dictionary:
			caption = str(value.get("title", value.get("name", value.get("full_name", caption)))).replace("_", " ")
			if value.has("block_index"):
				caption = "Square Block %d (lookup label)" % int(value.block_index)
		if not (current_view == "world" and _dataset == "Overworld rings"):
			_label(content, caption, UiTheme.C_GOLD, 22)
		if current_view == "final_war" or (current_view == "viking" and _dataset == "Village cards"):
			_label(content, value.subtitle, Color("a8e8ef"), 18)
			for detail: String in value.details:
				_label(content, detail, UiTheme.C_TEXT, 18)
		elif current_view == "companions":
			_companion_preview(content, value)
			_build_session_action(content, value.id, "mount_id" if _dataset == "Mounts" else "pet_id", false)
		elif current_view == "gear" and _dataset == "Cards":
			var presentation := SpriteCatalog.get_card_presentation(value)
			var card_icon := card.get_meta("icon_node") as TextureRect
			card_icon.texture = load(str(presentation.icon_path))
			var rarity: Dictionary = presentation.rarity
			card.add_theme_stylebox_override("panel", _frame(Color(str(rarity.bg_hex)), Color(str(rarity.border_hex)), 2))
			_label(content, "%s · %s" % [presentation.equipment_label, rarity.name], Color(str(rarity.text_hex)), 18)
			for stat_line: String in presentation.stat_lines:
				_label(content, stat_line, UiTheme.C_TEXT, 18)
			if presentation.stat_lines.is_empty():
				_stat_bounds_preview(content, GearService.get_card_stat_bounds(value.id))
			_build_gear_action(content, value)
		elif current_view == "world" and _dataset == "Overworld rings":
			_world_zone_preview(content, str(value))
		elif current_view == "clan" and _dataset == "Entities":
			_build_clan_action(content, value)
			_label(content, _describe(value), UiTheme.C_TEXT, 18)
		elif current_view in ["economy", "codex"]:
			_economy_codex_preview(content, value)
		elif current_view == "appearance":
			var language: Array = value.get("languageItem", [])
			var source_name: String = str(language[0].get("Name", "")) if not language.is_empty() else UNKNOWN
			_label(content, "%s · %s" % [source_name, _rarity_name(value.get("rareType"))], UiTheme.C_TEXT, 18)
			if _dataset in ["body", "eyes", "face_hair", "hair"]:
				_build_session_action(content, value.id, _dataset, true)
		elif current_view == "crafting" and value is Dictionary and value.has("slot"):
			_label(content, "%s · %s · %s" % [_friendly(str(value.slot)), _friendly(str(value.get("rarity", UNKNOWN))), _friendly(str(value.get("line", UNKNOWN)))], UiTheme.C_TEXT, 18)
		else:
			if current_view == "bestiary" and _dataset == "Square Blocks":
				_label(content, "HP: %s" % str(value.hp), UiTheme.C_GOLD)
			if current_view == "bestiary" and _dataset == "Ingredients":
				_label(content, "Source: %s · Conflict: %s" % [str(value.get("source_scope", UNKNOWN)), str(value.get("conflict_status", UNKNOWN))], UiTheme.C_GOLD)
			if current_view == "world" and _dataset == "Loot tables (provisional)":
				_label(content, "Each row: item ID / relative weight / min / max", UiTheme.C_MUTED, 18)
			_label(content, _describe(value), UiTheme.C_TEXT)


func _is_bridge_catalog() -> bool:
	return (current_view == "collections" and _dataset in ["Collection cards", "Artifact cards"]) or (current_view == "events" and _dataset in ["daily", "game", "season", "vip"])


func _refresh_bridge_catalog() -> void:
	var cards: Array = []
	var total := 0
	var pages := 1
	var bar := PanelContainer.new()
	bar.name = "CollectionsOverview" if current_view == "collections" else "EventsOverview"
	bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
	_preview.add_child(bar)
	var content := VBoxContainer.new()
	bar.add_child(content)
	if current_view == "collections":
		var overview := CollectionsBridge.get_collections_overview()
		bar.set_meta("overview", overview)
		_label(content, "Collections & Artifacts", Color("a8e8ef"), 22)
		_label(content, "%d collections · %d artifacts · %d sections" % [overview.collection_count, overview.artifact_count, overview.sections.size()], UiTheme.C_TEXT, 18)
		if _dataset == "Collection cards":
			var page := CollectionsBridge.get_collection_cards_page(_page + 1, PAGE_SIZE, str(_filter_values[_filter.selected]))
			_page = int(page.page) - 1
			cards = page.items
			total = page.total_items
			pages = maxi(1, int(page.total_pages))
		else:
			var all_cards := CollectionsBridge.get_artifact_cards()
			total = all_cards.size()
			pages = maxi(1, ceili(float(total) / PAGE_SIZE))
			_page = clampi(_page, 0, pages - 1)
			cards = all_cards.slice(_page * PAGE_SIZE, (_page + 1) * PAGE_SIZE)
		_summary.text = "%d entries · Config catalog, not owned or activated" % total
	else:
		_events_countdown = UiTheme.label("", 22, Color("a8e8ef"))
		_events_countdown.name = "EventsLiveCountdown"
		_events_countdown.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_events_countdown.custom_minimum_size.x = 1
		content.add_child(_events_countdown)
		_update_events_countdown(int(Time.get_unix_time_from_system()))
		_label(content, "Next UTC midnight · not a verified server reset\nWorld: published cadence only · earliest across regions", UiTheme.C_MUTED, 16)
		var all_cards := EventsBridge.get_event_cards(_dataset)
		total = all_cards.size()
		pages = maxi(1, ceili(float(total) / PAGE_SIZE))
		_page = clampi(_page, 0, pages - 1)
		cards = all_cards.slice(_page * PAGE_SIZE, (_page + 1) * PAGE_SIZE)
		_summary.text = "%s · %d records · Read-only, no claims or purchases" % [_dataset.capitalize(), total]
	_pager.text = "%d / %d" % [_page + 1, pages]
	_previous.disabled = _page == 0
	_next.disabled = _page >= pages - 1
	for index in range(cards.size()):
		var value: Dictionary = cards[index]
		var card := _feature_card(value, index)
		card.custom_minimum_size.x = 480
		card.set_meta("bridge_card", value.duplicate(true))
		_body.add_child(card)
		var rarity: Dictionary = value.get("rarity", {})
		if not rarity.is_empty():
			card.add_theme_stylebox_override("panel", _frame(Color(str(rarity.bg_hex)), Color(str(rarity.border_hex)), 2))
		var details := VBoxContainer.new()
		details.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		(card.get_child(0) as HBoxContainer).add_child(details)
		_label(details, str(value.title), UiTheme.C_GOLD, 22)
		_label(details, str(value.subtitle), Color("a8e8ef"), 18)
		if not rarity.is_empty():
			_label(details, str(rarity.name), Color(str(rarity.text_hex)), 18)
		for line: String in value.details:
			if not line.contains("question-icon fallback"):
				_label(details, line, UiTheme.C_TEXT, 18)
		var icon := card.get_meta("icon_node") as TextureRect
		if str(value.icon_path) == SpriteCatalog.FALLBACK or icon.texture == null:
			_label(details, "Licensed section marker · artwork unresolved", UiTheme.C_MUTED, 16)
	if cards.is_empty():
		_label(_body, "No published entries in this section", UiTheme.C_MUTED, 18)


func _sync_session_gear() -> void:
	var summary: Dictionary = GameState.get_meta_runtime_summary() if GameState.has_method("get_meta_runtime_summary") else {}
	_session_gear = summary.get("gear_loadout", {}).duplicate(true)
	_session_stats = summary.get("gear_stats", {}).duplicate(true)
	_session_companions = summary.get("companions", {}).duplicate(true)
	_session_appearance = summary.get("active_loadout", {}).duplicate(true)
	_session_clan = summary.get("clan", {}).duplicate(true)
	_session_quests = GameState.get_meta_runtime_controller().export_snapshot().get("quests", {})


func _on_meta_runtime_updated(summary: Dictionary) -> void:
	# Guard ticks must not rebuild cards, steal focus, or reset list scrolling.
	if current_view == "arena":
		_update_arena_preview(summary)
		_sync_session_gear()
		return
	var changed := false
	match current_view:
		"gear": changed = _session_gear != summary.get("gear_loadout", {}) or _session_stats != summary.get("gear_stats", {})
		"companions": changed = _session_companions != summary.get("companions", {})
		"appearance": changed = _session_appearance != summary.get("active_loadout", {}) or _session_gear != summary.get("gear_loadout", {})
		"clan": changed = _session_clan != summary.get("clan", {})
		"codex": changed = _session_quests != GameState.get_meta_runtime_controller().export_snapshot().get("quests", {})
	if not changed:
		_sync_session_gear()
		return
	_sync_session_gear()
	if is_node_ready():
		var scroll_position := _scroll.scroll_vertical
		_refresh()
		_scroll.set_deferred("scroll_vertical", scroll_position)


func _build_arena_preview() -> void:
	var bar := PanelContainer.new()
	bar.name = "SessionArena"
	bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
	_preview.add_child(bar)
	var content := VBoxContainer.new()
	bar.add_child(content)
	_arena_status = UiTheme.label("", 20, Color("a8e8ef"))
	_arena_status.name = "ArenaScoreboard"
	_arena_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_arena_status.custom_minimum_size.x = 1
	content.add_child(_arena_status)
	_label(content, "Transient session · no paid admission or rewards", UiTheme.C_MUTED, 16)
	var actions := HBoxContainer.new()
	content.add_child(actions)
	_arena_buttons.clear()
	for outcome: String in ["start", "win", "draw", "loss"]:
		var caption: String = {"start": "Start Match", "win": "Win (+2)", "draw": "Draw (0)", "loss": "Loss (-2)"}[outcome]
		var action := _button(caption, _dispatch_arena.bind(outcome))
		action.name = "Arena_" + outcome
		action.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		actions.add_child(action)
		_arena_buttons[outcome] = action
	_arena_feedback = UiTheme.label("", 16, UiTheme.C_MUTED)
	_arena_feedback.name = "ArenaFeedback"
	_arena_feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_arena_feedback.custom_minimum_size.x = 1
	content.add_child(_arena_feedback)
	_update_arena_preview(GameState.get_meta_runtime_summary())


func _update_arena_preview(summary: Dictionary) -> void:
	if not is_instance_valid(_arena_status):
		return
	var arena: Dictionary = summary.get("arena", {})
	var battle: Dictionary = arena.get("matches", {}).get(arena.get("match_id", ""), {})
	var active: bool = arena.get("match_active", false)
	_arena_status.text = "Session Arena · %s · %s\nScore: %d · Wins: %d · Losses: %d · Draws: %d" % [str(arena.get("mode", battle.get("mode", "pvp"))).to_upper(), "Match active" if active else "No active match", arena.get("score", 0), arena.get("wins", 0), arena.get("losses", 0), arena.get("draws", 0)]
	for outcome: String in _arena_buttons:
		_arena_buttons[outcome].disabled = summary.get("role", "client") == "client" or (active if outcome == "start" else not active)


func _dispatch_arena(outcome: String) -> void:
	var summary: Dictionary = GameState.get_meta_runtime_summary()
	var arena: Dictionary = summary.get("arena", {})
	var command := {"type": "start_arena_match"}
	if outcome != "start":
		if not arena.get("match_active", false):
			return
		var battle: Dictionary = arena.get("matches", {}).get(arena.get("match_id", ""), {})
		var sides: Array = battle.get("sides", [])
		if sides.size() != 2:
			return
		var actor: String = arena.get("actor_id", "")
		var opponent: String = sides[1].id if sides[0].id == actor else sides[0].id
		_arena_request_serial += 1
		command = {"type": "record_arena_result", "actor_id": actor,
			"request_id": "ui_arena_%d_%d" % [int(summary.get("revision", 0)) + 1, _arena_request_serial],
			"result": {"match_id": arena.match_id, "mode": battle.mode, "winner_id": actor if outcome == "win" else opponent if outcome == "loss" else ""},
			"policy": {"coin_points_basis": "pre_result"}}
	var result: Dictionary = GameState.dispatch_meta_command(command)
	_arena_feedback.text = "Session updated" if result.get("ok", false) else "Unavailable: " + str(result.get("reason", result.get("code", UNKNOWN)))


func _build_session_action(parent: Node, id: Variant, slot: String, appearance: bool) -> void:
	var state := _session_appearance if appearance else _session_companions
	var equipped: bool = state.get(slot) == id
	var row := HBoxContainer.new()
	parent.add_child(row)
	var action := _button("Unequip" if equipped else "Equip", _dispatch_session_equip.bind(id, slot, appearance))
	action.name = "AppearanceEquipButton" if appearance else "CompanionEquipButton"
	action.custom_minimum_size = Vector2(112, 44)
	action.disabled = GameState.get_meta_runtime_summary().get("role", "client") == "client"
	row.add_child(action)
	if equipped:
		_label(row, "Equipped", Color("72e7ff"), 18)


func _build_quest_action(parent: Node, quest: Dictionary) -> void:
	var progress: Dictionary = _session_quests.get(str(int(quest.id)), {}).get("progress", {"count": 0, "level_index": 0}).duplicate(true)
	var evaluation := QuestProgression.evaluate_quest_progress(quest.id, progress)
	if not evaluation.ready is bool:
		_label(parent, "Progress unavailable · objective / assigned target unpublished", UiTheme.C_MUTED, 18)
		return
	var row := HBoxContainer.new()
	parent.add_child(row)
	var action := _button("+1 Progress", func() -> void:
		# Dispatch an absolute session counter; no reward claim, assigned target,
		# stat objective, save mutation or milestone advancement is fabricated.
		var next := progress.duplicate(true)
		next.count = progress.count + 1
		GameState.dispatch_meta_command({"type": "record_quest_progress", "quest_id": quest.id, "progress": next})
	)
	action.name = "QuestProgressButton"
	action.custom_minimum_size = Vector2(132, 44)
	action.disabled = GameState.get_meta_runtime_summary().get("role", "client") == "client"
	row.add_child(action)
	_label(row, "Ready" if evaluation.ready else "In Progress (%s/%s)" % [_describe(evaluation.count), _describe(evaluation.target_count)], Color("72e7ff"), 18)
	row.set_meta("quest_id", quest.id)
	row.set_meta("evaluation", evaluation)


func _build_clan_action(parent: Node, entity: Dictionary) -> void:
	var row := HBoxContainer.new()
	parent.add_child(row)
	var roles := OptionButton.new()
	roles.name = "ClanRoleSelector"
	roles.custom_minimum_size = Vector2(140, 44)
	for role: String in ["Leader", "Co-leader", "Member"]:
		roles.add_item(role)
	roles.select(maxi(0, ["Leader", "Co-leader", "Member"].find(_session_clan.get("role", "Leader"))))
	row.add_child(roles)
	var selected: bool = _session_clan.get("entity_name") == entity.name
	var action := _button("Clear" if selected else "Select", func() -> void:
		GameState.dispatch_meta_command({"type": "set_clan_selection", "selection": {} if selected else {"entity_name": entity.name, "role": roles.get_item_text(roles.selected)}})
	)
	action.name = "ClanSelectButton"
	action.custom_minimum_size = Vector2(90, 44)
	action.disabled = GameState.get_meta_runtime_summary().get("role", "client") == "client"
	roles.disabled = action.disabled
	row.add_child(action)
	if selected:
		_label(row, "Selected", Color("72e7ff"), 18)


func _dispatch_session_equip(id: Variant, slot: String, appearance: bool) -> void:
	if appearance:
		var slots := _session_appearance.duplicate(true)
		if slots.get(slot) == id:
			slots.erase(slot)
		else:
			slots[slot] = id
		GameState.dispatch_meta_command({"type": "equip_appearance", "slots": slots})
	else:
		var command := {"type": "equip_companions", "mount_id": _session_companions.get("mount_id"), "pet_id": _session_companions.get("pet_id")}
		command[slot] = null if command[slot] == id else id
		GameState.dispatch_meta_command(command)


func _build_session_loadout() -> void:
	var bar := PanelContainer.new()
	bar.name = "SessionLoadout"
	bar.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
	_preview.add_child(bar)
	var lines: PackedStringArray = []
	for stat: Variant in _session_stats.get("stat_types", []):
		lines.append(SpriteCatalog.format_stat_bound({"stat_type": stat, "value": _session_stats.get("stats", {}).get(str(stat), 0)}))
	_label(bar, "Session Loadout · Equipped: %d slots\n%s" % [_session_gear.size(), " · ".join(lines) if not lines.is_empty() else "No rolled stats · transient preview only"], Color("a8e8ef"), 18)


func _build_gear_action(parent: Node, card: Dictionary) -> void:
	var slot := GearTransaction.resolve_slot_for_card({"id": card.id})
	var equipped: bool = _session_gear.get(slot, {}).get("id", -1) == card.id
	var row := HBoxContainer.new()
	row.name = "GearSessionAction"
	parent.add_child(row)
	var action := _button("Unequip" if equipped else "Equip", _dispatch_gear.bind(card.id, slot))
	action.name = "GearEquipButton"
	action.custom_minimum_size = Vector2(112, 44)
	action.disabled = slot.is_empty() or not GameState.has_method("dispatch_meta_command")
	row.add_child(action)
	if equipped:
		_label(row, "Equipped", Color("72e7ff"), 18)


func _dispatch_gear(card_id: Variant, slot: String) -> void:
	if not GameState.has_method("dispatch_meta_command"):
		return
	var equipped: bool = _session_gear.get(slot, {}).get("id", -1) == card_id
	# Catalog bounds are not rolled values: preview never fabricates a roll.
	GameState.dispatch_meta_command({"type": "unequip_gear_slot", "slot": slot} if equipped else {"type": "equip_gear_card", "card": {"id": card_id}})


func _catalog_filter_field() -> String:
	if current_view == "appearance":
		return "rareType"
	if _dataset == "THS ingredients" or _dataset == "Gem fusion (provisional)":
		return "tier"
	return "slot"


func _preview_selector(parent: Node, node_name: String, rows: Array) -> OptionButton:
	var selector := OptionButton.new()
	selector.name = node_name
	selector.custom_minimum_size.y = 52
	selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	selector.fit_to_longest_item = false
	for row: Dictionary in rows:
		selector.add_item("%s · %s" % [str(row.get("id", "?")), str(row.get("name", ""))])
	parent.add_child(selector)
	return selector


func _build_crafting_preview() -> void:
	_label(_preview, "Recipe / tier preview · read-only", UiTheme.C_GOLD, 22)
	if _dataset == "THS ingredients":
		_label(_preview, "Ingredient requirements: " + UNKNOWN + "\nCatalog tiers are not crafting quantities or recipes.", UiTheme.C_MUTED, 18)
		return
	if _dataset == "Enhancement rules (provisional)":
		_label(_preview, "Costs / success probability: " + UNKNOWN + "\nGrowth is a total budget multiplier, not per-stat scaling.", UiTheme.C_MUTED, 18)
		return
	var rows: Array = _filtered_rows(_filter_values[_filter.selected])
	if rows.is_empty():
		return
	var recipe := _preview_selector(_preview, "RecipeSelector", rows)
	var controls := HBoxContainer.new()
	_preview.add_child(controls)
	var gem_mode := _dataset == "Gem fusion (provisional)"
	_label(controls, "Same-ID count" if gem_mode else "Current level", UiTheme.C_MUTED, 18)
	var amount := SpinBox.new()
	amount.name = "PreviewAmount"
	amount.step = 1
	var balance := CraftingService.get_equipment_balance()
	amount.min_value = 0 if gem_mode else balance.level.min
	amount.max_value = 999 if gem_mode else balance.level.max
	# Hypothetical input, not a claim about ownership or a published THS cost.
	amount.value = 6 if gem_mode else balance.level.min
	controls.add_child(amount)
	var output := UiTheme.label("", 18, UiTheme.C_TEXT)
	output.name = "CraftingPreviewOutput"
	output.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	output.custom_minimum_size.x = 1
	_preview.add_child(output)
	var update := func() -> void:
		var row: Dictionary = rows[recipe.selected]
		if gem_mode:
			var gem := CraftingService.get_gem(row.id)
			var next_gem := CraftingService.get_gem("%s_%d" % [gem.type, int(gem.tier) + 1])
			output.text = "Tier %d · value %s · next: %s\nCan fuse %d same-ID stones: %s\nEligibility only; no roll. Probability / currency cost: %s" % [gem.tier, _describe(gem.value), str(next_gem.get("id", "max tier")), int(amount.value), str(CraftingService.can_fuse_gems(gem.id, int(amount.value))), UNKNOWN]
		else:
			var template := CraftingService.get_equipment_template(row.id)
			var cost := CraftingService.preview_upgrade_cost(int(amount.value), template.rarity)
			output.text = "%s · %s · %s\nBudget multiplier: %s (not per-stat)\nUpgrade cost: %s\nIngredients / success rate: %s" % [template.name, template.slot, template.rarity, _describe(CraftingService.preview_upgrade_multiplier(int(amount.value))), _describe(cost.get("cost")) if not cost.is_empty() else "max level / unavailable", UNKNOWN]
	recipe.item_selected.connect(func(_index: int) -> void: update.call())
	amount.value_changed.connect(func(_value: float) -> void: update.call())
	update.call()


func _build_layer_preview() -> void:
	_label(_preview, "Paperdoll Layer Preview", UiTheme.C_GOLD, 22)
	var live := PanelContainer.new()
	live.name = "SessionAppearance"
	live.add_theme_stylebox_override("panel", _frame(Color("172c32"), Color("72c8d8"), 2))
	_preview.add_child(live)
	var live_layers: Dictionary = GameState.get_meta_runtime_summary().get("layers", {})
	var visible_layers: PackedStringArray = []
	for key: String in ["body", "eyes", "face_hair", "hair", "helmet", "boots", "bare_feet"]:
		if live_layers.get(key + "_visible", false):
			visible_layers.append(_friendly(key))
	var live_content := VBoxContainer.new()
	live.add_child(live_content)
	_label(live_content, "Session Appearance · %d equipped\nVisible: %s\nTransient preview · no ownership grants" % [_session_appearance.size(), " · ".join(visible_layers)], Color("a8e8ef"), 18)
	var strip := HBoxContainer.new()
	strip.name = "AppearanceSpriteStrip"
	live_content.add_child(strip)
	var plan := AppearanceBridge.build_render_plan_from_runtime_summary(GameState.get_meta_runtime_summary())
	for slot: String in AppearanceBridge.SLOTS:
		var path: String = plan.texture_paths.get(slot, "")
		if not plan.visibility.get(slot + "_visible", false) or path.is_empty() or path == SpriteCatalog.FALLBACK:
			continue
		if not AppearanceBridge.verify_plan_textures({"texture_paths": {slot: path}}).ok:
			continue
		var texture := load(path) as Texture2D
		if texture == null:
			continue
		var thumbnail := TextureRect.new()
		thumbnail.name = "AppearanceSprite_" + slot
		thumbnail.texture = texture
		thumbnail.custom_minimum_size = Vector2(48, 48)
		thumbnail.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		thumbnail.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		thumbnail.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		thumbnail.tooltip_text = _friendly(slot)
		strip.add_child(thumbnail)
	if strip.get_child_count() == 0:
		_label(live_content, "No verified equipped sprites", UiTheme.C_MUTED, 18)
	_label(_preview, "Semantic visibility · not an asset / owned outfit preview", UiTheme.C_MUTED, 18)
	var inputs := GridContainer.new()
	inputs.columns = 3
	_preview.add_child(inputs)
	var switches: Dictionary = {}
	for key: String in ["hair", "helmet", "allow_hair", "boots", "face_hair"]:
		var toggle := CheckButton.new()
		toggle.name = "Preview_" + key
		toggle.text = key
		toggle.add_theme_font_size_override("font_size", 18)
		toggle.custom_minimum_size.y = 48
		toggle.button_pressed = key == "hair"
		inputs.add_child(toggle)
		switches[key] = toggle
	var indicators := GridContainer.new()
	indicators.columns = 2
	_preview.add_child(indicators)
	var output: Dictionary = {}
	for key: String in ["body_visible", "eyes_visible", "face_hair_visible", "hair_visible", "helmet_visible", "boots_visible", "bare_feet_visible"]:
		var indicator := CheckBox.new()
		indicator.name = key
		indicator.text = key
		indicator.disabled = true
		indicator.add_theme_font_size_override("font_size", 17)
		indicators.add_child(indicator)
		output[key] = indicator
	var update := func() -> void:
		var slots: Dictionary = {}
		for section: String in ["hair", "face_hair"]:
			var rows := AppearanceService.get_skins_by_section(section)
			if switches[section].button_pressed and not rows.is_empty():
				slots[section] = rows[0].id
		# Explicit hypothetical descriptors, never mapped to real inventory IDs.
		if switches.helmet.button_pressed:
			slots.helmet = {"id": "preview_helmet", "allow_hair": switches.allow_hair.button_pressed}
		if switches.boots.button_pressed:
			slots.boots = "preview_boots"
		var layers := AppearanceService.resolve_paperdoll_layers(slots)
		for key: String in output:
			output[key].button_pressed = layers[key]
		_preview.set_meta("equipped_slots", slots)
		_preview.set_meta("resolved_layers", layers)
	for toggle: CheckButton in switches.values():
		toggle.toggled.connect(func(_pressed: bool) -> void: update.call())
	update.call()


func _world_penalties() -> Dictionary:
	var result: Dictionary = {}
	for zone: String in WorldService.list_zones():
		result[zone] = WorldService.get_death_penalty(zone)
	return result


func _world_zone_preview(parent: Node, zone: String) -> void:
	_label(parent, zone.capitalize() + (" · PvP Danger Zone" if WorldService.is_danger_zone(zone) else " · Safe Zone"), UiTheme.C_BAD if WorldService.is_danger_zone(zone) else UiTheme.C_GOLD, 22)
	var world := WorldService.get_overworld()
	var extent: Variant = world.get("village_half")
	for ring: Array in world.get("rings", []):
		if ring[0] == zone:
			extent = ring[1]
	_label(parent, "Zone range: %s tiles" % _describe(extent), UiTheme.C_MUTED, 18)
	var penalty := WorldService.get_death_penalty(zone)
	_label(parent, "%s\nGold drop: %s%% · Items: %s · Ingredients: %s" % ["PvP enabled" if penalty.pk_enabled else "PvP disabled", _describe(penalty.gold_drop_rate * 100), _describe(penalty.item_drop_count), "Yes" if penalty.includes_ingredients else "No"], UiTheme.C_TEXT, 18)
	var risk := UiTheme.label("Read-only · check current gold risk", 18, Color("a8e8ef"))
	risk.name = "WorldRiskOutput"
	risk.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	risk.custom_minimum_size.x = 1
	risk.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var check := _button("Check Risk", func() -> void:
		var outcome: Dictionary = GameState.get_meta_runtime_controller().evaluate_death_penalty(zone, GameState.get_gold())
		risk.set_meta("outcome", outcome)
		if not outcome.get("ok", false):
			risk.text = "Risk unavailable: " + str(outcome.get("error", UNKNOWN))
			return
		risk.text = "Gold: %s · Loss: %s\nItems: %s · Ingredients: %s\nRounding / item eligibility: unspecified in source" % [str(outcome.current_gold), str(outcome.gold_drop_amount), _describe(outcome.item_drop_count), "Yes" if outcome.includes_ingredients else "No"]
	)
	check.name = "WorldRiskButton"
	check.custom_minimum_size = Vector2(112, 44)
	parent.add_child(check)
	parent.add_child(risk)


func _stat_bounds_preview(parent: Node, stats: Array) -> void:
	_label(parent, "Published stat ranges", UiTheme.C_MUTED, 18)
	for stat: Dictionary in stats:
		var kind := str(stat.get("statDataType", stat.get("statType", "Stat"))).capitalize()
		_label(parent, "%s: %s – %s" % [_friendly(kind), _describe(stat.get("minValue")), _describe(stat.get("maxValue"))], UiTheme.C_TEXT, 18)
	if stats.is_empty():
		_label(parent, "No source stat bounds for this card", UiTheme.C_MUTED, 18)


func _economy_codex_preview(parent: Node, row: Dictionary) -> void:
	_label(parent, "Source ID %s · %s" % [_describe(row.get("id")), _dataset], UiTheme.C_MUTED, 18)
	match _dataset:
		"Boxes":
			var packs: Array = row.get("packs", [])
			var rarity: Variant = packs[0].get("rare_type", -1) if not packs.is_empty() else -1
			_label(parent, "Loot-pack summary · rare_type %s\nRaw chance fields; no rolls, normalization or inferred rewards." % str(rarity), UiTheme.C_MUTED, 18)
			_label(parent, _describe(ThsEconomyBoxesService.get_box_loot_summary(row.id, rarity)), UiTheme.C_TEXT, 18)
		"Quests":
			_build_quest_action(parent, row)
			var fields := row.duplicate(true)
			fields.erase("levels")
			_label(parent, _describe(fields), UiTheme.C_TEXT, 18)
			var levels: Array = row.get("levels", [])
			_label(parent, "%d source milestones · preview: index 0 (not progress)" % levels.size(), UiTheme.C_MUTED, 18)
			_label(parent, _describe(ThsEconomyBoxesService.get_quest_milestone(row.id, 0)) if not levels.is_empty() else "No source milestones", UiTheme.C_TEXT, 18)
		"Titles":
			_label(parent, "Stat-range preview · this definition only, hypothetical unlocked ID; not owned, rolled or applied stats", UiTheme.C_MUTED, 18)
			_label(parent, _describe(ThsEconomyBoxesService.summarize_unlocked_titles([row.id])), UiTheme.C_TEXT, 18)
			_label(parent, _describe(row), UiTheme.C_TEXT, 18)
		_:
			_label(parent, _describe(row), UiTheme.C_TEXT, 18)


func _companion_preview(parent: Node, row: Dictionary) -> void:
	_label(parent, _rarity_name(row.get("rare_type")), UiTheme.C_MUTED, 18)
	var preview := ThsCompanionsService.compute_companion_stats(row.id if _dataset == "Mounts" else null, row.id if _dataset == "Pets" else null)
	_label(parent, "Stats", UiTheme.C_TEXT, 18)
	for stat: Dictionary in preview.get("stats", []):
		_label(parent, SpriteCatalog.format_stat_bound(stat), UiTheme.C_TEXT, 18)
	if preview.get("stats", []).is_empty():
		_label(parent, UNKNOWN, UiTheme.C_MUTED)


## Missing values never become zero, false or fabricated stats.
static func _describe(value: Variant) -> String:
	if value == null:
		return UNKNOWN
	if value is float and is_finite(value) and value == floor(value):
		return "%.0f" % value
	if value is Dictionary:
		var lines: PackedStringArray = []
		for key: Variant in value:
			# Resource locations and internal row identifiers are not player-facing data.
			if str(key) in ["id", "icon", "icon_url", "iconUrl"]:
				continue
			lines.append("%s: %s" % [str(key).replace("_", " ").capitalize(), _describe(value[key])])
		return "\n".join(lines) if not lines.is_empty() else UNKNOWN
	if value is Array:
		var lines: PackedStringArray = []
		for entry: Variant in value:
			lines.append(_describe(entry))
		return "\n• ".join(lines) if not lines.is_empty() else "No entries"
	return "Available" if str(value).contains("res://") else str(value).replace("_", " ")


func _label(parent: Node, text: String, color: Color, font_size: int = 20) -> void:
	var label := UiTheme.label(text, font_size, color)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size.x = 1
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(label)


func _button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 52
	button.add_theme_font_size_override("font_size", 18)
	button.pressed.connect(action)
	return button


func _friendly(text: String) -> String:
	var title := text.replace("_", " ").replace(" (provisional)", "")
	var names := {"equipmentType":"Equipment", "rareType":"Rarity", "rare_type":"Rarity", "statType":"Stat", "slot":"Slot", "tier":"Tier", "zone":"Zone", "Quests":"Quests", "Overworld rings":"World Zones", "Rules / UTC schedules":"Arena Rules"}
	return str(names.get(title, title.capitalize()))


func _rarity_name(value: Variant) -> String:
	return ["Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic"][clampi(int(value) if value != null else 0, 0, 5)]


func _frame(fill: Color, border: Color, width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(width)
	style.set_content_margin_all(8)
	return style


## Licensed semantic markers only, NOT verified likenesses of units or rewards.
## Keep bridge/catalog artwork whenever resolved; replace only missing/question art.
func _section_icon_path(value: Variant, index: int) -> String:
	var marker := ""
	if current_view == "arena":
		var key := str(_datasets[_dataset].keys()[index])
		marker = "icon_clan_trophy" if key == "clan_arena" else "icon_crown" if key == "event_schedules" else "icon_trophy"
	elif current_view == "final_war":
		var id := str(value.get("id", ""))
		marker = "icon_trophy" if id.begins_with("rewards_") or id == "victory" else "icon_slot_weapon" if id == "capture" else "icon_crown"
	elif current_view == "viking":
		var title := str(value.get("title", value.get("name", ""))) if value is Dictionary else ""
		marker = "boss_icon" if title.contains("King") or title.contains("Leader") else "main_village" if title.contains("Storage") or title.contains("Village") else "icon_slot_weapon"
	return SpriteCatalog.resolve_icon_path("equipment", marker) if not marker.is_empty() else ""


func _feature_card(value: Variant, index: int) -> PanelContainer:
	var rarity: int = 0
	if value is Dictionary:
		rarity = int(value.get("rare_type", value.get("rareType", 0)))
	var color: Color = RARITY_COLORS[clampi(rarity, 0, RARITY_COLORS.size() - 1)]
	var panel := PanelContainer.new()
	panel.name = "MetaCard_%d" % index
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_theme_stylebox_override("panel", _frame(Color("292820"), color, 2))
	var row := HBoxContainer.new()
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_theme_constant_override("separation", 10)
	panel.add_child(row)
	var icon_frame := PanelContainer.new()
	icon_frame.custom_minimum_size = Vector2(48, 48)
	if current_view in ["arena", "final_war", "viking", "collections", "events"]:
		icon_frame.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	icon_frame.add_theme_stylebox_override("panel", _frame(Color("171b20"), color, 2))
	row.add_child(icon_frame)
	var icon := TextureRect.new()
	icon.name = "CardIcon"
	icon.texture = FEATURE_ICONS.get(current_view, FEATURE_ICONS["collections"])
	if META_FEATURE_PATHS.has(current_view):
		var feature_path := SpriteCatalog.resolve_icon_path("equipment", META_FEATURE_PATHS[current_view])
		if feature_path != SpriteCatalog.FALLBACK:
			icon.texture = load(feature_path) as Texture2D
	if value is Dictionary:
		var path := str(value.get("icon_path", value.get("icon", "")))
		if path.is_empty() and not str(value.get("icon_url", value.get("iconUrl", ""))).is_empty():
			path = SpriteCatalog.resolve_icon_path("mount" if _dataset == "Mounts" else "pet" if current_view == "companions" else "equipment", value.get("id", ""))
		if not path.begins_with("res://") or not ResourceLoader.exists(path):
			var category: String = {"companions": "mount" if _dataset == "Mounts" else "pet", "appearance": "skin", "gear": "equipment", "crafting": "equipment"}.get(current_view, "fallback")
			path = SpriteCatalog.resolve_icon_path(category, value.get("id", ""))
		if path == SpriteCatalog.FALLBACK:
			# Source icon basenames absent from production: use existing licensed
			# previews of the same companion, not a guessed card ID or new asset.
			var source := str(value.get("icon_url", "")).get_file().get_basename().to_lower()
			if current_view == "companions" and _dataset == "Mounts" and source == "horse_1":
				path = SpriteCatalog.resolve_icon_path("mount", "res://assets/treasure_hunter/mounts/frames/horse_1_common.png")
			elif current_view == "companions" and _dataset == "Pets" and source == "pet_2":
				path = SpriteCatalog.resolve_icon_path("pet", "res://assets/treasure_hunter/pets/frames/skin_pet_2_idle_1.png")
			elif current_view == "crafting" and value.get("slot", "") == "boots":
				path = SpriteCatalog.resolve_icon_path("equipment", "res://assets/treasure_hunter/character/boots/boot_0.png")
		if ResourceLoader.exists(path):
			var texture := load(path) as Texture2D
			if texture != null:
				icon.texture = texture
	if current_view in ["arena", "final_war", "viking"] and (icon.texture == null or icon.texture.resource_path == SpriteCatalog.FALLBACK or not value is Dictionary):
		var section_path := _section_icon_path(value, index)
		if not section_path.is_empty() and section_path != SpriteCatalog.FALLBACK and ResourceLoader.exists(section_path):
			icon.texture = load(section_path) as Texture2D
			icon.tooltip_text = "Licensed section marker · not entity or reward artwork"
	if META_FEATURE_PATHS.has(current_view) and (icon.texture == null or icon.texture.resource_path == SpriteCatalog.FALLBACK):
		var feature_path := SpriteCatalog.resolve_icon_path("equipment", META_FEATURE_PATHS[current_view])
		if feature_path != SpriteCatalog.FALLBACK and ResourceLoader.exists(feature_path):
			icon.texture = load(feature_path) as Texture2D
			icon.tooltip_text = "Licensed section marker · not entity or reward artwork"
	icon.custom_minimum_size = Vector2(48, 48)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon_frame.add_child(icon)
	panel.set_meta("icon_node", icon)
	panel.set_meta("icon_path", icon.texture.resource_path if icon.texture != null else "")
	return panel
