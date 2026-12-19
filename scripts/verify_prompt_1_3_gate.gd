extends SceneTree

## Prompt 1.3 gate: distribution notation. PASS PARTIAL naming
## VERIFY-38.15-distribution-notation and Prompt 70.30.

const Owner := preload("res://scripts/distribution_notation.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 24, "census 8 elements x 3 sources = 24")
	var impossible := 0
	for r in rows:
		for key in ["outcome", "host", "family", "support", "endpoints",
				"weights", "seed_source", "stream_identity", "roll_moment",
				"reroll", "continuity", "streak_bounds", "visible_boundary",
				"verify_row", "template_owner", "label"]:
			check(r.has(key), "tuple key %s" % key)
		check(r["verify_row"] == "VERIFY-38.15-distribution-notation", "verify named")
		check(r["template_owner"] == "Prompt 70.30", "template cited")
		if r["impossible"]:
			impossible += 1
			check(str(r["note"]) != "", "impossible explained")
	check(impossible == 5, "5 impossible combos printed")

	# Uniform endpoints: inclusive/exclusive parse and boundary draws.
	var u := Owner.parse("uniform_int[0,9]")
	check(u["support_size"] == 10, "[0,9] size 10")
	check(Owner.eval_bounded(u, 0) == 0, "lo endpoint draw")
	check(Owner.eval_bounded(u, 9) == 9, "hi endpoint draw")
	check(Owner.eval_bounded(u, 10) == null, "past support defect")
	var ux := Owner.parse("uniform_int[0,10)")
	check(ux["support_size"] == 10 and ux["hi"] == 9, "[0,10) == [0,9] support")
	check(Owner.parse("uniform_int(0,9]").lo == 1, "(0,9] lo exclusive")
	check(Owner.parse("uniform_int0,9").has("error"), "missing brackets forbidden")
	check(Owner.parse("uniform_int[5,5]").support_size == 1, "degenerate certain")
	check(Owner.parse("uniform_int[5,4]").has("error"), "empty support defect")

	# Bernoulli exact rational, boundary draw at num is false.
	var b := Owner.parse("bernoulli(3/100)")
	check(Owner.eval_bounded(b, 2) == true, "draw<num true")
	check(Owner.eval_bounded(b, 3) == false, "draw==num false (endpoint)")
	check(Owner.parse("bernoulli(101/100)").has("error"), "p>1 defect")
	check(Owner.parse("bernoulli(0/100)").num == 0, "p=0 lawful never")
	check(Owner.parse("bernoulli(100/100)").num == 100, "p=1 lawful always")

	# Weighted normalisation: sum need not be printed total,
	# zero-weight unreachable, single entry certain, all-zero defect.
	var w := Owner.parse("weighted{a:1,b:0,c:3}")
	check(w["total"] == 4, "normalised by sum 4, not 100")
	check(Owner.eval_bounded(w, 0) == "a", "first slice")
	check(Owner.eval_bounded(w, 1) == "c", "zero-weight b skipped exactly")
	check(Owner.eval_bounded(w, 3) == "c", "last slice")
	check(Owner.probability(w, "b") == [0, 1] or Owner.probability(w, "b")[0] == 0,
		"zero weight probability exactly 0")
	check(Owner.probability(w, "c") == [3, 4], "c probability 3/4")
	check(Owner.parse("weighted{only:7}").total == 7, "single entry lawful")
	check(Owner.eval_bounded(Owner.parse("weighted{only:7}"), 6) == "only",
		"single entry certain")
	check(Owner.parse("weighted{a:0,b:0}").has("error"), "all-zero defect, no fallback")
	check(Owner.parse("weighted{a:-1}").has("error"), "negative weight defect")
	# Exhaustive: every draw maps, counts match weights exactly.
	var counts := {"a": 0, "b": 0, "c": 0}
	for d in 4:
		counts[Owner.eval_bounded(w, d)] += 1
	check(counts == {"a": 1, "b": 0, "c": 3}, "exhaustive counts == weights")

	# Clamped continuous: exact endpoints, out-of-range defect.
	var c := Owner.parse("clamped_uniform[2.0,5.0]")
	check(Owner.eval_float(c, 0.0) == 2.0, "float 0 -> lo")
	check(Owner.eval_float(c, 1.0) == 5.0, "float 1.0 -> hi exactly, not past")
	check(Owner.eval_float(c, 0.5) == 3.5, "midpoint")
	check(Owner.eval_float(c, 1.01) == null, "draw>1 defect")

	# Waiting-time form prints grain + memoryless in syntax.
	var g := Owner.parse("waiting_geometric(p=1/100,grain=tick)")
	check(g["grain"] == "tick" and g["memory"] == "memoryless", "grain+memory printed")
	check(Owner.parse("waiting_geometric(p=1/100)").has("error"), "grain omission forbidden")
	check(Owner.parse("waiting_geometric(p=0/100,grain=tick)").has("error"), "p=0 never waits defect")

	# Legacy unnotated language is a defect, never read as uniform.
	check(not Owner.audit_phrase("random chance of rain")["lawful"], "legacy prose unlawful")
	check(not Owner.audit_phrase("weighted towards males")["lawful"], "legacy weighted unlawful")
	check(Owner.audit_phrase("bernoulli(1/2)")["lawful"], "notated lawful")
	# Same outcome, two notations: identical support/probability or defect.
	check(Owner.probability(u, 9) == Owner.probability(ux, 9),
		"[0,9] and [0,10) agree exactly")

	if fails == 0:
		print("verify_prompt_1_3_gate PASS PARTIAL fails=0 (VERIFY-38.15-distribution-notation, Prompt 70.30 not landed)")
	else:
		print("verify_prompt_1_3_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
