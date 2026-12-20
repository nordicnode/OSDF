extends SceneTree
## Prompt 12.117 gate. PASS PARTIAL naming
## VERIFY-96-01-F18-12-117-waiver, 70.91.
const Owner = preload("res://scripts/combat_waiver_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['waived_subject_evidenced', 'waiving_party_evidenced', 'waiver_trigger_evidenced', 'waiver_scope_evidenced', 'waiver_duration_evidenced', 'reinstatement_rule_evidenced', 'waiver_consequence_evidenced', 'waiver_display_rule_evidenced', 'waiver_recording_evidenced']:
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
			for fld in ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.91") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unwaived", "surface": "battle_announcements"})
	if og["waived"] or og["no_waiver"]: fails.append("unwaived")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_reports"})
	if not el["waiving_party_rowed"] or el["waived"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "waived", "surface": "wound_entries"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("waived")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "sparring_and_training_lists"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "squad_orders"})
	if av["waived"] or not av["duration_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "reinstated", "surface": "combat_reports"})
	if cl["void"] or not cl["scope_rowed"]: fails.append("reinstated")
	var fu: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports"})
	if fu["void"] or not fu["duration_rowed"]: fails.append("expired")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_reports"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "squad_orders"})
	if sg["conditional"] or sg["no_waiver"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_waiver", "surface": "battle_announcements"})
	if ns["unwaived"] or not ns["row_printed_explicitly"]: fails.append("no_waiver")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "battle_announcements"})
	if uk["state"] != "unknown" or uk["assumed_waived"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "active_presented_void_hazard", "surface": "combat_reports"})
	if not rh["void"] or rh["active"] or rh["second_case_silent"]: fails.append("active_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unwaived_hazard", "surface": "squad_orders"})
	if not oh["expired"] or oh["unwaived"]: fails.append("expired_returns_unwaived_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_waiving_party_scope_duration_hazard", "surface": "wound_entries"})
	if not uh["waiving_party_rowed"] or not uh["scope_rowed"] or not uh["duration_rowed"] or uh["waived"]: fails.append("unrowed_waiving_party_scope_duration_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_waiver_outcome_hazard", "surface": "sparring_and_training_lists"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_waiver_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "battle_announcements"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_waived"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unwaived")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["active_presented_void", "expired_returns_unwaived", "unrowed_waiving_party_scope_duration", "invented_waiver_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "waived_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("battle_announcements", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "battle_announcements"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_117_gate PASS PARTIAL census 45 VERIFY-96-01-F18-12-117-waiver")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
