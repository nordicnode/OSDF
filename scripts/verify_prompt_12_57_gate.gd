extends SceneTree
## Prompt 12.57 gate. PASS PARTIAL naming
## VERIFY-35.2-precedence.
const Owner = preload("res://scripts/hazard_acknowledgement_precedence.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["dig_cancel_warm_token",
			"dig_cancel_damp_token",
			"dig_cancel_pause_recenter"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["dig_cancel_box",
			"aquifer_cancel_token",
			"magma_warning_token",
			"acknowledgement_evidenced",
			"exemption_scope_evidenced",
			"exemption_duration_evidenced",
			"escalation_override_evidenced",
			"stacking_rule_evidenced",
			"exemption_marker_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 28 or c["hazards"] != 3:
		fails.append("census 28/3")
	if c["impossible"] != 7:
		fails.append("impossible 7")
	var scopes := {}
	for claimant_class in Owner.CLASSES:
		for situation in Owner.SITUATIONS:
			var r: Dictionary = Owner.row(
				claimant_class, situation)
			if not r["ok"]:
				fails.append("row ok " + claimant_class
					+ " " + situation)
				continue
			for f in ["claimant_classes",
					"rank_composition",
					"exemption_scope_duration",
					"stacking_ceiling",
					"lawful_tie_break",
					"loser_fate",
					"evaluation_order",
					"feedback_surface",
					"override_rule",
					"situation_rule"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			scopes[r["rank_composition"]] = true
			if r["template"].find("70.27") < 0:
				fails.append("template cited")
			if r["exemption_scope_duration"].find(
					"until state change") < 0:
				fails.append("duration bounded")
			if r["exemption_scope_duration"].find(
					"never permanent") < 0:
				fails.append("none permanent")
			if r["stacking_ceiling"].find(
					"one live exemption per hazard class") < 0:
				fails.append("stacking ceiling")
			if r["feedback_surface"].find(
					"marker absent") < 0:
				fails.append("marker absence printed")
			if r["impossible"] and \
					r["rank_composition"].find(
					"absent claimant class") < 0:
				fails.append("absent printed " + r["key"])
			var res: Dictionary = Owner.resolve(
				claimant_class, situation)
			if res["ack_silences_different_class"] \
					or res["escalated_stays_exempt"] \
					or res["rewarn_inside_live_exemption"] \
					or res["permanent_exemption"] \
					or res["silenced_presented_absent"] \
					or res["iteration_order_decides"]:
				fails.append("hazard fired " + r["key"])
	if scopes.size() != 4:
		fails.append("no inherited scope")
	# Check legs: acknowledge each hazard class,
	# then same-class, different-class and
	# escalated hazards inside/outside scope,
	# before/after expiry, warn or silent per row.
	for cls in ["damp", "warm", "aquifer"]:
		var first: Dictionary = Owner.resolve(
			cls, "first_warning")
		if not first["warns"]:
			fails.append("first warns " + cls)
		var same: Dictionary = Owner.resolve(
			cls, "same_hazard_recurring")
		if same["warns"]:
			fails.append("same silent " + cls)
		var diff: Dictionary = Owner.resolve(
			cls, "different_hazard_same_tile")
		if not diff["warns"]:
			fails.append("different warns " + cls)
		var esc: Dictionary = Owner.resolve(
			cls, "escalation_same_hazard")
		if not esc["warns"]:
			fails.append("escalation warns " + cls)
	var ack: Dictionary = Owner.row(
		"damp", "acknowledgement")
	if ack["situation_rule"].find(
			"absent classic surface") < 0:
		fails.append("ack absence printed")
	var esc_row: Dictionary = Owner.row(
		"warm", "escalation_same_hazard")
	if esc_row["override_rule"].find(
			"does not cover the escalated form") < 0:
		fails.append("same-tick ack no cover")
	var removal: Dictionary = Owner.row(
		"damp", "designation_removal")
	if removal["situation_rule"].find(
			"exemption ends") < 0:
		fails.append("removal expires")
	var magma: Dictionary = Owner.row(
		"magma_warning", "first_warning")
	if not magma["impossible"]:
		fails.append("magma absent class")
	for h in ["ack_silences_different_class",
			"escalated_stays_exempt",
			"rewarn_inside_live_exemption"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "first_warning")["ok"]:
		fails.append("unknown class")
	if Owner.row("damp", "bogus")["ok"]:
		fails.append("unknown situation")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_57_gate PASS PARTIAL census 28 VERIFY-35.2-precedence")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
