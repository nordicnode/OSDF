extends SceneTree
## Prompt 12.100 gate. PASS PARTIAL naming
## VERIFY-79-01-F18-12-100-exception, 70.74.
const Owner = preload("res://scripts/combat_exception.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "orders_exceptions_bind", "suspend_building_bind", "buildjob_suspend_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["excepted_subject_evidenced", "exception_source_evidenced", "exception_kind_evidenced", "applicability_condition_evidenced", "precedence_rule_evidenced", "expiry_revocation_trigger_evidenced", "conflict_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.74") < 0:
				fails.append("template cited")
	var gn: Dictionary = Owner.evaluate({"variant": "general", "surface": "battle_report_entries"})
	if gn["excepted"] or gn["no_exception"]: fails.append("general")
	var ex2: Dictionary = Owner.evaluate({"variant": "excepted", "surface": "combatant_cases"})
	if not ex2["source_rowed"] or ex2["expired"] or not ex2["live"]: fails.append("excepted")
	var em: Dictionary = Owner.evaluate({"variant": "exempt", "surface": "attack_cases"})
	if em["excepted"] or not em["condition_rowed"]: fails.append("exempt")
	var cd: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "wound_cases"})
	if cd["general"] or cd["overridden"] or not cd["condition_named"]: fails.append("conditional")
	var ov: Dictionary = Owner.evaluate({"variant": "overridden", "surface": "encounter_entries"})
	if ov["conditional"] or not ov["precedence_rowed"]: fails.append("overridden")
	var su: Dictionary = Owner.evaluate({"variant": "suspended", "surface": "combatant_cases"})
	if su["revoked"] or not su["handling_named"]: fails.append("suspended")
	var xp: Dictionary = Owner.evaluate({"variant": "expired", "surface": "attack_cases"})
	if xp["live"] or xp["revoked"] or not xp["rule_rowed"]: fails.append("expired")
	var rv: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "wound_cases"})
	if rv["suspended"] or rv["expired"] or not rv["handling_named"]: fails.append("revoked")
	var ne: Dictionary = Owner.evaluate({"variant": "no_exception", "surface": "battle_report_entries"})
	if ne["general"] or not ne["row_printed_explicitly"]: fails.append("no_exception")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "battle_report_entries"})
	if uk["state"] != "unknown" or uk["assumed_excepted"]: fails.append("unknown")
	var eh: Dictionary = Owner.evaluate({"variant": "expired_presented_live_hazard", "surface": "combatant_cases"})
	if not eh["expired"] or eh["live"] or eh["second_case_silent"]: fails.append("expired_presented_live_hazard")
	var rh: Dictionary = Owner.evaluate({"variant": "revoked_returns_suspended_hazard", "surface": "wound_cases"})
	if not rh["revoked"] or rh["suspended"]: fails.append("revoked_returns_suspended_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_source_override_hazard", "surface": "attack_cases"})
	if not uh["source_rowed"] or not uh["trigger_rowed"] or uh["excepted"]: fails.append("unrowed_source_override_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_precedence_hazard", "surface": "encounter_entries"})
	if ih["precedence_invented"] or not ih["state_preserved"]: fails.append("invented_precedence_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "battle_report_entries"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_excepted"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "general")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["expired_presented_live", "revoked_returns_suspended", "unrowed_source_override", "invented_precedence"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "excepted_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("battle_report_entries", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "battle_report_entries"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_100_gate PASS PARTIAL census 45 VERIFY-79-01-F18-12-100-exception")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
