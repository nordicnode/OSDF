extends SceneTree
## Prompt 13.23 gate PASS PARTIAL VERIFY-120-01-F18-13-23-metadata-ceiling
const Owner = preload("res://scripts/report_metadata_ceiling.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["unread_count_evidenced", "group_size_evidenced", "per_row_timestamp_evidenced", "ordering_metadata_evidenced", "participant_naming_metadata_evidenced", "report_zoom_evidenced", "unseen_combat_hidden_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["page_count_evidenced", "last_report_date_evidenced", "enemy_neutral_units_listed", "announce_zoom_log_only"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for f in Owner.FIELDS:
		for s in Owner.STATES:
			var row: Dictionary = Owner.row(f, s)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + f + " " + s)
			for fld in ["subject_fact_and_host", "knower_set", "per_knower_state", "learning_channel", "display_ceiling", "leakage_verdict", "inference_bound", "propagation_rule", "persistence", "correction_channel"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + f + " " + s + " " + fld)
	if n != 6 or Owner.census()["rows"] != 6: fails.append("census")
	# No ceiling row is built for a non-evidenced field.
	for f in Owner.REFUSED_FIELDS:
		if Owner.row(f, "discovered")["ok"]: fails.append("refused field rowed " + f)
	if Owner.row("page_count", "rumoured")["ok"]: fails.append("unknown state refused")
	if Owner.row("siege", "discovered")["ok"]: fails.append("unknown field refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Evidenced metadata alone is clean; any invented field or
	# unseen-hidden assertion is flagged.
	if not Owner.assess(["page_count", "last_report_date"], false)["flags"].is_empty(): fails.append("evidenced metadata clean")
	if Owner.assess(["page_count", "unread_count"], false)["flags"].is_empty(): fails.append("unread count flagged")
	if Owner.assess(["group_size"], false)["flags"].is_empty(): fails.append("group size flagged")
	if Owner.assess(["zoom_availability"], false)["flags"].is_empty(): fails.append("zoom availability flagged")
	if Owner.assess(["page_count"], true)["flags"].is_empty(): fails.append("unseen hidden flagged")
	if Owner.assess(["siege"], false)["flags"].is_empty(): fails.append("unknown field flagged")
	if fails.is_empty(): print("verify_prompt_13_23_gate PASS PARTIAL census rows 6 VERIFY-120-01-F18-13-23-metadata-ceiling"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
