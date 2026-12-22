extends SceneTree
## Prompt 18.23 gate PARTIAL: job absence forms.
## 5 absence sites crossed with 5 forms gives 25
## rows, 20 impossible printed and 5 rowed, with
## the full Prompt 70.38 tuple cited and host
## Prompt 18.22 cited, never restated. Genuine
## anchors: jobs need their labor enabled and
## dwarves refuse unassigned labors, unworked
## jobs show Inactive distinct from Suspended,
## a workshop job cancels with a needs
## announcement when no appropriate item is
## available, cancellations carry a stated
## reason, dismantling the wagon cancels a
## hauler job as misplaced while the item
## remains, manager quantity 0 is a perpetual
## order never 1, and designations mark tiles
## in a rectangle. Engine legs wait, cancel,
## perpetuate and create no job as rowed, with
## substitution, zero rewrite, auto-clear after
## cancellation, known-empty versus unknown and
## reload supplying inputs as negative controls.
## Absence rulings are interim behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_absence_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["sites"]) != 5 \
			or int(c["forms"]) != 5 \
			or int(c["template_forms"]) != 7 \
			or int(c["rows"]) != 25 \
			or int(c["impossible_rows"]) != 20 \
			or int(c["rowed_rows"]) != 5 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5 \
			or str(c["host_owner"]) != "18.22" \
			or str(c["template_owner"]) != "70.38" \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var sites := ["worker", "material", "target",
		"order_quantity", "designation_set"]
	var forms := ["none_eligible", "zero_stock",
		"missing_target", "explicit_zero", "empty_set"]
	for s in sites:
		for f in forms:
			var r: Dictionary = M.row(s, f)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-43.24-18-23-absence"] \
					or str(r["host_cited"]) != "18.22" \
					or str(r["template_cited"]) != "70.38" \
					or r["neighbours_cited"] != ["18.2", "18.20", "18.21"] \
					or r["registers_cited"] != ["140.23", "444.20"]:
				fails += 1
				lines.append("row " + s + "/" + f)
	if str(M.row("worker", "none_eligible")["verdict"]) \
			!= "rowed" \
			or str(M.row("worker", "zero_stock")["verdict"]) \
			!= "impossible" \
			or str(M.row("material", "zero_stock")["job_fate"]) \
			!= "cancel_with_text" \
			or str(M.row("target", "missing_target")["job_fate"]) \
			!= "cancel_target_missing":
		fails += 1; lines.append("row verdicts")
	if not M.row("unknown", "none_eligible").is_empty() \
			or not M.row("worker", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 4:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" \
				or not bool(h["interim"]):
			fails += 1
			lines.append("hazard " + str(h["hazard"]))
	var o = M.new()
	# No worker: waits inactive, distinct from
	# suspended and cancelled, auto-clears only
	# when an eligible worker arrives.
	var w: Dictionary = o.register_absence("w-1",
		"worker", "none_eligible")
	if str(w["standing"]) != "wait_inactive" \
			or str(w["text"]) != "No worker eligible":
		fails += 1; lines.append("worker wait %s" % str(w))
	if str(o.supply_input("w-1", "material")["standing"]) \
			!= "refused_no_auto_clear":
		fails += 1; lines.append("worker wrong input")
	if str(o.attempt_substitution("w-1",
			"ineligible dwarf", "named")["standing"]) \
			!= "refused_substitution":
		fails += 1; lines.append("worker substitution")
	if str(o.supply_input("w-1", "worker")["standing"]) \
			!= "active":
		fails += 1; lines.append("worker auto-clear")
	# No material: workshop job cancels with text
	# and never auto-clears; manager order waits
	# and re-tasks. Substitution needs a named
	# source.
	var m1: Dictionary = o.register_absence("m-1",
		"material", "zero_stock", "workshop")
	if str(m1["standing"]) != "cancelled" \
			or not str(m1["text"]).contains("needs material"):
		fails += 1; lines.append("material cancel %s" % str(m1))
	if str(o.supply_input("m-1", "material")["standing"]) \
			!= "refused_cancelled":
		fails += 1; lines.append("cancelled auto-clear")
	if str(o.attempt_substitution("m-1",
			"other stone")["standing"]) \
			!= "refused_unnamed_source":
		fails += 1; lines.append("unnamed substitute")
	var sub: Dictionary = o.attempt_substitution("m-1",
		"other stone", "rowed workshop profile")
	if str(sub["standing"]) != "substituted_named_source" \
			or str(sub["source"]) != "rowed workshop profile":
		fails += 1; lines.append("named substitute")
	var m2: Dictionary = o.register_absence("m-2",
		"material", "zero_stock", "manager_order")
	if str(m2["standing"]) != "waiting_for_material" \
			or str(o.supply_input("m-2",
				"material")["standing"]) != "active":
		fails += 1; lines.append("manager material wait")
	# Missing target: cancels, never substitutes
	# another tile or item, never revives.
	var t: Dictionary = o.register_absence("t-1",
		"target", "missing_target")
	if str(t["standing"]) != "cancelled" \
			or str(t["text"]) \
			!= "Cancels job: target not found":
		fails += 1; lines.append("target cancel %s" % str(t))
	if str(o.attempt_substitution("t-1",
			"next tile", "named")["standing"]) \
			!= "refused_substitution" \
			or str(o.supply_input("t-1",
				"target")["standing"]) \
			!= "refused_cancelled":
		fails += 1; lines.append("target substitution/revive")
	# Explicit zero: manager zero is perpetual,
	# plain zero is a no-op, neither becomes 1,
	# and a non-zero quantity is refused here.
	var q1: Dictionary = o.register_absence("q-1",
		"order_quantity", "explicit_zero",
		"manager_order", 0)
	var q2: Dictionary = o.register_absence("q-2",
		"order_quantity", "explicit_zero",
		"workshop", 0)
	if str(q1["standing"]) != "perpetual_order" \
			or int(q1["quantity"]) != 0 \
			or str(q2["standing"]) != "no_op_zero" \
			or int(q2["quantity"]) != 0:
		fails += 1; lines.append("zero quantity fates")
	if str(o.rewrite_quantity("q-1", 1)["standing"]) \
			!= "refused_zero_rewrite" \
			or int(o.read_absence("q-1")["quantity"]) != 0:
		fails += 1; lines.append("zero rewrite to 1")
	if str(o.register_absence("q-3", "order_quantity",
			"explicit_zero", "manager_order",
			5)["standing"]) != "refused_not_zero":
		fails += 1; lines.append("non-zero as zero")
	# Zero tiles: no job created, explicit 0,
	# never a cancelled job or empty jobs list.
	var d: Dictionary = o.register_absence("d-1",
		"designation_set", "empty_set")
	if str(d["standing"]) != "no_job_created" \
			or str(d["text"]) != "No tiles matching: 0":
		fails += 1; lines.append("zero tiles %s" % str(d))
	if str(o.attempt_substitution("d-1",
			"neighbour tile", "named")["standing"]) \
			!= "refused_substitution":
		fails += 1; lines.append("tile substitution")
	# Impossible cross rows and duplicates refused.
	if str(o.register_absence("x-1", "worker",
			"zero_stock")["standing"]) \
			!= "refused_impossible_row" \
			or str(o.register_absence("w-1", "worker",
			"none_eligible")["standing"]) != "refused":
		fails += 1; lines.append("impossible/duplicate")
	# Known-empty, zero, unset/default and unknown
	# display distinctly; a default names source.
	if M.quantity_display("explicit_zero") != "0" \
			or M.quantity_display("known_empty") != "none: 0" \
			or M.quantity_display("unknown_not_yet_known") \
			!= "quantity unknown" \
			or M.quantity_display("unset_default", 3,
				"workshop profile") \
			!= "default 3 (source: workshop profile)" \
			or M.quantity_display("unset_default", 3) \
			!= "default refused: no source named":
		fails += 1; lines.append("quantity displays")
	# Fate classification never collapses absence
	# with player suspension/cancellation or an
	# empty jobs list.
	var classes := {}
	for state in ["wait_inactive", "cancelled",
			"player_suspended", "player_cancelled",
			"empty_jobs_list", "no_job_created",
			"perpetual_order"]:
		classes[M.classify(state)] = true
	if classes.size() != 7 \
			or M.classify("empty_jobs_list") != "No jobs: 0":
		fails += 1; lines.append("classify collapse")
	# Empty jobs list: explicit none with 0, on a
	# fresh owner; live owner lists its live jobs.
	var fresh = M.new()
	var empty: Dictionary = fresh.jobs_list_display()
	if str(empty["text"]) != "No jobs" \
			or int(empty["count"]) != 0:
		fails += 1; lines.append("empty jobs list")
	if int(o.jobs_list_display()["count"]) < 1:
		fails += 1; lines.append("live jobs list")
	# Correction by supersession.
	var corr: Dictionary = o.correct_absence("t-1",
		"Cancels job: item lost or misplaced")
	if str(corr["standing"]) != "corrected" \
			or int(corr["version"]) != 2 \
			or str(corr["supersedes"]) != "t-1-v1":
		fails += 1; lines.append("correction %s" % str(corr))
	# Save and reload supply nothing absent: the
	# perpetual zero stays 0, cancellations stay
	# cancelled, waiting stays waiting.
	o.register_absence("w-2", "worker", "none_eligible")
	var restored = M.new()
	restored.load_state(o.save_state())
	if int(restored.read_absence("q-1")["quantity"]) != 0 \
			or str(restored.read_absence("q-1")["standing"]) \
			!= "perpetual_order" \
			or str(restored.read_absence("t-1")["standing"]) \
			!= "cancelled" \
			or str(restored.read_absence("w-2")["standing"]) \
			!= "wait_inactive" \
			or str(restored.read_absence("d-1")["standing"]) \
			!= "no_job_created" \
			or int(restored.read_absence("t-1")["version"]) != 2:
		fails += 1; lines.append("save reload absence")
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/job_absence_forms.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-43.24-18-23-absence"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 18.22 host attribution
	# and 18.21 lifecycle. Host cited by owner id.
	if not load("res://scripts/job_outcome_attribution.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.22 validate")
	if not load("res://scripts/job_lifecycle_transitions.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.21 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-43.24-18-23-absence") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-43.24-18-23-absence"))
	if fails == 0:
		print("Prompt 18.23 gate PASS PARTIAL fails=0 sites=5 forms=5 rows=25 impossible=20 rowed=5 hazards=4")
	else:
		print("Prompt 18.23 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
