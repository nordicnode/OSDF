extends SceneTree
## Prompt 14.65 gate PASS PARTIAL VERIFY-238-01-F18-14-65-representation
const Owner = preload("res://scripts/scheduler_representation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["list_notation_evidenced", "priority_status_encoding_evidenced", "suspended_repeating_conditional_notation_evidenced", "worker_material_display_evidenced", "abbreviation_ambiguity_evidenced", "display_vs_stored_evidenced", "legacy_order_decoding_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_buildjob_binds_evidenced", "manager_work_order_binds_evidenced", "cancel_job_announcements_evidenced", "manager_validation_repeating_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["representation_census", "representation_tuple", "creation_listing_priority_status", "worker_material_persistence", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 40 or c["reachable"] != 38 or c["impossible"] != 2: fails.append("representation census")
	if Owner.reachable("order_priority_status_display", "versioning_migration") or Owner.reachable("worker_material_assignment_display", "versioning_migration"): fails.append("scoped impossible")
	if not Owner.reachable("order_persistence_save_load", "versioning_migration") or not Owner.reachable("job_order_creation_listing", "notation_syntax"): fails.append("reachable forms")
	if Owner.reachable("lottery", "notation_syntax") or Owner.reachable("job_order_creation_listing", "sideways"): fails.append("unknown refused reachable")
	if Owner.list_row("Make beds", "oak", "") != "Make beds oak": fails.append("list row interim")
	if Owner.list_row("Make beds", "oak", "beds<5") != "Make beds oak if beds<5" or Owner.list_row("", "oak", "") != "refused": fails.append("list condition interim")
	if Owner.abbreviate("Make beds oak", "Make beds pine", "Make beds") != "abbreviation_refused_full_form_shown": fails.append("abbreviation hazard interim")
	if Owner.abbreviate("Make beds oak", "Make beds oak", "Make beds") != "Make beds" or Owner.abbreviate("", "x", "y") != "refused": fails.append("abbreviation same interim")
	if Owner.status_notation(false, false, false) != "QUEUED": fails.append("queued interim")
	if Owner.status_notation(true, false, false) != "SUSPENDED" or Owner.status_notation(false, true, true) != "REPEATING+CONDITIONAL": fails.append("status notation interim")
	if Owner.status_notation(true, true, true) != "SUSPENDED+REPEATING+CONDITIONAL": fails.append("status combined interim")
	if Owner.priority_display(3, 3) != "priority_3_exact": fails.append("priority exact interim")
	if Owner.priority_display(3, 5) != "priority_divergence_stated_stored_3_displayed_5" or Owner.priority_display(-1, 3) != "refused": fails.append("priority divergence interim")
	if Owner.worker_display("Urist", 7, 1) != "Urist": fails.append("worker display interim")
	if Owner.worker_display("Urist", 7, 2) != "Urist #7" or Owner.worker_display("", 7, 1) != "refused": fails.append("worker same-name interim")
	if Owner.assignment_display(true, true) != "assigned_available" or Owner.assignment_display(true, false) != "assigned_unavailable_stated": fails.append("assignment interim")
	if Owner.assignment_display(false, false) != "unassigned_stated": fails.append("unassigned interim")
	if Owner.stored_record(2, true, true) != "v2_repeat_true_condition_true" or Owner.stored_record(-1, false, false) != "refused": fails.append("stored record interim")
	if Owner.legacy_decode(true, true, true) != "legacy_migrated_repeat_true_condition_true_preserved": fails.append("legacy preserved interim")
	if Owner.legacy_decode(true, false, false) != "legacy_refused_stated_not_dropped": fails.append("legacy refused interim")
	if Owner.reencode_migrated(true) != "migrated_form_unchanged_idempotent" or Owner.reencode_migrated(false) != "migrated_once_stated": fails.append("reencode interim")
	if Owner.parse_as_stored("exact") != "parsed_stored_exact" or Owner.parse_as_stored("display_only") != "display_only_refused_as_stored": fails.append("parse display interim")
	if Owner.parse_as_stored("stored_only") != "stored_only_not_displayed" or Owner.parse_as_stored("ambiguous") != "ambiguous_stated_never_silently_resolved": fails.append("parse stored interim")
	if Owner.parse_as_stored("unparseable") != "unparseable_refused_stated" or Owner.parse_as_stored("lossy") != "approximate_lossy_stated_never_exact": fails.append("parse lossy interim")
	if Owner.parse_as_stored("no_representation") != "no_representation_no_glyph_text_number_colour_sound_record" or Owner.parse_as_stored("sideways") != "refused": fails.append("parse none interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "representation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_order_creation_listing", "representation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean representation")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_65_gate PASS PARTIAL census combinations 40 reachable 38 VERIFY-238-01-F18-14-65-representation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
