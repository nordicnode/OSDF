extends SceneTree
## Prompt 4.13 gate PASS PARTIAL: aggregation census,
## partition conservation across embark sizes, winner
## invariant to majority/units/threats/recency/ties.
const Owner := preload("res://scripts/minimap_aggregation.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 30, "census 6x5=30")
	for r in rows:
		for k in ["class", "transition", "before", "after", "grain",
				"cadence_tier", "materialisation_trigger",
				"dematerialisation_trigger", "loss_ledger",
				"count_individual_boundary", "conservation",
				"trigger_moment", "remainder_fate", "surface", "actions"]:
			check(r.has(k) and str(r[k]) != "", "tuple field " + k)
		check("VERIFY-34.16-scale" in r["verify"], "verify row")
		check("interim" in r["label"] and "non-classic" in r["label"], "interim")
	check(Owner.row("nonsense", "tie").is_empty(), "unknown class refused")
	check(Owner.row("terrain", "nonsense").is_empty(), "unknown transition refused")
	for c in ["units", "threats", "recent_changes"]:
		check(Owner.representation(c) == "explicitly absent", c + " absent")
	# Partition conservation: spans tile axis exactly.
	for world in [48, 96, 144, 192, 240, 768]:
		for clip in [18, 22, 23]:
			var covered := {}
			for i in range(clip):
				var s: Vector2i = Owner.span(world, clip, i)
				check(s.x >= 0 and s.y > s.x and s.y <= world, "span valid")
				var sc: int = Owner.sample_coord(world, clip, i)
				check(sc >= s.x and sc < s.y, "sample inside span")
				for x in range(s.x, s.y):
					check(not covered.has(x), "no overlap")
					covered[x] = true
			check(covered.size() == world, "conservation world=%d clip=%d" % [world, clip])
	check(Owner.span(192, 22, 22).x == -1, "cell past clip refused")
	check(Owner.span(0, 22, 0).x == -1, "zero world refused")
	# Winner invariant to everything except sampled tile.
	for args in [["water", 99, 5, 9, true], ["grass", 0, 0, 0, false],
			["magma", 1000, 50, 50, true]]:
		check(Owner.winner(true, "grass", args[0], args[1], args[2], args[3], args[4]) == "grass",
			"winner sampled only " + str(args))
		check(Owner.winner(false, "grass", args[0], args[1], args[2], args[3], args[4]) == "masked_grey",
			"masked sample grey " + str(args))
	check(Owner.hazards().size() == 3, "hazards 3")
	if fails == 0:
		print("verify_prompt_4_13_gate PASS PARTIAL VERIFY-34.16-scale")
	else:
		print("verify_prompt_4_13_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
