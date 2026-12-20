extends SceneTree
## Prompt 13.34 gate PASS PARTIAL VERIFY-131-01-F18-13-34-topology
const Owner = preload("res://scripts/report_topology_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["component_graph_evidenced", "adjacency_edges_evidenced", "citation_reachability_evidenced", "enclosure_test_evidenced", "barrier_portal_states_evidenced", "split_merge_events_evidenced", "orphaned_entry_handling_evidenced"]:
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
			for fld in ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "barrier_portal_states", "split_merge_events", "disconnected_handling", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 28 or reachable != 25 or Owner.census()["rows"] != 28 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcements", "barrier_portal_states")["reachable"]: fails.append("impossible combination")
	if Owner.row("job_cancellation_reports", "enclosure_test")["reachable"]: fails.append("cancellation enclosure impossible")
	if Owner.row("job_cancellation_reports", "barrier_portal_states")["reachable"]: fails.append("cancellation barrier impossible")
	if Owner.row("combat_reports", "barrier_portal_states")["reachable"] != true: fails.append("combat barrier reachable")
	if Owner.row("report_display_zoom", "disconnected_handling")["behaviour"] == Owner.row("report_display_zoom", "reachability_predicate")["behaviour"]: fails.append("disconnected distinct from reachability")
	if Owner.row("siege_list", "component_definition")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean topology")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_34_gate PASS PARTIAL census rows 28 reachable 25 VERIFY-131-01-F18-13-34-topology"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
