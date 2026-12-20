extends SceneTree
## Prompt 12.103 gate. PASS PARTIAL naming
## VERIFY-82-01-F18-12-103-substitution, 70.77.
const Owner = preload("res://scripts/combat_substitution.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["substituted_subject_evidenced", "substitution_source_evidenced", "substitution_kind_evidenced", "eligibility_condition_evidenced", "equivalence_basis_evidenced", "loss_penalty_rule_evidenced", "reversion_trigger_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.77") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "original", "surface": "squad_encounter_entries"})
	if og["substituted"] or og["no_substitution"]: fails.append("original")
	var el: Dictionary = Owner.evaluate({"variant": "eligible", "surface": "combat_report_strike_entries"})
	if not el["source_rowed"] or el["substituting"] or el["original"]: fails.append("eligible")
	var sg: Dictionary = Owner.evaluate({"variant": "substituting", "surface": "attack_defence_entries"})
	if sg["substituted"] or not sg["condition_rowed"]: fails.append("substituting")
	var sd: Dictionary = Owner.evaluate({"variant": "substituted", "surface": "wound_injury_entries"})
	if sd["degraded"] or not sd["equivalence_rowed"]: fails.append("substituted")
	var dg: Dictionary = Owner.evaluate({"variant": "degraded", "surface": "weapon_armour_entries"})
	if dg["substituted"] or dg["reverting"] or not dg["loss_rowed"]: fails.append("degraded")
	var rg: Dictionary = Owner.evaluate({"variant": "reverting", "surface": "combat_report_strike_entries"})
	if rg["reverted"] or rg["degraded"] or not rg["trigger_named"]: fails.append("reverting")
	var rd: Dictionary = Owner.evaluate({"variant": "reverted", "surface": "attack_defence_entries"})
	if rd["original"] or not rd["trigger_rowed"]: fails.append("reverted")
	var rf: Dictionary = Owner.evaluate({"variant": "refused", "surface": "squad_encounter_entries"})
	if rf["substituted"] or rf["original"] or not rf["rule_rowed"]: fails.append("refused")
	var ns: Dictionary = Owner.evaluate({"variant": "no_substitution", "surface": "squad_encounter_entries"})
	if ns["original"] or not ns["row_printed_explicitly"]: fails.append("no_substitution")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "squad_encounter_entries"})
	if uk["state"] != "unknown" or uk["assumed_substituted"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "reverted_presented_substitute_hazard", "surface": "combat_report_strike_entries"})
	if not rh["reverted"] or rh["substituted"] or rh["second_case_silent"]: fails.append("reverted_presented_substitute_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "reverted_returns_original_hazard", "surface": "attack_defence_entries"})
	if not oh["reverted"] or oh["original"]: fails.append("reverted_returns_original_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_source_eligibility_hazard", "surface": "weapon_armour_entries"})
	if not uh["source_rowed"] or not uh["condition_rowed"] or uh["substituted"]: fails.append("unrowed_source_eligibility_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_loss_hazard", "surface": "wound_injury_entries"})
	if ih["loss_invented"] or not ih["state_preserved"]: fails.append("invented_loss_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "squad_encounter_entries"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_substituted"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "original")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["reverted_presented_substitute", "reverted_returns_original", "unrowed_source_eligibility", "invented_loss"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "substituted_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_encounter_entries", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "squad_encounter_entries"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_103_gate PASS PARTIAL census 45 VERIFY-82-01-F18-12-103-substitution")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
