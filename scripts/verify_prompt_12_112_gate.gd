extends SceneTree
## Prompt 12.112 gate. PASS PARTIAL naming
## VERIFY-91-01-F18-12-112-consent, 70.86.
const Owner = preload("res://scripts/combat_consent.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['consented_subject_evidenced', 'consenting_party_evidenced', 'consent_trigger_evidenced', 'consent_scope_evidenced', 'consent_duration_evidenced', 'revocation_rule_evidenced', 'refusal_consequence_evidenced', 'display_rule_evidenced', 'recording_evidenced']:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 36 or c["reachable"] != 36 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 36/36/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.86") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unasked", "surface": "sparring_and_training_entries"})
	if og["consented"] or og["no_consent"]: fails.append("unasked")
	var el: Dictionary = Owner.evaluate({"variant": "asked", "surface": "combat_reports_and_announcements"})
	if not el["party_rowed"] or el["consented"] or el["refused"]: fails.append("asked")
	var ac: Dictionary = Owner.evaluate({"variant": "consented", "surface": "squad_and_attack_orders"})
	if ac["refused"] or not ac["scope_rowed"]: fails.append("consented")
	var sg: Dictionary = Owner.evaluate({"variant": "refused", "surface": "wound_and_death_entries"})
	if sg["conditional"] or sg["no_consent"] or not sg["consequence_rowed"]: fails.append("refused")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "sparring_and_training_entries"})
	if im["refused"] or not im["scope_rowed"]: fails.append("conditional")
	var ov: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports_and_announcements"})
	if ov["revoked"] or not ov["duration_rowed"]: fails.append("expired")
	var ex: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "squad_and_attack_orders"})
	if ex["expired"] or ex["no_consent"] or not ex["rule_rowed"]: fails.append("revoked")
	var wv: Dictionary = Owner.evaluate({"variant": "withdrawn", "surface": "combat_reports_and_announcements"})
	if wv["revoked"] or not wv["rule_rowed"]: fails.append("withdrawn")
	var ns: Dictionary = Owner.evaluate({"variant": "no_consent", "surface": "sparring_and_training_entries"})
	if ns["unasked"] or not ns["row_printed_explicitly"]: fails.append("no_consent")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "sparring_and_training_entries"})
	if uk["state"] != "unknown" or uk["assumed_consented"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "granted_presented_refused_hazard", "surface": "combat_reports_and_announcements"})
	if not rh["refused"] or rh["consented"] or rh["second_case_silent"]: fails.append("granted_presented_refused_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "revoked_returns_no_consent_hazard", "surface": "wound_and_death_entries"})
	if not oh["revoked"] or oh["no_consent"]: fails.append("revoked_returns_no_consent_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_party_scope_hazard", "surface": "squad_and_attack_orders"})
	if not uh["party_rowed"] or not uh["scope_rowed"] or uh["consented"]: fails.append("unrowed_party_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_consent_outcome_hazard", "surface": "sparring_and_training_entries"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_consent_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "sparring_and_training_entries"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_consented"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unasked")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["granted_presented_refused", "revoked_returns_no_consent", "unrowed_party_scope", "invented_consent_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "consented_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("sparring_and_training_entries", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "sparring_and_training_entries"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_112_gate PASS PARTIAL census 36 VERIFY-91-01-F18-12-112-consent")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
