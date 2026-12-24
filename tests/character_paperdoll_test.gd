extends Node2D
## Tests for CharacterPaperdoll modular cut-out rig.

var _failures: Array[String] = []


func _ready() -> void:
	SaveService.enabled = false
	_test_instantiation()
	_test_animations()
	_test_swapping()
	_test_shadow_and_skin()
	_test_empty_equipment()
	if _failures.is_empty():
		print("[CHARACTER PAPERDOLL TEST] ALL PASSED")
		get_tree().quit(0)
	else:
		print("[CHARACTER PAPERDOLL TEST] %d FAILED" % _failures.size())
		get_tree().quit(1)


func _test_instantiation() -> void:
	var rig: CharacterPaperdoll = preload("res://sense/entities/player/character_paperdoll.tscn").instantiate()
	add_child(rig)
	_check(rig != null, "rig instantiates")
	_check(rig.torso != null and rig.torso.texture != null, "torso exists and has texture")
	_check(rig.head != null and rig.head.texture != null, "head exists and has texture")
	_check(rig.arm_l != null and rig.arm_l.texture != null, "arm_l exists and has texture")
	_check(rig.arm_r != null and rig.arm_r.texture != null, "arm_r exists and has texture")
	_check(rig.foot_l != null and rig.foot_l.texture != null, "foot_l exists and has texture")
	_check(rig.foot_r != null and rig.foot_r.texture != null, "foot_r exists and has texture")
	_check(rig.cloth != null and rig.cloth.texture != null, "cloth exists and has texture")
	_check(rig.weapon != null and rig.weapon.texture != null, "weapon exists and has texture")
	rig.queue_free()


func _test_animations() -> void:
	var rig: CharacterPaperdoll = preload("res://sense/entities/player/character_paperdoll.tscn").instantiate()
	add_child(rig)
	var expected_anims := [
		"idle_down", "idle_up", "idle_side",
		"walk_down", "walk_up", "walk_side",
		"attack_down", "attack_up", "attack_side",
		"death"
	]
	for a in expected_anims:
		_check(rig.anim_player.has_animation(a), "anim_player has %s" % a)

	# Test play() with direction mapping
	rig.play("idle_down")
	_check(rig.anim_player.current_animation == "idle_down", "plays idle_down")
	rig.play("move_left")
	_check(rig.anim_player.current_animation == "walk_side" and rig.scale.x > 0, "move_left flips scale.x and plays walk_side")
	rig.play("move_right")
	_check(rig.anim_player.current_animation == "walk_side" and rig.scale.x < 0, "move_right mirrors the left-facing source and plays walk_side")
	rig.play("move_up")
	_check(rig.facing_direction == "up", "facing up sets facing_direction")
	rig.play("attack_down")
	_check(rig.anim_player.current_animation == "attack_down", "plays attack_down")
	rig.queue_free()


func _test_swapping() -> void:
	var rig: CharacterPaperdoll = preload("res://sense/entities/player/character_paperdoll.tscn").instantiate()
	add_child(rig)
	rig.set_cloth("res://assets/treasure_hunter/character/cloth/cloth_1.png")
	_check(rig.cloth.visible and rig.cloth.texture.resource_path.ends_with("cloth_1.png"), "cloth swapped to cloth_1")
	rig.set_helmet("res://assets/treasure_hunter/character/helmet/helmet_1.png")
	_check(rig.helmet.visible and rig.helmet.texture.resource_path.ends_with("helmet_1.png"), "helmet swapped to helmet_1")
	rig.set_hair("res://assets/treasure_hunter/character/hair/hair_1.png")
	_check(rig.hair.visible and rig.hair.texture.resource_path.ends_with("hair_1.png"), "hair swapped to hair_1")
	rig.set_weapon("res://assets/treasure_hunter/items/weapons/card_29_weapons_1.png")
	_check(rig.weapon.visible and rig.weapon.texture.resource_path.ends_with("card_29_weapons_1.png"), "weapon swapped to card_29")
	# Test preset equipment
	rig.equip_preset("cloth", "knight")
	_check(rig.cloth.visible and rig.cloth.texture.resource_path.ends_with("cloth_knight.png"), "cloth preset knight")
	rig.equip_preset("helmet", "knight_helm")
	_check(rig.helmet.visible and rig.helmet.texture.resource_path.ends_with("helmet_knight.png"), "helmet preset knight_helm")
	rig.equip_preset("weapon", "clan_sword")
	_check(rig.weapon.visible and rig.weapon.texture.resource_path.ends_with("clan_weapon_0.png"), "weapon preset clan_sword")
	rig.queue_free()


func _test_shadow_and_skin() -> void:
	var rig: CharacterPaperdoll = preload("res://sense/entities/player/character_paperdoll.tscn").instantiate()
	add_child(rig)
	# Drop Shadow checks
	_check(rig.drop_shadow != null, "drop_shadow exists")
	_check(rig.drop_shadow.visible, "drop_shadow is visible by default")
	rig.set_shadow_visible(false)
	_check(not rig.drop_shadow.visible, "drop_shadow visibility toggle works")
	rig.set_shadow_visible(true)
	# Skin tone checks
	var goblin_green := Color("3e8948")
	rig.set_skin_modulate(goblin_green)
	_check(rig.head.self_modulate == goblin_green, "head modulates to skin color")
	_check(rig.torso.self_modulate == goblin_green, "torso modulates to skin color")
	_check(rig.arm_l.self_modulate == goblin_green, "arm_l modulates to skin color")
	_check(rig.arm_r.self_modulate == goblin_green, "arm_r modulates to skin color")
	rig.queue_free()



func _test_empty_equipment() -> void:
	var rig: CharacterPaperdoll = preload("res://sense/entities/player/character_paperdoll.tscn").instantiate()
	add_child(rig)
	_check(not rig.cloth.visible and not rig.hair.visible and not rig.helmet.visible and not rig.weapon.visible, "empty rig has no equipment or hair")
	_check(rig.skin_color == Color.WHITE, "empty rig is white")
	_check(rig.eyes.texture.resource_path.ends_with("eye_21.png"), "default eye is eye_21")
	_check(rig.eyes.get_node("OtherEye").texture == rig.eyes.texture, "both eyes use the default eye asset")
	_check(rig.arm_l.material != null and rig.arm_r.material == rig.torso.material, "bare body shares seam-free material")
	rig.equip_preset("boots", "knight")
	_check(rig.foot_l.material == null and rig.foot_r.material == null, "boots preserve original equipment art")
	rig.set_boots("")
	_check(rig.foot_l.material == rig.torso.material, "bare feet restore seam-free material")
	_check(rig.foot_l.texture.resource_path.ends_with("foot_l_white.png") and rig.foot_r.texture.resource_path.ends_with("foot_r_white.png"), "removing boots restores bare white feet")
	rig.equip_preset("helmet", "knight_helm")
	rig.set_helmet("")
	_check(not rig.hair.visible and not rig.helmet.visible, "removing helmet does not add hair")
	rig.queue_free()


func _check(condition: bool, label: String) -> void:
	if not condition:
		_failures.append(label)
		print("  FAIL: %s" % label)
	else:
		print("  PASS: %s" % label)

