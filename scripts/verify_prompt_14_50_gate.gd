extends SceneTree
## Prompt 14.50 gate PASS PARTIAL VERIFY-222-01-F18-14-50-symmetry
const Owner = preload("res://scripts/scheduler_symmetry_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["sign_convention_evidenced", "recurrence_direction_evidenced", "cancel_inverse_evidenced", "reschedule_permission_evidenced", "symmetry_persistence_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["cancel_job_announcement_evidenced", "season_announcements_evidenced", "mandate_announcements_evidenced", "arrival_postponement_forward_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["symmetry_census", "symmetry_tuple", "sign_and_recurrence", "cancel_and_reschedule", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 30 or c["reachable"] != 11 or c["impossible"] != 19: fails.append("symmetry census")
	# True inverse impossible everywhere; cancel is asymmetric only.
	for s in Owner.SURFACES:
		if Owner.reachable(s, "true_inverse"): fails.append("true inverse impossible " + s)
	if not Owner.reachable("cancellation", "asymmetric_inverse"): fails.append("cancel asymmetric reachable")
	if Owner.reachable("cancellation", "sign_convention") or Owner.reachable("delay", "earlier_reschedule") or Owner.reachable("recurrence", "later_reschedule"): fails.append("scoped forms impossible")
	if not Owner.reachable("delay", "sign_convention") or not Owner.reachable("recurrence", "forward_only") or not Owner.reachable("reschedule", "earlier_reschedule") or not Owner.reachable("reschedule", "later_reschedule"): fails.append("reachable forms")
	if Owner.reachable("lottery", "forward_only") or Owner.reachable("delay", "sideways"): fails.append("unknown refused reachable")
	# Sign exact interim: positive later, zero schedule tick, negative refused never absolute.
	if Owner.signed_delay_ticks(5) != 5 or Owner.signed_delay_ticks(0) != 0 or Owner.signed_delay_ticks(-5) != -1: fails.append("delay sign interim")
	if Owner.signed_offset_ticks(3) != 3 or Owner.signed_offset_ticks(0) != 0 or Owner.signed_offset_ticks(-3) != -1: fails.append("offset sign interim")
	# Recurrence forward only exact; missed coalesce strictly after now, never backfill.
	if Owner.recurrence_next(100, 50) != 150 or Owner.recurrence_next(100, 0) != -1 or Owner.recurrence_next(100, -50) != -1: fails.append("recurrence next interim")
	if Owner.recurrence_after(100, 100, 50) != 150 or Owner.recurrence_after(149, 100, 50) != 150 or Owner.recurrence_after(150, 100, 50) != 200 or Owner.recurrence_after(99, 100, 50) != 100: fails.append("recurrence coalesce interim")
	if Owner.recurrence_after(100, 100, 0) != -1: fails.append("recurrence period refused")
	# Cancel asymmetric exact: tombstone, not restorable, not exact inverse, not never-scheduled.
	var r: Dictionary = Owner.cancel_residue()
	if not r["pending_removed"] or r["residue"] != "cancelled_tombstone" or r["restorable"] or r["exact_inverse"] or r["same_as_never_scheduled"]: fails.append("cancel residue interim")
	# Reschedule asymmetry exact: later always, earlier bounded by now and boundary.
	if not Owner.reschedule_permitted(100, 200, 300, -1): fails.append("later always permitted")
	if not Owner.reschedule_permitted(100, 200, 200, -1): fails.append("same tick permitted")
	if not Owner.reschedule_permitted(100, 200, 150, -1): fails.append("earlier after now permitted")
	if Owner.reschedule_permitted(100, 200, 100, -1) or Owner.reschedule_permitted(100, 200, 50, -1): fails.append("earlier across now refused")
	if Owner.reschedule_permitted(100, 200, 150, 160): fails.append("earlier across boundary refused")
	if not Owner.reschedule_permitted(100, 200, 160, 160): fails.append("earlier to boundary permitted")
	if not Owner.reschedule_permitted(100, 200, 300, 250): fails.append("later across boundary permitted")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "symmetry_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("delay", "symmetry")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean symmetry")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_50_gate PASS PARTIAL census combinations 30 reachable 11 VERIFY-222-01-F18-14-50-symmetry"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
