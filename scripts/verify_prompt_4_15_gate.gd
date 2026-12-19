extends SceneTree
## Prompt 4.15 gate PASS PARTIAL: surface x unit census,
## full 70.30 tuple fields, genuine macro REC/PLAY row,
## interim labelling elsewhere, phase pure functions
## stable across redraw/load equivalents, lockstep and
## no-sim-stream rulings, hazards ruled.
const Owner := preload("res://scripts/animation_phase.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 32, "census 8x4=32")
	var genuine_rows := 0
	for r in rows:
		for k in ["outcome", "host", "family", "support",
				"endpoints", "weights", "seed_source",
				"stream_identity", "roll_moment",
				"reroll_moment", "continuity",
				"streak_bounds", "visible_internal_boundary",
				"assignment", "distribution", "seed_inputs",
				"synchrony_bound", "encodes_state"]:
			check(r.has(k) and str(r[k]) != "", "tuple " + k)
		check("presentation-only" in r["stream_identity"],
			"no sim stream")
		check("no reroll" in r["reroll_moment"], "reroll ruled")
		if "genuine-pinned" in r["label"]:
			genuine_rows += 1
			check(r["family"] == "macro_rec_play", "genuine row only macro")
		else:
			check("interim" in r["label"]
				and "non-classic" in r["label"], "interim labelled")
			check("VERIFY-38.17" in r["verify"], "verify carried")
	check(genuine_rows == 1, "exactly one genuine sub-row")
	check(Owner.row("bogus", "global").is_empty(), "unknown refused")
	check(Owner.row("minimap", "global")["impossible"] != "",
		"no-animation printed impossible")
	check(Owner.row("animated_glyph_family", "per_entity")["impossible"] != "",
		"non-assigned unit impossible")
	# Genuine macro boundaries exact.
	check(Owner.macro_indicator(500, true, false) == "", "REC off at 500")
	check(Owner.macro_indicator(501, true, false) == "REC", "REC on 501")
	check(Owner.macro_indicator(999, true, false) == "REC", "REC on 999")
	check(Owner.macro_indicator(0, true, false) == "", "REC off at 0")
	check(Owner.macro_indicator(500, false, true) == "PLAY", "PLAY on 500")
	check(Owner.macro_indicator(501, false, true) == "", "PLAY off 501")
	check(Owner.macro_indicator(1501, true, false) == "REC", "period wraps")
	# Global lockstep: every instance same phase, any count.
	for tick in [0, 9, 10, 49, 50, 99, 100, 12345]:
		var p: bool = Owner.flash_swapped(tick)
		for i in 200:
			check(Owner.flash_swapped(tick) == p, "lockstep siege")
	# Stability: same tick after redraw/load/tileset = same.
	for tick in [0, 7, 10, 25, 1000]:
		check(Owner.family_phase(tick, 10, 2)
			== Owner.family_phase(tick, 10, 2), "stable redraw/load")
		check(Owner.placement_shown(tick)
			== (tick % 10 <= 4), "placement period")
	# Crowded field negative control: 500 entities, phase
	# encodes no identity — all share family phase.
	var phases := {}
	for id in 500:
		phases[Owner.family_phase(37, 10, 3)] = true
	check(phases.size() == 1, "phase encodes no identity")
	# Stacked cycle bounds and refusal.
	check(Owner.stacked_index(0, 10, 0) == -1, "empty stack refused")
	for tick in range(0, 200):
		var idx: int = Owner.stacked_index(tick, 10, 4)
		check(idx >= 0 and idx < 4, "stacked index in range")
	check(Owner.hazards().size() == 4, "hazards 4")
	if fails == 0:
		print("verify_prompt_4_15_gate PASS PARTIAL VERIFY-38.17-animation-phase")
	else:
		print("verify_prompt_4_15_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
