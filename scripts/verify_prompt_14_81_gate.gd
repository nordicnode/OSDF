extends SceneTree
## Prompt 14.81 gate PASS PARTIAL VERIFY-254-01-F18-14-81-classification
const Owner = preload("res://scripts/scheduler_classification_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["class_source_evidenced", "class_kind_evidenced", "assignment_rule_evidenced", "reclassification_trigger_evidenced", "overlapping_handling_evidenced", "display_rule_evidenced", "class_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["classification_census", "classification_tuple", "assign_kind_source", "reclassify_overlap_boundary", "hazard_labelling", "classification_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 48 or c["reachable"] != 46 or c["impossible"] != 2: fails.append("classification census")
	if Owner.reachable("repeating_order_entry", "reclassification_trigger"): fails.append("scoped impossible 1")
	if Owner.reachable("condition_entry", "overlapping_class_handling"): fails.append("scoped impossible 2")
	if not Owner.reachable("scheduled_entry", "class_source") or not Owner.reachable("manager_order_entry", "class_kind"): fails.append("reachable forms")
	if Owner.reachable("lottery", "class_source") or Owner.reachable("scheduled_entry", "sideways"): fails.append("unknown refused reachable")
	if Owner.assign("single", true, true) != "classified_kind_single_stated_never_unclassified": fails.append("assign single interim")
	if Owner.assign("multiple", true, true) != "classified_kind_multiple_stated_never_unclassified": fails.append("assign multiple interim")
	if Owner.assign("overlapping", true, true) != "classified_kind_overlapping_stated_never_unclassified": fails.append("assign overlapping interim")
	if Owner.assign("excluded", true, true) != "excluded_kind_excluded_stated_never_classified": fails.append("assign excluded interim")
	if Owner.assign("none", true, true) != "no_class_kind_none_stated_never_unclassified": fails.append("assign none interim")
	if Owner.assign("single", false, true) != "assign_refused_no_rowed_class_source_nothing_classified_stated": fails.append("assign unrowed source interim")
	if Owner.assign("single", true, false) != "assign_refused_no_rowed_assignment_rule_nothing_classified_stated": fails.append("assign unrowed rule interim")
	if Owner.assign("sideways", true, true) != "assign_refused_unrowed_kind_nothing_classified_stated": fails.append("assign unrowed kind interim")
	if Owner.reclassify("multiple", true) != "reclassified_kind_multiple_stated_never_single": fails.append("reclassify interim")
	if Owner.reclassify("multiple", false) != "reclassify_refused_no_rowed_trigger_class_unchanged_stated_never_reclassified_silently": fails.append("reclassify unrowed interim")
	if Owner.reclassify("none", true) != "no_class_nothing_to_reclassify_stated_never_unclassified": fails.append("reclassify none interim")
	if Owner.reclassify("sideways", true) != "refused": fails.append("reclassify refused")
	if Owner.overlap(1, true) != "no_overlap_classes_1_stated_never_overlapping": fails.append("overlap single interim")
	if Owner.overlap(0, true) != "no_overlap_classes_0_stated_never_overlapping": fails.append("overlap zero interim")
	if Owner.overlap(2, true) != "overlapping_classes_2_handled_rowed_handling_stated_never_unclassified": fails.append("overlap interim")
	if Owner.overlap(2, false) != "ambiguous_overlapping_classes_2_held_no_rowed_handling_stated_never_unclassified_never_single": fails.append("overlap ambiguous interim")
	if Owner.overlap(-1, true) != "refused": fails.append("overlap refused")
	if Owner.boundary("no_subject") != "no_classified_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_class_source_absence_stated_nothing_classified": fails.append("boundary source interim")
	if Owner.boundary("no_assignment_rule") != "no_assignment_rule_absence_stated_nothing_classified": fails.append("boundary rule interim")
	if Owner.boundary("no_reclassification_trigger") != "no_reclassification_trigger_absence_stated_class_unchanged": fails.append("boundary trigger interim")
	if Owner.boundary("no_overlapping_handling") != "no_overlapping_handling_absence_stated_overlapping_held_ambiguous": fails.append("boundary overlap interim")
	if Owner.boundary("no_class") != "no_class_kind_none_stated_never_unclassified": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("overlapping") == Owner.variant_state("unclassified"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "classification_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("scheduled_entry", "classification")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean classification")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_81_gate PASS PARTIAL census combinations 48 reachable 46 VERIFY-254-01-F18-14-81-classification"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
