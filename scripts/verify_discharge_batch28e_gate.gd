extends SceneTree
## Discharge batch 28 slice E gate PASS PARTIAL: equipment scoring/partial/
## colour measured genuine (equipment-scoring-partial-colour PASS 7/0) +
## block/parry narrowed (block-parry-rates); formulae still PARTIAL.
const R = preload("res://scripts/r18_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	# Measured scores (genuine base_uniform_score, batch 28E trials)
	if R.equip_score("steel", 0, 0) != 1506: fails.append("steel bp score")
	if R.equip_score("copper", 5, 0) != 746: fails.append("copper bp q5 score")
	if R.equip_score("iron", 3, 0) != 843: fails.append("iron bp q3 score")
	if R.equip_score("steel", 0, 1) != 1129: fails.append("steel bp wear1 score")
	if R.equip_score("bronze", 0, 2) != 301: fails.append("bronze bp wear2 score")
	if R.equip_score("steel", 0, 0, 306) != 1806: fails.append("steel shield score")
	if R.equip_score("steel", 0, 0, 1000006) != 1001506: fails.append("steel greaves score")
	if R.EQUIP_SCORE_QUALITY_PER_LEVEL != 100: fails.append("quality per level")
	# Non-metal components measured in the same 21 trials
	if R.equip_score("bone", 5, 0) != 701: fails.append("bone helm q5 score")
	if R.equip_score("bone", 0, 0, 206) != 401: fails.append("bone armor score")
	if R.equip_score("leather", 0, 0, 306) != 311: fails.append("leather shield score")
	if R.equip_score("oak", 5, 0, 306) != 811: fails.append("oak shield q5 score")
	if R.equip_score("cloth", 0, 0) != 11: fails.append("dyed pig-tail cap score")
	if R.equip_score("bone", 0, 0, 58) == 206: fails.append("bone sword gap must stay named")
	# Partial ranking + colour measured
	if not R.partial_ranking_subtype_first(): fails.append("partial subtype first")
	if not R.colour_dye_counts(): fails.append("dye counts")
	if not R.colour_exact_no_match_goes_without(): fails.append("exact colour go without")
	if R.gloves_assignment_known(): fails.append("gloves anomaly must stay unknown")
	if R.equipment_scoring_known(): fails.append("full scoring formula must stay unknown")
	if R.UNIFORM_PRESET_MATERIAL_CLASS != {"leather": 1, "metal": 16, "archer": 1}: fails.append("preset matclass")
	# Block/parry: base chances pinned, scaling/formula still unknown
	if R.SHIELD_BLOCKCHANCE != 20 or R.BUCKLER_BLOCKCHANCE != 10: fails.append("blockchance")
	if R.block_roll_formula_known() or R.parry_probability_known(): fails.append("block/parry formula must stay unknown")
	if R.BLOCK_PARRY_GENUINE_CENSUS != {"new_reports": 2996, "block": 5, "parry": 5, "dodge": 21, "miss": 44, "hit": 278}: fails.append("block/parry genuine census")
	if R.BLOCK_PARRY_SHIELD_XP_DELTAS != [367, 0, 76, 0]: fails.append("shield xp deltas")
	if R.BLOCK_PARRY_SWORD_XP_DELTAS != [171, 214, 0]: fails.append("sword xp deltas")
	if R.BLOCK_PARRY_DODGE_XP_DELTAS != [243, 168, 306, 147, 18, 156, 234]: fails.append("dodge xp deltas")
	if R.BLOCK_PARRY_ATTACKER_AXE_XP_TOTAL != 2600: fails.append("attacker axe xp total")
	if R.block_xp_per_block_known(): fails.append("30 xp/block claim must stay unsupported")
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R18Owner.equip_score" not in sim or "R18Owner.partial_ranking_subtype_first" not in sim or "R18Owner.colour_dye_counts" not in sim: fails.append("live wiring")
	if fails.is_empty(): print("verify_discharge_batch28e_gate PASS PARTIAL equipment scoring partial colour block parry"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
