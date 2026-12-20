extends SceneTree
## Prompt 13.33 gate PASS PARTIAL VERIFY-130-01-F18-13-33-selection
const Owner = preload("res://scripts/report_selection_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["candidate_pool_evidenced", "eligibility_filters_evidenced", "ranking_criteria_evidenced", "tie_breaking_evidenced", "exclusion_kinds_evidenced", "selection_persistence_evidenced", "empty_pool_outcome_evidenced"]:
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
			for fld in ["selection_site_chooser", "candidate_pool", "eligibility_filters", "ranking_criteria", "tie_breaking", "exclusion_kinds", "empty_pool_outcome", "persistence_invalidation", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 24 or reachable != 22 or Owner.census()["rows"] != 24 or Owner.census()["impossible"] != 2: fails.append("census")
	if Owner.row("combat_reports", "exclusion_kind")["reachable"]: fails.append("impossible combination")
	if Owner.row("announcements", "exclusion_kind")["reachable"]: fails.append("announcements exclusion impossible")
	if Owner.row("report_coalescing", "exclusion_kind")["reachable"] != true: fails.append("coalescing exclusion reachable")
	if Owner.row("report_browsing", "persistence_reselection")["behaviour"] == Owner.row("report_browsing", "ranking_criteria")["behaviour"]: fails.append("persistence distinct from ranking")
	if Owner.row("siege_list", "pool_definition")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_browsing", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean selection")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_33_gate PASS PARTIAL census rows 24 reachable 22 VERIFY-130-01-F18-13-33-selection"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
