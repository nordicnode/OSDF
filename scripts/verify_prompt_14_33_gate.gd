extends SceneTree
## Prompt 14.33 gate PASS PARTIAL VERIFY-199-01-F18-14-33-acceptance
const Owner = preload("res://scripts/order_acceptance.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["classic_binding_latency_evidenced", "classic_retraction_scope_evidenced", "classic_paused_issuance_evidenced", "pending_refused_indicator_evidenced", "bulk_livestock_marking_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["order_binds_evidenced", "job_retraction_verbs_separate_evidenced", "livestock_marking_per_creature_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 72 or reachable != 72 or Owner.census()["rows"] != 72 or Owner.census()["impossible"] != 0: fails.append("census")
	for s in Owner.SURFACES:
		if Owner.paused_verdict(s) == "" or Owner.retraction_scope(s) == "": fails.append("verdict interim " + s)
		if Owner.retraction_latency_frames(s) != 1: fails.append("retraction latency interim " + s)
		if Owner.observes(s, "idle") != "binding_frame_input_phase": fails.append("idle observes interim " + s)
		if Owner.observes(s, "in_mood") != "refused_by_mood_stack": fails.append("mood refuses interim " + s)
	if Owner.binding_frame(100) != 101: fails.append("binding frame interim")
	if Owner.same_pause_net(true) != "never_binds": fails.append("same pause net interim")
	if Owner.same_pause_net(false) != "binds_first_unpaused_frame": fails.append("same pause binds interim")
	if Owner.retraction_scope("job_remove_worker") == Owner.retraction_scope("job_suspend"): fails.append("remove distinct suspend interim")
	if Owner.retraction_scope("job_suspend") == Owner.retraction_scope("job_cancel"): fails.append("suspend distinct cancel interim")
	if Owner.retraction_scope("labour_toggle") != "future_takes_only": fails.append("labour future only interim")
	if Owner.retraction_scope("designation") != "recall_in_flight_next_decision_point": fails.append("designation recall interim")
	if Owner.conflict_verdict("mood") != "may_refuse_named_stack": fails.append("mood conflict interim")
	if Owner.conflict_verdict("threat_response") != "may_refuse_named_stack": fails.append("threat conflict interim")
	if Owner.conflict_verdict("need_interrupt") != "defer_next_decision_point": fails.append("need conflict interim")
	if Owner.conflict_verdict("equal_priority") != "break_under_14_31": fails.append("tie conflict interim")
	if Owner.conflict_verdict("weather") != "": fails.append("unknown stack refused")
	var states := {}
	for st in ["pending", "obeyed", "refused", "retracted_recalled", "retracted_left_standing"]:
		states[Owner.feedback_state(st)] = true
	if states.size() != 5: fails.append("feedback states distinct interim")
	if Owner.feedback_state("classic_pending") != "": fails.append("unknown feedback refused")
	if Owner.observes("retired_class", "idle") != "" or Owner.retraction_scope("retired_class") != "": fails.append("unknown class refused verdict")
	if Owner.retraction_latency_frames("retired_class") != -1: fails.append("unknown class refused latency")
	if Owner.row("designation", "binding_moment")["behaviour"] == Owner.row("designation", "retraction_scope")["behaviour"]: fails.append("binding distinct from retraction")
	if Owner.row("retired_class", "binding_moment")["ok"]: fails.append("unknown class refused")
	if Owner.row("designation", "private_latency")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean acceptance")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_33_gate PASS PARTIAL census rows 72 reachable 72 VERIFY-199-01-F18-14-33-acceptance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
