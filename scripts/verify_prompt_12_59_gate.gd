extends SceneTree
## Prompt 12.59 gate. PASS PARTIAL naming
## VERIFY-38.20-mood-onset-distribution.
const Owner = preload("res://scripts/mood_onset_distribution.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["strange_mood_token",
			"made_artifact_token",
			"named_artifact_token",
			"mood_building_claimed_token",
			"artifact_begun_token",
			"strange_moods_raw_token_dwarf_only",
			"artifacts_toggle"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["waiting_time_family_evidenced",
			"candidate_weighting_evidenced",
			"minimum_gap_evidenced",
			"streak_bounds_evidenced",
			"pity_timer_evidenced",
			"pending_mood_state_evidenced",
			"save_load_reroll_evidenced",
			"odds_disclosure_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 9 or c["hazards"] != 3:
		fails.append("census 9/3")
	if c["impossible"] != 6:
		fails.append("impossible 6")
	var families := {}
	for route in Owner.ROUTES:
		for candidate in Owner.CANDIDATES:
			var r: Dictionary = Owner.row(
				route, candidate)
			if not r["ok"]:
				fails.append("row ok " + route
					+ " " + candidate)
				continue
			for f in ["outcome", "host",
					"family", "support",
					"endpoints", "weights",
					"seed_source",
					"stream_identity",
					"roll_and_reroll_moments",
					"continuity",
					"streak_bounds",
					"visible_internal_boundary"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			families[r["family"]] = true
			if r["template"].find("70.30") < 0:
				fails.append("template cited")
			if r["family"].find("memoryless") < 0:
				fails.append("memoryless printed")
			if r["weights"].find("skill not an input") < 0:
				fails.append("skill not input")
			if r["streak_bounds"].find("unbounded") < 0:
				fails.append("streak unbounded")
			if r["continuity"].find("no-evidence/impossible") < 0:
				fails.append("pending absent")
			if r["impossible"] and \
					r["outcome"].find("absent") < 0:
				fails.append("absent printed " + r["key"])
	if families.size() != 1:
		fails.append("one waiting family")
	# Check legs: no eligible, single
	# eligible negative control, multiple
	# uniform weights, absent classes.
	var none: Dictionary = Owner.resolve(
		"no_eligible_candidate",
		"strange_moods_creature", 0)
	if none["onset_possible"]:
		fails.append("no eligible no onset")
	var single: Dictionary = Owner.resolve(
		"single_eligible_candidate",
		"strange_moods_creature", 1)
	if not single["onset_possible"] \
			or single["candidate_weight"] != 1.0:
		fails.append("single eligible weight 1")
	var multi: Dictionary = Owner.resolve(
		"multiple_eligible_candidates",
		"strange_moods_creature", 4)
	if multi["candidate_weight"] != 0.25:
		fails.append("uniform weight quarter")
	for candidate in Owner.ABSENT_CANDIDATES:
		var a: Dictionary = Owner.resolve(
			"multiple_eligible_candidates",
			candidate, 4)
		if a["onset_possible"] or not a["impossible"]:
			fails.append("absent class " + candidate)
	if single["pity_correction"] \
			or single["pending_state_held"] \
			or single["reload_rerolls"] \
			or single["odds_disclosed"] \
			or not single["memoryless"]:
		fails.append("hazard fired")
	for h in ["intervals_or_selection_contrary_to_rows",
			"unstated_pity_or_drought_correction",
			"reload_rerolls_pending_mood"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus",
			"strange_moods_creature")["ok"]:
		fails.append("unknown route")
	if Owner.row("no_eligible_candidate",
			"bogus")["ok"]:
		fails.append("unknown candidate")
	if Owner.resolve("single_eligible_candidate",
			"strange_moods_creature", -1)["ok"]:
		fails.append("negative count refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_59_gate PASS PARTIAL census 9 VERIFY-38.20-mood-onset-distribution")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
