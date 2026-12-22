extends SceneTree
## Prompt 17.26 gate PARTIAL: citizen equivalence forms.
## 4 surfaces x 6 equivalence forms = 24 rows (24
## possible, 0 impossible), 5 variants, 6 purposes, 4
## breaking events, 5 boundaries, purpose-by-purpose
## equivalence, substitute loss without inheritance,
## breaking on injury, mood change, departure and
## death, and persistence across save/load. Interim
## behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_equivalence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["equivalence_forms"]) != 6 \
			or int(c["variants"]) != 5 \
			or int(c["purposes"]) != 6 \
			or int(c["breaking_events"]) != 4 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 24 \
			or int(c["possible_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 6 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.EQUIVALENCE_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-49.23-17-26-equivalence"] \
					or str(r["template_cited"]) != "70.44" \
					or str(r["host_cited"]) != "17.25":
				fails += 1; lines.append("row " + surface)
	if not M.row("nope", "counts_as_rule").is_empty():
		fails += 1; lines.append("bad row accepted")
	# Exact labour, near labour, refused unassigned labor.
	var o = M.new()
	o.add_citizen("miner_a", {"mining": 15}, ["mining"],
		["spouse_a"], ["claim_a"], "content", "s1",
		["bur1"], "", "founder")
	o.add_citizen("miner_b", {"mining": 15}, ["mining"],
		["spouse_a"], ["claim_a"], "content", "s1",
		["bur1"], "", "founder")
	o.add_citizen("miner_c", {"mining": 9}, ["mining"],
		[], [], "content", "", ["bur2"], "", "migrant")
	o.add_citizen("hauler", {"mining": 15}, ["hauling"],
		[], [], "content", "", [], "", "migrant")
	var exact: Dictionary = o.equivalence(
		"miner_a", "miner_b", "labour", "mining")
	if str(exact["standing"]) != "exact_for_purpose" \
			or not bool(exact["counts_as"]) \
			or bool(exact["fungible"]) \
			or not bool(exact["transitive"]):
		fails += 1; lines.append("exact labour %s" % str(exact))
	var near: Dictionary = o.equivalence(
		"miner_a", "miner_c", "labour", "mining")
	if str(near["standing"]) != "near_equivalent" \
			or int(near["skill_delta"]) != 6 \
			or bool(near["transitive"]) \
			or (near["differing_fields"] as Array).is_empty():
		fails += 1; lines.append("near labour %s" % str(near))
	var refused: Dictionary = o.equivalence(
		"miner_a", "hauler", "labour", "mining")
	if str(refused["standing"]) != "non_equivalent" \
			or bool(refused["counts_as"]):
		fails += 1; lines.append("unassigned labor equivalent")
	# Headcount fungible only; needs never fungible.
	var head: Dictionary = o.equivalence(
		"miner_a", "miner_c", "population_count")
	if str(head["standing"]) != "exact_for_purpose" \
			or not bool(head["fungible"]) \
			or str(head["fungible_scope"]) \
				!= "population_count_only" \
			or (head["differing_fields"] as Array).is_empty():
		fails += 1; lines.append("headcount %s" % str(head))
	var need: Dictionary = o.equivalence(
		"miner_a", "miner_b", "need_satisfaction")
	if str(need["standing"]) != "non_equivalent" \
			or bool(need["counts_as"]) \
			or bool(need["fungible"]):
		fails += 1; lines.append("needs fungible")
	# Noble never interchangeable; burrow shared only.
	o.add_citizen("manager", {"organizing": 12},
		["organizing"], ["spouse_m"], [], "content",
		"", [], "manager", "founder")
	o.add_citizen("clerk", {"organizing": 12},
		["organizing"], [], [], "content", "", [],
		"", "migrant")
	var noble: Dictionary = o.equivalence(
		"manager", "clerk", "noble_position")
	if bool(noble["counts_as"]) or bool(noble["fungible"]):
		fails += 1; lines.append("noble interchangeable")
	var burrow_shared: Dictionary = o.equivalence(
		"miner_a", "miner_b", "burrow_assignment")
	var burrow_unshared: Dictionary = o.equivalence(
		"miner_a", "miner_c", "burrow_assignment")
	if not bool(burrow_shared["counts_as"]) \
			or bool(burrow_unshared["counts_as"]):
		fails += 1; lines.append("burrow equivalence")
	# Unknown stays unknown, never resemblance.
	var unknown: Dictionary = o.equivalence(
		"miner_a", "ghost_citizen", "labour", "mining")
	if str(unknown["standing"]) != "unknown" \
			or bool(unknown["counts_as"]):
		fails += 1; lines.append("unknown backfilled")
	# Near chain is not transitive; exact chain is.
	var chain = M.new()
	chain.add_citizen("a", {"mining": 15}, ["mining"])
	chain.add_citizen("b", {"mining": 12}, ["mining"])
	chain.add_citizen("c2", {"mining": 9}, ["mining"])
	chain.add_citizen("d", {"mining": 15}, ["mining"])
	var near_chain: Dictionary = chain.chain_equivalence(
		"a", "b", "c2", "labour", "mining")
	if bool(near_chain["transitive"]) \
			or str(near_chain["a_c"]) != "near_equivalent":
		fails += 1; lines.append("near transitive %s"
			% str(near_chain))
	var exact_chain: Dictionary = chain.chain_equivalence(
		"a", "d", "a", "labour", "mining")
	if not bool(exact_chain["transitive"]):
		fails += 1; lines.append("exact not transitive")
	# Substitute with named loss, no inheritance.
	var s = M.new()
	s.add_citizen("chief_miner", {"mining": 15},
		["mining"], ["spouse"], ["tomb_claim"],
		"content", "s1", ["bur1"], "", "founder")
	s.add_citizen("junior_miner", {"mining": 9},
		["mining"], [], [], "content", "", [],
		"", "migrant")
	s.add_citizen("novice", {"mining": 2}, ["mining"])
	s.assign_role("chief_miner_role", "labour",
		"chief_miner", "mining", 5, true)
	if str(s.substitute("chief_miner_role",
			"junior_miner")["standing"]) \
			!= "refused_role_not_vacant":
		fails += 1; lines.append("substitute occupied role")
	var injured: Dictionary = s.break_equivalence(
		"chief_miner", "injury")
	if str(injured["standing"]) != "equivalence_broken" \
			or not bool(injured["membership_retained"]) \
			or not bool(s.roles["chief_miner_role"]["vacant"]):
		fails += 1; lines.append("injury breaking %s"
			% str(injured))
	if str(s.substitute("chief_miner_role",
			"novice")["standing"]) \
			!= "refused_below_minimum_stays_vacant" \
			or not bool(s.roles["chief_miner_role"]["vacant"]):
		fails += 1; lines.append("below minimum accepted")
	var sub: Dictionary = s.substitute(
		"chief_miner_role", "junior_miner")
	if str(sub["standing"]) \
				!= "substituted_near_equivalent" \
			or bool(sub["inherited_skill"]) \
			or bool(sub["inherited_relationships"]) \
			or bool(sub["inherited_claims"]) \
			or bool(sub["substitute_is_original"]) \
			or (sub["losses"] as Array).size() < 3 \
			or int(s.citizens["junior_miner"]["skills"]["mining"]) != 9:
		fails += 1; lines.append("substitute loss %s" % str(sub))
	# Mood change breaks; duplicate breaking refused.
	var mood = M.new()
	mood.add_citizen("soldier", {"axe": 10}, [],
		[], [], "content", "s1", ["bur1"])
	mood.assign_role("squad_place_1", "squad_place",
		"soldier", "axe", 5)
	var mood_broken: Dictionary = mood.break_equivalence(
		"soldier", "mood_change")
	if str(mood_broken["standing"]) != "equivalence_broken" \
			or str(mood.equivalence("soldier", "soldier",
				"squad_place")["standing"]) != "broken":
		fails += 1; lines.append("mood breaking")
	if str(mood.break_equivalence("soldier",
			"mood_change")["standing"]) \
			!= "already_broken_no_duplicate":
		fails += 1; lines.append("breaking duplicate")
	# Death ends memberships and claims; landed erased.
	var d = M.new()
	d.add_citizen("baron", {"organizing": 10}, [],
		["spouse_b"], ["tomb_claim"], "content",
		"s1", ["bur1"], "baron", "elevated")
	d.add_citizen("heir", {"organizing": 10}, [],
		[], [], "content", "", [], "", "migrant")
	d.assign_role("baron_role", "noble_position",
		"baron", "organizing", 5, true)
	var death: Dictionary = d.break_equivalence(
		"baron", "death")
	if (death["ended_memberships"] as Array).size() != 3 \
			or (death["ended_claims"] as Array).size() != 1 \
			or (death["erased_roles"] as Array).size() != 1 \
			or str(d.citizens["baron"]["squad"]) != "" \
			or (d.citizens["baron"]["claims"] as Array).size() != 0:
		fails += 1; lines.append("death cleanup %s" % str(death))
	if str(d.substitute("baron_role", "heir",
			true)["standing"]) \
			!= "refused_position_erased":
		fails += 1; lines.append("landed noble replaced")
	if str(d.equivalence("baron", "heir",
			"population_count")["standing"]) != "broken":
		fails += 1; lines.append("dead counts as head")
	# Appointed noble substitute; unappointed refused.
	var n = M.new()
	n.add_citizen("old_manager", {"organizing": 12}, [],
		["spouse"], [], "content", "", [],
		"manager", "founder")
	n.add_citizen("new_manager", {"organizing": 8}, [],
		[], [], "content", "", [], "", "migrant")
	n.assign_role("manager_role", "noble_position",
		"old_manager", "organizing", 5, true)
	n.break_equivalence("old_manager", "departure")
	if str(n.substitute("manager_role",
			"new_manager")["standing"]) \
			!= "refused_noble_needs_appointment":
		fails += 1; lines.append("unappointed noble substitute")
	var appointed: Dictionary = n.substitute(
		"manager_role", "new_manager", true)
	if str(appointed["standing"]) \
				!= "substituted_near_equivalent" \
			or (appointed["losses"] as Array).is_empty():
		fails += 1; lines.append("appointed substitute %s"
			% str(appointed))
	# Arrival counts for headcount only, loss named.
	var arrival: Dictionary = n.arrival_counts_as_departed(
		"new_manager", "old_manager")
	if not bool(arrival["counts_as"]) \
			or bool(arrival["replacement_without_loss"]) \
			or (arrival["differing_fields"] as Array).is_empty():
		fails += 1; lines.append("arrival replacement %s"
			% str(arrival))
	# Boundaries preserve broken and held state.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = d.cross_boundary(
			"baron", boundary)
		if str(crossed["standing"]) \
					!= "equivalence_preserved" \
				or bool(crossed["alive"]) \
				or (crossed["broken_events"] as Array).size() != 1 \
				or bool(crossed["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(d.cross_boundary("baron", "nowhere")["standing"]) \
			!= "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves roles, losses and surfaced.
	var restored = M.new()
	restored.load_state(s.save_state())
	if str(restored.roles["chief_miner_role"]["holder"]) \
				!= "junior_miner" \
			or (restored.roles["chief_miner_role"]["losses"]
				as Array).size() \
				!= (s.roles["chief_miner_role"]["losses"]
					as Array).size() \
			or restored.surfaced.size() != s.surfaced.size():
		fails += 1; lines.append("save/load equivalence")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/citizen_equivalence.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("completely refuse") \
			or not src.contains("election at population 50"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.25 owner validates.
	var neighbour = load("res://scripts/citizen_provenance.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.25 validate")
	# Register: exactly 1 open row (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-49.23-17-26-equivalence") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-49.23-17-26-equivalence"))
	if fails == 0:
		print("Prompt 17.26 gate PASS PARTIAL fails=0 rows=24 possible=24 impossible=0 exact_labour=1 near_delta=6 headcount_fungible_only=1 substitute_loss_named=1 landed_erased=1 arrival_headcount_only=1")
	else:
		print("Prompt 17.26 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
