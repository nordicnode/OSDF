extends SceneTree
## Prompt 12.106 gate. PASS PARTIAL naming
## VERIFY-85-01-F18-12-106-inheritance, 70.80.
const Owner = preload("res://scripts/combat_inheritance.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "mood_building_claimed_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "fort_position_succession_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind", "designate_claim_bind", "designate_unclaim_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["inherited_subject_evidenced", "predecessor_evidenced", "successor_evidenced", "inheritance_kind_evidenced", "succession_trigger_evidenced", "share_division_rule_evidenced", "contest_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.80") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unclaimed", "surface": "combat_outcome_records"})
	if og["inherited"] or og["no_succession"]: fails.append("unclaimed")
	var el: Dictionary = Owner.evaluate({"variant": "claiming", "surface": "combat_and_sparring_lists"})
	if not el["successor_rowed"] or el["inherited"] or el["succeeded"]: fails.append("claiming")
	var sg: Dictionary = Owner.evaluate({"variant": "inherited", "surface": "squad_order_entries"})
	if sg["succeeded"] or not sg["trigger_rowed"]: fails.append("inherited")
	var sd: Dictionary = Owner.evaluate({"variant": "succeeded", "surface": "hostile_and_target_lists"})
	if not sd["inherited"] or not sd["rule_rowed"]: fails.append("succeeded")
	var rf: Dictionary = Owner.evaluate({"variant": "contested", "surface": "combat_outcome_records"})
	if rf["succeeded"] or rf["revoked"] or not rf["rule_rowed"]: fails.append("contested")
	var dg: Dictionary = Owner.evaluate({"variant": "revoking", "surface": "training_entries"})
	if dg["revoked"] or dg["succeeded"] or not dg["trigger_named"]: fails.append("revoking")
	var rd: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "squad_order_entries"})
	if rd["no_succession"] or not rd["trigger_rowed"]: fails.append("revoked")
	var ex: Dictionary = Owner.evaluate({"variant": "lapsed", "surface": "hostile_and_target_lists"})
	if ex["inherited"] or ex["revoked"] or not ex["trigger_rowed"]: fails.append("lapsed")
	var ns: Dictionary = Owner.evaluate({"variant": "no_succession", "surface": "combat_outcome_records"})
	if ns["unclaimed"] or not ns["row_printed_explicitly"]: fails.append("no_succession")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_outcome_records"})
	if uk["state"] != "unknown" or uk["assumed_inherited"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "succeeded_presented_revoked_hazard", "surface": "combat_and_sparring_lists"})
	if not rh["revoked"] or rh["succeeded"] or rh["second_case_silent"]: fails.append("succeeded_presented_revoked_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "revoked_returns_no_succession_hazard", "surface": "squad_order_entries"})
	if not oh["revoked"] or oh["no_succession"]: fails.append("revoked_returns_no_succession_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_successor_share_hazard", "surface": "training_entries"})
	if not uh["successor_rowed"] or not uh["share_rowed"] or uh["inherited"]: fails.append("unrowed_successor_share_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_contest_hazard", "surface": "hostile_and_target_lists"})
	if ih["contest_invented"] or not ih["state_preserved"]: fails.append("invented_contest_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_outcome_records"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_inherited"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unclaimed")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["succeeded_presented_revoked", "revoked_returns_no_succession", "unrowed_successor_share", "invented_contest"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "inherited_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_outcome_records", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_outcome_records"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_106_gate PASS PARTIAL census 45 VERIFY-85-01-F18-12-106-inheritance")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
