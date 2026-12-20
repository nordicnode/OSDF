extends SceneTree
## Prompt 13.30 gate PASS PARTIAL VERIFY-127-01-F18-13-30-failure
const Owner = preload("res://scripts/report_failure_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["loss_detection_evidenced", "overflow_behaviour_evidenced", "retry_idempotence_evidenced", "degraded_mode_evidenced", "corruption_detection_evidenced", "error_surfacing_channel_evidenced", "recovery_invariant_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["operation_failure_classes", "atomicity_intermediates", "partial_persisted_vs_undone", "rollback_vs_forward_repair", "retry_idempotence", "degraded_mode_bounds", "corruption_detection", "surfacing_vs_swallow", "recovery_invariants", "persistence", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 32 or reachable != 25 or Owner.census()["rows"] != 32 or Owner.census()["impossible"] != 7: fails.append("census")
	if Owner.row("report_coalescing", "retry_idempotence")["reachable"]: fails.append("impossible combination")
	if Owner.row("announcement_generation", "corruption_detection")["reachable"]: fails.append("corruption impossible")
	if Owner.row("error_warning_surfacing", "error_surfacing_vs_swallow")["reachable"] != true: fails.append("meta-invariant reachable")
	if Owner.row("combat_event_reports", "retry_idempotence")["behaviour"] == Owner.row("combat_event_reports", "rollback_vs_forward_repair")["behaviour"]: fails.append("retry distinct from repair")
	if Owner.row("siege_list", "partial_failure")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_coalescing", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean failure handling")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_30_gate PASS PARTIAL census rows 32 reachable 25 VERIFY-127-01-F18-13-30-failure"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
