extends SceneTree
## Prompt 13.27 gate PASS PARTIAL VERIFY-124-01-F18-13-27-symmetry
const Owner = preload("res://scripts/report_symmetry_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["recipient_rule_evidenced", "party_order_rule_evidenced", "wound_side_convention_evidenced", "mirrored_text_evidenced", "perspective_flip_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "attacker_defender_charge_tokens_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["subject_surface_class", "direction_form", "forward_rule_effect", "reverse_rule_effect", "back_reference", "reciprocal_obligation", "rendering_per_side", "sign_orientation_convention", "persistence"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 20 or reachable != 10 or Owner.census()["rows"] != 20 or Owner.census()["impossible"] != 10: fails.append("census")
	# Direction forms stay distinct; impossible prints impossible.
	if Owner.row("report_recipient", "both_sides")["forward_rule_effect"] == Owner.row("report_recipient", "one_sided")["forward_rule_effect"]: fails.append("both distinct from one-sided")
	if Owner.row("party_order_wording", "perspective_flipped")["reverse_rule_effect"] == Owner.row("party_order_wording", "one_sided")["reverse_rule_effect"]: fails.append("flip distinct from one-sided")
	if Owner.row("wound_side_naming", "both_sides")["reachable"]: fails.append("impossible combination")
	if Owner.row("wound_side_naming", "side_convention")["reachable"] != true: fails.append("side convention reachable")
	if Owner.row("siege_list", "both_sides")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_recipient", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean symmetry")
	if Owner.assess(true, false, false, false, false, false)["flags"].is_empty(): fails.append("one-sided both flagged")
	if Owner.assess(false, true, false, false, false, false)["flags"].is_empty(): fails.append("flip verb flagged")
	if Owner.assess(false, false, true, false, false, false)["flags"].is_empty(): fails.append("side switches flagged")
	if Owner.assess(false, false, false, true, false, false)["flags"].is_empty(): fails.append("reciprocal merged flagged")
	if Owner.assess(false, false, false, false, true, false)["flags"].is_empty(): fails.append("inverse exact undo flagged")
	if Owner.assess(false, false, false, false, false, true)["flags"].is_empty(): fails.append("mirrored assumed flagged")
	if fails.is_empty(): print("verify_prompt_13_27_gate PASS PARTIAL census rows 20 reachable 10 VERIFY-124-01-F18-13-27-symmetry"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
