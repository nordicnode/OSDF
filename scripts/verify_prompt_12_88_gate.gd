extends SceneTree
## Prompt 12.88 gate. PASS PARTIAL naming
## VERIFY-67-01-F18-12-88-redundancy, 70.62.
const Owner = preload("res://scripts/combat_redundancy.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "military_bind", "military_equip_bind", "military_add_armor_bind", "military_add_shield_bind", "military_add_weapon_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["primary_evidenced", "backup_evidenced", "equivalence_evidenced", "activation_evidenced", "switchover_evidenced", "degradation_evidenced", "restoration_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 54 or c["reachable"] != 54 \
			or c["impossible"] != 0 \
			or c["hazards"] != 5:
		fails.append("census 54/54/0/5")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.62") < 0:
				fails.append("template cited")
	var pa: Dictionary = Owner.evaluate({"variant": "primary_active", "surface": "weapon_shield_use"})
	if pa["backup_active"] or pa["degraded"]: fails.append("primary_active")
	var ba: Dictionary = Owner.evaluate({"variant": "backup_active", "surface": "squad_orders"})
	if ba["primary_active"] or not ba["trigger_rowed"]: fails.append("backup_active")
	var su: Dictionary = Owner.evaluate({"variant": "substituted", "surface": "melee_ranged_attacks"})
	if not su["equivalence_met"] or su["ineligible_accepted"]: fails.append("substituted")
	var de: Dictionary = Owner.evaluate({"variant": "degraded", "surface": "weapon_shield_use"})
	if de["full_capability"] or de["presented_full"] or not de["reduction_named"]: fails.append("degraded")
	var fo: Dictionary = Owner.evaluate({"variant": "failed_over", "surface": "armour_protection"})
	if not fo["primary_unavailable"] or not fo["switchover_cost_named"]: fails.append("failed_over")
	var re: Dictionary = Owner.evaluate({"variant": "restored", "surface": "weapon_shield_use"})
	if re["collapsed_into_switchover"] or re["instant_free"]: fails.append("restored")
	var nb: Dictionary = Owner.evaluate({"variant": "no_backup", "surface": "wrestling_grappling"})
	if nb["backup_unavailable"] or not nb["row_printed_explicitly"]: fails.append("no_backup")
	var bu: Dictionary = Owner.evaluate({"variant": "backup_unavailable", "surface": "squad_orders"})
	if bu["no_backup"] or not bu["backup_exists"]: fails.append("backup_unavailable")
	var cs: Dictionary = Owner.evaluate({"variant": "contested_substitute", "surface": "squad_orders"})
	if cs["presented_settled"] or not cs["competing_named"]: fails.append("contested_substitute")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "melee_ranged_attacks"})
	if uk["state"] != "unknown" or uk["assumed_primary_active"]: fails.append("unknown")
	var bs: Dictionary = Owner.evaluate({"variant": "both_strike", "surface": "weapon_shield_use"})
	if bs["both_struck"]: fails.append("both_strike")
	var ut: Dictionary = Owner.evaluate({"variant": "unrowed_trigger", "surface": "squad_orders"})
	if ut["activated_unrowed"]: fails.append("unrowed_trigger")
	var isub: Dictionary = Owner.evaluate({"variant": "ineligible_substitute", "surface": "melee_ranged_attacks"})
	if isub["ineligible_accepted"]: fails.append("ineligible_substitute")
	var se: Dictionary = Owner.evaluate({"variant": "standby_enters", "surface": "squad_orders"})
	if se["entered_unrowed"]: fails.append("standby_enters")
	var pr: Dictionary = Owner.evaluate({"variant": "primary_resumes", "surface": "weapon_shield_use"})
	if pr["resumed_instant_free"]: fails.append("primary_resumes")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["primary_active", "backup_active", "substituted", "degraded", "failed_over", "restored", "no_backup", "backup_unavailable", "contested_substitute", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_primary_active"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "primary_active")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["both_primary_substitute_strike", "degraded_presented_full", "unrowed_trigger_ineligible", "switchover_cost_invented", "restoration_collapsed_switchover"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "primary_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_orders", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "squad_orders"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_88_gate PASS PARTIAL census 54 VERIFY-67-01-F18-12-88-redundancy")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
