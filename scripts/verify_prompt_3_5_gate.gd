extends SceneTree
## Prompt 3.5 gate: scale-ratio census, single ownership,
## printed rounding, identical ratio use across consumers.
## PASS PARTIAL while VERIFY-34.15-scale open.
const ESR = preload("res://scripts/embark_scale_ratio.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := ESR.census()
	check(rows.size() == 40, "8 classes x 5 transitions = 40 rows")
	var seen := {}
	for row in rows:
		seen[row["class"] + "|" + row["transition"]] = true
		for field in ["class", "transition",
				"representation_before", "representation_after",
				"grain", "cadence_tier", "materialisation_trigger",
				"dematerialisation_trigger", "loss_ledger",
				"count_vs_individual", "conservation",
				"trigger_moment", "sampled_fields", "carried_fields",
				"remainder_fate", "rounding", "actions",
				"observable", "template"]:
			check(row.has(field) and str(row[field]) != "", "row field " + field)
		check(row["label"] == ESR.INTERIM, "interim labelled")
		check(row["verify"] == "VERIFY-34.15-scale", "verify named")
		check(row["rounding"] == ESR.ROUNDING, "one rounding direction")
		check("42.13" in row["grain"], "ratio cited 42.13 not minted")
		check("70.26" in row["template"], "template cited 70.26")
		for consumer in ESR.CONSUMERS:
			for a in ESR.ACTIONS:
				check(row["actions"][consumer][a] in ["granted", "refused"], "action ruled " + a)
	for cls in ESR.CLASSES:
		for tr in ESR.TRANSITIONS:
			check(seen.has(cls + "|" + tr), "row present " + cls + " " + tr)
	# No grain inheritance: population pool stays pool/count.
	check(ESR.row_for("population_pool", "region_to_world")["representation_after"] == "pool", "pool stays pool")
	check(ESR.row_for("river", "world_to_embark")["representation_after"] == "full individual", "river individual at embark")
	# Identical ratio use across every consumer.
	for consumer in ESR.CONSUMERS:
		var c := ESR.consumer_contract(consumer)
		check(c["allowed"] and c["ratio"] == ESR.RATIO_CITATION, "same cited ratio " + consumer)
		check(c["rounding"] == ESR.ROUNDING, "same rounding " + consumer)
	check(not ESR.consumer_contract("bogus")["allowed"], "unknown consumer refused")
	# Screens never own/simulate straddling parts; simulation does.
	var river := ESR.row_for("river", "straddle_embark_region_boundary")
	check(river["actions"]["simulation"]["own_straddling_part"] == "granted", "simulation owns straddle")
	check(river["actions"]["minimap"]["simulate_straddling_part"] == "refused", "minimap never simulates")
	check(river["actions"]["embark_screen"]["hand_across_boundary"] == "refused", "screen never hands across")
	# Round trips both directions, seam single ownership, for
	# several cited-ratio stand-ins (ratio itself not minted).
	for ratio in [2, 3, 16, 48]:
		for coord in [0, 1, ratio - 1, ratio, ratio + 1, 5 * ratio - 1, 5 * ratio]:
			var up := ESR.to_coarse(coord, ratio)
			check(up["allowed"], "to_coarse allowed")
			var down := ESR.to_fine_range(up["coarse"], ratio)
			check(coord >= down["fine_min"] and coord < down["fine_max_exclusive"], "round trip contains origin")
			check(up["remainder"] == coord - down["fine_min"], "remainder exact")
		check(ESR.to_coarse(ratio - 1, ratio)["coarse"] == 0, "seam-1 origin tile")
		check(ESR.to_coarse(ratio, ratio)["coarse"] == 1, "seam higher tile, single owner")
	check(not ESR.to_coarse(-1, 48)["allowed"], "negative refused never wrapped")
	check(not ESR.to_coarse(0, 0)["allowed"], "zero ratio refused")
	# Straddling features: single owner, counted remainder.
	var s := ESR.straddle_owner(47, 48, 4)
	check(s["allowed"] and s["owner_tile"] == 0 and s["crosses_boundary"], "straddle owner anchor tile")
	check(s["remainder_tiles"] == 1, "straddle remainder counted")
	var inside := ESR.straddle_owner(10, 48, 4)
	check(not inside["crosses_boundary"] and inside["remainder_tiles"] == 0, "inside feature no remainder")
	check(not ESR.straddle_owner(0, 48, 0)["allowed"], "zero span refused")
	# Hazards ruled, none silent.
	var hz := ESR.hazards()
	check(hz.size() == 3, "3 hazards")
	for h in hz:
		check(h["ruling"] != "" and h["label"] == ESR.INTERIM, "hazard ruled interim")
	if failures == 0:
		print("verify_prompt_3_5_gate PASS PARTIAL (VERIFY-34.15-scale open)")
	else:
		print("verify_prompt_3_5_gate FAIL ", failures)
	quit(0 if failures == 0 else 1)
