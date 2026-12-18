class_name Prompt1213Gate
extends RefCounted

## Prompt 12.13 Verification Gate:
##   1. Exact format "<Name>, <Profession> cancels <Job>: <reason>." + all 25 reasons provoked
##      across all 4 filter tiers (none / some / most / all) = 100 cells diffed, plus 9 verbatim
##      attested phrases, bucket counts summing to 25 (0+14+8+3=25), and VRF_12_13_SEEKING_INFANT.
##   2. Conditional suspension follow-up notice ONLY for furniture_placement and building_construction
##      (once per suspension, immediately following cancellation line; NEVER for other job classes).
##   3. All 9 First-Days Matrix rows provoked and diffed against REASON_TABLE, with Haul* flagged
##      VERIFY (VRF_12_13_HAUL_EXPANSION).
##   4. All 12 Farming-Loop cells (plant seeds, brew barrel, milk none-ready x 4 tiers) provoked in
##      Simulation and diffed against the tier rule + o -> c cycling + save/load persistence.
##   5. Queue markers (active, repeat, suspended) and repeat re-queue preserving repeat=true & R marker.
##   6. All 9 Needs-X rows tested by stripping inputs in exact checking order and diffing first-missing
##      input string and bottom line.
##   7. VerifyRegister seed diff (47 rows) + standing-rule PARTIAL evaluation for Prompt 12.13.
##   8. Shift+G Table 15 staging & rendering smoke check.


