extends SceneTree
## Prompt 13.32 gate PASS PARTIAL VERIFY-129-01-F18-13-32-equivalence
const Owner = preload("res://scripts/report_equivalence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["equivalence_class_evidenced", "counts_as_rule_evidenced", "fungibility_evidenced", "near_equivalence_evidenced", "substitution_cost_loss_evidenced", "equivalence_breaking_evidenced", "equivalence_persistence_evidenced"]:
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
			for fld in ["thing_equivalence_classes", "counts_as_rule", "fungible_vs_individual", "exact_vs_near", "substitution_cost_loss", "equivalence_breaking", "equivalence_persistence", "unknown_representation", "persistence", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 24 or reachable != 22 or Owner.census()["rows"] != 24 or Owner.census()["impossible"] != 2: fails.append("census")
	if Owner.row("announcement_generation", "equivalence_persistence")["reachable"]: fails.append("impossible combination")
	if Owner.row("error_warning_surfacing", "equivalence_persistence")["reachable"]: fails.append("surfacing persistence impossible")
	if Owner.row("report_coalescing", "substitution_cost_loss")["reachable"] != true: fails.append("coalescing substitution reachable")
	if Owner.row("combat_event_reports", "near_vs_exact_equivalence")["behaviour"] == Owner.row("combat_event_reports", "counts_as_rule")["behaviour"]: fails.append("near distinct from counts-as")
	if Owner.row("siege_list", "counts_as_rule")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_coalescing", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean equivalence")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_32_gate PASS PARTIAL census rows 24 reachable 22 VERIFY-129-01-F18-13-32-equivalence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
