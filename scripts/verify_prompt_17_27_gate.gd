extends SceneTree
## Prompt 17.27 gate PARTIAL: citizen selection forms.
## 4 surfaces x 6 selection forms = 24 rows (24
## possible, 0 impossible), 7 variants, 4 exclusion
## kinds, 4 invalidation triggers, 5 boundaries,
## pool/eligibility/ranking/tie-break/exclusion and
## sticky-versus-reselection, and persistence across
## save/load. Interim behind the 1 open verification
## row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_selection.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["selection_forms"]) != 6 \
			or int(c["variants"]) != 7 \
			or int(c["exclusion_kinds"]) != 4 \
			or int(c["invalidation_triggers"]) != 4 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 24 \
			or int(c["possible_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 7:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.SELECTION_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-50.23-17-27-selection"] \
					or str(r["template_cited"]) != "70.45" \
					or str(r["host_cited"]) != "17.26":
				fails += 1; lines.append("row " + surface)
	if not M.row("nope", "tie_breaking").is_empty():
		fails += 1; lines.append("bad row accepted")
	# Empty pool and no-eligible leave vacant, no invention.
	var o = M.new()
	var empty: Dictionary = o.select("manager",
		"noble_office_appointment", [], "organizing", 5)
	if str(empty["standing"]) != "empty_pool_vacant" \
			or not bool(empty["vacant"]) \
			or bool(empty["invented_appointee"]):
		fails += 1; lines.append("empty pool %s" % str(empty))
	o.add_candidate("child", 10, true, true,
		{"organizing": 15}, 5)
	o.add_candidate("insane", 30, false, true,
		{"organizing": 14}, 5)
	o.add_candidate("visitor", 30, true, false,
		{"organizing": 13}, 5)
	var none: Dictionary = o.select("manager",
		"noble_office_appointment",
		["child", "insane", "visitor"], "organizing", 5)
	if str(none["standing"]) != "no_eligible_vacant" \
			or (none["passed_over"] as Array).size() != 3:
		fails += 1; lines.append("no eligible %s" % str(none))
	# Filter order named: residency before age/sanity/skill.
	if str(o.eligibility("visitor", "organizing", 5)\
			["failed_filter"]) != "residency_status" \
			or str(o.eligibility("child", "organizing", 5)\
			["failed_filter"]) != "age" \
			or str(o.eligibility("insane", "organizing", 5)\
			["failed_filter"]) != "sanity":
		fails += 1; lines.append("filter order")
	# Clear winner, ineligible top-ranked passed over.
	var s = M.new()
	s.add_candidate("star_insane", 30, false, true,
		{"organizing": 15}, 9)
	s.add_candidate("clerk_a", 30, true, true,
		{"organizing": 9}, 3)
	s.add_candidate("clerk_b", 30, true, true,
		{"organizing": 7}, 8)
	var win: Dictionary = s.select("manager",
		"noble_office_appointment",
		["star_insane", "clerk_b", "clerk_a"],
		"organizing", 5)
	if str(win["holder"]) != "clerk_a" \
			or str(win["variant"]) != "ineligible_top_ranked" \
			or bool(win["outside_pool_selected"]) \
			or (win["passed_over"] as Array).size() != 1:
		fails += 1; lines.append("clear winner %s" % str(win))
	# Single distinct from empty; exact tie by list order.
	var t = M.new()
	t.add_candidate("only", 30, true, true, {"axe": 5}, 1)
	var single: Dictionary = t.select("squad_1",
		"squad_burrow_assignment", ["only"], "axe", 1)
	if str(single["variant"]) != "single" \
			or str(single["holder"]) != "only":
		fails += 1; lines.append("single %s" % str(single))
	t.add_candidate("tie_first", 30, true, true,
		{"axe": 10}, 4)
	t.add_candidate("tie_second", 30, true, true,
		{"axe": 10}, 4)
	var tie: Dictionary = t.select("squad_2",
		"squad_burrow_assignment",
		["tie_second", "tie_first"], "axe", 1)
	if str(tie["variant"]) != "exact_tie" \
			or not bool(tie["tied"]) \
			or str(tie["tie_break"]) != "list_order" \
			or str(tie["holder"]) != "tie_first":
		fails += 1; lines.append("tie %s" % str(tie))
	# Seniority breaks skill tie before list order.
	t.add_candidate("senior", 40, true, true,
		{"axe": 10}, 9)
	var senior: Dictionary = t.select("squad_3",
		"squad_burrow_assignment",
		["tie_first", "senior"], "axe", 1)
	if str(senior["holder"]) != "senior" \
			or bool(senior["tied"]):
		fails += 1; lines.append("seniority %s" % str(senior))
	# Exclusion kinds honoured, release, permanent refused.
	var x = M.new()
	x.add_candidate("claimed_one", 30, true, true,
		{"axe": 15}, 9, ["squad_a"])
	x.add_candidate("free_one", 30, true, true,
		{"axe": 6}, 1)
	x.exclude("claimed_one", "claimed", "squad_a")
	var excl: Dictionary = x.select("squad_b",
		"squad_burrow_assignment",
		["claimed_one", "free_one"], "axe", 1)
	if str(excl["holder"]) != "free_one" \
			or str((excl["passed_over"] as Array)[0]\
				["reason"]) != "exclusion":
		fails += 1; lines.append("claimed taken %s" % str(excl))
	if str(x.release_exclusion("claimed_one")\
			["standing"]) != "released":
		fails += 1; lines.append("release claimed")
	x.exclude("claimed_one", "permanent")
	if str(x.release_exclusion("claimed_one")\
			["standing"]) \
			!= "refused_permanent_exclusion":
		fails += 1; lines.append("permanent released")
	for kind in ["deferred", "reserved"]:
		var y = M.new()
		y.add_candidate("cand", 30, true, true,
			{"axe": 9}, 1)
		y.exclude("cand", kind, "holder_x")
		if bool(y.eligibility("cand", "axe", 1)\
				["eligible"]):
			fails += 1; lines.append(kind + " eligible")
	# Unknown unrankable, never resemblance.
	var u = M.new()
	u.add_candidate("mystery", 30, true, true,
		{"organizing": 15}, 9, [], [], false)
	if str(u.eligibility("mystery", "organizing", 5)\
			["standing"]) != "unknown_unrankable" \
			or str(u.eligibility("ghost", "organizing", 5)\
			["standing"]) != "unknown_unrankable":
		fails += 1; lines.append("unknown ranked")
	# Sticky retained; non-sticky reselected, churn named.
	var r = M.new()
	r.add_candidate("holder_a", 30, true, true,
		{"organizing": 8}, 2)
	r.add_candidate("better_b", 30, true, true,
		{"organizing": 12}, 1)
	r.select("sticky_role", "noble_office_appointment",
		["holder_a"], "organizing", 5, 18, true)
	var sticky: Dictionary = r.better_candidate(
		"sticky_role", "better_b")
	if str(sticky["standing"]) != "sticky_retained" \
			or str(sticky["holder"]) != "holder_a" \
			or int(sticky["churn"]) != 0:
		fails += 1; lines.append("sticky churned %s" % str(sticky))
	r.select("open_role", "noble_office_appointment",
		["holder_a"], "organizing", 5, 18, false)
	var resel: Dictionary = r.better_candidate(
		"open_role", "better_b")
	if str(resel["standing"]) != "reselected" \
			or str(resel["holder"]) != "better_b" \
			or str(resel["previous"]) != "holder_a" \
			or int(resel["churn"]) != 1:
		fails += 1; lines.append("reselection %s" % str(resel))
	# Invalidation: death/departure/incapacity vacate.
	for trigger in ["death", "departure", "incapacity"]:
		var v = M.new()
		v.add_candidate("holder", 30, true, true,
			{"axe": 9}, 1)
		v.select("role_x", "squad_burrow_assignment",
			["holder"], "axe", 1)
		var inv: Dictionary = v.invalidate(
			"role_x", trigger)
		if str(inv["standing"]) != "invalidated_vacant" \
				or not bool(inv["vacant"]) \
				or str(inv["previous"]) != "holder":
			fails += 1; lines.append("invalidate " + trigger)
	var mig: Dictionary = r.invalidate(
		"sticky_role", "new_migrant")
	if str(mig["standing"]) != "sticky_retained":
		fails += 1; lines.append("migrant churned sticky")
	# Mayor: below 50 none invented; at 50 highest social.
	var m = M.new()
	m.add_candidate("social_low", 30, true, true,
		{"social": 4}, 9)
	m.add_candidate("social_high", 30, true, true,
		{"social": 11}, 1)
	var below: Dictionary = m.elect_mayor(
		["social_low", "social_high"], 49)
	if str(below["standing"]) != "below_trigger_no_mayor" \
			or str(below["holder"]) != "":
		fails += 1; lines.append("mayor below 50")
	var mayor: Dictionary = m.elect_mayor(
		["social_low", "social_high"], 50)
	if str(mayor["holder"]) != "social_high" \
			or int(mayor["trigger"]) != 50:
		fails += 1; lines.append("mayor election %s" % str(mayor))
	# Pet adoption: preference, cage, cat, war, stray.
	var p = M.new()
	p.add_candidate("dog_lover", 30, true, true,
		{}, 1, [], ["dog"])
	p.add_candidate("plain", 30, true, true, {}, 1)
	if not bool(p.adopt_pet("dog_lover",
			{"species": "dog", "available": false})\
			["despite_unavailable"]):
		fails += 1; lines.append("preference adoption")
	if bool(p.adopt_pet("plain",
			{"species": "dog", "available": false})\
			["adopted"]):
		fails += 1; lines.append("unavailable adopted")
	if bool(p.adopt_pet("dog_lover",
			{"species": "dog", "available": true,
			"caged": true})["adopted"]):
		fails += 1; lines.append("caged adopted")
	if str(p.adopt_pet("plain",
			{"species": "cat", "available": false})\
			["standing"]) != "cat_assigns_itself":
		fails += 1; lines.append("cat assignment")
	var war: Dictionary = p.adopt_pet("plain",
		{"species": "dog", "available": true,
		"trained_hunting_war": true,
		"assignee": "dog_lover"})
	if bool(war["adopted"]) \
			or str(war["owner"]) != "dog_lover":
		fails += 1; lines.append("war assignee %s" % str(war))
	var stray: Dictionary = p.pet_owner_died(
		{"species": "dog", "name": "Rex"})
	if not bool(stray["name_kept"]) \
			or not bool(stray["available"]) \
			or str(stray["owner"]) != "":
		fails += 1; lines.append("owner death stray")
	# Boundaries preserve holder and variant.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = s.cross_boundary(
			"manager", boundary)
		if str(crossed["standing"]) \
				!= "selection_preserved" \
				or str(crossed["holder"]) != "clerk_a" \
				or bool(crossed\
					["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(s.cross_boundary("manager", "nowhere")\
			["standing"]) != "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves selections, exclusions, surfaced.
	var restored = M.new()
	restored.load_state(x.save_state())
	if str(restored.selections["squad_b"]["holder"]) \
			!= "free_one" \
			or not restored.exclusions.has("claimed_one") \
			or restored.surfaced.size() != x.surfaced.size():
		fails += 1; lines.append("save/load selection")
	var legs: Array = M.fixture_legs()
	if legs.size() != 7:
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
		"res://scripts/citizen_selection.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("highest social") \
			or not src.contains("never adopted out of a cage"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.26 owner validates.
	var neighbour = load("res://scripts/citizen_equivalence.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.26 validate")
	# Register: exactly 1 open row (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-50.23-17-27-selection") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-50.23-17-27-selection"))
	if fails == 0:
		print("Prompt 17.27 gate PASS PARTIAL fails=0 rows=24 possible=24 impossible=0 empty_vacant=1 tie_list_order=1 ineligible_top_passed=1 claimed_honoured=1 sticky_and_reselection=1 mayor50_social=1 pet_preference=1")
	else:
		print("Prompt 17.27 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
