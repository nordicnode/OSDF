extends SceneTree
## Prompt 17.24 gate PARTIAL: citizen failure forms.
## 4 surfaces x 8 failure forms = 32 rows (29 possible,
## 3 impossible printed), failure points before, during
## and after, unmet-need degradation and recovery,
## interrupted arrival retry idempotence, death and
## departure cleanup with forward repair, membership
## degradation, and corruption detection. Interim
## behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_failure.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["failure_forms"]) != 8 \
			or int(c["failure_points"]) != 3 \
			or int(c["rows"]) != 32 \
			or int(c["possible_rows"]) != 29 \
			or int(c["impossible_rows"]) != 3 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6 \
			or int(c["breakdown_kinds"]) != 3 \
			or int(c["insanity_kinds"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FAILURE_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-47.23-17-24-failure"] \
					or str(r["template_cited"]) != "70.42" \
					or str(r["host_cited"]) != "17.23":
				fails += 1; lines.append("row " + surface)
	if bool(M.row("needs_mood", "atomicity_unit")["possible"]) \
			or bool(M.row("death_cleanup", "degraded_operation")["possible"]) \
			or bool(M.row("migration_arrival_departure",
				"degraded_operation")["possible"]) \
			or not M.row("nope", "partial_failure").is_empty():
		fails += 1; lines.append("impossible rows")
	# Genuine need descriptors at exact edges.
	if M.need_descriptor(400) != "unfettered" \
			or M.need_descriptor(300) != "unfettered" \
			or M.need_descriptor(299) != "level_headed" \
			or M.need_descriptor(100) != "untroubled" \
			or M.need_descriptor(99) != "not_distracted" \
			or M.need_descriptor(-999) != "not_distracted" \
			or M.need_descriptor(-1000) != "unfocused" \
			or M.need_descriptor(-10000) != "distracted" \
			or M.need_descriptor(-100000) != "badly_distracted":
		fails += 1; lines.append("need descriptors")
	# Unmet need degrades, surfaces chronic, recovers.
	var o = M.new()
	o.add_citizen("a")
	o.citizens["a"]["job"] = "mine"
	var mild: Dictionary = o.record_unmet_need(
		"a", "socialize", 50, 1000)
	if str(mild["descriptor"]) != "not_distracted" \
			or int(mild["focus_penalty_percent"]) != 0 \
			or bool(mild["chronic"]):
		fails += 1; lines.append("mild need %s" % str(mild))
	var chronic: Dictionary = o.record_unmet_need(
		"a", "socialize", -20000, 9000)
	if str(chronic["descriptor"]) != "distracted" \
			or int(chronic["focus_penalty_percent"]) != 30 \
			or not bool(chronic["surfaced"]) \
			or int(chronic["stress"]) != 1 \
			or o.surfaced.size() != 1:
		fails += 1; lines.append("chronic need %s" % str(chronic))
	var worst: Dictionary = o.record_unmet_need(
		"a", "pray", -150000, 20000)
	if int(worst["focus_penalty_percent"]) != 50 \
			or int(worst["stress"]) != 2:
		fails += 1; lines.append("focus penalty bound")
	var recovered: Dictionary = o.satisfy_need("a", "socialize")
	if int(recovered["value"]) != 400 \
			or int(recovered["stress_before"]) != 2 \
			or int(recovered["stress_after"]) != 1:
		fails += 1; lines.append("need recovery %s" % str(recovered))
	# Breakdown temporary, cancels job, no auto-restore.
	var breakdown: Dictionary = o.start_breakdown("a", "tantrum")
	if str(breakdown["job_cancelled"]) != "mine" \
			or not bool(breakdown["temporary"]):
		fails += 1; lines.append("breakdown %s" % str(breakdown))
	var ended: Dictionary = o.end_breakdown("a")
	if bool(ended["job_auto_restored"]) \
			or str(o.citizens["a"]["job"]) != "":
		fails += 1; lines.append("breakdown recovery")
	# Insanity permanent, no work, recovery refused.
	o.citizens["a"]["job"] = "haul"
	o.citizens["a"]["possessions"] = ["sock", "shoe"]
	var insane: Dictionary = o.start_insanity(
		"a", "stark_raving_mad")
	if not bool(insane["permanent"]) \
			or bool(insane["can_sleep_eat_drink_follow_orders_or_work"]) \
			or not bool(insane["possessions_dropped"]) \
			or str(insane["job_cancelled"]) != "haul":
		fails += 1; lines.append("insanity %s" % str(insane))
	if str(o.recover_insanity("a")["standing"]) \
			!= "refused_insanity_permanent":
		fails += 1; lines.append("insanity recovery not refused")
	# Interrupted arrival before/during, retry idempotent.
	var m = M.new()
	var before: Dictionary = m.arrive(
		"b", ["pick"], "s1", ["bur1"], "before")
	if str(before["standing"]) != "failed_before" \
			or (before["persisted"] as Array).size() != 0 \
			or (before["undone"] as Array).size() != 4 \
			or m.population() != 0 or m.citizens.has("b"):
		fails += 1; lines.append("arrival before %s" % str(before))
	var during: Dictionary = m.arrive(
		"b", ["pick"], "s1", ["bur1"], "during")
	if str(during["standing"]) != "failed_during" \
			or (during["persisted"] as Array).size() != 2 \
			or (during["undone"] as Array).size() != 2 \
			or m.population() != 0:
		fails += 1; lines.append("arrival during %s" % str(during))
	var arrived: Dictionary = m.arrive("b", ["pick"], "s1", ["bur1"])
	if str(arrived["standing"]) != "arrived" \
			or m.population() != 1 \
			or str(m.citizens["b"]["squad"]) != "s1":
		fails += 1; lines.append("arrival retry %s" % str(arrived))
	var again: Dictionary = m.arrive("b", ["pick"], "s1", ["bur1"])
	if str(again["standing"]) != "already_arrived_no_duplicate" \
			or m.population() != 1 or m.citizens.size() != 1:
		fails += 1; lines.append("arrival duplicate %s" % str(again))
	# Retry bound: 3 attempts then refused and surfaced.
	var bound = M.new()
	for i in 3:
		bound.arrive("x", [], "", [], "before")
	var refused: Dictionary = bound.arrive("x", [], "", [], "before")
	if str(refused["standing"]) != "refused_retry_bound" \
			or int(refused["attempts"]) != 4 \
			or bound.surfaced.size() != 1:
		fails += 1; lines.append("retry bound %s" % str(refused))
	# Death cleanup: partial dangles named, forward repair.
	var d = M.new()
	d.add_citizen("c")
	d.citizens["c"]["job"] = "forge"
	d.citizens["c"]["room"] = "bed1"
	d.citizens["c"]["squad"] = "s1"
	d.citizens["c"]["burrows"] = ["bur1", "bur2"]
	d.citizens["c"]["possessions"] = ["hammer"]
	d.citizens["c"]["spouse"] = "spouse1"
	var partial: Dictionary = d.cleanup_exit("c", "death", true)
	if str(partial["standing"]) != "partial_cleanup" \
			or (partial["dangling"] as Array).size() != 5 \
			or d.population() != 0 or d.surfaced.size() != 1:
		fails += 1; lines.append("partial cleanup %s" % str(partial))
	var cleaned: Dictionary = d.cleanup_exit("c", "death")
	if str(cleaned["standing"]) != "cleaned" \
			or str(cleaned["possessions_fate"]) != "inherited_by_spouse" \
			or not bool(cleaned["ghost_risk_without_burial_or_memorial"]) \
			or not bool(cleaned["invariant_no_live_owner_assigns_or_counts"]) \
			or d.population() != 0:
		fails += 1; lines.append("death cleanup %s" % str(cleaned))
	var reclean: Dictionary = d.cleanup_exit("c", "death")
	if str(reclean["standing"]) != "already_cleaned_no_duplicate":
		fails += 1; lines.append("cleanup retry duplicate")
	# Tomb retention and unowned fates, departure fate.
	var t = M.new()
	t.add_citizen("noble")
	t.citizens["noble"]["tomb_assigned"] = true
	t.citizens["noble"]["possessions"] = ["crown"]
	if str(t.cleanup_exit("noble", "death")["possessions_fate"]) \
			!= "retained_in_assigned_tomb":
		fails += 1; lines.append("tomb possessions fate")
	t.add_citizen("alone")
	t.citizens["alone"]["possessions"] = ["cup"]
	if str(t.cleanup_exit("alone", "death")["possessions_fate"]) \
			!= "became_unowned":
		fails += 1; lines.append("unowned possessions fate")
	t.add_citizen("leaver")
	t.citizens["leaver"]["job"] = "fish"
	t.citizens["leaver"]["room"] = "bed2"
	var departed: Dictionary = t.cleanup_exit("leaver", "departure")
	if str(departed["possessions_fate"]) \
			!= "carried_away_by_departed" \
			or bool(departed["ghost_risk_without_burial_or_memorial"]) \
			or not t.invariant_holds("leaver") \
			or t.population() != 0:
		fails += 1; lines.append("departure cleanup %s" % str(departed))
	# Membership failure degrades prior / unassigned / partial.
	var g = M.new()
	g.add_citizen("e")
	var unassigned: Dictionary = g.assign_membership(
		"e", "s1", [], "squad")
	if str(unassigned["degraded_to"]) != "unassigned" \
			or str(unassigned["squad"]) != "":
		fails += 1; lines.append("membership unassigned")
	g.assign_membership("e", "s1", ["bur1"])
	var prior: Dictionary = g.assign_membership(
		"e", "s2", ["bur1"], "squad")
	if str(prior["degraded_to"]) != "prior_membership_kept" \
			or str(prior["squad"]) != "s1":
		fails += 1; lines.append("membership prior kept")
	var partial_burrow: Dictionary = g.assign_membership(
		"e", "s1", ["bur1", "bur2", "bur3"], "partial_burrows")
	if str(partial_burrow["degraded_to"]) \
			!= "bounded_partial_membership" \
			or (partial_burrow["burrows"] as Array).size() != 1 \
			or (partial_burrow["refused_burrows"] as Array).size() != 2 \
			or g.surfaced.size() != 3:
		fails += 1; lines.append("membership partial burrows")
	# Corruption counted-absent / present-uncounted, repair.
	var k = M.new()
	k.add_citizen("present")
	k.add_citizen("ghost_count")
	k.citizens["ghost_count"]["present"] = false
	k.add_citizen("uncounted")
	k.citizens["uncounted"]["counted"] = false
	var corrupt: Dictionary = k.corruption_check()
	if int(corrupt["corrupt"]) != 2 \
			or (corrupt["counted_but_absent"] as Array).size() != 1 \
			or (corrupt["present_but_uncounted"] as Array).size() != 1 \
			or not bool(corrupt["surfaced"]):
		fails += 1; lines.append("corruption %s" % str(corrupt))
	var repaired: Dictionary = k.corruption_check(true)
	if not bool(repaired["repaired"]) or k.population() != 2:
		fails += 1; lines.append("corruption repair")
	if int(k.corruption_check()["corrupt"]) != 0:
		fails += 1; lines.append("corruption persists after repair")
	# Save/load preserves failure state, no recount.
	var restored = M.new()
	restored.load_state(d.save_state())
	if restored.population() != 0 \
			or not restored.invariant_holds("c") \
			or restored.surfaced.size() != d.surfaced.size():
		fails += 1; lines.append("save/load failure state")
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
		"res://scripts/citizen_failure.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("unable to sleep, eat, drink") \
			or not src.contains("refreshes its"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.23 owner still validates.
	var neighbour = load("res://scripts/citizen_aggregation.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.23 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-47.23-17-24-failure") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-47.23-17-24-failure"))
	if fails == 0:
		print("Prompt 17.24 gate PASS PARTIAL fails=0 rows=32 possible=29 impossible=3 need_refresh=400 focus_penalty_max=50 arrival_retry_idempotent=1 dangling_named=5 cleanup_invariant=1 corrupt_detected=2")
	else:
		print("Prompt 17.24 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