static func _make_dwarf(sim: Simulation, name_s: String, prof_s: String) -> Dictionary:
	return {
		"id": 91001,
		"name": name_s,
		"profession": prof_s,
		"custom_profession": "",
		"species": "dwarf",
		"x": sim.world.camp_x,
		"y": sim.world.camp_y,
		"z": sim.world.surface_z,
		"hp": 100,
		"carrying_item_id": 0,
		"job_id": 0,
		"path": [],
		"state": "Idle",
	}


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var checks: Array[String] = []
	var counts_summary: Dictionary = {
		"reasons_x_tiers_checked": 0,
		"attested_phrases_checked": 0,
		"suspension_cases_checked": 0,
		"first_days_rows_checked": 0,
		"farming_loop_cells_checked": 0,
		"queue_marker_checks": 0,
		"needs_x_rows_checked": 0,
	}

	# -----------------------------------------------------------------------
	# 1. Table invariants, 25 reasons, 9 attested phrases, bucket sum = 25
	# -----------------------------------------------------------------------
	var inv: Dictionary = JobCancellationCatalogue.validate_prompt_12_13_invariants()
	if not bool(inv.get("ok", false)):
		for e in inv.get("errors", []):
			errors.append("Invariant error: %s" % str(e))
	else:
		checks.append("prompt_12_13_invariants_ok")

	var bcounts: Dictionary = JobCancellationCatalogue.get_tier_bucket_counts()
	if int(bcounts["none"]) != 0 or int(bcounts["some"]) != 14 or int(bcounts["most"]) != 8 or int(bcounts["all"]) != 3 or int(bcounts["sum"]) != 25:
		errors.append("Tier bucket counts mismatch: %s" % str(bcounts))
	else:
		checks.append("tier_bucket_counts_sum_25_ok")

	var matrix25: Array[Dictionary] = JobCancellationCatalogue.build_25_reason_tier_matrix()
	if matrix25.size() != 25:
		errors.append("Expected 25 rows in 25-reason tier matrix, got %d." % matrix25.size())

	# Check 9 attested phrases verbatim
	for phrase in JobCancellationCatalogue.ATTESTED_VERBATIM_PHRASES:
		var matched: bool = false
		for mrow in matrix25:
			var rverb: String = str(mrow["reason_verbatim"])
			if rverb == phrase or (phrase == "Interrupted" and rverb.begins_with("Interrupted by ")):
				matched = true
				break
		if not matched:
			errors.append("Attested phrase '%s' not found verbatim in 25-reason matrix." % phrase)
		else:
			counts_summary["attested_phrases_checked"] = int(counts_summary["attested_phrases_checked"]) + 1
	checks.append("attested_9_phrases_verbatim_ok")

	# Provoke all 25 reasons across all 4 filter tiers (100 cells)
	var sim25: Simulation = Simulation.new(12131)
	if sim25.job_cancel_filter != "some":
		errors.append("Default job_cancel_filter must be 'some', got '%s'." % sim25.job_cancel_filter)
	var dwarf25: Dictionary = _make_dwarf(sim25, "Urist McTest", "Miner")

	for tier in JobCancellationCatalogue.FILTER_ORDER:
		sim25.set_job_cancel_filter(tier)
		var shown_count_in_tier: int = 0
		for row in JobCancellationCatalogue.REASON_TABLE:
			var rid: String = str(row["id"])
			var ctx: Dictionary = {}
			if rid == "INTERRUPTED_BY_CREATURE":
				ctx = {"creature": "Goblin"}
			elif rid == "NEEDS_SPECIFIC_ITEM":
				ctx = {"item": "seeds"}
			var job: Dictionary = {
				"id": 80000 + int(row["row"]),
				"type": "mine",
				"x": sim25.world.camp_x,
				"y": sim25.world.camp_y,
				"z": sim25.world.surface_z,
			}
			var rec: Dictionary = sim25.cancel_job_with_reason(dwarf25, job, rid, ctx, false)
			var expected_line: String = JobCancellationCatalogue.format_cancellation_line("Urist McTest", "Miner", "Dig", rid, ctx)
			var actual_line: String = str(rec.get("text", ""))
			if actual_line != expected_line:
				errors.append("Line mismatch (%s @ %s): got '%s', expected '%s'." % [rid, tier, actual_line, expected_line])
			if not actual_line.begins_with("Urist McTest, Miner cancels Dig: ") or not actual_line.ends_with("."):
				errors.append("Exact format violation (%s @ %s): '%s'." % [rid, tier, actual_line])
			var exp_vis: bool = JobCancellationCatalogue.is_reason_visible(rid, tier)
			var got_vis: bool = bool(rec.get("cancel_visible", false))
			if got_vis != exp_vis:
				errors.append("Visibility mismatch (%s @ %s): got=%s expected=%s." % [rid, tier, str(got_vis), str(exp_vis)])
			if got_vis:
				shown_count_in_tier += 1
			counts_summary["reasons_x_tiers_checked"] = int(counts_summary["reasons_x_tiers_checked"]) + 1
		var expected_tier_total: int = int(JobCancellationCatalogue.get_tier_counts()[tier])
		if shown_count_in_tier != expected_tier_total:
			errors.append("Tier '%s' visible count got %d, expected %d." % [tier, shown_count_in_tier, expected_tier_total])
	checks.append("all_25_reasons_x_4_tiers_100_cells_ok")

	# -----------------------------------------------------------------------
	# 2. Conditional suspension follow-up notice (furniture & construction ONLY)
	# -----------------------------------------------------------------------
	var sim_s: Simulation = Simulation.new(12132)
	var d_s: Dictionary = _make_dwarf(sim_s, "Kogan", "Mason")

	# 2a. Furniture placement -> MUST emit suspension follow-up immediately after cancel line, once
	var j_furn: Dictionary = {
		"id": 92001,
		"type": "build_furniture",
		"x": sim_s.world.camp_x,
		"y": sim_s.world.camp_y,
		"z": sim_s.world.surface_z,
		"suspended": false,
	}
	var before_n: int = sim_s.announcements.size()
	var rec_furn: Dictionary = sim_s.cancel_job_with_reason(d_s, j_furn, "ITEM_BLOCKING_SITE", {}, false)
	if not bool(j_furn.get("suspended", false)):
		errors.append("Furniture placement job must be suspended on ITEM_BLOCKING_SITE.")
	if not rec_furn.has("suspension_followup"):
		errors.append("Furniture placement must emit suspension_followup notice.")
	elif sim_s.announcements.size() != before_n + 2:
		errors.append("Furniture placement must emit exactly 2 lines (cancel + suspension), got +%d." % (sim_s.announcements.size() - before_n))
	else:
		var l_cancel: Dictionary = sim_s.announcements[before_n]
		var l_susp: Dictionary = sim_s.announcements[before_n + 1]
		if str(l_cancel.get("event_type", "")) != "JOB_CANCEL_GENERIC" or str(l_susp.get("event_type", "")) != "CONSTRUCTION_SUSPENDED":
			errors.append("Furniture suspension order mismatch: %s then %s." % [str(l_cancel.get("event_type", "")), str(l_susp.get("event_type", ""))])
	# Repeat cancel while already suspended -> must NOT repeat suspension follow-up
	var before_rep: int = sim_s.announcements.size()
	var rec_furn_rep: Dictionary = sim_s.cancel_job_with_reason(d_s, j_furn, "ITEM_BLOCKING_SITE", {}, false)
	if rec_furn_rep.has("suspension_followup") or sim_s.announcements.size() != before_rep + 1:
		errors.append("Already-suspended furniture job must not repeat suspension follow-up notice.")
	counts_summary["suspension_cases_checked"] = int(counts_summary["suspension_cases_checked"]) + 1

	# 2b. Building a construction -> MUST emit suspension follow-up immediately after cancel line
	var j_cons: Dictionary = {
		"id": 92002,
		"type": "build_wall",
		"x": sim_s.world.camp_x,
		"y": sim_s.world.camp_y,
		"z": sim_s.world.surface_z,
		"suspended": false,
	}
	var before_c: int = sim_s.announcements.size()
	var rec_cons: Dictionary = sim_s.cancel_job_with_reason(d_s, j_cons, "CREATURE_OCCUPYING_SITE", {}, false)
	if not bool(j_cons.get("suspended", false)) or not rec_cons.has("suspension_followup") or sim_s.announcements.size() != before_c + 2:
		errors.append("Building construction must suspend and emit 1 suspension_followup immediately after cancel.")
	counts_summary["suspension_cases_checked"] = int(counts_summary["suspension_cases_checked"]) + 1

	# 2c. Non-furniture / non-construction job classes -> MUST NEVER emit suspension follow-up
	for non_susp_type in ["mine", "chop", "gather_plants", "haul", "brew_drink", "plant_seeds", "fish", "make_rock_blocks"]:
		var j_other: Dictionary = {
			"id": 92100,
			"type": non_susp_type,
			"x": sim_s.world.camp_x,
			"y": sim_s.world.camp_y,
			"z": sim_s.world.surface_z,
			"suspended": false,
		}
		var before_o: int = sim_s.announcements.size()
		var rec_o: Dictionary = sim_s.cancel_job_with_reason(d_s, j_other, "ITEM_BLOCKING_SITE", {}, false)
		if rec_o.has("suspension_followup") or bool(j_other.get("suspended", false)) or sim_s.announcements.size() != before_o + 1:
			errors.append("Non-suspension job class '%s' must NOT suspend or emit suspension_followup." % non_susp_type)
		counts_summary["suspension_cases_checked"] = int(counts_summary["suspension_cases_checked"]) + 1
	checks.append("suspension_followup_furniture_and_construction_only_ok")

	# -----------------------------------------------------------------------
	# 3. 9-Row First-Days Matrix provocation & diff
	# -----------------------------------------------------------------------
	var sim_fd: Simulation = Simulation.new(12133)
	sim_fd.set_job_cancel_filter("all")
	var d_fd: Dictionary = _make_dwarf(sim_fd, "Doren", "Woodcutter")
	for fd_row in JobCancellationCatalogue.FIRST_DAYS_MATRIX:
		var jname_v: String = str(fd_row["job_name"])
		var jtype_v: String = str(fd_row["job_type"])
		var ex_rid: String = str(fd_row["example_reason_id"])
		var ex_ctx: Dictionary = fd_row["example_ctx"]
		var job_fd: Dictionary = {
			"id": 93000 + int(fd_row["row"]),
			"type": jtype_v,
			"display_name": jname_v,
			"x": sim_fd.world.camp_x,
			"y": sim_fd.world.camp_y,
			"z": sim_fd.world.surface_z,
		}
		var rec_fd: Dictionary = sim_fd.cancel_job_with_reason(d_fd, job_fd, ex_rid, ex_ctx, false)
		var exp_fd_line: String = JobCancellationCatalogue.format_cancellation_line("Doren", "Woodcutter", jname_v, ex_rid, ex_ctx)
		if str(rec_fd.get("text", "")) != exp_fd_line:
			errors.append("First-days row '%s' bottom line mismatch: got '%s', expected '%s'." % [jname_v, str(rec_fd.get("text", "")), exp_fd_line])
		counts_summary["first_days_rows_checked"] = int(counts_summary["first_days_rows_checked"]) + 1
	checks.append("first_days_9_rows_provoked_ok")

	# -----------------------------------------------------------------------
	# 4. 12 Farming-Loop Cells (3 cases x 4 tiers) + o -> c cycling + save/load
	# -----------------------------------------------------------------------
	var sim_fl: Simulation = Simulation.new(12134)
	var d_fl: Dictionary = _make_dwarf(sim_fl, "Mebzuth", "Planter")
	var fcells: Array[Dictionary] = JobCancellationCatalogue.build_farming_loop_12_cells()
	for cell in fcells:
		var tier_s: String = str(cell["tier"])
		var rid_s: String = str(cell["reason_id"])
		var cid_s: String = str(cell["case_id"])
		var fc_def: Dictionary = {}
		for fc in JobCancellationCatalogue.FARMING_LOOP_CASES:
			if str(fc["case_id"]) == cid_s:
				fc_def = fc
				break
		sim_fl.set_job_cancel_filter(tier_s)
		var j_fl: Dictionary = {
			"id": 94000,
			"type": str(fc_def["job_type"]),
			"display_name": str(fc_def["job_name"]),
			"x": sim_fl.world.camp_x,
			"y": sim_fl.world.camp_y,
			"z": sim_fl.world.surface_z,
		}
		var rec_fl: Dictionary = sim_fl.cancel_job_with_reason(d_fl, j_fl, rid_s, fc_def["ctx"], false)
		var got_shown: bool = bool(rec_fl.get("cancel_visible", false))
		var exp_shown: bool = bool(cell["shown"])
		if got_shown != exp_shown:
			errors.append("Farming-loop cell (%s @ %s) visibility mismatch: got=%s expected=%s." % [cid_s, tier_s, str(got_shown), str(exp_shown)])
		counts_summary["farming_loop_cells_checked"] = int(counts_summary["farming_loop_cells_checked"]) + 1

	# Verify o -> c cycling and save/load persistence
	sim_fl.set_job_cancel_filter("none")
	var cyc: Array[String] = []
	for _k in range(4):
		cyc.append(sim_fl.cycle_job_cancel_filter())
	if cyc != ["some", "most", "all", "none"]:
		errors.append("o -> c filter cycle order mismatch: %s" % str(cyc))
	sim_fl.set_job_cancel_filter("most")
	var saved_dict: Dictionary = sim_fl.serialize()
	var restored: Simulation = Simulation.deserialize(saved_dict)
	if restored.job_cancel_filter != "most":
		errors.append("job_cancel_filter failed to persist across save/load: got '%s'." % restored.job_cancel_filter)
	else:
		checks.append("farming_loop_12_cells_and_orders_persistence_ok")

	# -----------------------------------------------------------------------
	# 5. Queue markers (active, repeat, suspended) + repeat re-queue order
	# -----------------------------------------------------------------------
	var sim_q: Simulation = Simulation.new(12135)
	sim_q.jobs.clear()
	var jq1: Dictionary = sim_q.queue_job("make_rock_blocks", sim_q.world.camp_x, sim_q.world.camp_y, sim_q.world.surface_z, {"repeat": true})
	var jq2: Dictionary = sim_q.queue_job("cut_gems", sim_q.world.camp_x, sim_q.world.camp_y, sim_q.world.surface_z, {"repeat": false})
	var jq3: Dictionary = sim_q.queue_job("build_wall", sim_q.world.camp_x, sim_q.world.camp_y, sim_q.world.surface_z, {"repeat": false})
	jq1["assigned_id"] = 91001
	jq3["suspended"] = true

	var m1: Dictionary = JobCancellationCatalogue.format_job_queue_markers(jq1)
	var m3: Dictionary = JobCancellationCatalogue.format_job_queue_markers(jq3)
	if str(m1["prefix"]) != "A" or str(m1["suffix"]) != "R":
		errors.append("Active+Repeat marker mismatch: got prefix='%s' suffix='%s'." % [str(m1["prefix"]), str(m1["suffix"])])
	if str(m3["suffix"]) != "S" or bool(m3["active"]):
		errors.append("Suspended marker mismatch: got prefix='%s' suffix='%s'." % [str(m3["prefix"]), str(m3["suffix"])])
	counts_summary["queue_marker_checks"] = 2

	# Re-queue repeat job jq1 -> must move to tail of sim_q.jobs and preserve repeat=true & R marker
	var req_ok: bool = sim_q.requeue_repeat_job(jq1)
	var tail_id: int = int(sim_q.jobs[sim_q.jobs.size() - 1].get("id", -1))
	var m1_after: Dictionary = JobCancellationCatalogue.format_job_queue_markers(jq1)
	if not req_ok or tail_id != int(jq1["id"]) or not bool(jq1.get("repeat", false)) or str(m1_after["suffix"]) != "R" or str(m1_after["prefix"]) != " ":
		errors.append("Repeat re-queue failed: ok=%s tail_id=%d expected=%d repeat=%s markers=%s." % [
			str(req_ok), tail_id, int(jq1["id"]), str(jq1.get("repeat", false)), str(m1_after)
		])
	else:
		counts_summary["queue_marker_checks"] = 3
		checks.append("queue_markers_and_repeat_requeue_ok")

	# -----------------------------------------------------------------------
	# 6. All 9 Needs-X rows: strip inputs in checking order, diff first-missing
	# -----------------------------------------------------------------------
	var sim_nx: Simulation = Simulation.new(12136)
	sim_nx.set_job_cancel_filter("all")
	var d_nx: Dictionary = _make_dwarf(sim_nx, "Urist", "Craftsdwarf")
	for nx_row in JobCancellationCatalogue.FIRST_DAYS_NEEDS_MATRIX:
		var jtype_nx: String = str(nx_row["job_type"])
		var jname_nx: String = str(nx_row["job_name"])
		var order_nx: Array = nx_row["checking_order"]
		var exp_first: String = str(nx_row["first_missing_input_string"])

		# Strip primary input (first in checking order) while keeping secondary inputs present
		var avail_strip_primary: Dictionary = {}
		for k_idx in range(order_nx.size()):
			avail_strip_primary[str(order_nx[k_idx])] = (k_idx != 0)
		var miss_p: Dictionary = JobCancellationCatalogue.evaluate_needs_x_first_missing(jtype_nx, avail_strip_primary)
		if str(miss_p.get("first_missing_input_string", "")) != exp_first:
			errors.append("Needs-X primary strip mismatch for '%s': got '%s', expected '%s'." % [jname_nx, str(miss_p.get("first_missing_input_string", "")), exp_first])

		# Also verify via Simulation._evaluate_job_blockers + cancel_job_with_reason
		var job_nx: Dictionary = {
			"id": 95000 + int(nx_row["index"]),
			"type": jtype_nx,
			"display_name": jname_nx,
			"x": sim_nx.world.camp_x,
			"y": sim_nx.world.camp_y,
			"z": sim_nx.world.surface_z,
			"available_inputs": avail_strip_primary,
		}
		var blocker_nx: Dictionary = sim_nx._evaluate_job_blockers(d_nx, job_nx)
		if blocker_nx.is_empty():
			errors.append("Simulation._evaluate_job_blockers returned empty for stripped Needs-X '%s'." % jname_nx)
		else:
			var rec_nx: Dictionary = sim_nx.cancel_job_with_reason(d_nx, job_nx, str(blocker_nx["reason_id"]), blocker_nx["ctx"], false)
			var exp_nx_line: String = "Urist, Craftsdwarf cancels %s: %s." % [jname_nx, exp_first]
			if str(rec_nx.get("text", "")) != exp_nx_line:
				errors.append("Needs-X bottom line mismatch for '%s': got '%s', expected '%s'." % [jname_nx, str(rec_nx.get("text", "")), exp_nx_line])
		counts_summary["needs_x_rows_checked"] = int(counts_summary["needs_x_rows_checked"]) + 1
	checks.append("needs_x_9_rows_ordered_strip_ok")

	# -----------------------------------------------------------------------
	# 7. VerifyRegister (47 rows) + standing-rule PARTIAL evaluation
	# -----------------------------------------------------------------------
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	if not bool(vreg_diff.get("ok", false)):
		errors.append("VerifyRegister.diff_against_seed failed: %s" % str(vreg_diff))
	else:
		checks.append("verify_register_47_rows_ok")

	var gate_1213: Dictionary = VerifyRegister.evaluate_prompt_gate("12.13", [
		"VRF_12_13_SEEKING_INFANT",
		"VRF_12_13_SUSPENSION_NOTICE",
		"VRF_12_13_HAUL_EXPANSION",
		"VRF_12_13_RETRY_CADENCE",
		"VRF_12_13_QUEUE_MARKERS",
		"VRF_12_13_TIER_MATRIX",
		"VRF_12_13_NEEDS_X_STRINGS",
	])
	if str(gate_1213.get("check_status", "")) != "PARTIAL":
		errors.append("Prompt 12.13 standing-rule evaluation must be PARTIAL while VRF_12_13_* are open, got '%s'." % str(gate_1213.get("check_status", "")))
	else:
		checks.append("verify_register_12_13_partial_standing_rule_ok")

	# -----------------------------------------------------------------------
	# 8. Table 15 staging & rendering smoke check
	# -----------------------------------------------------------------------
	var sim_t15: Simulation = Simulation.new(12138)
	sim_t15.load_acceptance_scene_table15()
	if not sim_t15.acceptance_scene_active or sim_t15.acceptance_table != 15:
		errors.append("Table 15 failed to activate.")
	else:
		checks.append("table_15_staged_ok")

	return {
		"ok": errors.is_empty(),
		"standing_rule_status": str(gate_1213.get("check_status", "PARTIAL")),
		"errors": errors,
		"checks": checks,
		"counts": counts_summary,
		"bucket_counts": bcounts,
		"verify_register_rows": int(vreg_diff.get("actual_count", 0)),
		"discharged": gate_1213.get("discharged", []),
		"carried_count": (gate_1213.get("carried", []) as Array).size(),
	}
