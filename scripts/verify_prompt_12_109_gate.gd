extends SceneTree
## Prompt 12.109 gate. PASS PARTIAL naming
## VERIFY-88-01-F18-12-109-sanction, 70.83.
const Owner = preload("res://scripts/combat_sanction.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "crime_witness_tokens", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "buildjob_cage_justice_bind", "buildjob_chain_justice_bind", "justice_interrogate_bind", "justice_counterintelligence_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["sanctioned_subject_evidenced", "sanctioning_authority_evidenced", "sanction_trigger_evidenced", "sanction_kind_evidenced", "severity_amount_evidenced", "sanction_duration_evidenced", "remission_rule_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.83") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unsanctioned", "surface": "siege_and_ambush_combat_lists"})
	if og["sanctioned"] or og["no_sanction"]: fails.append("unsanctioned")
	var el: Dictionary = Owner.evaluate({"variant": "charged", "surface": "combat_reports"})
	if not el["authority_rowed"] or el["sanctioned"] or el["remitted"]: fails.append("charged")
	var sg: Dictionary = Owner.evaluate({"variant": "sanctioned", "surface": "squad_combat_entries"})
	if sg["remitted"] or not sg["trigger_rowed"]: fails.append("sanctioned")
	var sd: Dictionary = Owner.evaluate({"variant": "serving", "surface": "wound_and_strike_records"})
	if not sd["sanctioned"] or not sd["duration_rowed"] or sd["remitted"]: fails.append("serving")
	var ov: Dictionary = Owner.evaluate({"variant": "remitted", "surface": "sparring_and_training_combat"})
	if ov["expired"] or not ov["rule_rowed"]: fails.append("remitted")
	var rf: Dictionary = Owner.evaluate({"variant": "expired", "surface": "siege_and_ambush_combat_lists"})
	if rf["remitted"] or not rf["rule_rowed"]: fails.append("expired")
	var rd: Dictionary = Owner.evaluate({"variant": "escalated", "surface": "squad_combat_entries"})
	if rd["dismissed"] or not rd["trigger_rowed"]: fails.append("escalated")
	var ex: Dictionary = Owner.evaluate({"variant": "dismissed", "surface": "wound_and_strike_records"})
	if ex["no_sanction"] or not ex["trigger_rowed"]: fails.append("dismissed")
	var ns: Dictionary = Owner.evaluate({"variant": "no_sanction", "surface": "siege_and_ambush_combat_lists"})
	if ns["unsanctioned"] or not ns["row_printed_explicitly"]: fails.append("no_sanction")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "siege_and_ambush_combat_lists"})
	if uk["state"] != "unknown" or uk["assumed_sanctioned"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "sanctioned_presented_remitted_hazard", "surface": "combat_reports"})
	if not rh["remitted"] or rh["sanctioned"] or rh["second_case_silent"]: fails.append("sanctioned_presented_remitted_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "dismissed_returns_no_sanction_hazard", "surface": "squad_combat_entries"})
	if not oh["dismissed"] or oh["no_sanction"]: fails.append("dismissed_returns_no_sanction_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_authority_trigger_hazard", "surface": "wound_and_strike_records"})
	if not uh["authority_rowed"] or not uh["trigger_rowed"] or uh["sanctioned"]: fails.append("unrowed_authority_trigger_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_severity_hazard", "surface": "sparring_and_training_combat"})
	if ih["severity_invented"] or not ih["state_preserved"]: fails.append("invented_severity_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "siege_and_ambush_combat_lists"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_sanctioned"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unsanctioned")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["sanctioned_presented_remitted", "dismissed_returns_no_sanction", "unrowed_authority_trigger", "invented_severity"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "sanctioned_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("siege_and_ambush_combat_lists", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "siege_and_ambush_combat_lists"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_109_gate PASS PARTIAL census 45 VERIFY-88-01-F18-12-109-sanction")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
