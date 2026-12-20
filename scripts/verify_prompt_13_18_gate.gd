extends SceneTree
## Prompt 13.18 gate PASS PARTIAL VERIFY-115-01-F18-13-18-unseen-grain
const Owner = preload("res://scripts/report_unseen_grain.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["off_embark_abstract_report_evidenced", "count_resolved_report_evidenced", "witnessed_unwitnessed_grain_evidenced", "grain_detail_ceiling_evidenced", "materialisation_trigger_evidenced", "loss_ledger_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_per_unit_reports", "ucr_a_appends_creates_none", "flat_row_per_unit_view_report", "historical_legends_gated_show_all_history", "reports_bind", "announce_zoom_binds"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for c in Owner.CLASSIC_CLASSES:
		for t in Owner.TRANSITIONS:
			var r: Dictionary = Owner.row(c, t)
			n += 1
			if not r["ok"] or not r["classic"]: fails.append("row " + c + " " + t)
			for f in ["grain", "cadence_tier", "materialisation_trigger", "loss_ledger", "count_individual_boundary", "conservation", "representation_before", "representation_after", "remainder_fate", "report_lines", "zoom", "casualty_reconciliation"]:
				if not r.has(f) or String(r[f]) == "": fails.append("tuple " + c + " " + t + " " + f)
	if n != 12 or Owner.census()["rows"] != 12: fails.append("census")
	for c in Owner.NON_CLASSIC:
		if Owner.row(c, "emission")["ok"] or Owner.assess({"class": c})["ok"]: fails.append("non-classic refused " + c)
	if Owner.row("on_map_combat", "materialise")["ok"]: fails.append("unknown transition refused")
	if Owner.row("siege", "emission")["ok"]: fails.append("unknown class refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	var a: Dictionary = Owner.assess({"class": "on_map_combat", "grain": "individual", "detail": "blow_by_blow", "starting": 10, "materialised": 7, "remainder": 2, "losses": 1, "casualties_shown": 3, "casualties_actual": 3})
	if not a["detail_ok"] or not a["conserved"] or not a["casualties_reconciled"]: fails.append("individual assess")
	var b: Dictionary = Owner.assess({"class": "hunting", "grain": "count", "detail": "blow_by_blow", "starting": 5, "materialised": 5, "remainder": 0, "losses": 0})
	if b["detail_ok"]: fails.append("detail finer than grain refused")
	var d: Dictionary = Owner.assess({"class": "sparring", "starting": 10, "materialised": 6, "remainder": 2, "losses": 1, "casualties_shown": 2, "casualties_actual": 3})
	if d["conserved"] or d["casualties_reconciled"]: fails.append("conservation/casualty mismatch flagged")
	if fails.is_empty(): print("verify_prompt_13_18_gate PASS PARTIAL census rows 12 VERIFY-115-01-F18-13-18-unseen-grain"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
