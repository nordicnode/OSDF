extends SceneTree
## Prompt 12.123 gate. PASS PARTIAL naming
## VERIFY-102-01-F18-12-123-adjournment, 70.97.
const Owner = preload("res://scripts/combat_adjournment_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['adjourned_subject_evidenced', 'adjourner_evidenced', 'adjournment_beneficiary_evidenced', 'adjournment_trigger_evidenced', 'adjournment_scope_evidenced', 'resumption_condition_evidenced', 'adjournment_duration_evidenced', 'adjournment_display_rule_evidenced', 'adjournment_recording_evidenced']:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 45 or c["reachable"] != 45 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 45/45/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.97") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unadjourned", "surface": "combat_totals_by_unit_and_weapon"})
	if og["adjourned"] or og["no_adjournment"]: fails.append("unadjourned")
	var el: Dictionary = Owner.evaluate({"variant": "proposed", "surface": "combat_reports_and_attack_lists"})
	if not el["adjourner_rowed"] or el["adjourned"] or el["void"]: fails.append("proposed")
	var ac: Dictionary = Owner.evaluate({"variant": "adjourned", "surface": "squad_orders_and_stationing"})
	if ac["proposed"] or not ac["scope_rowed"]: fails.append("adjourned")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "wounds_blood_and_unconsciousness"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "suspended", "surface": "weapon_and_armour_states"})
	if av["void"] or not av["resumption_rowed"]: fails.append("suspended")
	var rs: Dictionary = Owner.evaluate({"variant": "resumed", "surface": "combat_reports_and_attack_lists"})
	if rs["void"] or not rs["resumption_rowed"]: fails.append("resumed")
	var cl: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports_and_attack_lists"})
	if cl["void"] or not cl["duration_rowed"]: fails.append("expired")
	var fu: Dictionary = Owner.evaluate({"variant": "recessed", "surface": "combat_reports_and_attack_lists"})
	if fu["void"] or not fu["rule_rowed"]: fails.append("recessed")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "weapon_and_armour_states"})
	if sg["conditional"] or sg["no_adjournment"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_adjournment", "surface": "combat_totals_by_unit_and_weapon"})
	if ns["unadjourned"] or not ns["row_printed_explicitly"]: fails.append("no_adjournment")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_totals_by_unit_and_weapon"})
	if uk["state"] != "unknown" or uk["assumed_adjourned"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "resumed_presented_void_hazard", "surface": "combat_reports_and_attack_lists"})
	if not rh["void"] or rh["resumed"] or rh["second_case_silent"]: fails.append("resumed_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unadjourned_hazard", "surface": "weapon_and_armour_states"})
	if not oh["expired"] or oh["unadjourned"]: fails.append("expired_returns_unadjourned_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_adjourner_beneficiary_scope_duration_hazard", "surface": "squad_orders_and_stationing"})
	if not uh["adjourner_rowed"] or not uh["beneficiary_rowed"] or not uh["scope_rowed"] or not uh["resumption_rowed"] or not uh["duration_rowed"] or uh["adjourned"]: fails.append("unrowed_adjourner_beneficiary_scope_duration_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_adjournment_outcome_hazard", "surface": "wounds_blood_and_unconsciousness"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_adjournment_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_totals_by_unit_and_weapon"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_adjourned"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unadjourned")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["resumed_presented_void", "expired_returns_unadjourned", "unrowed_adjourner_beneficiary_scope_duration", "invented_adjournment_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "adjourned_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_totals_by_unit_and_weapon", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_totals_by_unit_and_weapon"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_123_gate PASS PARTIAL census 45 VERIFY-102-01-F18-12-123-adjournment")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
