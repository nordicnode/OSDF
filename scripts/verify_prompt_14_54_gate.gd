extends SceneTree
## Prompt 14.54 gate PASS PARTIAL VERIFY-227-01-F18-14-54-provenance
const Owner = preload("res://scripts/scheduler_provenance_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["origin_record_evidenced", "derivation_chain_evidenced", "copy_status_evidenced", "lineage_persistence_evidenced", "forgery_detection_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_validation_evidenced", "repeating_check_intervals_evidenced", "repeating_batch_quantity_evidenced", "repeating_no_midbatch_abort_evidenced", "cancel_job_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["provenance_census", "provenance_tuple", "assignment_and_cancellation", "recurring_worker_queue", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 30 or c["reachable"] != 26 or c["impossible"] != 4: fails.append("provenance census")
	if Owner.reachable("job_cancellation", "inherited_vs_acquired") or Owner.reachable("worker_loss", "copied_vs_original") or Owner.reachable("queue_recovery", "loss_forgery") or Owner.reachable("job_assignment", "loss_forgery"): fails.append("scoped impossible")
	if not Owner.reachable("recurring_jobs", "copied_vs_original") or not Owner.reachable("worker_loss", "inherited_vs_acquired") or not Owner.reachable("queue_recovery", "lineage_persistence"): fails.append("reachable forms")
	if Owner.reachable("lottery", "origin_derivation") or Owner.reachable("job_assignment", "sideways"): fails.append("unknown refused reachable")
	for o in Owner.ORIGINS:
		if not Owner.origin_valid(o): fails.append("origin " + o)
	if Owner.origin_valid("lottery") or Owner.origin_valid(""): fails.append("unknown origin refused")
	if Owner.copy_generation(0, false) != 0 or Owner.copy_generation(0, true) != 1 or Owner.copy_generation(4, true) != 5 or Owner.copy_generation(-1, true) != -1: fails.append("copy generation interim")
	if Owner.lineage_key("manager_order", 7, 2) != "manager_order|7|2" or Owner.lineage_key("lottery", 7, 2) != "refused" or Owner.lineage_key("manager_order", -1, 0) != "refused" or Owner.lineage_key("manager_order", 7, -1) != "refused": fails.append("lineage key interim")
	if Owner.successor_inherits(0) != 1 or Owner.successor_inherits(3) != 4 or Owner.successor_inherits(-1) != -1: fails.append("successor interim")
	for o in Owner.ORIGINS:
		if Owner.after_cancel(o) != "closed_no_transfer": fails.append("after cancel " + o)
	if Owner.after_cancel("lottery") != "refused": fails.append("after cancel refused")
	if Owner.order_fresh(2, 2, false) != "fresh" or Owner.order_fresh(3, 2, false) != "fresh" or Owner.order_fresh(1, 2, false) != "stale_refused" or Owner.order_fresh(2, 2, true) != "stale_refused" or Owner.order_fresh(-1, 0, false) != "refused": fails.append("stale detection interim")
	if Owner.unknown_form(true) != "recorded_loss" or Owner.unknown_form(false) != "unknown": fails.append("unknown vs loss interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "provenance_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment", "provenance")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean provenance")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_54_gate PASS PARTIAL census combinations 30 reachable 26 VERIFY-227-01-F18-14-54-provenance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
