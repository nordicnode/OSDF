extends SceneTree
## Prompt 13.31 gate PASS PARTIAL VERIFY-128-01-F18-13-31-provenance
const Owner = preload("res://scripts/report_provenance_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["origin_record_evidenced", "derivation_chain_evidenced", "source_attribution_evidenced", "copy_distinction_evidenced", "inherited_acquired_evidenced", "forgery_detection_evidenced", "lineage_persistence_evidenced"]:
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
			for fld in ["thing_provenance_classes", "origin_originator", "derivation_chain", "copied_vs_original", "inherited_vs_acquired", "loss_forgery", "lineage_persistence", "unknown_representation", "persistence", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 24 or reachable != 22 or Owner.census()["rows"] != 24 or Owner.census()["impossible"] != 2: fails.append("census")
	if Owner.row("announcement_generation", "inherited_vs_acquired")["reachable"]: fails.append("impossible combination")
	if Owner.row("error_warning_surfacing", "inherited_vs_acquired")["reachable"]: fails.append("surfacing inherited impossible")
	if Owner.row("report_coalescing", "copied_vs_original")["reachable"] != true: fails.append("coalescing copy reachable")
	if Owner.row("combat_event_reports", "copied_vs_original")["behaviour"] == Owner.row("combat_event_reports", "source_attribution")["behaviour"]: fails.append("copy distinct from attribution")
	if Owner.row("siege_list", "origin_derivation_chain")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_coalescing", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean provenance")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_31_gate PASS PARTIAL census rows 24 reachable 22 VERIFY-128-01-F18-13-31-provenance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
