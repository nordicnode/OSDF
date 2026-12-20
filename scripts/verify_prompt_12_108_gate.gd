extends SceneTree
## Prompt 12.108 gate. PASS PARTIAL naming
## VERIFY-87-01-F18-12-108-exemption, 70.82.
const Owner = preload("res://scripts/combat_exemption.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "crime_witness_tokens", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "buildjob_cage_justice_bind", "buildjob_chain_justice_bind", "justice_interrogate_bind", "justice_counterintelligence_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["exempted_subject_evidenced", "exemption_grantor_evidenced", "exemption_kind_evidenced", "eligibility_condition_evidenced", "exemption_scope_evidenced", "duration_expiry_evidenced", "revocation_trigger_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.82") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unexempted", "surface": "combat_outcome_lists"})
	if og["exempt"] or og["no_exemption"]: fails.append("unexempted")
	var el: Dictionary = Owner.evaluate({"variant": "applying", "surface": "combatant_entries"})
	if not el["grantor_rowed"] or el["exempt"] or el["revoked"]: fails.append("applying")
	var sg: Dictionary = Owner.evaluate({"variant": "exempt", "surface": "attack_records"})
	if sg["revoked"] or not sg["eligibility_rowed"]: fails.append("exempt")
	var sd: Dictionary = Owner.evaluate({"variant": "partially_exempt", "surface": "squad_orders"})
	if sd["exempt"] or not sd["scope_rowed"] or not sd["partial_not_full"]: fails.append("partially_exempt")
	var ov: Dictionary = Owner.evaluate({"variant": "expired", "surface": "weapon_and_stance_states"})
	if ov["revoked"] or not ov["rule_rowed"]: fails.append("expired")
	var rf: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "combat_outcome_lists"})
	if rf["expired"] or not rf["trigger_rowed"]: fails.append("revoked")
	var rd: Dictionary = Owner.evaluate({"variant": "denied", "surface": "attack_records"})
	if rd["no_exemption"] or not rd["trigger_rowed"]: fails.append("denied")
	var ex: Dictionary = Owner.evaluate({"variant": "lapsed", "surface": "squad_orders"})
	if ex["denied"] or ex["exempt"] or not ex["trigger_rowed"]: fails.append("lapsed")
	var ns: Dictionary = Owner.evaluate({"variant": "no_exemption", "surface": "combat_outcome_lists"})
	if ns["unexempted"] or not ns["row_printed_explicitly"]: fails.append("no_exemption")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_outcome_lists"})
	if uk["state"] != "unknown" or uk["assumed_exempt"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "exempt_presented_revoked_hazard", "surface": "combatant_entries"})
	if not rh["revoked"] or rh["exempt"] or rh["second_case_silent"]: fails.append("exempt_presented_revoked_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "denied_returns_no_exemption_hazard", "surface": "attack_records"})
	if not oh["denied"] or oh["no_exemption"]: fails.append("denied_returns_no_exemption_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_grantor_eligibility_hazard", "surface": "squad_orders"})
	if not uh["grantor_rowed"] or not uh["eligibility_rowed"] or uh["exempt"]: fails.append("unrowed_grantor_eligibility_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_scope_hazard", "surface": "weapon_and_stance_states"})
	if ih["scope_invented"] or not ih["state_preserved"]: fails.append("invented_scope_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_outcome_lists"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_exempt"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unexempted")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["exempt_presented_revoked", "denied_returns_no_exemption", "unrowed_grantor_eligibility", "invented_scope"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "exempted_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_outcome_lists", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_outcome_lists"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_108_gate PASS PARTIAL census 45 VERIFY-87-01-F18-12-108-exemption")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
