extends SceneTree
## Prompt 12.110 gate. PASS PARTIAL naming
## VERIFY-89-01-F18-12-110-reward, 70.84.
const Owner = preload("res://scripts/combat_reward.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "crime_witness_tokens", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "buildjob_cage_justice_bind", "buildjob_chain_justice_bind", "justice_interrogate_bind", "justice_counterintelligence_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["rewarded_subject_evidenced", "rewarding_authority_evidenced", "reward_trigger_evidenced", "reward_kind_evidenced", "amount_value_evidenced", "reward_timing_evidenced", "forfeiture_rule_evidenced", "display_rule_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 36 or c["reachable"] != 36 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 36/36/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.84") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unrewarded", "surface": "kill_and_casualty_totals"})
	if og["rewarded"] or og["no_reward"]: fails.append("unrewarded")
	var el: Dictionary = Owner.evaluate({"variant": "nominated", "surface": "combat_reports_and_attack_entries"})
	if not el["authority_rowed"] or el["rewarded"] or el["paid"]: fails.append("nominated")
	var sg: Dictionary = Owner.evaluate({"variant": "rewarded", "surface": "wound_and_injury_lists"})
	if sg["paid"] or not sg["trigger_rowed"]: fails.append("rewarded")
	var sd: Dictionary = Owner.evaluate({"variant": "paid", "surface": "squad_and_military_orders"})
	if not sd["rewarded"] or not sd["amount_rowed"] or sd["forfeited"]: fails.append("paid")
	var ov: Dictionary = Owner.evaluate({"variant": "deferred", "surface": "kill_and_casualty_totals"})
	if ov["forfeited"] or not ov["rule_rowed"]: fails.append("deferred")
	var rf: Dictionary = Owner.evaluate({"variant": "forfeited", "surface": "combat_reports_and_attack_entries"})
	if rf["deferred"] or not rf["rule_rowed"]: fails.append("forfeited")
	var rd: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "wound_and_injury_lists"})
	if rd["declined"] or not rd["trigger_rowed"]: fails.append("revoked")
	var ex: Dictionary = Owner.evaluate({"variant": "declined", "surface": "squad_and_military_orders"})
	if ex["no_reward"] or not ex["trigger_rowed"]: fails.append("declined")
	var ns: Dictionary = Owner.evaluate({"variant": "no_reward", "surface": "kill_and_casualty_totals"})
	if ns["unrewarded"] or not ns["row_printed_explicitly"]: fails.append("no_reward")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "kill_and_casualty_totals"})
	if uk["state"] != "unknown" or uk["assumed_rewarded"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "rewarded_presented_forfeited_hazard", "surface": "combat_reports_and_attack_entries"})
	if not rh["forfeited"] or rh["rewarded"] or rh["second_case_silent"]: fails.append("rewarded_presented_forfeited_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "declined_returns_no_reward_hazard", "surface": "wound_and_injury_lists"})
	if not oh["declined"] or oh["no_reward"]: fails.append("declined_returns_no_reward_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_authority_trigger_hazard", "surface": "squad_and_military_orders"})
	if not uh["authority_rowed"] or not uh["trigger_rowed"] or uh["rewarded"]: fails.append("unrowed_authority_trigger_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_amount_hazard", "surface": "kill_and_casualty_totals"})
	if ih["amount_invented"] or not ih["state_preserved"]: fails.append("invented_amount_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "kill_and_casualty_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_rewarded"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unrewarded")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["rewarded_presented_forfeited", "declined_returns_no_reward", "unrowed_authority_trigger", "invented_amount"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "rewarded_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_and_casualty_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "kill_and_casualty_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_110_gate PASS PARTIAL census 36 VERIFY-89-01-F18-12-110-reward")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
