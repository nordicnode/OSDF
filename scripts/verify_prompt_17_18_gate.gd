extends SceneTree
## Prompt 17.18 gate PARTIAL: citizen lifecycle transitions.
## 10 states x 8 transitions = 80 rows (20 possible,
## 60 impossible printed), growth baby-child at 1 and
## child-adult at 12 single-step, appointment reversible,
## death absorbing ending live claims, ghost arising and
## laid to rest by burial half-parts or slab, re-raised on
## memorial deconstruction, interrupted arrival residue
## only. Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_lifecycle_transitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["states"]) != 10 or int(c["transitions"]) != 8 \
			or int(c["rows"]) != 80 \
			or int(c["possible_rows"]) != 20 \
			or int(c["impossible_rows"]) != 60 \
			or int(c["hazards"]) != 5 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for state in M.STATES:
		for transition in M.TRANSITIONS:
			var r: Dictionary = M.row(state, transition)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-41.23-17-18-lifecycle"] \
					or str(r["template_cited"]) != "70.36" \
					or str(r["host_cited"]) != "17":
				fails += 1; lines.append("row " + state)
	if bool(M.row("baby", "appoint")["possible"]) \
			or bool(M.row("adult", "grow")["possible"]) \
			or bool(M.row("removed", "haunt")["possible"]) \
			or bool(M.row("ghost", "die")["possible"]) \
			or not M.row("nope", "die").is_empty():
		fails += 1; lines.append("impossible rows")
	# Birth, growth single steps at genuine ages, no skip,
	# repeat or reversal; possessions/relationships carry.
	var o = M.new()
	o.birth("kid", "mother_a")
	if str(o.citizen("kid")["state"]) != "baby" \
			or str(o.citizen("kid")["labour"]) \
				!= "none_carried_by_mother" \
			or str(o.grow("kid", 0)["standing"]) \
				!= "rejected_growth_guard_no_skip_repeat_reverse" \
			or str(o.grow("kid", 12)["standing"]) \
				!= "rejected_growth_guard_no_skip_repeat_reverse":
		fails += 1; lines.append("baby growth guard")
	if str(o.grow("kid", 1)["state"]) != "child" \
			or str(o.citizen("kid")["labour"]) != "limited_tasks" \
			or str(o.grow("kid", 11)["standing"]) \
				!= "rejected_growth_guard_no_skip_repeat_reverse" \
			or str(o.grow("kid", 12)["state"]) != "adult" \
			or str(o.citizen("kid")["labour"]) != "full" \
			or str(o.grow("kid", 13)["standing"]) \
				!= "rejected_growth_guard_no_skip_repeat_reverse" \
			or str(o.grow("kid", 5)["standing"]) \
				!= "rejected_age_reversal":
		fails += 1; lines.append("growth steps")
	# Appointment and its printed reversal: claims appear and
	# clear, possessions and relationships carry both ways.
	o.citizens["kid"]["possessions"] = ["sock"]
	if str(o.appoint("kid", "mayor")["standing"]) != "appointed" \
			or (o.citizen("kid")["claims"] as Array).size() != 2 \
			or str(o.appoint("kid", "broker")["standing"]) \
				!= "rejected_appointment_adult_only" \
			or str(o.remove_appointment("kid")["state"]) != "adult" \
			or not (o.citizen("kid")["claims"] as Array).is_empty() \
			or o.citizen("kid")["possessions"] != ["sock"] \
			or o.citizen("kid")["relationships"] != ["mother_a"]:
		fails += 1; lines.append("appointment residue")
	# Death while appointed: office vacated, no live claims,
	# corpse residue, history relationships, absorbing.
	o.appoint("kid", "mayor")
	var died: Dictionary = o.die("kid")
	if str(died["state"]) != "dead" or int(died["live_claims"]) != 0 \
			or str(o.citizen("kid")["office"]) != "" \
			or not bool(o.citizen("kid")["corpse_present"]) \
			or str(o.citizen("kid")["list_presence"]) != "dead_missing" \
			or str(o.die("kid")["standing"]) \
				!= "rejected_already_dead_absorbing" \
			or str(o.appoint("kid", "mayor")["standing"]) \
				!= "rejected_appointment_adult_only":
		fails += 1; lines.append("death residue")
	if str(o.settle_corpse("kid")["state"]) != "corpse":
		fails += 1; lines.append("corpse successor")
	# Ghost arises unmemorialised, burial guard is half the
	# remaining parts rounded up, slab lays it to rest.
	if str(o.haunt("kid")["standing"]) != "ghost_risen" \
			or str(o.memorialise("kid", "burial", 2, 5)["standing"]) \
				!= "rejected_burial_parts_guard" \
			or str(o.citizen("kid")["state"]) != "ghost" \
			or str(o.memorialise("kid", "slab")["standing"]) \
				!= "memorialised_laid_to_rest" \
			or str(o.haunt("kid")["standing"]) \
				!= "rejected_memorialised_at_rest":
		fails += 1; lines.append("ghost and slab")
	# Genuine re-raising: deconstructing the slab returns the
	# ghost; burial with 3 of 5 parts then lays it to rest.
	var reraised: Dictionary = o.haunt("kid", true)
	if str(reraised["standing"]) != "ghost_risen" \
			or not bool(reraised["reraised"]) \
			or str(o.memorialise("kid", "burial", 3, 5)["standing"]) \
				!= "memorialised_laid_to_rest":
		fails += 1; lines.append("ghost reraised")
	# List removal: presence ends, memorial and history remain,
	# removed is absorbing.
	var removed: Dictionary = o.remove_from_lists("kid")
	if str(removed["state"]) != "removed" \
			or str(removed["memorial_residue"]) != "burial" \
			or str(o.citizen("kid")["list_presence"]) != "none" \
			or str(o.haunt("kid", true)["standing"]) \
				!= "rejected_haunt_guard" \
			or str(o.remove_from_lists("kid")["standing"]) \
				!= "rejected_remove_from_lists_guard":
		fails += 1; lines.append("removed absorbing")
	# Arrival by age stage; interrupted arrival killed at the
	# edge leaves dead residue, never a listed citizen.
	o.begin_arrival("migrant_a", 30, ["pick"], ["spouse_b"])
	if str(o.citizen("migrant_a")["list_presence"]) != "none" \
			or str(o.arrive("migrant_a")["state"]) != "adult" \
			or str(o.citizen("migrant_a")["list_presence"]) \
				!= "citizens":
		fails += 1; lines.append("arrival adult")
	o.begin_arrival("migrant_c", 5, ["toy"], [])
	if str(o.arrive("migrant_c")["state"]) != "child":
		fails += 1; lines.append("arrival child")
	o.begin_arrival("migrant_d", 40, ["axe"], ["kin_e"])
	var interrupted: Dictionary = o.die("migrant_d")
	if not bool(interrupted["interrupted_arrival"]) \
			or str(o.citizen("migrant_d")["state"]) != "dead" \
			or (o.citizen("migrant_d")["history"] as Array) \
				.has("adult") \
			or o.citizen("migrant_d")["possessions"] != ["axe"] \
			or not (o.citizen("migrant_d")["claims"] as Array) \
				.is_empty():
		fails += 1; lines.append("interrupted arrival")
	# Ghost child grows up, genuine; save/load preserves ghost
	# and memorial distinctly without laying to rest.
	o.birth("ghost_kid", "mother_a")
	o.grow("ghost_kid", 5)
	o.die("ghost_kid")
	o.haunt("ghost_kid")
	if str(o.citizen("ghost_kid")["ghost_stage"]) != "child" \
			or str(o.grow("ghost_kid", 12)["ghost_stage"]) != "adult":
		fails += 1; lines.append("ghost grows")
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.citizen("ghost_kid") != o.citizen("ghost_kid") \
			or restored.citizen("kid") != o.citizen("kid") \
			or str(restored.citizen("ghost_kid")["state"]) != "ghost":
		fails += 1; lines.append("save/load lifecycle")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/citizen_lifecycle_transitions.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("once they reach 12") \
			or not src.contains("Murderous Ghost"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.17 owner still validates.
	var neighbour = load(
		"res://scripts/unit_list_mechanics_ceiling.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.17 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-41.23-17-18-lifecycle") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-41.23-17-18-lifecycle"))
	if fails == 0:
		print("Prompt 17.18 gate PASS PARTIAL fails=0 rows=80 possible=20 impossible=60 growth=1_and_12 death=absorbing ghost=burial_or_slab")
	else:
		print("Prompt 17.18 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
