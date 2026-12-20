extends SceneTree
## Prompt 12.102 gate. PASS PARTIAL naming
## VERIFY-81-01-F18-12-102-saturation, 70.76.
const Owner = preload("res://scripts/combat_saturation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["saturated_subject_evidenced", "saturation_source_evidenced", "saturation_kind_evidenced", "onset_threshold_evidenced", "marginal_effect_evidenced", "hard_cap_evidenced", "overflow_handling_evidenced", "relief_trigger_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.76") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unsaturated", "surface": "siege_ambush_states"})
	if un["onset"] or un["no_saturation"]: fails.append("unsaturated")
	var ap: Dictionary = Owner.evaluate({"variant": "approaching", "surface": "combat_report_entries"})
	if not ap["source_rowed"] or ap["onset"] or ap["unsaturated"]: fails.append("approaching")
	var on: Dictionary = Owner.evaluate({"variant": "onset", "surface": "attack_wound_lists"})
	if on["diminishing"] or not on["threshold_rowed"]: fails.append("onset")
	var di: Dictionary = Owner.evaluate({"variant": "diminishing", "surface": "weapon_armour_totals"})
	if di["saturated"] or not di["marginal_rowed"]: fails.append("diminishing")
	var sa: Dictionary = Owner.evaluate({"variant": "saturated", "surface": "squad_alert_entries"})
	if sa["diminishing"] or sa["overflow"] or not sa["cap_rowed"]: fails.append("saturated")
	var ov: Dictionary = Owner.evaluate({"variant": "overflow", "surface": "combat_report_entries"})
	if ov["saturated"] or ov["diminishing"] or not ov["handling_named"]: fails.append("overflow")
	var rg: Dictionary = Owner.evaluate({"variant": "relieving", "surface": "attack_wound_lists"})
	if rg["relieved"] or not rg["trigger_rowed"]: fails.append("relieving")
	var rd: Dictionary = Owner.evaluate({"variant": "relieved", "surface": "squad_alert_entries"})
	if rd["saturated"] or rd["unsaturated"] or not rd["rule_rowed"]: fails.append("relieved")
	var ns: Dictionary = Owner.evaluate({"variant": "no_saturation", "surface": "siege_ambush_states"})
	if ns["unsaturated"] or not ns["row_printed_explicitly"]: fails.append("no_saturation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "siege_ambush_states"})
	if uk["state"] != "unknown" or uk["assumed_saturated"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "relieved_presented_saturated_hazard", "surface": "combat_report_entries"})
	if not rh["relieved"] or rh["saturated"] or rh["second_case_silent"]: fails.append("relieved_presented_saturated_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "overflow_returns_diminishing_hazard", "surface": "attack_wound_lists"})
	if not oh["overflow"] or oh["diminishing"]: fails.append("overflow_returns_diminishing_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_source_onset_hazard", "surface": "weapon_armour_totals"})
	if not uh["source_rowed"] or not uh["onset_rowed"] or uh["saturated"]: fails.append("unrowed_source_onset_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_marginal_effect_hazard", "surface": "squad_alert_entries"})
	if ih["marginal_invented"] or not ih["state_preserved"]: fails.append("invented_marginal_effect_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "siege_ambush_states"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_saturated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unsaturated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["relieved_presented_saturated", "overflow_returns_diminishing", "unrowed_source_onset", "invented_marginal_effect"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "saturated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("siege_ambush_states", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "siege_ambush_states"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_102_gate PASS PARTIAL census 50 VERIFY-81-01-F18-12-102-saturation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
