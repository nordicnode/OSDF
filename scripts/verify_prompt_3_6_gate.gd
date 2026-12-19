extends SceneTree
## Prompt 3.6 gate PASS PARTIAL: census completeness, exact
## floor/remainder arithmetic at/below/above thresholds,
## round-trip identity exhaustive incl edges/corners/negatives,
## repeated-cycle idempotence, refusals, interim labelling.
const Owner := preload("res://scripts/embark_edge_rounding.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 15, "census 3x5=15")
	var impossible := 0
	for r in rows:
		if r["verdict"] == "impossible":
			impossible += 1
		for k in ["quantity","internal_unit","display_unit","conversion_factor",
				"origin","rounding_direction","remainder_owner","accumulation",
				"error_bound","inverse","round_trip","consumer_reading_form"]:
			check(r.has(k) and str(r[k]) != "", "tuple field " + k)
		check("VERIFY-36.18-measurement" in r["verify"], "verify row")
		check("interim" in r["label"] and "non-classic" in r["label"], "interim label")
		check("70.28" in r["template"], "template citation")
	check(impossible == 1, "one impossible printed")
	check(Owner.hazards().size() == 4, "hazards 4")
	# Thresholds at/below/above for ratio stand-ins incl 48.
	for ratio in [2, 3, 16, 48]:
		for fine in [-2*ratio-1, -ratio-1, -ratio, -1, 0, 1,
				ratio-1, ratio, ratio+1, 2*ratio-1, 2*ratio]:
			var c: Dictionary = Owner.to_coarse(fine, ratio)
			check(c["remainder"] >= 0 and c["remainder"] < ratio, "remainder range")
			var rt: Dictionary = Owner.round_trip(fine, ratio)
			check(rt["identity"], "round-trip identity")
			check(rt["max_displacement_coarse_only"] == ratio - 1, "max displacement")
			check(rt["displacement_coarse_only"] == c["remainder"], "displacement=remainder")
			var cy: Dictionary = Owner.cycles(fine, ratio, 25)
			check(cy["identity"], "25 cycles idempotent")
		# Exhaustive identity over a straddling span.
		for fine in range(-3*ratio, 3*ratio):
			check(Owner.round_trip(fine, ratio)["identity"], "exhaustive identity")
	# Exact seam values ratio 48.
	check(Owner.to_coarse(47, 48)["coarse"] == 0, "47 floor side 0")
	check(Owner.to_coarse(48, 48)["coarse"] == 1, "48 owned by next")
	check(Owner.to_coarse(-1, 48)["coarse"] == -1, "-1 floor -1")
	check(Owner.to_coarse(-1, 48)["remainder"] == 47, "-1 remainder 47")
	# Refusals never clamp/wrap.
	check(Owner.to_coarse(5, 0).is_empty(), "ratio 0 refused")
	check(Owner.to_coarse(5, -3).is_empty(), "negative ratio refused")
	check(Owner.to_fine(0, 48, 48).is_empty(), "remainder=ratio refused")
	check(Owner.to_fine(0, -1, 48).is_empty(), "negative remainder refused")
	check(Owner.cycles(5, 48, 0).is_empty(), "zero cycles refused")
	if fails == 0:
		print("verify_prompt_3_6_gate PASS PARTIAL VERIFY-36.18-measurement")
	else:
		print("verify_prompt_3_6_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
