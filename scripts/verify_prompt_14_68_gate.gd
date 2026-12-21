extends SceneTree
## Prompt 14.68 gate PASS PARTIAL VERIFY-241-01-F18-14-68-correspondence
const Owner = preload("res://scripts/scheduler_correspondence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["mapping_kind_evidenced", "mapping_key_evidenced", "totality_coverage_evidenced", "collision_ambiguity_evidenced", "inverse_lookup_evidenced", "drift_desync_evidenced", "reconciliation_repair_evidenced", "mapping_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_conditions_binds_evidenced", "work_order_condition_binds_evidenced", "cancel_job_announcements_evidenced", "manager_validation_outline_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["correspondence_census", "correspondence_tuple", "mapping_totality", "collision_inverse_drift", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("correspondence census")
	if Owner.reachable("order_creation", "drift_desync") or Owner.reachable("completion_cancellation", "reconciliation_repair"): fails.append("scoped impossible")
	if not Owner.reachable("condition_setup", "drift_desync") or not Owner.reachable("repeating_renewal", "inverse_lookup"): fails.append("reachable forms")
	if Owner.reachable("lottery", "mapping_kind") or Owner.reachable("job_spawning", "sideways"): fails.append("unknown refused reachable")
	if Owner.map_pair("order_1", "job_1", "one_to_many", "id") != "mapped_order_1_to_job_1_one_to_many_by_id": fails.append("map interim")
	if Owner.map_pair("order_1", "", "one_to_many", "id") != "unmapped_stated_no_target_invented": fails.append("unmapped interim")
	if Owner.map_pair("", "job_1", "one_to_many", "id") != "refused" or Owner.map_pair("o", "j", "sideways", "id") != "refused" or Owner.map_pair("o", "j", "partial", "") != "refused": fails.append("map refused")
	if Owner.collision("one_to_one", "slot_1", "slot_2") != "collision_refused_existing_slot_1_stated": fails.append("collision interim")
	if Owner.collision("one_to_many", "job_1", "job_2") != "mapped_additional_target_job_2_stated": fails.append("one to many interim")
	if Owner.collision("one_to_many", "job_1", "job_1") != "ambiguous_same_target_twice_stated_never_merged": fails.append("ambiguous interim")
	if Owner.collision("partial", "", "job_1") != "mapped_no_collision_stated": fails.append("no collision interim")
	if Owner.collision("sideways", "a", "b") != "refused" or Owner.collision("partial", "a", "") != "refused": fails.append("collision refused")
	if Owner.inverse_lookup("job_1", "order_1", "order_1") != "inverse_agrees_forward_order_1_stated": fails.append("inverse interim")
	if Owner.inverse_lookup("job_1", "order_2", "order_1") != "inverse_disagrees_forward_refused_stated": fails.append("inverse disagree interim")
	if Owner.inverse_lookup("job_1", "", "order_1") != "inverse_undefined_stated_never_invented": fails.append("inverse undefined interim")
	if Owner.inverse_lookup("", "o", "o") != "refused": fails.append("inverse refused")
	if Owner.drift("renamed", true) != "drifted_renamed_recount_at_named_moment_stated": fails.append("drift interim")
	if Owner.drift("consumed_by_unrelated", true) != "drifted_consumed_by_unrelated_recount_at_named_moment_stated": fails.append("drift consumed interim")
	if Owner.drift("deleted", true) != "orphaned_deleted_stated_never_mapped_to_nothing": fails.append("orphan deleted interim")
	if Owner.drift("deconstructed", false) != "orphaned_deconstructed_stated_never_mapped_to_nothing": fails.append("orphan deconstructed interim")
	if Owner.drift("sideways", true) != "refused": fails.append("drift refused")
	if Owner.reconcile("drifted", true, true) != "reconciled_drifted_within_rowed_sides_stated": fails.append("reconcile interim")
	if Owner.reconcile("drifted", false, true) != "reconcile_refused_ungranted_actor_stated": fails.append("reconcile ungranted interim")
	if Owner.reconcile("desynced", true, false) != "reconcile_refused_beyond_rowed_sides_stated": fails.append("reconcile scope interim")
	if Owner.reconcile("orphaned", true, true) != "reconcile_refused_orphaned_reissue_as_new_stated": fails.append("reconcile orphan interim")
	if Owner.reconcile("mapped", false, false) != "already_reconciled_stated": fails.append("reconcile mapped interim")
	if Owner.reconcile("sideways", true, true) != "refused": fails.append("reconcile refused")
	if Owner.threshold(10, 10, "at_or_above", true) != "condition_fires_stated": fails.append("threshold exact at or above")
	if Owner.threshold(10, 10, "above", true) != "condition_holds_stated": fails.append("threshold exact above")
	if Owner.threshold(9, 10, "at_or_above", true) != "condition_holds_stated": fails.append("threshold below interim")
	if Owner.threshold(10, 10, "at_or_below", true) != "condition_fires_stated" or Owner.threshold(10, 10, "below", true) != "condition_holds_stated": fails.append("threshold low interim")
	if Owner.threshold(99, 10, "at_or_above", false) != "condition_fires_nothing_counted_absent_stated": fails.append("threshold empty stockpile interim")
	if Owner.threshold(-1, 10, "above", true) != "refused" or Owner.threshold(1, 1, "sideways", true) != "refused": fails.append("threshold refused")
	if Owner.boundary("zero_remaining") != "spawns_nothing_zero_remaining_stated": fails.append("boundary zero interim")
	if Owner.boundary("workshop_vanished") != "orphaned_workshop_vanished_stated": fails.append("boundary vanished interim")
	if Owner.boundary("no_manager") != "validation_refused_no_manager_stated": fails.append("boundary manager interim")
	if Owner.boundary("completed_jobs") != "completed_jobs_unmapped_repeat_unblocked_stated": fails.append("boundary completed interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("mapped") == Owner.variant_state("partially_mapped") or Owner.variant_state("unmapped") == Owner.variant_state("no_mapping"): fails.append("variants distinct")
	if Owner.variant_state("colliding") == Owner.variant_state("ambiguous") or Owner.variant_state("drifted") == Owner.variant_state("desynced"): fails.append("variants distinct 2")
	if Owner.variant_state("reconciled") == Owner.variant_state("orphaned"): fails.append("variants distinct 3")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "correspondence_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_spawning", "correspondence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean correspondence")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_68_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-241-01-F18-14-68-correspondence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
