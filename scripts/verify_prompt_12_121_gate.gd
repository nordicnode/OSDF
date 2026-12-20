extends SceneTree
## Prompt 12.121 gate. PASS PARTIAL naming
## VERIFY-100-01-F18-12-121-nomination, 70.95.
const Owner = preload("res://scripts/combat_nomination_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['nominated_subject_evidenced', 'nominator_evidenced', 'nomination_beneficiary_evidenced', 'nomination_trigger_evidenced', 'nomination_scope_evidenced', 'nominee_evidenced', 'nomination_term_evidenced', 'withdrawal_rule_evidenced', 'nomination_display_rule_evidenced', 'nomination_recording_evidenced']:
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
			for fld in ["nominated_subject", "nominator", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nominee", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.95") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unnominated", "surface": "battle_announcements"})
	if og["nominated"] or og["no_nomination"]: fails.append("unnominated")
	var el: Dictionary = Owner.evaluate({"variant": "proposed", "surface": "combat_reports_and_sparring_lists"})
	if not el["nominator_rowed"] or el["nominated"] or el["void"]: fails.append("proposed")
	var ac: Dictionary = Owner.evaluate({"variant": "nominated", "surface": "squad_and_equipment_entries"})
	if ac["proposed"] or not ac["scope_rowed"]: fails.append("nominated")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "wound_and_injury_records"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "confirmed", "surface": "combat_skill_listings"})
	if av["void"] or not av["term_rowed"]: fails.append("confirmed")
	var cl: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports_and_sparring_lists"})
	if cl["void"] or not cl["term_rowed"]: fails.append("expired")
	var fu: Dictionary = Owner.evaluate({"variant": "withdrawn", "surface": "combat_reports_and_sparring_lists"})
	if fu["void"] or not fu["rule_rowed"]: fails.append("withdrawn")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_reports_and_sparring_lists"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "combat_skill_listings"})
	if sg["conditional"] or sg["no_nomination"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_nomination", "surface": "battle_announcements"})
	if ns["unnominated"] or not ns["row_printed_explicitly"]: fails.append("no_nomination")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "battle_announcements"})
	if uk["state"] != "unknown" or uk["assumed_nominated"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "confirmed_presented_void_hazard", "surface": "combat_reports_and_sparring_lists"})
	if not rh["void"] or rh["confirmed"] or rh["second_case_silent"]: fails.append("confirmed_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unnominated_hazard", "surface": "combat_skill_listings"})
	if not oh["expired"] or oh["unnominated"]: fails.append("expired_returns_unnominated_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_nominator_beneficiary_scope_term_hazard", "surface": "squad_and_equipment_entries"})
	if not uh["nominator_rowed"] or not uh["beneficiary_rowed"] or not uh["scope_rowed"] or not uh["nominee_rowed"] or not uh["term_rowed"] or uh["nominated"]: fails.append("unrowed_nominator_beneficiary_scope_term_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_nomination_outcome_hazard", "surface": "wound_and_injury_records"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_nomination_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "battle_announcements"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_nominated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unnominated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["confirmed_presented_void", "expired_returns_unnominated", "unrowed_nominator_beneficiary_scope_term", "invented_nomination_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "nominated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("battle_announcements", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "battle_announcements"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_121_gate PASS PARTIAL census 50 VERIFY-100-01-F18-12-121-nomination")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
