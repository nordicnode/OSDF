extends SceneTree
## Prompt 19.43 gate PARTIAL naming
## VERIFY-38.11-health-distributions (and template owner
## 70.30). Patients with fixed wounds/skills under pinned
## seeds across many treatments; twins save/reload
## mid-sequence; support, streak and prognosis rows
## asserted. Reroll, reload, streak and degenerate-extreme
## negative controls included, never a single undisturbed
## happy path alone.
func _seq(O, seed_value: int, skill: String,
		supplies: String, wound: String,
		n: int) -> Dictionary:
	var stream: Dictionary = O.new_stream(seed_value)
	var out: Array = []
	for i in n:
		var case_state: Dictionary = O.begin_case(
			"c" + str(i), skill, supplies, wound)
		var rec := {}
		for outcome in O.OUTCOMES:
			var r: Dictionary = O.resolve_outcome(
				stream, case_state, outcome)
			if bool(r.get("ok", false)):
				stream = r["stream"]
				case_state = r["case"]
				rec[outcome] = r["value"]
			else:
				rec[outcome] = "impossible"
		out.append(rec)
	return {"stream": stream, "outcomes": out}
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/health_outcome_distribution.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 384:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("treatment_success",
		"competent", "full_supplies", "major_soft_tissue")
	for k in ["outcome", "host", "distribution_family",
			"support", "endpoints", "weights",
			"weighting_inputs", "seed_source",
			"stream_identity", "roll_moment",
			"reroll_surfaces", "continuity",
			"streak_variance_bounds",
			"degenerate_extremes", "visible_odds",
			"internal_state", "verify_row", "label",
			"template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) \
			!= "VERIFY-38.11-health-distributions" \
			or str(t["support"]) \
			!= "[0, 1] outcome absent/present" \
			or str(t["distribution_family"]).find(
				"Bernoulli") < 0:
		fails += 1; print("treatment row ", t)
	# Streak rows state unbounded in words, no correction.
	for outcome in ["treatment_success",
			"infection_onset", "recovery_time"]:
		var wound := "major_soft_tissue"
		var r: Dictionary = O.tuple_for(outcome,
			"competent", "full_supplies", wound)
		if str(r["streak_variance_bounds"]).find(
				"unbounded") < 0 \
				or str(r["streak_variance_bounds"]).find(
					"no pity correction") < 0:
			fails += 1; print("streak row ", outcome, r)
	# Weighting direction: expert/full beats
	# unskilled/none for success; adverse inverts.
	var good: float = O.probability("treatment_success",
		"expert_legendary", "full_supplies",
		"minor_soft_tissue")
	var bad: float = O.probability("treatment_success",
		"unskilled", "partial_supplies",
		"bone_or_nerve")
	if not (good > bad and good <= 0.98 and bad >= 0.02):
		fails += 1; print("weighting ", good, " ", bad)
	var inf_good: float = O.probability("infection_onset",
		"expert_legendary", "full_supplies",
		"minor_soft_tissue")
	var inf_bad: float = O.probability("infection_onset",
		"unskilled", "contaminated_supplies",
		"major_soft_tissue")
	if not (inf_bad > inf_good):
		fails += 1; print("adverse ", inf_good, " ", inf_bad)
	# Prognosis band derived from internal p, printed
	# boundary, no percentage surface in the row.
	if O.prognosis_band(0.1) != "poor" \
			or O.prognosis_band(0.4) != "guarded" \
			or O.prognosis_band(0.6) != "fair" \
			or O.prognosis_band(0.9) != "good" \
			or str(t["visible_odds"]).find("%") >= 0:
		fails += 1; print("prognosis boundary")
	# Impossible combinations print and refuse, no draw.
	for args in [["diagnosis_accuracy", "no_doctor",
				"full_supplies", "major_soft_tissue"],
			["treatment_success", "competent",
				"no_supplies", "major_soft_tissue"],
			["infection_onset", "competent",
				"full_supplies", "infected_open_wound"],
			["infection_course", "competent",
				"full_supplies", "major_soft_tissue"]]:
		var r2: Dictionary = O.tuple_for(args[0], args[1],
			args[2], args[3])
		if not bool(r2["impossible"]):
			fails += 1; print("not impossible ", args)
	if not O.tuple_for("nope", "competent",
			"full_supplies", "major_soft_tissue").is_empty():
		fails += 1; print("unknown not refused")
	var stream0: Dictionary = O.new_stream(1943)
	var case0: Dictionary = O.begin_case("x", "no_doctor",
		"full_supplies", "major_soft_tissue")
	var refused: Dictionary = O.resolve_outcome(stream0,
		case0, "diagnosis_accuracy")
	if bool(refused.get("ok", false)):
		fails += 1; print("impossible resolved")
	# Twin runs from one seed: identical sequences.
	var a := _seq(O, 1943, "competent", "full_supplies",
		"major_soft_tissue", 200)
	var b := _seq(O, 1943, "competent", "full_supplies",
		"major_soft_tissue", 200)
	if str(a["outcomes"]) != str(b["outcomes"]) \
			or int(a["stream"]["draws"]) \
			!= int(b["stream"]["draws"]):
		fails += 1; print("twins differ")
	# Support over long run: recovery days inside [1,7],
	# Bernoulli values boolean, extremes reachable only
	# inside support.
	var long_run := _seq(O, 777, "unskilled",
		"contaminated_supplies", "bone_or_nerve", 500)
	var successes := 0
	for rec in long_run["outcomes"]:
		var day := int(rec["recovery_time"])
		if day < 1 or day > 7:
			fails += 1; print("recovery support ", day)
			break
		if bool(rec["treatment_success"]):
			successes += 1
	if successes == 0 or successes == 500:
		fails += 1; print("degenerate run ", successes)
	# Committed outcome cannot reroll; touch never
	# resamples; save/load mid-sequence preserves stream
	# and committed outcomes exactly.
	var stream: Dictionary = O.new_stream(42)
	var case_state: Dictionary = O.begin_case("p1",
		"competent", "full_supplies", "major_soft_tissue")
	var r1: Dictionary = O.resolve_outcome(stream,
		case_state, "treatment_success")
	stream = r1["stream"]; case_state = r1["case"]
	var again: Dictionary = O.resolve_outcome(stream,
		case_state, "treatment_success")
	if bool(again.get("ok", false)) \
			or str(again.get("reason", "")) \
			!= "already_committed_no_reroll":
		fails += 1; print("reroll allowed ", again)
	for action in ["reassign_doctor", "restock",
			"screen_entry", "save_load"]:
		var touched: Dictionary = O.touch_case(
			case_state, action)
		if not bool(touched.get("ok", false)) \
				or bool(touched["resampled"]) \
				or str(touched["case"]) != str(case_state):
			fails += 1; print("touch resampled ", action)
	var saved: Dictionary = O.serialize(stream,
		[case_state])
	var restored: Dictionary = O.deserialize(saved)
	if str(restored["stream"]) != str(stream) \
			or str(restored["cases"][0]) != str(case_state):
		fails += 1; print("save/load drift")
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-38.11-health-distributions") \
			!= 1:
		fails += 1; print("register row count")
	# Health screen delegates to this owner (19.4 host).
	var HS = load("res://scripts/health_screen.gd")
	var census_info: Dictionary = \
		HS.health_outcome_census()
	if int(census_info.get("rows", 0)) != 384 \
			or str(census_info.get("verify_row", "")) \
			!= "VERIFY-38.11-health-distributions":
		fails += 1; print("health delegation ", census_info)
	var status: Dictionary = O.consumer_status()
	if str(status["status"]) != "PARTIAL" \
			or not (status["open_ids"] as Array).has(
				"VERIFY-38.11-health-distributions"):
		fails += 1; print("status ", status)
	print("verify_prompt_19_43_gate ",
		"PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" census=", O.census().size(),
		" successes500=", successes)
	quit(0 if fails == 0 else 1)
