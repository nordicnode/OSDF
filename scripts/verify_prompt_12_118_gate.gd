extends SceneTree
## Prompt 12.118 gate. PASS PARTIAL naming
## VERIFY-97-02-F18-12-118-custody, 70.92.
const Owner = preload("res://scripts/combat_custody_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['held_subject_evidenced', 'custodian_evidenced', 'depositor_evidenced', 'custody_trigger_evidenced', 'custody_scope_evidenced', 'release_condition_evidenced', 'custody_duration_evidenced', 'custody_display_rule_evidenced', 'custody_recording_evidenced']:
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
			for fld in ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.92") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unheld", "surface": "kill_and_casualty_totals"})
	if og["held"] or og["no_custody"]: fails.append("unheld")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_and_sparring_reports"})
	if not el["custodian_rowed"] or el["held"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "held", "surface": "wound_and_injury_listings"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("held")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "weapon_and_armour_entries"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "squad_combat_orders"})
	if av["held"] or not av["duration_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "released", "surface": "combat_and_sparring_reports"})
	if cl["void"] or not cl["release_rowed"]: fails.append("released")
	var fu: Dictionary = Owner.evaluate({"variant": "reclaimed", "surface": "combat_and_sparring_reports"})
	if fu["void"] or not fu["scope_rowed"]: fails.append("reclaimed")
	var ov: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_and_sparring_reports"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("refused")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "squad_combat_orders"})
	if sg["conditional"] or sg["no_custody"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_custody", "surface": "kill_and_casualty_totals"})
	if ns["unheld"] or not ns["row_printed_explicitly"]: fails.append("no_custody")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "kill_and_casualty_totals"})
	if uk["state"] != "unknown" or uk["assumed_held"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "active_presented_void_hazard", "surface": "combat_and_sparring_reports"})
	if not rh["void"] or rh["active"] or rh["second_case_silent"]: fails.append("active_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "released_returns_unheld_hazard", "surface": "squad_combat_orders"})
	if not oh["released"] or oh["unheld"]: fails.append("released_returns_unheld_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_custodian_scope_duration_hazard", "surface": "wound_and_injury_listings"})
	if not uh["custodian_rowed"] or not uh["scope_rowed"] or not uh["duration_rowed"] or uh["held"]: fails.append("unrowed_custodian_scope_duration_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_custody_outcome_hazard", "surface": "weapon_and_armour_entries"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_custody_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "kill_and_casualty_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_held"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unheld")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["active_presented_void", "released_returns_unheld", "unrowed_custodian_scope_duration", "invented_custody_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "held_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_and_casualty_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "kill_and_casualty_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_118_gate PASS PARTIAL census 45 VERIFY-97-02-F18-12-118-custody")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
