extends SceneTree
## Prompt 13.42 gate PASS PARTIAL VERIFY-139-01-F18-13-42-representation
const Owner = preload("res://scripts/report_representation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["represented_subject_evidenced", "representation_medium_form_evidenced", "encoding_scheme_evidenced", "notation_syntax_evidenced", "canonical_form_evidenced", "fidelity_loss_ambiguity_evidenced", "parsing_decoding_evidenced", "display_vs_stored_divergence_evidenced", "format_versioning_migration_evidenced", "representation_recording_evidenced"]:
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
			for fld in ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "format_versioning_migration", "representation_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 40 or reachable != 37 or Owner.census()["rows"] != 40 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_announcement_generation", "format_versioning_migration")["reachable"]: fails.append("impossible combination")
	if Owner.row("report_list_display", "format_versioning_migration")["reachable"]: fails.append("display migration impossible")
	if Owner.row("report_subject_linking", "format_versioning_migration")["reachable"]: fails.append("linking migration impossible")
	if Owner.row("report_persistence_pruning", "format_versioning_migration")["reachable"] != true: fails.append("persistence migration reachable")
	if Owner.row("report_list_display", "fidelity_loss_ambiguity")["behaviour"] == Owner.row("report_list_display", "canonical_form")["behaviour"]: fails.append("lossy distinct from exact")
	if Owner.row("report_subject_linking", "notation_syntax")["behaviour"] == Owner.row("report_subject_linking", "represented_subject")["behaviour"]: fails.append("notation distinct from subject")
	if Owner.row("siege_list", "represented_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_list_display", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean representation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_42_gate PASS PARTIAL census rows 40 reachable 37 VERIFY-139-01-F18-13-42-representation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
