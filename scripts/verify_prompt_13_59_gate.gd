extends SceneTree
## Prompt 13.59 gate PASS PARTIAL VERIFY-156-01-F18-13-59-scope
const Owner = preload("res://scripts/report_scope_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["scoped_subject_evidenced", "scope_source_evidenced", "scope_kind_evidenced", "inclusion_rule_evidenced", "exclusion_rule_evidenced", "scope_change_trigger_evidenced", "nested_scope_handling_evidenced", "scope_display_rule_evidenced", "scope_recording_evidenced"]:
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
			for fld in ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording", "persistence", "unknown_scope", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filter_results", "scope_change_trigger")["reachable"]: fails.append("change impossible filter")
	if Owner.row("individual_report_text", "scope_change_trigger")["reachable"]: fails.append("change impossible text")
	if Owner.row("historical_report_entry", "nested_scope_handling")["reachable"]: fails.append("nested impossible historical")
	if Owner.row("announcement_list", "scope_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_list", "scoped_subject")["behaviour"] == Owner.row("announcement_list", "scope_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("announcement_list", "scope_change_trigger")["behaviour"] == Owner.row("announcement_list", "nested_scope_handling")["behaviour"]: fails.append("change distinct from nested")
	if Owner.row("announcement_list", "scope_display_rule")["behaviour"] == Owner.row("announcement_list", "scoped_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "scoped_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_list", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean scope")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_59_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-156-01-F18-13-59-scope"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
