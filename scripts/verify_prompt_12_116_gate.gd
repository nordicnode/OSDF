extends SceneTree
## Prompt 12.116 gate. PASS PARTIAL naming
## VERIFY-95-01-F18-12-116-ratification, 70.90.
const Owner = preload("res://scripts/combat_ratification_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['ratified_subject_evidenced', 'ratifier_evidenced', 'original_actor_evidenced', 'ratification_trigger_evidenced', 'ratification_scope_evidenced', 'effective_date_evidenced', 'refusal_rule_evidenced', 'ratification_display_rule_evidenced', 'ratification_recording_evidenced']:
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
			for fld in ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.90") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unratified", "surface": "battle_announcements"})
	if og["ratified"] or og["no_ratification"]: fails.append("unratified")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_reports"})
	if not el["ratifier_rowed"] or el["ratified"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "ratified", "surface": "wound_entries"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("ratified")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "sparring_and_training_lists"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "squad_orders"})
	if av["ratified"] or not av["effective_date_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "combat_reports"})
	if cl["void"] or not cl["scope_rowed"]: fails.append("revoked")
	var fu: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports"})
	if fu["void"] or not fu["effective_date_rowed"]: fails.append("expired")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_reports"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "squad_orders"})
	if sg["conditional"] or sg["no_ratification"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_ratification", "surface": "battle_announcements"})
	if ns["unratified"] or not ns["row_printed_explicitly"]: fails.append("no_ratification")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "battle_announcements"})
	if uk["state"] != "unknown" or uk["assumed_ratified"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "active_presented_void_hazard", "surface": "combat_reports"})
	if not rh["void"] or rh["active"] or rh["second_case_silent"]: fails.append("active_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unratified_hazard", "surface": "squad_orders"})
	if not oh["expired"] or oh["unratified"]: fails.append("expired_returns_unratified_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_ratifier_original_actor_scope_hazard", "surface": "wound_entries"})
	if not uh["ratifier_rowed"] or not uh["original_actor_rowed"] or not uh["scope_rowed"] or uh["ratified"]: fails.append("unrowed_ratifier_original_actor_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_ratification_outcome_hazard", "surface": "sparring_and_training_lists"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_ratification_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "battle_announcements"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_ratified"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unratified")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["active_presented_void", "expired_returns_unratified", "unrowed_ratifier_original_actor_scope", "invented_ratification_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "ratified_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("battle_announcements", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "battle_announcements"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_116_gate PASS PARTIAL census 45 VERIFY-95-01-F18-12-116-ratification")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
