extends SceneTree
## Prompt 6.19 gate PASS PARTIAL: census
## 5 classes x 5 aspects full tuple, genuine
## raw FREQUENCY census exact, weighted choice
## endpoints, proportions, extremes, continuity.
const Owner := preload(
	"res://scripts/ground_mix_sampling.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 25, "census 25")
	for r in rows:
		for k in ["outcome", "surface_class",
				"aspect", "host", "family",
				"support", "endpoints",
				"weights", "seed_source",
				"stream_identity", "roll_moment",
				"reroll_moment", "continuity",
				"streak_bounds",
				"visible_boundary", "verify",
				"label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
	# Genuine raw census exact.
	check(Owner.RAW_CENSUS["crop"] == [34, 34],
		"crops 34/34")
	check(Owner.RAW_CENSUS["garden"] == [57, 57],
		"garden 57/57")
	check(Owner.RAW_CENSUS["shrub_standard"]
		== [52, 21], "standard 21/52")
	check(Owner.RAW_CENSUS["grass"] == [40, 0],
		"grasses 0/40")
	check(Owner.RAW_CENSUS["tree"] == [41, 0],
		"new trees 0/41")
	check(Owner.GRASS_GRADES == 4,
		"four grass density grades")
	# Weight source never assumed raw-driven.
	check(Owner.weight_source("grass")["source"]
		== "hardcoded/unknown-VERIFY",
		"grass source unknown")
	check(Owner.weight_source("tree")["source"]
		== "hardcoded/unknown-VERIFY",
		"tree source unknown")
	check(Owner.weight_source("crop")["source"]
		== "raw FREQUENCY/CLUSTERSIZE",
		"crop source raw")
	check(not Owner.weight_source("fungus")["ok"],
		"unknown class refused")
	check(not Owner.row("grass", "luck")["ok"],
		"unknown aspect refused")
	# Weighted choice endpoints explicit.
	check(Owner.sample([50, 50], 0)["index"] == 0,
		"roll 0 first")
	check(Owner.sample([50, 50], 49)["index"] == 0,
		"roll 49 first")
	check(Owner.sample([50, 50], 50)["index"] == 1,
		"roll 50 second")
	check(Owner.sample([50, 50], 99)["index"] == 1,
		"roll total-1 last")
	check(not Owner.sample([50, 50], 100)["ok"],
		"roll total refused")
	check(not Owner.sample([50, 50], -1)["ok"],
		"negative roll refused")
	check(not Owner.sample([], 0)["ok"],
		"empty table refused")
	check(not Owner.sample([0, 0], 0)["ok"],
		"zero total refused")
	check(not Owner.sample([5, -1], 0)["ok"],
		"negative weight refused")
	# Negative controls: single species and
	# equal weights; zero weight never chosen.
	check(Owner.sample([7], 6)["index"] == 0,
		"single species deterministic")
	for roll in 10:
		check(Owner.sample([0, 10], roll)["index"]
			== 1, "zero weight never chosen")
	# Proportions within / outside variance.
	check(Owner.proportions_ok([50, 50],
		[510, 490], 0.05)["within"],
		"proportions within")
	check(not Owner.proportions_ok([50, 50],
		[900, 100], 0.05)["within"],
		"proportions outside defect")
	check(not Owner.proportions_ok([50],
		[1, 2], 0.05)["ok"], "shape refused")
	# Extremes ruled, never silent.
	check(Owner.extreme("grass", "bare")["ruling"]
		.begins_with("excluded"), "bare excluded")
	check(Owner.extreme("grass", "monoculture")
		["ruling"].begins_with("excluded"),
		"monoculture excluded")
	check(Owner.extreme("grass", "single_fixed")
		["ruling"].begins_with("deterministic"),
		"single fixed deterministic")
	check(not Owner.extreme("grass", "flood")["ok"],
		"unknown extreme refused")
	# Continuity: held mix never reshuffles.
	for e in ["redraw", "save", "load",
			"embark", "reclaim", "revisit"]:
		check(Owner.continuity(e)["mix"]
			== "preserved", "preserved " + e)
	check(Owner.continuity("regenerate")["mix"]
		== "resampled", "regenerate resamples")
	check(not Owner.continuity("shuffle")["ok"],
		"unknown event refused")
	check(Owner.hazards().size() == 6,
		"hazards 6")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_19_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=25")
	else:
		print("verify_prompt_6_19_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
