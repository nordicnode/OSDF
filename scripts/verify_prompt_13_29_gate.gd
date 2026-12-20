extends SceneTree
## Prompt 13.29 gate PASS PARTIAL VERIFY-126-01-F18-13-29-aggregation
const Owner = preload("res://scripts/report_aggregation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_category_total_evidenced", "category_rollup_evidenced", "per_actor_total_evidenced", "average_or_weighted_evidenced", "emergent_total_evidenced", "shared_member_rule_evidenced"]:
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
			for fld in ["whole_member_classes", "aggregation_form", "behaviour", "member_set_exclusions", "shared_member_double_counting", "part_whole_attribution", "emergent_vs_summed", "decomposition_recomposition", "display_vs_member_truth", "persistence"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 32 or reachable != 17 or Owner.census()["rows"] != 32 or Owner.census()["impossible"] != 15: fails.append("census")
	if Owner.MEMBERSHIP.size() != 3: fails.append("membership rows")
	var mem: Array = Owner.MEMBERSHIP.values()
	if mem[0] == mem[1] or mem[1] == mem[2] or mem[0] == mem[2]: fails.append("membership distinct")
	if Owner.row("category_totals", "emergent_total")["reachable"]: fails.append("impossible combination")
	if Owner.row("coalesced_report_counts", "weighted_rollup")["reachable"]: fails.append("weighted impossible")
	if Owner.row("per_actor_vs_per_event_counts", "average")["reachable"] != true: fails.append("average reachable")
	if Owner.row("per_actor_vs_per_event_counts", "average")["behaviour"] == Owner.row("per_actor_vs_per_event_counts", "sum")["behaviour"]: fails.append("sum distinct from average")
	if Owner.row("siege_list", "sum")["ok"]: fails.append("unknown surface refused")
	if Owner.row("category_totals", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean aggregation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_29_gate PASS PARTIAL census rows 32 reachable 17 VERIFY-126-01-F18-13-29-aggregation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
