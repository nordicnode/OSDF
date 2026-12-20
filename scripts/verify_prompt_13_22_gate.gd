extends SceneTree
## Prompt 13.22 gate PASS PARTIAL VERIFY-119-01-F18-13-22-subject-identity
const Owner = preload("res://scripts/report_subject_identity.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_zoom_evidenced", "report_group_row_evidenced", "report_search_key_evidenced", "report_unread_aggregation_evidenced", "transform_continuity_evidenced", "alias_merge_evidenced", "post_death_row_behaviour_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["report_row_names_unit_in_text", "death_ucr_a_no_create", "ghost_attack_ucr_a", "announce_zoom_log_only"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for t in Owner.TRANSITIONS:
		for r in Owner.REFERENCES:
			for m in Owner.MINTED:
				var row: Dictionary = Owner.row(t, r, m)
				n += 1
				if not row["ok"] or row["classic"]: fails.append("row " + t + " " + r + " " + m)
				for f in ["entity_class", "identity_key_form", "heir_or_successor", "fate", "displayed_name_form", "id_reuse_epoch", "stale_reference_presentation", "entitlement"]:
					if not row.has(f) or String(row[f]) == "": fails.append("tuple " + t + " " + r + " " + f)
	if n != 48 or Owner.census()["rows"] != 48: fails.append("census")
	if Owner.row("siege", "zoom_target", "before_transition")["ok"]: fails.append("unknown transition refused")
	if Owner.row("death", "siege", "before_transition")["ok"]: fails.append("unknown reference refused")
	if Owner.row("death", "zoom_target", "whenever")["ok"]: fails.append("unknown minted refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Same identity key groups across rename/alias; namesake with
	# same displayed name never groups or takes zoom; unentitled
	# name never displayable/searchable; unread conserved.
	var same: Dictionary = Owner.assess(true, false, true, 3, 3)
	if not same["grouped"] or not same["zoom_lands_on_subject"] or not same["flags"].is_empty(): fails.append("same identity continuity")
	var namesake: Dictionary = Owner.assess(false, true, true, 2, 2)
	if namesake["grouped"] or namesake["zoom_lands_on_subject"]: fails.append("namesake negative control")
	var unentitled: Dictionary = Owner.assess(true, false, false, 1, 1)
	if unentitled["searchable"] or unentitled["displayable"]: fails.append("unentitled name guard")
	if Owner.assess(true, false, true, 3, 6)["flags"].is_empty(): fails.append("unread duplication flagged")
	if Owner.assess(true, false, true, 3, 1)["flags"].is_empty(): fails.append("unread loss flagged")
	if Owner.assess(true, false, true, -1, 0)["ok"]: fails.append("negative unread refused")
	if fails.is_empty(): print("verify_prompt_13_22_gate PASS PARTIAL census rows 48 VERIFY-119-01-F18-13-22-subject-identity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
