extends SceneTree
## Prompt 13.28 gate PASS PARTIAL VERIFY-125-01-F18-13-28-boundary
const Owner = preload("res://scripts/report_boundary_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_coalescing_count_evidenced", "spam_cap_evidenced", "severity_cutoff_evidenced", "retention_limit_evidenced", "exact_at_threshold_evidenced"]:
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
			for fld in ["subject_value_class", "boundary_form", "threshold_value_unit", "behaviour_below", "behaviour_at", "behaviour_above", "approach_from_below", "approach_from_above", "boundary_ownership", "overflow_fate_discarded", "rounding", "persistence"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
			if row["reachable"] and (row["behaviour_below"] == row["behaviour_at"] or row["behaviour_at"] == row["behaviour_above"]): fails.append("below/at/above distinct " + s + " " + f)
	if n != 28 or reachable != 11 or Owner.census()["rows"] != 28 or Owner.census()["impossible"] != 17: fails.append("census")
	if Owner.row("severity_cutoff", "inclusive_edge")["behaviour_at"] == Owner.row("severity_cutoff", "exclusive_edge")["behaviour_at"]: fails.append("inclusive distinct from exclusive")
	if Owner.row("coalescing_count", "exclusive_edge")["reachable"]: fails.append("impossible combination")
	if Owner.row("retention_limit", "overflow_drop")["reachable"] != true: fails.append("retention overflow reachable")
	if Owner.row("siege_list", "cap")["ok"]: fails.append("unknown surface refused")
	if Owner.row("spam_cap", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean boundary")
	if Owner.assess(true, false, false, false, false, false)["flags"].is_empty(): fails.append("vanishes flagged")
	if Owner.assess(false, true, false, false, false, false)["flags"].is_empty(): fails.append("duplicates flagged")
	if Owner.assess(false, false, true, false, false, false)["flags"].is_empty(): fails.append("drops newest flagged")
	if Owner.assess(false, false, false, true, false, false)["flags"].is_empty(): fails.append("excludes exact flagged")
	if Owner.assess(false, false, false, false, true, false)["flags"].is_empty(): fails.append("off by one flagged")
	if Owner.assess(false, false, false, false, false, true)["flags"].is_empty(): fails.append("silent truncate flagged")
	if fails.is_empty(): print("verify_prompt_13_28_gate PASS PARTIAL census rows 28 reachable 11 VERIFY-125-01-F18-13-28-boundary"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
