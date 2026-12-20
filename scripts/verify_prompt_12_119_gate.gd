extends SceneTree
## Prompt 12.119 gate. PASS PARTIAL naming
## VERIFY-98-01-F18-12-119-attestation, 70.93.
const Owner = preload("res://scripts/combat_attestation_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['attested_subject_evidenced', 'attester_evidenced', 'attestation_beneficiary_evidenced', 'attestation_trigger_evidenced', 'attestation_scope_evidenced', 'attestation_validity_period_evidenced', 'revocation_rule_evidenced', 'attestation_display_rule_evidenced', 'attestation_recording_evidenced']:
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
			for fld in ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.93") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unattested", "surface": "combat_reports"})
	if og["attested"] or og["no_attestation"]: fails.append("unattested")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_entries"})
	if not el["attester_rowed"] or el["attested"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "attested", "surface": "wound_states"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("attested")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "attack_and_defence_listings"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "squad_orders"})
	if av["attested"] or not av["validity_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_entries"})
	if cl["void"] or not cl["validity_rowed"]: fails.append("expired")
	var fu: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "combat_entries"})
	if fu["void"] or not fu["scope_rowed"]: fails.append("revoked")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_entries"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "squad_orders"})
	if sg["conditional"] or sg["no_attestation"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_attestation", "surface": "combat_reports"})
	if ns["unattested"] or not ns["row_printed_explicitly"]: fails.append("no_attestation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_reports"})
	if uk["state"] != "unknown" or uk["assumed_attested"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "active_presented_void_hazard", "surface": "combat_entries"})
	if not rh["void"] or rh["active"] or rh["second_case_silent"]: fails.append("active_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "revoked_returns_unattested_hazard", "surface": "squad_orders"})
	if not oh["revoked"] or oh["unattested"]: fails.append("revoked_returns_unattested_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_attester_beneficiary_scope_validity_hazard", "surface": "wound_states"})
	if not uh["attester_rowed"] or not uh["beneficiary_rowed"] or not uh["scope_rowed"] or not uh["validity_rowed"] or uh["attested"]: fails.append("unrowed_attester_beneficiary_scope_validity_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_attestation_outcome_hazard", "surface": "attack_and_defence_listings"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_attestation_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_reports"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_attested"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unattested")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["active_presented_void", "revoked_returns_unattested", "unrowed_attester_beneficiary_scope_validity", "invented_attestation_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "attested_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_reports", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_reports"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_119_gate PASS PARTIAL census 45 VERIFY-98-01-F18-12-119-attestation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
