extends SceneTree
## Prompt 12.114 gate. PASS PARTIAL naming
## VERIFY-93-01-F18-12-114-guarantee, 70.88.
const Owner = preload("res://scripts/combat_guarantee.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['guaranteed_subject_evidenced', 'guarantor_evidenced', 'guarantee_trigger_evidenced', 'guarantee_scope_evidenced', 'guarantee_coverage_evidenced', 'guarantee_duration_evidenced', 'claim_rule_evidenced', 'display_rule_evidenced', 'recording_evidenced']:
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
			for fld in ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.88") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unguaranteed", "surface": "kill_and_death_records"})
	if og["guaranteed"] or og["no_guarantee"]: fails.append("unguaranteed")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_reports_and_attack_rows"})
	if not el["guarantor_rowed"] or el["guaranteed"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "guaranteed", "surface": "squad_and_stance_entries"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("guaranteed")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "sparring_and_battle_totals"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "wound_and_injury_listings"})
	if av["claimed"] or not av["duration_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "claimed", "surface": "combat_reports_and_attack_rows"})
	if cl["honoured"] or not cl["coverage_rowed"]: fails.append("claimed")
	var fu: Dictionary = Owner.evaluate({"variant": "honoured", "surface": "combat_reports_and_attack_rows"})
	if fu["active"] or fu["void"] or not fu["rule_rowed"]: fails.append("honoured")
	var ov: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_reports_and_attack_rows"})
	if ov["void"] or not ov["duration_rowed"]: fails.append("expired")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "wound_and_injury_listings"})
	if sg["conditional"] or sg["no_guarantee"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_guarantee", "surface": "kill_and_death_records"})
	if ns["unguaranteed"] or not ns["row_printed_explicitly"]: fails.append("no_guarantee")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "kill_and_death_records"})
	if uk["state"] != "unknown" or uk["assumed_guaranteed"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "honoured_presented_void_hazard", "surface": "combat_reports_and_attack_rows"})
	if not rh["void"] or rh["honoured"] or rh["second_case_silent"]: fails.append("honoured_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_unguaranteed_hazard", "surface": "wound_and_injury_listings"})
	if not oh["expired"] or oh["unguaranteed"]: fails.append("expired_returns_unguaranteed_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_guarantor_scope_hazard", "surface": "squad_and_stance_entries"})
	if not uh["guarantor_rowed"] or not uh["scope_rowed"] or uh["guaranteed"]: fails.append("unrowed_guarantor_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_guarantee_outcome_hazard", "surface": "sparring_and_battle_totals"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_guarantee_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "kill_and_death_records"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_guaranteed"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unguaranteed")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["honoured_presented_void", "expired_returns_unguaranteed", "unrowed_guarantor_scope", "invented_guarantee_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "guaranteed_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_and_death_records", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "kill_and_death_records"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_114_gate PASS PARTIAL census 45 VERIFY-93-01-F18-12-114-guarantee")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
