extends SceneTree
## Prompt 12.107 gate. PASS PARTIAL naming
## VERIFY-86-01-F18-12-107-appeal, 70.81.
const Owner = preload("res://scripts/combat_appeal.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "draw_weapon_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "buildjob_cage_justice_bind", "buildjob_chain_justice_bind", "justice_interrogate_bind", "justice_counterintelligence_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["appealed_subject_evidenced", "appellant_evidenced", "reviewer_evidenced", "appeal_kind_evidenced", "appeal_grounds_evidenced", "review_method_evidenced", "stay_rule_evidenced", "appeal_outcome_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.81") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unappealed", "surface": "combat_announcement_and_log_entries"})
	if og["appealed"] or og["no_appeal"]: fails.append("unappealed")
	var el: Dictionary = Owner.evaluate({"variant": "appealing", "surface": "combat_reports_and_sparring_entries"})
	if not el["appellant_rowed"] or el["under_review"] or el["overturned"]: fails.append("appealing")
	var sg: Dictionary = Owner.evaluate({"variant": "under_review", "surface": "attack_and_defence_records"})
	if sg["overturned"] or not sg["review_rowed"]: fails.append("under_review")
	var sd: Dictionary = Owner.evaluate({"variant": "upheld", "surface": "wound_and_injury_lists"})
	if sd["overturned"] or not sd["rule_rowed"]: fails.append("upheld")
	var ov: Dictionary = Owner.evaluate({"variant": "overturned", "surface": "squad_combat_orders"})
	if ov["under_review"] or not ov["rule_rowed"]: fails.append("overturned")
	var rf: Dictionary = Owner.evaluate({"variant": "remanded", "surface": "combat_announcement_and_log_entries"})
	if rf["under_review"] or rf["overturned"] or not rf["rule_rowed"]: fails.append("remanded")
	var rd: Dictionary = Owner.evaluate({"variant": "withdrawn", "surface": "attack_and_defence_records"})
	if rd["no_appeal"] or not rd["trigger_rowed"]: fails.append("withdrawn")
	var ex: Dictionary = Owner.evaluate({"variant": "lapsed", "surface": "wound_and_injury_lists"})
	if ex["withdrawn"] or ex["appealed"] or not ex["trigger_rowed"]: fails.append("lapsed")
	var ns: Dictionary = Owner.evaluate({"variant": "no_appeal", "surface": "combat_announcement_and_log_entries"})
	if ns["unappealed"] or not ns["row_printed_explicitly"]: fails.append("no_appeal")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_announcement_and_log_entries"})
	if uk["state"] != "unknown" or uk["assumed_appealed"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "overturned_presented_withdrawn_hazard", "surface": "combat_reports_and_sparring_entries"})
	if not rh["withdrawn"] or rh["overturned"] or rh["second_case_silent"]: fails.append("overturned_presented_withdrawn_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "withdrawn_returns_no_appeal_hazard", "surface": "attack_and_defence_records"})
	if not oh["withdrawn"] or oh["no_appeal"]: fails.append("withdrawn_returns_no_appeal_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_appellant_grounds_hazard", "surface": "squad_combat_orders"})
	if not uh["appellant_rowed"] or not uh["grounds_rowed"] or uh["appealed"]: fails.append("unrowed_appellant_grounds_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_stay_hazard", "surface": "wound_and_injury_lists"})
	if ih["stay_invented"] or not ih["state_preserved"]: fails.append("invented_stay_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_announcement_and_log_entries"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_appealed"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unappealed")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["overturned_presented_withdrawn", "withdrawn_returns_no_appeal", "unrowed_appellant_grounds", "invented_stay"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "appealed_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_announcement_and_log_entries", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_announcement_and_log_entries"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_107_gate PASS PARTIAL census 50 VERIFY-86-01-F18-12-107-appeal")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
