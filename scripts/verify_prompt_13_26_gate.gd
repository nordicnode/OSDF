extends SceneTree
## Prompt 13.26 gate PASS PARTIAL VERIFY-123-01-F18-13-26-absence
const Owner = preload("res://scripts/report_absence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_filter_search_evidenced", "expired_to_zero_form_evidenced", "witnessless_form_evidenced", "missing_subject_form_evidenced", "zero_count_form_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "empty_reports_text_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["subject_surface_class", "absence_form", "empty_container_behaviour", "no_target_owner_witness_form", "missing_entity_reference", "behaviour", "empty_state_text", "count_form", "negation_wording", "default_source", "persistence"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 20 or reachable != 9 or Owner.census()["rows"] != 20 or Owner.census()["impossible"] != 11: fails.append("census")
	# Distinct forms stay distinct; impossible prints impossible.
	if Owner.row("report_list", "never_any")["empty_state_text"] == Owner.row("report_list", "filtered_empty")["empty_state_text"]: fails.append("filtered distinct from never-any")
	if Owner.row("report_list", "expired_deleted_to_zero")["empty_state_text"] == Owner.row("report_list", "never_any")["empty_state_text"]: fails.append("expired distinct from never-any")
	if Owner.row("combat_event", "never_any")["reachable"]: fails.append("impossible combination")
	if Owner.row("report_subject", "missing_subject")["reachable"] != true: fails.append("missing subject reachable")
	if Owner.row("siege_list", "never_any")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_list", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean absence")
	if Owner.assess(true, false, false, false, false, false)["flags"].is_empty(): fails.append("filtered identical flagged")
	if Owner.assess(false, true, false, false, false, false)["flags"].is_empty(): fails.append("blank witnessless flagged")
	if Owner.assess(false, false, true, false, false, false)["flags"].is_empty(): fails.append("zero blank flagged")
	if Owner.assess(false, false, false, true, false, false)["flags"].is_empty(): fails.append("missing deletes flagged")
	if Owner.assess(false, false, false, false, true, false)["flags"].is_empty(): fails.append("empty collapsed flagged")
	if Owner.assess(false, false, false, false, false, true)["flags"].is_empty(): fails.append("default as present flagged")
	if fails.is_empty(): print("verify_prompt_13_26_gate PASS PARTIAL census rows 20 reachable 9 VERIFY-123-01-F18-13-26-absence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
