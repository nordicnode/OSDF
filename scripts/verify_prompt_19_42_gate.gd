extends SceneTree
## Prompt 19.42 gate PARTIAL naming
## VERIFY-38.02-livestock-distribution (and template owner
## 70.30). Breeding pairs under pinned seeds across many
## births; twins save/reload mid-sequence; support, streak
## and continuity match the rows. Reroll, reload, streak
## and degenerate-extreme negative controls included, never
## a single undisturbed happy path alone.
func _seq(O, seed_value: int, species: String,
		caste: String, parents: String, n: int) -> Dictionary:
	var stream: Dictionary = O.new_stream(seed_value)
	var out: Array = []
	for i in n:
		var r: Dictionary = O.resolve_birth(stream,
			O.begin_attempt("a" + str(i), species, caste,
				parents))
		stream = r["stream"]
		out.append(r["attempt"]["outcome"])
	return {"stream": stream, "outcomes": out}
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/livestock_birth_distribution.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 216:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("litter_size",
		"multiple_litter_rare", "female_male_castes",
		"both_parents_known")
	for k in ["outcome", "host", "distribution_family",
			"support", "endpoints", "weights",
			"weighting_inputs", "seed_source",
			"stream_identity", "roll_moment",
			"reroll_surfaces", "continuity",
			"streak_variance_bounds", "degenerate_extremes",
			"visible_odds", "internal_state", "verify_row",
			"label", "template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) \
			!= "VERIFY-38.02-livestock-distribution" \
			or str(t["support"]) != "[1, 4] integer" \
			or str(t["distribution_family"]).find(
				"WeightedTable") < 0:
		fails += 1; print("litter row ", t)
	# Streak rows state unbounded in words, no correction.
	for outcome in ["pregnancy_outcome", "sex"]:
		var r: Dictionary = O.tuple_for(outcome,
			"standard_live_bearer", "female_male_castes",
			"mother_only")
		if str(r["streak_variance_bounds"]).find(
				"unbounded") < 0 \
				or str(r["streak_variance_bounds"]).find(
					"no pity correction") < 0:
			fails += 1; print("streak row ", outcome, r)
	# Maturation degenerate at the raw CHILD pin.
	var m: Dictionary = O.tuple_for("maturation_age",
		"multiple_litter_rare", "female_male_castes",
		"parents_unknown")
	if str(m["distribution_family"]).find("Degenerate") < 0 \
			or str(m["weights"]).find("CHILD") < 0:
		fails += 1; print("maturation row ", m)
	# Impossible combinations print as impossible.
	for args in [["litter_size", "non_breeding",
				"female_male_castes", "both_parents_known"],
			["pregnancy_outcome", "egg_layer",
				"male_only_caste", "mother_only"]]:
		var r2: Dictionary = O.tuple_for(args[0], args[1],
			args[2], args[3])
		if not bool(r2["impossible"]):
			fails += 1; print("not impossible ", args)
	if not O.tuple_for("nope", "egg_layer",
			"female_male_castes", "mother_only").is_empty():
		fails += 1; print("unknown not refused")
	# Twin runs from one seed: identical birth sequences.
	var a := _seq(O, 1942, "standard_live_bearer",
		"female_male_castes", "both_parents_known", 200)
	var b := _seq(O, 1942, "standard_live_bearer",
		"female_male_castes", "both_parents_known", 200)
	if str(a["outcomes"]) != str(b["outcomes"]) \
			or int(a["stream"]["draws"]) \
				!= int(b["stream"]["draws"]):
		fails += 1; print("twins differ")
	# Save/reload mid-sequence twin continues identically;
	# committed births survive reload unchanged.
	var stream: Dictionary = O.new_stream(1942)
	var first: Array = []
	for i in 100:
		var r3: Dictionary = O.resolve_birth(stream,
			O.begin_attempt("a" + str(i),
				"standard_live_bearer",
				"female_male_castes",
				"both_parents_known"))
		stream = r3["stream"]
		first.append(r3["attempt"])
	var saved: Dictionary = O.serialize(stream, first)
	var loaded: Dictionary = O.deserialize(saved)
	if str(loaded["attempts"]) != str(first):
		fails += 1; print("reload changed committed births")
	var cont_stream: Dictionary = loaded["stream"]
	var cont: Array = []
	for i in range(100, 200):
		var r4: Dictionary = O.resolve_birth(cont_stream,
			O.begin_attempt("a" + str(i),
				"standard_live_bearer",
				"female_male_castes",
				"both_parents_known"))
		cont_stream = r4["stream"]
		cont.append(r4["attempt"]["outcome"])
	if str(cont) != str((a["outcomes"] as Array).slice(100)):
		fails += 1; print("reload continuation differs")
	# Reroll negative controls: re-resolve committed refused;
	# rename/pasture/bulk-order/screen-entry never resample.
	var committed: Dictionary = first[0]
	if bool(O.resolve_birth(stream, committed)["ok"]):
		fails += 1; print("committed birth redrawn")
	for action in ["rename", "pasture", "bulk_order",
			"screen_entry"]:
		var touched: Dictionary = O.touch_parents(
			committed, action)
		if not bool(touched["ok"]) \
				or bool(touched["resampled"]) \
				or str(touched["attempt"]) != str(committed):
			fails += 1; print("touch resampled ", action)
	if bool(O.touch_parents(committed, "reroll")["ok"]):
		fails += 1; print("unknown touch accepted")
	# Impossible attempts refused at begin, no draw consumed.
	if bool(O.begin_attempt("x", "non_breeding",
			"female_male_castes", "mother_only")["ok"]) \
			or bool(O.begin_attempt("y", "egg_layer",
				"male_only_caste", "mother_only")["ok"]) \
			or bool(O.begin_attempt("", "egg_layer",
				"female_male_castes", "mother_only")["ok"]):
		fails += 1; print("impossible attempt accepted")
	# Support, streak and distribution sanity over long
	# pinned runs per species class.
	for species in ["multiple_litter_rare",
			"standard_live_bearer", "egg_layer"]:
		var run := _seq(O, 424242, species,
			"female_male_castes", "parents_unknown", 4000)
		var max_litter := int((O.LITTER_WEIGHTS[species]
			as Array).size())
		var births := 0
		var females := 0
		var offspring := 0
		var litter_sum := 0
		var zero_run := 0
		var max_zero_run := 0
		var sex_run := 0
		var max_sex_run := 0
		var last_sex := ""
		for outcome in run["outcomes"]:
			if not bool(outcome["pregnant"]):
				zero_run += 1
				max_zero_run = maxi(max_zero_run, zero_run)
				if int(outcome["litter_size"]) != 0:
					fails += 1; print("zero litter born")
				continue
			zero_run = 0
			births += 1
			var litter := int(outcome["litter_size"])
			if litter < 1 or litter > max_litter:
				fails += 1
				print("litter out of support ", species,
					litter)
				break
			litter_sum += litter
			for kid in outcome["offspring"]:
				offspring += 1
				if str(kid["sex"]) == "female":
					females += 1
				if str(kid["sex"]) == last_sex:
					sex_run += 1
				else:
					last_sex = str(kid["sex"])
					sex_run = 1
				max_sex_run = maxi(max_sex_run, sex_run)
				if int(kid["trait_offset"]) < -2 \
						or int(kid["trait_offset"]) > 2 \
						or int(kid["maturation_years"]) != 1 \
						or not bool(kid["alive_at_birth"]):
					fails += 1; print("kid out of row ", kid)
					break
		var preg_rate := float(births) / 4000.0
		var sex_rate := float(females) / float(offspring)
		var mean_litter := float(litter_sum) / float(births)
		if preg_rate < 0.82 or preg_rate > 0.88 \
				or sex_rate < 0.47 or sex_rate > 0.53:
			fails += 1
			print("rates ", species, preg_rate, sex_rate)
		if species == "multiple_litter_rare" \
				and (mean_litter < 1.05 or mean_litter > 1.35):
			fails += 1; print("rare litter mean ", mean_litter)
		if species == "egg_layer" \
				and (mean_litter < 3.0 or mean_litter > 4.2):
			fails += 1; print("clutch mean ", mean_litter)
		# Unbounded streaks actually occur: no correction
		# rescues the herd inside 4000 attempts.
		if max_zero_run < 2 or max_sex_run < 8:
			fails += 1
			print("streaks suspiciously bounded ", species,
				max_zero_run, max_sex_run)
	# Female-only caste: sex degenerate, no sex draw taken
	# (draws = pregnancy + litter + trait per offspring).
	var fo := _seq(O, 99, "standard_live_bearer",
		"female_only_caste", "mother_only", 50)
	for outcome in fo["outcomes"]:
		for kid in outcome["offspring"]:
			if str(kid["sex"]) != "female":
				fails += 1; print("female-only caste male")
	# Wiring: animals shell delegates distribution to owner.
	var AS = load("res://scripts/animals_screen.gd")
	var wired: Dictionary = AS.birth_distribution(
		"litter_size", "multiple_litter_rare",
		"female_male_castes", "both_parents_known")
	if str(wired.get("verify_row", "")) \
			!= "VERIFY-38.02-livestock-distribution":
		fails += 1; print("wiring ", wired)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-38.02-livestock-distribution") != 1:
		fails += 1; print("register count")
	print("PROMPT19_42_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
