extends SceneTree
## Prompt 12.115 gate. PASS PARTIAL naming
## VERIFY-94-01-F18-12-115-delegation, 70.89.
const Owner = preload("res://scripts/combat_delegation_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ['delegated_subject_evidenced', 'delegator_evidenced', 'delegate_evidenced', 'delegation_trigger_evidenced', 'delegation_scope_evidenced', 'delegation_duration_evidenced', 'revocation_rule_evidenced', 'delegation_display_rule_evidenced', 'delegation_recording_evidenced']:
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
			for fld in ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.89") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "undelegated", "surface": "alert_and_burrow_orders"})
	if og["delegated"] or og["no_delegation"]: fails.append("undelegated")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "squad_and_station_orders"})
	if not el["delegator_rowed"] or el["delegated"] or el["void"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "delegated", "surface": "weapon_and_armour_assignments"})
	if ac["offered"] or not ac["scope_rowed"]: fails.append("delegated")
	var im: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "enemy_and_casualty_entries"})
	if im["void"] or not im["scope_rowed"]: fails.append("conditional")
	var av: Dictionary = Owner.evaluate({"variant": "active", "surface": "combat_reports_and_wound_lists"})
	if av["exercised"] or not av["duration_rowed"]: fails.append("active")
	var cl: Dictionary = Owner.evaluate({"variant": "exercised", "surface": "squad_and_station_orders"})
	if cl["void"] or not cl["scope_rowed"]: fails.append("exercised")
	var fu: Dictionary = Owner.evaluate({"variant": "expired", "surface": "squad_and_station_orders"})
	if fu["void"] or not fu["duration_rowed"]: fails.append("expired")
	var ov: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "squad_and_station_orders"})
	if ov["void"] or not ov["rule_rowed"]: fails.append("revoked")
	var sg: Dictionary = Owner.evaluate({"variant": "void", "surface": "combat_reports_and_wound_lists"})
	if sg["conditional"] or sg["no_delegation"] or not sg["rule_rowed"]: fails.append("void")
	var ns: Dictionary = Owner.evaluate({"variant": "no_delegation", "surface": "alert_and_burrow_orders"})
	if ns["undelegated"] or not ns["row_printed_explicitly"]: fails.append("no_delegation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "alert_and_burrow_orders"})
	if uk["state"] != "unknown" or uk["assumed_delegated"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "exercised_presented_void_hazard", "surface": "squad_and_station_orders"})
	if not rh["void"] or rh["exercised"] or rh["second_case_silent"]: fails.append("exercised_presented_void_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "expired_returns_undelegated_hazard", "surface": "combat_reports_and_wound_lists"})
	if not oh["expired"] or oh["undelegated"]: fails.append("expired_returns_undelegated_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_delegator_delegate_scope_hazard", "surface": "weapon_and_armour_assignments"})
	if not uh["delegator_rowed"] or not uh["delegate_rowed"] or not uh["scope_rowed"] or uh["delegated"]: fails.append("unrowed_delegator_delegate_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_delegation_outcome_hazard", "surface": "enemy_and_casualty_entries"})
	if ih["outcome_invented"] or not ih["state_preserved"]: fails.append("invented_delegation_outcome_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "alert_and_burrow_orders"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_delegated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "undelegated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["exercised_presented_void", "expired_returns_undelegated", "unrowed_delegator_delegate_scope", "invented_delegation_outcome"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "delegated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("alert_and_burrow_orders", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "alert_and_burrow_orders"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_115_gate PASS PARTIAL census 45 VERIFY-94-01-F18-12-115-delegation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
