extends SceneTree
## Prompt 12.111 gate. PASS PARTIAL naming
## VERIFY-90-01-F18-12-111-reciprocity, 70.85.
const Owner = preload("res://scripts/combat_reciprocity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "crime_witness_tokens", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "buildjob_cage_justice_bind", "buildjob_chain_justice_bind", "justice_interrogate_bind", "justice_counterintelligence_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["reciprocated_subject_evidenced", "counterpart_evidenced", "reciprocal_trigger_evidenced", "return_kind_evidenced", "return_amount_value_evidenced", "return_timing_evidenced", "imbalance_tolerance_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.85") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unreciprocated", "surface": "kill_and_casualty_lists"})
	if og["reciprocated"] or og["no_reciprocity"]: fails.append("unreciprocated")
	var el: Dictionary = Owner.evaluate({"variant": "offered", "surface": "combat_and_sparring_reports"})
	if not el["counterpart_rowed"] or el["accepted"] or el["reciprocated"]: fails.append("offered")
	var ac: Dictionary = Owner.evaluate({"variant": "accepted", "surface": "squad_and_station_orders"})
	if ac["reciprocated"] or not ac["trigger_rowed"]: fails.append("accepted")
	var sg: Dictionary = Owner.evaluate({"variant": "reciprocated", "surface": "wound_and_injury_rows"})
	if sg["imbalanced"] or not sg["amount_rowed"]: fails.append("reciprocated")
	var im: Dictionary = Owner.evaluate({"variant": "imbalanced", "surface": "weapon_and_armour_assignments"})
	if im["deferred"] or not im["tolerance_rowed"]: fails.append("imbalanced")
	var ov: Dictionary = Owner.evaluate({"variant": "deferred", "surface": "kill_and_casualty_lists"})
	if ov["imbalanced"] or not ov["rule_rowed"]: fails.append("deferred")
	var ex: Dictionary = Owner.evaluate({"variant": "refused", "surface": "squad_and_station_orders"})
	if ex["waived"] or ex["no_reciprocity"] or not ex["trigger_rowed"]: fails.append("refused")
	var wv: Dictionary = Owner.evaluate({"variant": "waived", "surface": "combat_and_sparring_reports"})
	if wv["refused"] or not wv["rule_rowed"]: fails.append("waived")
	var ns: Dictionary = Owner.evaluate({"variant": "no_reciprocity", "surface": "kill_and_casualty_lists"})
	if ns["unreciprocated"] or not ns["row_printed_explicitly"]: fails.append("no_reciprocity")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "kill_and_casualty_lists"})
	if uk["state"] != "unknown" or uk["assumed_reciprocated"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "settled_presented_imbalanced_hazard", "surface": "combat_and_sparring_reports"})
	if not rh["imbalanced"] or rh["reciprocated"] or rh["second_case_silent"]: fails.append("settled_presented_imbalanced_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "refused_returns_no_reciprocity_hazard", "surface": "wound_and_injury_rows"})
	if not oh["refused"] or oh["no_reciprocity"]: fails.append("refused_returns_no_reciprocity_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_counterpart_trigger_hazard", "surface": "squad_and_station_orders"})
	if not uh["counterpart_rowed"] or not uh["trigger_rowed"] or uh["reciprocated"]: fails.append("unrowed_counterpart_trigger_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_return_amount_hazard", "surface": "kill_and_casualty_lists"})
	if ih["amount_invented"] or not ih["state_preserved"]: fails.append("invented_return_amount_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "kill_and_casualty_lists"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_reciprocated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unreciprocated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["settled_presented_imbalanced", "refused_returns_no_reciprocity", "unrowed_counterpart_trigger", "invented_return_amount"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "reciprocated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_and_casualty_lists", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "kill_and_casualty_lists"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_111_gate PASS PARTIAL census 45 VERIFY-90-01-F18-12-111-reciprocity")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
