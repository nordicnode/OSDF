extends SceneTree
## Prompt 14.80 gate PASS PARTIAL VERIFY-253-01-F18-14-80-naming
const Owner = preload("res://scripts/scheduler_naming_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["label_source_evidenced", "label_kind_evidenced", "assignment_rule_evidenced", "renaming_trigger_evidenced", "collision_handling_evidenced", "display_rule_evidenced", "label_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "nickname_binds_evidenced", "location_rename_bind_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["naming_census", "naming_tuple", "assign_kind_source", "rename_collide_boundary", "hazard_labelling", "naming_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 48 or c["reachable"] != 46 or c["impossible"] != 2: fails.append("naming census")
	if Owner.reachable("completion_notices", "renaming_trigger"): fails.append("scoped impossible 1")
	if Owner.reachable("repeat_labels", "label_collision_handling"): fails.append("scoped impossible 2")
	if not Owner.reachable("scheduled_job_labels", "label_source") or not Owner.reachable("condition_labels", "label_kind"): fails.append("reachable forms")
	if Owner.reachable("lottery", "label_source") or Owner.reachable("scheduled_job_labels", "sideways"): fails.append("unknown refused reachable")
	if Owner.assign("proper", true, true) != "labelled_kind_proper_stated_never_unlabelled": fails.append("assign proper interim")
	if Owner.assign("generic", true, true) != "labelled_kind_generic_stated_never_unlabelled": fails.append("assign generic interim")
	if Owner.assign("none", true, true) != "no_label_kind_none_stated_never_unlabelled": fails.append("assign none interim")
	if Owner.assign("proper", false, true) != "assign_refused_no_rowed_label_source_nothing_labelled_stated": fails.append("assign unrowed source interim")
	if Owner.assign("proper", true, false) != "assign_refused_no_rowed_assignment_rule_nothing_labelled_stated": fails.append("assign unrowed rule interim")
	if Owner.assign("sideways", true, true) != "assign_refused_unrowed_kind_nothing_labelled_stated": fails.append("assign unrowed kind interim")
	if Owner.rename("proper", true) != "renamed_kind_proper_stated_never_proper": fails.append("rename interim")
	if Owner.rename("proper", false) != "rename_refused_no_rowed_trigger_label_unchanged_stated_never_renamed_silently": fails.append("rename unrowed interim")
	if Owner.rename("none", true) != "no_label_nothing_to_rename_stated_never_unlabelled": fails.append("rename none interim")
	if Owner.rename("sideways", true) != "refused": fails.append("rename refused")
	if Owner.collide(1, true) != "no_collision_labels_sharing_1_stated_never_colliding": fails.append("collide single interim")
	if Owner.collide(0, true) != "no_collision_labels_sharing_0_stated_never_colliding": fails.append("collide zero interim")
	if Owner.collide(2, true) != "colliding_labels_sharing_2_distinguished_rowed_handling_stated_never_unlabelled": fails.append("collide interim")
	if Owner.collide(2, false) != "colliding_labels_sharing_2_held_no_rowed_handling_stated_never_unlabelled": fails.append("collide held interim")
	if Owner.collide(-1, true) != "refused": fails.append("collide refused")
	if Owner.boundary("no_subject") != "no_labelled_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_label_source_absence_stated_nothing_labelled": fails.append("boundary source interim")
	if Owner.boundary("no_assignment_rule") != "no_assignment_rule_absence_stated_nothing_labelled": fails.append("boundary rule interim")
	if Owner.boundary("no_renaming_trigger") != "no_renaming_trigger_absence_stated_label_unchanged": fails.append("boundary trigger interim")
	if Owner.boundary("no_collision_handling") != "no_collision_handling_absence_stated_colliding_held": fails.append("boundary collision interim")
	if Owner.boundary("no_label") != "no_label_kind_none_stated_never_unlabelled": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("colliding") == Owner.variant_state("unlabelled"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "naming_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("scheduled_job_labels", "naming")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean naming")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_80_gate PASS PARTIAL census combinations 48 reachable 46 VERIFY-253-01-F18-14-80-naming"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
