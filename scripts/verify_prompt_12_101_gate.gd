extends SceneTree
## Prompt 12.101 gate. PASS PARTIAL naming
## VERIFY-80-01-F18-12-101-escalation, 70.75.
const Owner = preload("res://scripts/combat_escalation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "reached_peak_token", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["escalated_subject_evidenced", "escalation_source_evidenced", "escalation_kind_evidenced", "trigger_threshold_evidenced", "escalation_step_evidenced", "ceiling_cap_evidenced", "de_escalation_trigger_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.75") < 0:
				fails.append("template cited")
	var do: Dictionary = Owner.evaluate({"variant": "dormant", "surface": "sparring_training_lists"})
	if do["triggered"] or do["no_escalation"]: fails.append("dormant")
	var wa: Dictionary = Owner.evaluate({"variant": "watching", "surface": "combat_report_attack_entries"})
	if not wa["source_rowed"] or wa["triggered"] or wa["dormant"]: fails.append("watching")
	var tr: Dictionary = Owner.evaluate({"variant": "triggered", "surface": "wound_injury_lists"})
	if tr["escalating"] or not tr["threshold_rowed"]: fails.append("triggered")
	var es: Dictionary = Owner.evaluate({"variant": "escalating", "surface": "weapon_armour_entries"})
	if es["peak"] or not es["step_rowed"]: fails.append("escalating")
	var pk: Dictionary = Owner.evaluate({"variant": "peak", "surface": "squad_alert_entries"})
	if pk["escalating"] or not pk["ceiling_rowed"]: fails.append("peak")
	var de: Dictionary = Owner.evaluate({"variant": "de_escalating", "surface": "combat_report_attack_entries"})
	if de["resolved"] or not de["trigger_rowed"]: fails.append("de_escalating")
	var rs: Dictionary = Owner.evaluate({"variant": "resolved", "surface": "wound_injury_lists"})
	if rs["peak"] or rs["suppressed"] or not rs["rule_rowed"]: fails.append("resolved")
	var sp: Dictionary = Owner.evaluate({"variant": "suppressed", "surface": "squad_alert_entries"})
	if sp["dormant"] or sp["resolved"] or not sp["handling_named"]: fails.append("suppressed")
	var ne: Dictionary = Owner.evaluate({"variant": "no_escalation", "surface": "sparring_training_lists"})
	if ne["dormant"] or not ne["row_printed_explicitly"]: fails.append("no_escalation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "sparring_training_lists"})
	if uk["state"] != "unknown" or uk["assumed_escalating"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "resolved_presented_peak_hazard", "surface": "combat_report_attack_entries"})
	if not rh["resolved"] or rh["peak"] or rh["second_case_silent"]: fails.append("resolved_presented_peak_hazard")
	var sh: Dictionary = Owner.evaluate({"variant": "suppressed_returns_dormant_hazard", "surface": "wound_injury_lists"})
	if not sh["suppressed"] or sh["dormant"]: fails.append("suppressed_returns_dormant_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_source_trigger_hazard", "surface": "weapon_armour_entries"})
	if not uh["source_rowed"] or not uh["trigger_rowed"] or uh["escalating"]: fails.append("unrowed_source_trigger_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_ceiling_hazard", "surface": "squad_alert_entries"})
	if ih["ceiling_invented"] or not ih["state_preserved"]: fails.append("invented_ceiling_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "sparring_training_lists"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_escalating"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "dormant")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["resolved_presented_peak", "suppressed_returns_dormant", "unrowed_source_trigger", "invented_ceiling"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "escalated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("sparring_training_lists", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "sparring_training_lists"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_101_gate PASS PARTIAL census 45 VERIFY-80-01-F18-12-101-escalation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
