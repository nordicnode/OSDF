extends SceneTree
## Prompt 13.19 gate PASS PARTIAL VERIFY-116-01-F18-13-19-group-expansion
const Owner = preload("res://scripts/report_group_expansion.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_group_rows_evidenced", "report_group_count_evidenced", "report_expansion_evidenced", "unread_aggregation_evidenced", "count_saturation_evidenced", "live_query_vs_stored_counter_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["reports_flat_one_row_per_report", "duplicates_uncollapsed", "announcement_repeat_collapse_xn", "collapse_not_saturating_below_395", "reports_bind_r_no_count", "announce_zoom_binds"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.CLASSIC_SURFACES:
		for t in Owner.TRANSITIONS:
			var r: Dictionary = Owner.row(s, t)
			n += 1
			if not r["ok"] or not r["classic"]: fails.append("row " + s + " " + t)
			for f in ["verdict", "grain", "cadence_tier", "materialisation_trigger", "loss_ledger", "count_individual_boundary", "conservation", "representation_before", "representation_after", "remainder_fate", "count_source", "display_cap"]:
				if not r.has(f) or String(r[f]) == "": fails.append("tuple " + s + " " + t + " " + f)
	if n != 12 or Owner.census()["rows"] != 12: fails.append("census")
	for t in ["grouping", "expansion", "arrival_while_expanded", "count_display_flood"]:
		if not String(Owner.row("reports_flat", t)["verdict"]).begins_with("impossible"): fails.append("reports impossible " + t)
	for c in Owner.NON_CLASSIC:
		if Owner.row(c, "grouping")["ok"] or Owner.assess({"surface": c})["ok"]: fails.append("non-classic refused " + c)
	if Owner.row("reports_flat", "materialise")["ok"]: fails.append("unknown transition refused")
	if Owner.row("siege", "grouping")["ok"]: fails.append("unknown surface refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	var a: Dictionary = Owner.assess({"surface": "announcements_repeat_collapse", "shown_count": 395, "expandable_members": 395, "starting": 395, "materialised": 395, "remainder": 0, "losses": 0, "duplicate_rows": 3, "distinct_reports": 3})
	if not a["count_matches_members"] or not a["duplicates_uncollapsed"] or not a["conserved"] or a["silent_saturation"]: fails.append("x395 assess")
	var b: Dictionary = Owner.assess({"surface": "announcements_repeat_collapse", "shown_count": 99, "expandable_members": 395, "starting": 395, "materialised": 99, "remainder": 0, "losses": 0})
	if b["count_matches_members"] or not b["silent_saturation"] or b["conserved"]: fails.append("saturation flagged")
	var d: Dictionary = Owner.assess({"surface": "reports_flat", "shown_count": 0, "expandable_members": 0, "duplicate_rows": 2, "distinct_reports": 5})
	if d["duplicates_uncollapsed"]: fails.append("collapsed duplicates flagged")
	if fails.is_empty(): print("verify_prompt_13_19_gate PASS PARTIAL census rows 12 VERIFY-116-01-F18-13-19-group-expansion"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
