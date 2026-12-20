extends SceneTree
## Prompt 12.122 gate. PASS PARTIAL naming
## VERIFY-101-01-F18-12-122-summons, 70.96.
const Owner = preload("res://scripts/combat_summons_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['summoned_subject_evidenced', 'summoner_evidenced', 'summoned_party_evidenced', 'summons_beneficiary_evidenced', 'summons_trigger_evidenced', 'summons_scope_evidenced', 'summons_deadline_evidenced', 'excuse_rule_evidenced', 'summons_display_rule_evidenced', 'summons_recording_evidenced']:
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
			for fld in ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.96") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unsummoned", "surface": "kill_and_casualty_totals"})
	if og["summoned"] or og["no_summons"]: fails.append("unsummoned")
	var el: Dictionary = Owner.evaluate({"variant": "issued", "surface": "combat_reports_and_sparring_lists"})
	if not el["summoner_rowed"] or el["summoned"] or el["void"]: fails.append("issued")
	var ac: Dictionary = Owner.evaluate({"variant": "summoned", "surface": "squad_and_order_entries"})
	if ac["issued"] or not ac["scope_rowed"]: fails.append("summoned")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "wound_and_injury_records"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "acknowledged", "surface": "weapon_and_armour_displays"})
	if av["void"] or not av["deadline_rowed"]: fails.append("acknowledged")
	var cl: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports_and_sparring_lists"})
	if cl["void"] or not cl["deadline_rowed"]: fails.append("expired")
	var fu: Dictionary = Owner.evaluate({"variant": "excused", "surface": "combat_reports_and_sparring_lists"})
	if fu["void"] or not fu["rule_rowed"]: fails.append("excused")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_reports_and_sparring_lists"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "weapon_and_armour_displays"})
	if sg["conditional"] or sg["no_summons"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_summons", "surface": "kill_and_casualty_totals"})
	if ns["unsummoned"] or not ns["row_printed_explicitly"]: fails.append("no_summons")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "kill_and_casualty_totals"})
	if uk["state"] != "unknown" or uk["assumed_summoned"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "acknowledged_presented_void_hazard", "surface": "combat_reports_and_sparring_lists"})
	if not rh["void"] or rh["acknowledged"] or rh["second_case_silent"]: fails.append("acknowledged_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unsummoned_hazard", "surface": "weapon_and_armour_displays"})
	if not oh["expired"] or oh["unsummoned"]: fails.append("expired_returns_unsummoned_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_summoner_beneficiary_scope_deadline_hazard", "surface": "squad_and_order_entries"})
	if not uh["summoner_rowed"] or not uh["beneficiary_rowed"] or not uh["scope_rowed"] or not uh["summoned_party_rowed"] or not uh["deadline_rowed"] or uh["summoned"]: fails.append("unrowed_summoner_beneficiary_scope_deadline_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_summons_outcome_hazard", "surface": "wound_and_injury_records"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_summons_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "kill_and_casualty_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_summoned"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unsummoned")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["acknowledged_presented_void", "expired_returns_unsummoned", "unrowed_summoner_beneficiary_scope_deadline", "invented_summons_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "summoned_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_and_casualty_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "kill_and_casualty_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_122_gate PASS PARTIAL census 50 VERIFY-101-01-F18-12-122-summons")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
