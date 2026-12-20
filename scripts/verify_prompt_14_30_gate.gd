extends SceneTree
## Prompt 14.30 gate PASS PARTIAL VERIFY-196-01-F18-14-30-cadence
const Owner = preload("res://scripts/decision_cadence_family.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["idle_rescan_cadence_evidenced", "need_reevaluation_cadence_evidenced", "blocked_retest_cadence_evidenced", "stagger_rule_evidenced", "synchrony_behaviour_evidenced", "silent_clearing_behaviour_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "fps_cap_zero_uncapped_evidenced", "idlers_display_setting_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "need_check_asymmetry", "assertable_surface", "tuple_fields", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 63 or reachable != 57 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 6: fails.append("census")
	for s in Owner.SURFACES:
		if s != "need_reevaluation" and Owner.row(s, "need_check_asymmetry")["reachable"]: fails.append("asymmetry impossible " + s)
		if Owner.period(s) <= 0: fails.append("period interim " + s)
	if not Owner.row("need_reevaluation", "need_check_asymmetry")["reachable"]: fails.append("asymmetry reachable")
	if Owner.period("idle_work_rescan") != 100 or Owner.period("cancellation_retry") != 100 or Owner.period("blocked_job_retest") != 200 or Owner.period("threat_redecision") != 10: fails.append("periods auction pinned rest interim")
	if Owner.event_trigger("threat_redecision") == "" or Owner.event_trigger("idle_work_rescan") != "": fails.append("event triggers interim")
	if Owner.phase_offset(7, "idle_work_rescan") != 7 or Owner.phase_offset(107, "idle_work_rescan") != 7: fails.append("stagger offset interim")
	if Owner.phase_offset(1, "idle_work_rescan") == Owner.phase_offset(2, "idle_work_rescan"): fails.append("stagger distinct interim")
	if not Owner.due(7, "idle_work_rescan", 107): fails.append("due tick interim")
	if Owner.due(7, "idle_work_rescan", 108): fails.append("not due tick interim")
	if Owner.due(7, "retired_class", 100): fails.append("unknown class refused due")
	if Owner.max_wait_after_clearing("blocked_job_retest") != 200: fails.append("silent clearing bound interim")
	if Owner.missed_period_rule("threat_redecision") != "fire_immediately_on_resumption": fails.append("missed threat interim")
	if Owner.missed_period_rule("idle_work_rescan") != "coalesce_with_next_period": fails.append("missed idle interim")
	if Owner.missed_period_rule("retired_class") != "": fails.append("unknown class refused missed")
	if Owner.collision_order()[0] != "threat_redecision" or Owner.collision_order().size() != 7: fails.append("collision order interim")
	if Owner.max_decisions_per_tick() != 3: fails.append("max decisions interim")
	if Owner.need_period("on_job") != -1 or Owner.need_period("idle") != -1 or Owner.need_period("military") != -1 or Owner.need_period("mood") != -1: fails.append("no invented need cadence")
	if Owner.need_period("retired_state") != -1: fails.append("unknown state refused")
	if Owner.row("idle_work_rescan", "cadence_table")["behaviour"] == Owner.row("idle_work_rescan", "stagger_rule")["behaviour"]: fails.append("cadence distinct from stagger")
	if Owner.row("retired_class", "cadence_table")["ok"]: fails.append("unknown class refused")
	if Owner.row("idle_work_rescan", "private_period")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean cadence")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_30_gate PASS PARTIAL census rows 63 reachable 57 VERIFY-196-01-F18-14-30-cadence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
