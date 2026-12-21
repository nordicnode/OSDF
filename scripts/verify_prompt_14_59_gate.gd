extends SceneTree
## Prompt 14.59 gate PASS PARTIAL VERIFY-232-01-F18-14-59-obligation
const Owner = preload("res://scripts/scheduler_obligation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["queued_job_obliges_completion_evidenced", "duty_source_obligor_obligee_evidenced", "breach_excuse_sanction_starved_job_evidenced", "cancellation_discharges_duty_evidenced", "delegation_substitution_transfer_evidenced", "conflicting_duty_resolution_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_validates_orders_evidenced", "mandate_timeout_expiry_sentencing_evidenced", "worker_cancels_for_needs_evidenced", "construction_suspension_evidenced", "buildjob_cancel_promote_now_repeat_suspend_binds_evidenced", "cancel_job_mandate_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["obligation_census", "obligation_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 44 or c["reachable"] != 42 or c["impossible"] != 2: fails.append("obligation census")
	if Owner.reachable("cancellations", "duty_source") or Owner.reachable("cancellations", "delegation_substitution"): fails.append("scoped impossible")
	if not Owner.reachable("hauling", "excuse_impossibility") or not Owner.reachable("workshop_jobs", "breach_default") or not Owner.reachable("cancellations", "discharge_fulfilment"): fails.append("reachable forms")
	if Owner.reachable("lottery", "duty_source") or Owner.reachable("hauling", "sideways"): fails.append("unknown refused reachable")
	for src in ["player_designation", "manager_order", "simulation_generated"]:
		if Owner.duty_on_queue(src, false) != "offer_no_obligor_yet": fails.append("queued offers " + src)
		if Owner.duty_on_queue(src, true) != "obligor_assigned_worker": fails.append("assigned obliges " + src)
	if Owner.duty_on_queue("mandate", false) != "obligor_named_office": fails.append("mandate obligor interim")
	if Owner.duty_on_queue("none", true) != "no_obligation" or Owner.duty_on_queue("unknown", true) != "unknown_not_binding": fails.append("no obligation interim")
	if Owner.duty_on_queue("goblin", true) != "refused": fails.append("duty refused interim")
	if Owner.obligation_state("fulfilled", 100, 100) != "fulfilled" or Owner.obligation_state("fulfilled", 101, 100) != "breached_then_fulfilled": fails.append("fulfilment boundary interim")
	if Owner.obligation_state("none", 99, 100) != "pending" or Owner.obligation_state("none", 100, 100) != "overdue": fails.append("pending overdue boundary interim")
	if Owner.obligation_state("issuer_cancelled", 0, 100) != "discharged" or Owner.obligation_state("excused", 0, 100) != "excused" or Owner.obligation_state("transferred", 0, 100) != "transferred" or Owner.obligation_state("no_duty", 0, 100) != "no_obligation": fails.append("states distinct interim")
	if Owner.obligation_state("unknown", 0, 100) != "unknown_not_binding" or Owner.obligation_state("sideways", 0, 100) != "refused" or Owner.obligation_state("none", -1, 100) != "refused": fails.append("state refused interim")
	if Owner.cancellation_effect("issuer", "any") != "discharged_not_enforced": fails.append("issuer cancel discharges interim")
	for r in ["hunger", "thirst", "drowsiness", "strange_mood", "incapacitated"]:
		if Owner.cancellation_effect("worker", r) != "excused_duty_transfers_to_requeue": fails.append("need excuse " + r)
	for r in ["material_missing", "tool_missing", "access_lost"]:
		if Owner.cancellation_effect("worker", r) != "excused_no_sanction": fails.append("starved excuse " + r)
	if Owner.cancellation_effect("worker", "unknown") != "unknown_excuse_surfaced" or Owner.cancellation_effect("worker", "sideways") != "refused": fails.append("cancel unknown interim")
	if Owner.cancellation_effect("simulation", "job_invalid") != "discharged_not_enforced" or Owner.cancellation_effect("goblin", "any") != "refused": fails.append("cancel refused interim")
	for k in ["starved_material_missing", "starved_tool_missing", "starved_access_lost", "repeat_cancel_needs"]:
		if Owner.breach_sanction(k, true) != "excused_no_sanction": fails.append("no sanction " + k)
	if Owner.breach_sanction("mandate_deadline_missed", true) != "breached_sanction_named_obligor": fails.append("mandate breach interim")
	if Owner.breach_sanction("mandate_deadline_missed", false) != "refused_no_obligor_named": fails.append("mandate no obligor interim")
	if Owner.breach_sanction("assigned_abandoned_no_excuse", true) != "breached_sanction_named_obligor" or Owner.breach_sanction("unknown", true) != "unknown_not_binding" or Owner.breach_sanction("sideways", true) != "refused": fails.append("breach refused interim")
	if Owner.transfer("mandate", "death", true) != "transferred_to_named_successor" or Owner.transfer("office", "absence", true) != "transferred_to_named_successor": fails.append("office transfer interim")
	if Owner.transfer("mandate", "death", false) != "refused_no_successor_named" or Owner.transfer("mandate", "none", false) != "held_by_office": fails.append("successor named interim")
	if Owner.transfer("assigned_job", "death", true) != "excused_ends_with_worker": fails.append("personal duty ends interim")
	if Owner.transfer("assigned_job", "delegation", true) != "transferred_to_named_substitute" or Owner.transfer("assigned_job", "substitution", false) != "refused_no_substitute_named": fails.append("delegation named interim")
	if Owner.transfer("unknown", "death", true) != "unknown_not_binding" or Owner.transfer("mandate", "sideways", true) != "refused": fails.append("transfer refused interim")
	if Owner.conflicting_duty("need", "mandate") != "conflict_need_wins" or Owner.conflicting_duty("manager_order", "need") != "conflict_need_wins": fails.append("need precedence interim")
	if Owner.conflicting_duty("mandate", "manager_order") != "conflict_mandate_wins" or Owner.conflicting_duty("manager_order", "player_job") != "conflict_manager_order_wins": fails.append("duty precedence interim")
	if Owner.conflicting_duty("need", "need") != "conflict_held_equal_rank" or Owner.conflicting_duty("goblin", "need") != "refused": fails.append("conflict refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "obligation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling", "obligation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean obligation")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_59_gate PASS PARTIAL census combinations 44 reachable 42 VERIFY-232-01-F18-14-59-obligation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
