extends SceneTree
## Prompt 12.113 gate. PASS PARTIAL naming
## VERIFY-92-01-F18-12-113-commitment, 70.87.
const Owner = preload("res://scripts/combat_commitment.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['committed_subject_evidenced', 'committing_party_evidenced', 'commitment_trigger_evidenced', 'commitment_scope_evidenced', 'commitment_duration_evidenced', 'release_rule_evidenced', 'breach_consequence_evidenced', 'display_rule_evidenced', 'recording_evidenced']:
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
			for fld in ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.87") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "uncommitted", "surface": "combat_status_displays"})
	if og["committed"] or og["no_commitment"]: fails.append("uncommitted")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_report_entries"})
	if not el["party_rowed"] or el["committed"] or el["breached"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "committed", "surface": "attack_and_defence_rows"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("committed")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "sparring_and_training_entries"})
	if im["breached"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "wound_and_injury_lists"})
	if av["fulfilled"] or not av["duration_rowed"]: fails.append("active")
	var fu: Dictionary = Owner.evaluate({"variant": "fulfilled", "surface": "combat_report_entries"})
	if fu["active"] or fu["breached"] or not fu["rule_rowed"]: fails.append("fulfilled")
	var ov: Dictionary = Owner.evaluate({"variant": "expired", "surface": "combat_report_entries"})
	if ov["released"] or not ov["duration_rowed"]: fails.append("expired")
	var ex: Dictionary = Owner.evaluate({"variant": "released", "surface": "attack_and_defence_rows"})
	if ex["expired"] or ex["no_commitment"] or not ex["rule_rowed"]: fails.append("released")
	var sg: Dictionary = Owner.evaluate({"variant": "breached", "surface": "wound_and_injury_lists"})
	if sg["conditional"] or sg["no_commitment"] or not sg["consequence_rowed"]: fails.append("breached")
	var ns: Dictionary = Owner.evaluate({"variant": "no_commitment", "surface": "combat_status_displays"})
	if ns["uncommitted"] or not ns["row_printed_explicitly"]: fails.append("no_commitment")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_status_displays"})
	if uk["state"] != "unknown" or uk["assumed_committed"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "fulfilled_presented_breached_hazard", "surface": "combat_report_entries"})
	if not rh["breached"] or rh["fulfilled"] or rh["second_case_silent"]: fails.append("fulfilled_presented_breached_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "released_returns_uncommitted_hazard", "surface": "wound_and_injury_lists"})
	if not oh["released"] or oh["uncommitted"]: fails.append("released_returns_uncommitted_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_party_scope_hazard", "surface": "attack_and_defence_rows"})
	if not uh["party_rowed"] or not uh["scope_rowed"] or uh["committed"]: fails.append("unrowed_party_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_commitment_outcome_hazard", "surface": "sparring_and_training_entries"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_commitment_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_status_displays"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_committed"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "uncommitted")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["fulfilled_presented_breached", "released_returns_uncommitted", "unrowed_party_scope", "invented_commitment_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "committed_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_status_displays", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_status_displays"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_113_gate PASS PARTIAL census 45 VERIFY-92-01-F18-12-113-commitment")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
