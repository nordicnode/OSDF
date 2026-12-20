extends SceneTree
## Discharge batch 11 gate PASS PARTIAL: 14.45 heap correction + R3 pins.
const Tie = preload("res://scripts/tie_break_distribution.gd")
const R3 = preload("res://scripts/r3_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	# Heap, not uniform.
	if Tie.RANDOM_CLASSES.size() != 0 or Tie.win_probability(2) != -1.0: fails.append("uniform removed")
	if Tie.heap_winner([{"id": 1, "value": 5}, {"id": 2, "value": 5}])["winner_id"] != 1: fails.append("equal heap first insertion interim")
	if Tie.heap_winner([{"id": 2, "value": 5}, {"id": 1, "value": 5}])["winner_id"] != 2: fails.append("equal heap position dependent")
	# Bins exact boundaries: 10 fits, 11 does not; not 12, not 5.
	if R3.BARS_PER_BIN != 10 or R3.BLOCKS_PER_BIN != 10: fails.append("bars per bin 10")
	if R3.max_in_container(60000, 6000) != 10: fails.append("bin arithmetic")
	if not R3.fits_in_bin(10, 6000) or R3.fits_in_bin(11, 6000): fails.append("bin boundary 10/11")
	if R3.BARREL_CAPACITY_CM3 != 60000 or R3.POT_CAPACITY_CM3 != 60000: fails.append("barrel pot equal")
	if R3.max_in_container(60000, 0) != -1: fails.append("zero volume refused")
	# Quality multipliers exact, artifact 120, no v50 fractions.
	var expect := [1, 2, 3, 4, 5, 12]
	for q in 6:
		if R3.quality_multiplier(q) != expect[q]: fails.append("quality mult " + str(q))
	if R3.quality_multiplier(5, true) != 120 or R3.ARTIFACT_MULTIPLIER != 120: fails.append("artifact 120")
	if R3.quality_multiplier(6) != -1 or R3.quality_multiplier(-1) != -1: fails.append("quality refused")
	if R3.item_value(10, 30, 5) != 3600: fails.append("masterwork steel value")
	if R3.item_value(10, 30, 0, true) != 36000: fails.append("artifact value")
	if R3.item_value(-1, 30, 0) != -1: fails.append("negative value refused")
	# Farming yield exact expectations and boundaries.
	if absf(R3.expected_yield(0) - 1.0) > 0.000001: fails.append("yield skill0")
	if absf(R3.expected_yield(5) - 2.075) > 0.0001: fails.append("yield skill5")
	if absf(R3.expected_yield(20) - 3.1333333) > 0.0001: fails.append("yield skill20")
	if absf(R3.expected_yield(99) - R3.expected_yield(20)) > 0.000001: fails.append("yield skill cap 20")
	if absf(R3.expected_yield(20, 4) - 5.1333333) > 0.0001: fails.append("yield fertilised +2")
	if R3.expected_yield(-1) != -1.0 or R3.expected_yield(5, 5) != -1.0: fails.append("yield refused")
	if R3.yield_range(0) != [1, 6] or R3.yield_range(4) != [1, 10]: fails.append("yield range never zero")
	if R3.potash_needed(1) != 1 or R3.potash_needed(4) != 2 or R3.potash_needed(5) != 2 or R3.potash_needed(8) != 3: fails.append("potash floor tiles/4+1")
	if R3.potash_needed(0) != -1: fails.append("potash refused")
	var probs: Array = R3.yield_pass_probabilities(20)
	if probs.size() != 5 or absf(float(probs[0]) - 1.0) > 0.000001 or absf(float(probs[4]) - 20.0 / 75.0) > 0.000001: fails.append("yield pass probs")
	if fails.is_empty(): print("verify_discharge_batch11_gate PASS PARTIAL heap-tie bins10 quality12-120 farming-yield"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
