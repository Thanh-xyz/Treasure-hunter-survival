extends Node
const Service = preload("res://sense/systems/combat/ths_combat_drop_service.gd")
var checks := 0
var failures := 0

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + label)

func _ready() -> void:
	var mobs := Service.get_all_mobs()
	_check(mobs.size() == 15, "15 authentic mobs")
	for row: Dictionary in mobs:
		_check(Service.get_mob(row.name) == row, "mob name round trip")
		_check(Service.get_mob(row.wiki_name) == row, "mob alias round trip")
		_check(Service.get_mob_by_card_id(row.card_id) == row, "mob ID round trip")
	_check(Service.get_mob(" Mono evil ").card_id == 209, "Mono evil alias")
	_check(Service.get_mob("White Wolf").card_id == 617, "White Wolf alias")
	_check(Service.get_mob("Turtle").reward_description == "25 Gold / Common Equipment", "honest reward text")
	_check(Service.get_mob("Turtle").stats[0].min_value == 0, "do not infer missing mob stats from bosses")
	for pair: Array in [["Green Zone", 4], ["Green Zone (Camp Fire)", 3], ["Gray Zone", 4], ["ice zone", 4], ["unknown", 0]]:
		_check(Service.get_mobs_by_zone(pair[0]).size() == pair[1], "exact zone " + pair[0])
	var majors := Service.get_all_major_bosses()
	_check(majors.size() == 15 and Service.get_all_boss_cards().size() == 51, "boss counts")
	for row: Dictionary in majors:
		_check(Service.get_major_boss(row.wiki_name) == row, "major alias round trip")
		_check(Service.get_major_boss_by_card_id(row.card_id) == row, "major ID round trip")
		_check(Service.get_boss_card(row.wiki_name).id == row.card_id, "boss card wiki alias")
	for row: Dictionary in Service.get_all_boss_cards():
		_check(Service.get_boss_card_by_card_id(row.id) == row, "boss card ID round trip")
		_check(Service.get_boss_card(row.name) == row, "boss card name round trip")
	_check(Service.get_boss_card("Red Dragon").stats[0].value == 8000, "source boss HP")
	_check(Service.get_major_boss("Red Trex").rewards.participate == ["Epic Ingredient", "10,000 Gold"], "source participation rewards")
	var blocks := Service.get_all_square_blocks()
	_check(blocks.size() == 9, "nine blocks")
	var hp := [400, 900, 1100, 300, 450, 600, 800, 900, 800]
	for index: int in range(9):
		var block := Service.get_square_block(index)
		var p := float(block.drop_rate_prob)
		_check(block == blocks[index] and block.hp == hp[index] and block.hp_is_approximate, "approximate source HP")
		_check(not block.has("name"), "no fabricated source name")
		_check(Service.get_square_block_by_name("Square Block %d" % index) == block, "zero based display lookup")
		_check(Service.roll_square_block_drop(index, 0.0), "zero rolls success")
		_check(Service.roll_square_block_drop(index, p - 0.000001), "below probability succeeds")
		_check(not Service.roll_square_block_drop(index, p), "probability boundary excluded")
		_check(not Service.roll_square_block_drop(index, 0.999999), "high sample fails")
		for invalid: float in [-0.1, 1.0, INF, -INF, NAN]:
			_check(not Service.roll_square_block_drop(index, invalid), "invalid sample fails closed")
	var rng := RandomNumberGenerator.new()
	rng.seed = 19019
	var first: Array = []
	for index: int in range(40):
		first.append(Service.roll_square_block_drop(index % 9, rng.randf()))
	rng.seed = 19019
	for index: int in range(40):
		_check(first[index] == Service.roll_square_block_drop(index % 9, rng.randf()), "seeded replay")
	var ingredients := Service.get_all_ingredients()
	_check(ingredients.size() == 30, "30 ingredients")
	var unresolved := 0
	for row: Dictionary in ingredients:
		_check(Service.get_ingredient_by_card_id(row.card_id) == row, "ingredient ID round trip")
		_check(Service.get_ingredient_by_code_name(row.code_name) == row, "ingredient code round trip")
		if row.source_scope == "config_only":
			unresolved += 1
			_check(row.tier == null and row.sources == [] and row.wiki_match_status == "unresolved", "unresolved stays honest")
	_check(unresolved == 5, "five config-only records")
	var counts := [8, 5, 3, 6, 3]
	for tier: int in range(1, 6):
		_check(Service.get_ingredients_by_tier(tier).size() == counts[tier - 1], "published tier counts")
	for invalid: Variant in [-1, 0, 1.5, "1", true, null, INF, NAN]:
		_check(Service.get_ingredients_by_tier(invalid).is_empty(), "invalid tier")
		var is_zero_index: bool = invalid is int and invalid == 0
		_check(not Service.get_square_block(invalid).is_empty() if is_zero_index else Service.get_square_block(invalid).is_empty(), "block index validation")
		_check(Service.get_mob_by_card_id(invalid).is_empty(), "invalid mob ID")
	_check(Service.get_square_block(9).is_empty() and not Service.roll_square_block_drop(9, 0), "unknown block")
	_check(Service.get_mob("").is_empty() and Service.get_major_boss("unknown").is_empty() and Service.get_boss_card("unknown").is_empty(), "unknown names")
	_check(Service.get_square_block_by_name("rock").is_empty() and Service.get_ingredient_by_code_name("unknown").is_empty(), "unknown object and ingredient")
	# Mutate nested returns from each record family; neither subsequent reads nor
	# previously returned independent collections may change.
	var mob := Service.get_mob("Turtle")
	mob.stats[0].min_value = -999
	_check(Service.get_mob("Turtle") == mobs[0], "mob nested isolation")
	var boss := Service.get_major_boss("Red Dragon")
	boss.rewards.last_hit.clear()
	_check(not Service.get_major_boss("Red Dragon").rewards.last_hit.is_empty(), "major nested isolation")
	var card := Service.get_boss_card("Red Dragon")
	card.stats.clear()
	_check(not Service.get_boss_card("Red Dragon").stats.is_empty(), "card nested isolation")
	blocks[0].hp = -1
	_check(Service.get_square_block(0).hp == 400, "block isolation")
	ingredients[0].sources.clear()
	ingredients[0].stats[0].min_value = -999
	_check(not Service.get_ingredient_by_card_id(64).sources.is_empty() and Service.get_ingredient_by_card_id(64).stats[0].min_value == 10, "ingredient nested isolation")
	print("ThsCombatDropTests: %d checks, %d failures" % [checks, failures])
	get_tree().quit(0 if failures == 0 else 1)
