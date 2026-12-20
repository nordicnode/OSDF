extends SceneTree
## Prompt 12.104 gate. PASS PARTIAL naming
## VERIFY-83-01-F18-12-104-delegation, 70.78.
const Owner = preload("res://scripts/combat_delegation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["delegated_subject_evidenced", "delegator_evidenced", "delegate_proxy_evidenced", "delegation_kind_evidenced", "scope_evidenced", "revocation_trigger_evidenced", "accountability_rule_evidenced", "display_rule_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 54 or c["reachable"] != 54 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 54/54/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["delegated_subject", "delegator", "delegate_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.78") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "direct", "surface": "combat_report_totals"})
	if og["delegated"] or og["no_delegation"]: fails.append("direct")
	var el: Dictionary = Owner.evaluate({"variant": "delegated", "surface": "combatant_squad_lists"})
	if not el["delegator_rowed"] or el["proxied"] or el["direct"]: fails.append("delegated")
	var sg: Dictionary = Owner.evaluate({"variant": "proxied", "surface": "attack_defence_totals"})
	if sg["direct"] or not sg["scope_rowed"]: fails.append("proxied")
	var sd: Dictionary = Owner.evaluate({"variant": "shared", "surface": "wound_death_entries"})
	if sd["proxied"] or not sd["kind_rowed"]: fails.append("shared")
	var dg: Dictionary = Owner.evaluate({"variant": "revoking", "surface": "sparring_lists"})
	if dg["revoked"] or dg["shared"] or not dg["trigger_named"]: fails.append("revoking")
	var rd: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "attack_defence_totals"})
	if rd["direct"] or not rd["trigger_rowed"]: fails.append("revoked")
	var rf: Dictionary = Owner.evaluate({"variant": "refused", "surface": "combat_report_totals"})
	if rf["delegated"] or rf["direct"] or not rf["rule_rowed"]: fails.append("refused")
	var ex: Dictionary = Owner.evaluate({"variant": "expired", "surface": "siege_entries"})
	if ex["delegated"] or ex["revoked"] or not ex["trigger_rowed"]: fails.append("expired")
	var ns: Dictionary = Owner.evaluate({"variant": "no_delegation", "surface": "combat_report_totals"})
	if ns["direct"] or not ns["row_printed_explicitly"]: fails.append("no_delegation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_report_totals"})
	if uk["state"] != "unknown" or uk["assumed_delegated"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "revoked_presented_delegate_hazard", "surface": "combatant_squad_lists"})
	if not rh["revoked"] or rh["delegated"] or rh["second_case_silent"]: fails.append("revoked_presented_delegate_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "revoked_returns_direct_hazard", "surface": "attack_defence_totals"})
	if not oh["revoked"] or oh["direct"]: fails.append("revoked_returns_direct_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_delegator_scope_hazard", "surface": "sparring_lists"})
	if not uh["delegator_rowed"] or not uh["scope_rowed"] or uh["delegated"]: fails.append("unrowed_delegator_scope_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_accountability_hazard", "surface": "wound_death_entries"})
	if ih["accountability_invented"] or not ih["state_preserved"]: fails.append("invented_accountability_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_report_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_delegated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "direct")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["revoked_presented_delegate", "revoked_returns_direct", "unrowed_delegator_scope", "invented_accountability"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "delegated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_report_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_report_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_104_gate PASS PARTIAL census 54 VERIFY-83-01-F18-12-104-delegation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
