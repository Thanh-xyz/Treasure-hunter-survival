extends Node
const Bridge = preload("res://sense/systems/viking/ths_viking_shop_bridge.gd")
var failures := 0
var checks := 0
func _ready() -> void:
	var overview := Bridge.get_viking_overview()
	_check(overview.unit_count == 9 and overview.building_count == 2 and overview.entity_count == 11, "published counts")
	_check(overview.price_status == "unpublished_on_wiki" and overview.summon_scroll_cost == null, "no invented price")
	var cards := Bridge.get_viking_presentation_cards()
	_check(cards.size() == 12, "overview and published entities")
	for card: Dictionary in cards:
		_check(card.has_all(["id", "title", "subtitle", "icon_path", "details", "source_status"]), "card contract")
		_check(FileAccess.file_exists(card.icon_path) and card.icon_path.begins_with("res://"), "verified icon")
	var icons := Bridge.verify_viking_icons()
	_check(icons.ok and icons.total == cards.size() and icons.missing.is_empty(), "icon verification")
	overview.levels.clear()
	_check(Bridge.get_viking_overview().levels.size() == 3, "detached overview")
	cards[0].details.clear()
	_check(not Bridge.get_viking_presentation_cards()[0].details.is_empty(), "detached cards")
	print("ThsVikingShopBridgeTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)
