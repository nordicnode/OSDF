extends SceneTree
## Prompt 14.72 gate PASS PARTIAL VERIFY-245-01-F18-14-72-propagation
const Owner = preload("res://scripts/scheduler_propagation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["spread_rule_evidenced", "reach_evidenced", "speed_evidenced", "attenuation_evidenced", "barrier_evidenced", "amplification_evidenced", "extinction_evidenced", "propagation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_buildjob_binds_evidenced", "stockpile_binds_evidenced", "cancel_announcements_evidenced", "auction_cadence_heap_evidenced", "manager_validation_evidenced", "stockpile_no_path_stop_evidenced", "burrow_cancel_loop_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["propagation_census", "propagation_tuple", "originate_spread_attenuate", "barrier_amplify_extinct", "hazard_labelling", "propagation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 55 or c["reachable"] != 54 or c["impossible"] != 1: fails.append("propagation census")
	if Owner.reachable("cancellation_requeueing", "amplification"): fails.append("scoped impossible")
	if not Owner.reachable("job_scheduling_assignment", "source_origin") or not Owner.reachable("hauling_task_creation", "medium_carrier"): fails.append("reachable forms")
	if Owner.reachable("lottery", "source_origin") or Owner.reachable("job_scheduling_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.originate("designation", "job_list", 1) != "propagating_from_designation_through_job_list_single_job_stated": fails.append("originate interim")
	if Owner.originate("designation", "job_list", 3) != "duplicate_spawn_3_refused_single_rowed_job_stated": fails.append("originate duplicate interim")
	if Owner.originate("designation", "job_list", 0) != "no_propagation_source_designation_spawned_none_stated": fails.append("originate none interim")
	if Owner.originate("sideways", "job_list", 1) != "origination_refused_unrowed_source_stated": fails.append("originate unrowed source interim")
	if Owner.originate("designation", "sideways", 1) != "origination_refused_unrowed_medium_stated": fails.append("originate unrowed medium interim")
	if Owner.originate("designation", "job_list", -1) != "refused": fails.append("originate refused")
	if Owner.spread(1000, 0, 100, 10) != "propagating_strength_1000_distance_0_stated": fails.append("spread origin interim")
	if Owner.spread(1000, 2, 100, 10) != "attenuating_strength_810_distance_2_stated": fails.append("spread attenuate interim")
	if Owner.spread(1000, 10, 100, 10) != "attenuating_strength_347_distance_10_stated": fails.append("spread reach bound interim")
	if Owner.spread(1000, 11, 100, 10) != "extinct_past_reach_10_distance_11_stated": fails.append("spread past reach interim")
	if Owner.spread(10, 5, 1000, 10) != "extinct_attenuated_to_nothing_distance_5_stated": fails.append("spread attenuated extinct interim")
	if Owner.spread(1000, 2, 0, 10) != "propagating_strength_1000_distance_2_stated": fails.append("spread no attenuation interim")
	if Owner.spread(-1, 0, 0, 10) != "refused" or Owner.spread(10, 0, 1001, 10) != "refused": fails.append("spread refused")
	if Owner.speed(5, 100) != "arrives_after_500_ticks_rate_100_per_step_stated": fails.append("speed interim")
	if Owner.speed(0, 100) != "arrives_after_0_ticks_rate_100_per_step_stated": fails.append("speed zero interim")
	if Owner.speed(5, 0) != "speed_refused_instant_unrowed_stated": fails.append("speed instant interim")
	if Owner.speed(-1, 100) != "refused": fails.append("speed refused")
	if Owner.barrier("locked_door") != "blocked_by_locked_door_stated_never_propagating": fails.append("barrier locked interim")
	if Owner.barrier("burrow_boundary") != "blocked_by_burrow_boundary_stated_never_propagating": fails.append("barrier burrow interim")
	if Owner.barrier("no_path") != "blocked_by_no_path_stated_never_propagating": fails.append("barrier no path interim")
	if Owner.barrier("contained") != "contained_held_in_place_stated_never_extinct": fails.append("barrier contained interim")
	if Owner.barrier("open") != "passes_open_barrier_stated": fails.append("barrier open interim")
	if Owner.barrier("none") != "no_barrier_absence_stated_never_blank": fails.append("barrier none interim")
	if Owner.barrier("sideways") != "barrier_refused_unrowed_stated": fails.append("barrier refused")
	if Owner.amplify(100, 2000, 1000) != "amplifying_strength_200_factor_2000_permille_stated": fails.append("amplify interim")
	if Owner.amplify(100, 2000, 150) != "amplifying_strength_150_capped_excess_50_discarded_stated": fails.append("amplify capped interim")
	if Owner.amplify(100, 1000, 1000) != "amplifying_strength_100_factor_1000_permille_stated": fails.append("amplify unity interim")
	if Owner.amplify(100, 500, 1000) != "amplification_refused_factor_below_unity_is_attenuation_stated": fails.append("amplify below unity interim")
	if Owner.amplify(-1, 2000, 100) != "refused": fails.append("amplify refused")
	if Owner.extinct("cancelled", false) != "extinct_cancelled_stated_never_resumes_after_reload": fails.append("extinct cancelled interim")
	if Owner.extinct("completed", false) != "extinct_completed_stated_never_resumes_after_reload": fails.append("extinct completed interim")
	if Owner.extinct("source_vanished", false) != "extinct_source_vanished_stated_never_resumes_after_reload": fails.append("extinct vanished interim")
	if Owner.extinct("latent", false) != "latent_dormant_awaiting_trigger_stated_never_extinct": fails.append("latent dormant interim")
	if Owner.extinct("latent", true) != "latent_trigger_fired_resumes_stated_never_extinct": fails.append("latent resumes interim")
	if Owner.extinct("propagating", false) != "propagating_stated_never_extinct": fails.append("extinct propagating interim")
	if Owner.extinct("sideways", false) != "extinction_refused_unrowed_state_stated": fails.append("extinct refused")
	if Owner.boundary("no_source") != "no_source_absence_stated_never_blank": fails.append("boundary source interim")
	if Owner.boundary("no_medium") != "no_medium_absence_stated_never_blank": fails.append("boundary medium interim")
	if Owner.boundary("no_barrier") != "no_barrier_absence_stated_never_blank": fails.append("boundary barrier interim")
	if Owner.boundary("no_extinction_path") != "no_extinction_path_absence_stated_never_blank": fails.append("boundary extinction interim")
	if Owner.boundary("no_propagation") != "no_propagation_stated_never_propagating": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("propagating") == Owner.variant_state("contained") or Owner.variant_state("contained") == Owner.variant_state("blocked"): fails.append("variants distinct")
	if Owner.variant_state("blocked") == Owner.variant_state("attenuating") or Owner.variant_state("attenuating") == Owner.variant_state("amplifying"): fails.append("variants distinct 2")
	if Owner.variant_state("amplifying") == Owner.variant_state("diffusing") or Owner.variant_state("diffusing") == Owner.variant_state("directed"): fails.append("variants distinct 3")
	if Owner.variant_state("directed") == Owner.variant_state("extinct") or Owner.variant_state("extinct") == Owner.variant_state("latent"): fails.append("variants distinct 4")
	if Owner.variant_state("latent") == Owner.variant_state("no_propagation") or Owner.variant_state("contained") == Owner.variant_state("extinct"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "propagation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_scheduling_assignment", "propagation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean propagation")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_72_gate PASS PARTIAL census combinations 55 reachable 54 VERIFY-245-01-F18-14-72-propagation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
