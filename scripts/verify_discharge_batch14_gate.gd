extends SceneTree
## Discharge batch 14 gate PASS PARTIAL: R7 pinned corrections.
const R = preload("res://scripts/r7_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	if R.xp_for_level(1) != 500 or R.xp_for_level(11) != 11000 or R.xp_for_level(15) != 18000 or R.xp_for_level(20) != 29000: fails.append("xp curve")
	if R.level_for_xp(0) != -1 or R.level_for_xp(1) != 0 or R.level_for_xp(17999) != 14 or R.level_for_xp(18000) != 15: fails.append("levels")
	if R.level_name(15) != "Legendary" or R.level_name(99) != "Legendary": fails.append("no cap display")
	if R.xp_gain("mining") != 10 or R.xp_gain("engraving") != 10 or R.xp_gain("crafting") != 30: fails.append("xp gain")
	if R.mood_xp(false) != 20000 or R.mood_xp(true) != 0: fails.append("mood xp")
	if R.ELITE_WEAPON_LEVEL != 11 or R.CHILD_MAX_AGE != 12: fails.append("elite/child")
	if R.LAYER_ORDER != ["UNDER","OVER","ARMOR","COVER"]: fails.append("layers")
	if R.CLOTHING_WEAR_TICKS_PER_LEVEL != 806400 or R.STORED_DECAY_TICKS_PER_LEVEL != 40320000: fails.append("wear")
	for w in ["pike","halberd","maul","great axe","two-handed sword"]:
		if R.fortress_can_equip(w): fails.append("multigrasp " + w)
	if not R.fortress_can_equip("battle axe"): fails.append("axe ok")
	if R.SHIELD_BLOCKCHANCE != 20 or R.BUCKLER_BLOCKCHANCE != 10: fails.append("shield")
	if R.HUNGER_DECIDE != 45000 or R.THIRST_DECIDE != 22000 or R.THIRST_DEATH != 75000 or R.SLEEP_INSANE != 200000: fails.append("needs")
	if R.FOOD_PER_SEASON != 2 or R.DRINKS_PER_SEASON != 5 or R.WITHDRAWAL_MONTHS != [3,6,9,12]: fails.append("consumption")
	if R.TREE_SPECIES != 72 or R.PLANT_SPECIES != 224 or R.construction_burns(): fails.append("trees/fire")
	if not R.ignites(10508, "wood") or R.ignites(10507, "wood") or R.ignites(20000, "construction"): fails.append("ignite")
	if R.ADVENTURE_POOLS["Peasant"] != [15,35,55] or R.ADVENTURE_POOLS["Demigod"] != [105,161,1255]: fails.append("adventure pools")
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R7Owner.HUNGER_DECIDE" not in sim or "hunger_counter" not in sim or "gain_skill_xp" not in sim: fails.append("live wiring")
	if "tick % 25" in sim and "mini(100, int(c[\"hunger\"]) + 1)" in sim: fails.append("toy hunger remains")
	if fails.is_empty(): print("verify_discharge_batch14_gate PASS PARTIAL skills equipment consumption trees adventure"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
