extends SceneTree
## Prompt 13.24 gate PASS PARTIAL VERIFY-121-01-F18-13-24-lifecycle-transitions
const Owner = preload("res://scripts/report_lifecycle_transitions.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["unread_state_evidenced", "read_state_evidenced", "read_state_survives_save_load_evidenced", "expired_state_evidenced", "archived_state_evidenced", "deleted_state_evidenced", "residue_ledger_evidenced", "reversal_route_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["listed_row_evidenced", "viewed_via_enter_evidenced", "ucr_association_evidenced", "ucr_a_no_create_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for c in Owner.CLASSES:
		for s in Owner.STATES:
			var row: Dictionary = Owner.row(c, s)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + s)
			for fld in ["entity_state_census", "entry_guard", "exit_guard", "reversible_or_absorbing", "interrupted_transition_fate", "residue_ledger", "history_memory_reference_residue", "dangling_reference_successor", "save_load_mode_fate"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + c + " " + s + " " + fld)
	if n != 6 or Owner.census()["rows"] != 6: fails.append("census")
	# No lifecycle row is built for an unpinned/invented state.
	for s in Owner.REFUSED_STATES:
		if Owner.row("combat", s)["ok"]: fails.append("refused state rowed " + s)
	if Owner.row("siege", "listed")["ok"]: fails.append("unknown class refused")
	if Owner.row("combat", "pinned")["ok"]: fails.append("unknown state refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Evidenced states and routing alone are clean; any invented
	# state or hazard behaviour is flagged.
	if not Owner.assess(["listed", "viewed_via_enter"], false, false, false, false)["flags"].is_empty(): fails.append("evidenced lifecycle clean")
	if Owner.assess(["read"], false, false, false, false)["flags"].is_empty(): fails.append("read state flagged")
	if Owner.assess(["deleted"], false, false, false, false)["flags"].is_empty(): fails.append("deleted state flagged")
	if Owner.assess(["listed"], true, false, false, false)["flags"].is_empty(): fails.append("ucr_a creates flagged")
	if Owner.assess(["listed"], false, true, false, false)["flags"].is_empty(): fails.append("deleted reappears flagged")
	if Owner.assess(["listed"], false, false, true, false)["flags"].is_empty(): fails.append("expired listed live flagged")
	if Owner.assess(["listed"], false, false, false, true)["flags"].is_empty(): fails.append("residue dangles flagged")
	if Owner.assess(["pinned"], false, false, false, false)["flags"].is_empty(): fails.append("unknown state flagged")
	if fails.is_empty(): print("verify_prompt_13_24_gate PASS PARTIAL census rows 6 VERIFY-121-01-F18-13-24-lifecycle-transitions"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
