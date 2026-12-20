extends SceneTree
## Prompt 13.39 gate PASS PARTIAL VERIFY-136-01-F18-13-39-capacity
const Owner = preload("res://scripts/report_capacity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["capacity_holder_container_evidenced", "capacity_basis_unit_evidenced", "quota_limit_evidenced", "current_use_occupancy_evidenced", "headroom_remaining_evidenced", "allocation_reservation_evidenced", "overflow_full_behaviour_evidenced", "queueing_waiting_when_full_evidenced", "sharing_contention_evidenced", "expansion_contraction_evidenced", "capacity_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 55 or reachable != 52 or Owner.census()["rows"] != 55 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_deletion_expiry", "allocation_reservation")["reachable"]: fails.append("impossible combination")
	if Owner.row("urgent_vs_routine_reports", "expansion_contraction")["reachable"]: fails.append("urgent expansion impossible")
	if Owner.row("report_listing_paging", "queueing_waiting_when_full")["reachable"]: fails.append("paging queueing impossible")
	if Owner.row("announcement_queue_retention", "quota_limit")["reachable"] != true: fails.append("announcement quota reachable")
	if Owner.row("announcement_queue_retention", "headroom_remaining")["behaviour"] == Owner.row("announcement_queue_retention", "allocation_reservation")["behaviour"]: fails.append("under-capacity distinct from reserved")
	if Owner.row("announcement_queue_retention", "quota_limit")["behaviour"] == Owner.row("announcement_queue_retention", "overflow_full_behaviour")["behaviour"]: fails.append("at-capacity distinct from over-capacity")
	if Owner.row("siege_list", "quota_limit")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_and_other_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean capacity")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_39_gate PASS PARTIAL census rows 55 reachable 52 VERIFY-136-01-F18-13-39-capacity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
