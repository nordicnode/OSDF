extends SceneTree
## Prompt 12.90 gate. PASS PARTIAL naming
## VERIFY-69-01-F18-12-90-contention, 70.64.
const Owner = preload("res://scripts/combat_contention.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_add_armor_bind", "military_add_shield_bind", "military_add_weapon_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["contender_evidenced", "contested_claim_evidenced", "priority_evidenced", "arbitration_evidenced", "winner_loser_evidenced", "queueing_fairness_evidenced", "starvation_deadlock_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 63 or c["reachable"] != 63 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 63/63/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["contending_subjects", "contested_resource_claim", "contention_kind", "claim_strength_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.64") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "uncontested", "surface": "attack_declaration"})
	if un["contested"] or un["no_contention"]: fails.append("uncontested")
	var ct: Dictionary = Owner.evaluate({"variant": "contested", "surface": "weapon_body_part_strike"})
	if not ct["arbitration_rowed"] or ct["winner_declared_unrowed"]: fails.append("contested")
	var wn: Dictionary = Owner.evaluate({"variant": "won", "surface": "attack_declaration"})
	if not wn["claim_granted"] or wn["lost"]: fails.append("won")
	var ls: Dictionary = Owner.evaluate({"variant": "lost", "surface": "wrestling_hold"})
	if ls["queued"] or not ls["retained_named"]: fails.append("lost")
	var qd: Dictionary = Owner.evaluate({"variant": "queued", "surface": "dodge_block_parry"})
	if qd["lost"] or qd["starved"]: fails.append("queued")
	var pr: Dictionary = Owner.evaluate({"variant": "preempted", "surface": "fleeing_surrender"})
	if not pr["preemption_rowed"] or not pr["restoration_named"]: fails.append("preempted")
	var st: Dictionary = Owner.evaluate({"variant": "starved", "surface": "projectile_flight_impact"})
	if st["deadlocked"] or not st["bound_named"]: fails.append("starved")
	var dl: Dictionary = Owner.evaluate({"variant": "deadlocked", "surface": "wrestling_hold"})
	if dl["starved"] or not dl["yielding_claim_named"]: fails.append("deadlocked")
	var nc: Dictionary = Owner.evaluate({"variant": "no_contention", "surface": "combat_report_generation"})
	if nc["uncontested"] or not nc["row_printed_explicitly"]: fails.append("no_contention")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "attack_declaration"})
	if uk["state"] != "unknown" or uk["assumed_uncontested"]: fails.append("unknown")
	var ta: Dictionary = Owner.evaluate({"variant": "two_attackers_exclusive", "surface": "attack_declaration"})
	if ta["both_granted"] or not ta["loser_fate_named"]: fails.append("two_attackers_exclusive")
	var mh: Dictionary = Owner.evaluate({"variant": "mutual_holds", "surface": "wrestling_hold"})
	if mh["deadlocked_forever"] or not mh["yielding_claim_named"]: fails.append("mutual_holds")
	var uw: Dictionary = Owner.evaluate({"variant": "unrowed_winner", "surface": "weapon_body_part_strike"})
	if uw["declared_unrowed"]: fails.append("unrowed_winner")
	var up: Dictionary = Owner.evaluate({"variant": "unrowed_preemption", "surface": "dodge_block_parry"})
	if up["preempted_unrowed"]: fails.append("unrowed_preemption")
	var ao: Dictionary = Owner.evaluate({"variant": "arrival_order", "surface": "attack_declaration"})
	if ao["decided_by_arrival_alone"] or not ao["rule_named"]: fails.append("arrival_order")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["uncontested", "contested", "won", "lost", "queued", "preempted", "starved", "deadlocked", "no_contention", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_uncontested"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "uncontested")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["two_attackers_exclusive_claim", "mutual_holds_deadlock", "unrowed_arbitration_winner", "invented_preemption"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "contending_subjects")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_declaration", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "attack_declaration"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_90_gate PASS PARTIAL census 63 VERIFY-69-01-F18-12-90-contention")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
