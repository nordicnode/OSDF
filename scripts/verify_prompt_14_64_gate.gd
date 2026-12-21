extends SceneTree
## Prompt 14.64 gate PASS PARTIAL VERIFY-237-01-F18-14-64-identity
const Owner = preload("res://scripts/scheduler_identity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["job_bearer_evidenced", "identical_job_marks_evidenced", "resumed_vs_copy_recognition_evidenced", "reissue_duplicate_ruling_evidenced", "mistaken_binding_marking_evidenced", "identity_loss_transfer_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_buildjob_binds_evidenced", "cancel_job_announcements_evidenced", "adventure_assume_identity_binds_evidenced", "suspended_manual_unsuspend_evidenced", "manager_cancelled_requeued_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["identity_census", "identity_tuple", "queue_cancel_suspend", "worker_labour_completion", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 40 or c["reachable"] != 38 or c["impossible"] != 2: fails.append("identity census")
	if Owner.reachable("labour_enabling_disabling", "duplicates_copies") or Owner.reachable("order_completion", "continuity_through_change"): fails.append("scoped impossible")
	if not Owner.reachable("order_completion", "identity_loss_transfer") or not Owner.reachable("job_cancellation_suspension", "recognition") or not Owner.reachable("worker_assignment", "mistaken_identity"): fails.append("reachable forms")
	if Owner.reachable("lottery", "identity_bearer") or Owner.reachable("worker_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.mint(7) != "bearer_7_marks_type_material_station" or Owner.mint(-1) != "refused": fails.append("mint interim")
	if Owner.distinguish(7, 7, true) != "same_bearer_7": fails.append("same bearer interim")
	if Owner.distinguish(7, 8, true) != "distinct_bearers_identical_marks_7_8": fails.append("identical marks interim")
	if Owner.distinguish(7, 8, false) != "distinct_bearers_distinct_marks_7_8" or Owner.distinguish(-1, 8, false) != "refused": fails.append("distinct marks interim")
	if Owner.split_job(7, 3) != "parent_7_ended_children_3" or Owner.split_job(7, 1) != "refused": fails.append("split interim")
	if Owner.merge_jobs(7, 8) != "parents_7_8_ended_successor_minted" or Owner.merge_jobs(7, 7) != "refused": fails.append("merge interim")
	if Owner.resume(true, true) != "recognised_same_job_resumed": fails.append("resume same interim")
	if Owner.resume(true, false) != "unrecognised_copy_refused" or Owner.resume(false, true) != "refused_not_suspended": fails.append("resume copy interim")
	if Owner.reissue(true, false) != "duplicate_of_live_original_counted_once": fails.append("reissue duplicate interim")
	if Owner.reissue(false, true) != "new_bearer_successor_of_cancelled": fails.append("reissue successor interim")
	if Owner.reissue(false, false) != "new_bearer_original" or Owner.reissue(true, true) != "refused": fails.append("reissue refused interim")
	if Owner.cancel(7) != "bearer_7_identity_lost_copy_cannot_complete" or Owner.cancel(-1) != "refused": fails.append("cancel identity interim")
	if Owner.bind_worker(7, 7) != "worker_bound_recognised_job_7": fails.append("bind worker interim")
	if Owner.bind_worker(7, 8) != "mistaken_worker_binding_marked_refused_job_7_reserved_8": fails.append("mistaken worker interim")
	if Owner.bind_material(7, 7) != "material_bound_recognised_job_7": fails.append("bind material interim")
	if Owner.bind_material(7, 8) != "mistaken_material_binding_marked_refused_job_7_reserved_8" or Owner.bind_material(-1, 8) != "refused": fails.append("mistaken material interim")
	if Owner.reassign(7, true) != "same_bearer_7_worker_binding_transferred": fails.append("reassign interim")
	if Owner.reassign(7, false) != "same_bearer_7_unassigned_no_mistaken_binding" or Owner.reassign(-1, true) != "refused": fails.append("reassign refused interim")
	if Owner.labour_disable(3) != "identity_lost_cancelled_3" or Owner.labour_disable(-1) != "refused": fails.append("labour disable interim")
	if Owner.labour_reenable(3) != "successors_minted_future_only_cancelled_stay_lost_3" or Owner.labour_reenable(-1) != "refused": fails.append("labour reenable interim")
	if Owner.complete(2, true) != "identity_lost_transferred_successor_products_2": fails.append("complete successor interim")
	if Owner.complete(2, false) != "identity_lost_transferred_products_2" or Owner.complete(-1, false) != "refused": fails.append("complete interim")
	if Owner.recognition("same") != "recognised_same_bearer" or Owner.recognition("duplicate") != "duplicate_counted_once_not_same": fails.append("recognition same interim")
	if Owner.recognition("copy") != "copy_new_bearer_not_same" or Owner.recognition("mistaken") != "mistaken_marked_never_recognised": fails.append("recognition copy interim")
	if Owner.recognition("transferred") != "transferred_prior_bearer_unbound" or Owner.recognition("lost") != "lost_no_live_bearer": fails.append("recognition transfer interim")
	if Owner.recognition("no_identity") != "no_identity_no_bearer_marks_recognition" or Owner.recognition("sideways") != "refused": fails.append("recognition refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "identity_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("worker_assignment", "identity")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean identity")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_64_gate PASS PARTIAL census combinations 40 reachable 38 VERIFY-237-01-F18-14-64-identity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
