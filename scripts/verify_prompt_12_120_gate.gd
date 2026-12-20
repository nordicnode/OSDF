extends SceneTree
## Prompt 12.120 gate. PASS PARTIAL naming
## VERIFY-99-01-F18-12-120-registration, 70.94.
const Owner = preload("res://scripts/combat_registration_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['registered_subject_evidenced', 'registrar_evidenced', 'registration_beneficiary_evidenced', 'registration_trigger_evidenced', 'registration_scope_evidenced', 'registration_identifier_evidenced', 'registration_duration_evidenced', 'deregistration_rule_evidenced', 'registration_display_rule_evidenced', 'registration_recording_evidenced']:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 50 or c["reachable"] != 50 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 50/50/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.94") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unregistered", "surface": "combat_reports_and_totals"})
	if og["registered"] or og["no_registration"]: fails.append("unregistered")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combatants_and_squads"})
	if not el["registrar_rowed"] or el["registered"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "registered", "surface": "attacks_and_wounds"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("registered")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "weapons_and_armour_entries"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "sparring_and_battle_states"})
	if av["registered"] or not av["duration_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combatants_and_squads"})
	if cl["void"] or not cl["duration_rowed"]: fails.append("expired")
	var fu: Dictionary = Owner.evaluate({"variant": "deregistered", "surface": "combatants_and_squads"})
	if fu["void"] or not fu["rule_rowed"]: fails.append("deregistered")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combatants_and_squads"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "sparring_and_battle_states"})
	if sg["conditional"] or sg["no_registration"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_registration", "surface": "combat_reports_and_totals"})
	if ns["unregistered"] or not ns["row_printed_explicitly"]: fails.append("no_registration")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_reports_and_totals"})
	if uk["state"] != "unknown" or uk["assumed_registered"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "active_presented_void_hazard", "surface": "combatants_and_squads"})
	if not rh["void"] or rh["active"] or rh["second_case_silent"]: fails.append("active_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unregistered_hazard", "surface": "sparring_and_battle_states"})
	if not oh["expired"] or oh["unregistered"]: fails.append("expired_returns_unregistered_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_registrar_beneficiary_scope_identifier_duration_hazard", "surface": "attacks_and_wounds"})
	if not uh["registrar_rowed"] or not uh["beneficiary_rowed"] or not uh["scope_rowed"] or not uh["identifier_rowed"] or not uh["duration_rowed"] or uh["registered"]: fails.append("unrowed_registrar_beneficiary_scope_identifier_duration_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_registration_outcome_hazard", "surface": "weapons_and_armour_entries"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_registration_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_reports_and_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_registered"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unregistered")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["active_presented_void", "expired_returns_unregistered", "unrowed_registrar_beneficiary_scope_identifier_duration", "invented_registration_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "registered_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_reports_and_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_reports_and_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_120_gate PASS PARTIAL census 50 VERIFY-99-01-F18-12-120-registration")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
