extends SceneTree
## Prompt 12.85 gate. PASS PARTIAL naming
## VERIFY-64-01-F18-12-85-interruption, 70.59.
const Owner = preload("res://scripts/combat_interruption.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_attack_interrupted_token", "adv_sleep_interrupted_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "pause_bind", "onestep_bind", "military_cancel_orders_bind", "squads_cancel_order_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["subject_evidenced", "source_evidenced", "priority_evidenced", "suspension_point_evidenced", "saved_state_evidenced", "resumption_trigger_evidenced", "resumption_point_evidenced", "cost_evidenced", "nesting_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 50 or c["reachable"] != 50 \
			or c["impossible"] != 0 \
			or c["hazards"] != 5:
		fails.append("census 50/50/0/5")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.59") < 0:
				fails.append("template cited")
	var rn: Dictionary = Owner.evaluate({"variant": "running", "surface": "melee_ranged_attacks"})
	if rn["suspended"] or not rn["exact"]: fails.append("running")
	var it: Dictionary = Owner.evaluate({"variant": "interrupted", "surface": "melee_ranged_attacks"})
	if it["running"] or it["preempted"]: fails.append("interrupted")
	var pr: Dictionary = Owner.evaluate({"variant": "preempted", "surface": "charging_dodging"})
	if pr["suspended"] or not pr["priority_rowed"]: fails.append("preempted")
	var su: Dictionary = Owner.evaluate({"variant": "suspended", "surface": "combat_movement"})
	if su["running"] or su["presented_running"] or not su["saved_state_named"]: fails.append("suspended")
	var re: Dictionary = Owner.evaluate({"variant": "resumed", "surface": "wrestling"})
	if re["restarted"] or not re["prerequisites_rechecked"]: fails.append("resumed")
	var rs: Dictionary = Owner.evaluate({"variant": "restarted", "surface": "melee_ranged_attacks"})
	if rs["resumed"] or not rs["from_beginning"]: fails.append("restarted")
	var ab: Dictionary = Owner.evaluate({"variant": "abandoned", "surface": "surrender_flight"})
	if ab["completed"] or ab["damage_dealt"]: fails.append("abandoned")
	var cp: Dictionary = Owner.evaluate({"variant": "compensated", "surface": "combat_movement"})
	if cp["abandoned"] or not cp["cost_named"]: fails.append("compensated")
	var un: Dictionary = Owner.evaluate({"variant": "uninterruptible", "surface": "charging_dodging"})
	if un["interruptible"] or un["running"]: fails.append("uninterruptible")
	var ni: Dictionary = Owner.evaluate({"variant": "no_interruption", "surface": "surrender_flight"})
	if ni["interrupted"] or ni["running"]: fails.append("no_interruption")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "wrestling"})
	if uk["state"] != "unknown" or uk["assumed_running"]: fails.append("unknown")
	var sd: Dictionary = Owner.evaluate({"variant": "suspended_attack_dead_target", "surface": "melee_ranged_attacks"})
	if sd["landed_on_dead"]: fails.append("suspended_attack_dead_target")
	var rh: Dictionary = Owner.evaluate({"variant": "resumed_hold_break", "surface": "wrestling"})
	if rh["break_ignored"]: fails.append("resumed_hold_break")
	var ad: Dictionary = Owner.evaluate({"variant": "abandoned_damage", "surface": "melee_ranged_attacks"})
	if ad["damage_dealt"]: fails.append("abandoned_damage")
	var us: Dictionary = Owner.evaluate({"variant": "unrowed_source", "surface": "combat_movement"})
	if us["interruption_applied"]: fails.append("unrowed_source")
	var no: Dictionary = Owner.evaluate({"variant": "nested_outer", "surface": "wrestling"})
	if no["outer_corrupted"] or not no["inner_resumes_first"]: fails.append("nested_outer")
	var aw: Dictionary = Owner.evaluate({"variant": "attack_preempted_wound", "surface": "melee_ranged_attacks"})
	if aw["blow_landed"]: fails.append("attack_preempted_wound")
	var hb: Dictionary = Owner.evaluate({"variant": "hold_broken_third_party", "surface": "wrestling"})
	if hb["hold_continues"]: fails.append("hold_broken_third_party")
	var cf: Dictionary = Owner.evaluate({"variant": "charge_suspended_fall", "surface": "charging_dodging"})
	if cf["charge_continues"] or not cf["saved_state_named"]: fails.append("charge_suspended_fall")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["running", "interrupted",
				"preempted", "suspended", "resumed",
				"restarted", "abandoned",
				"compensated", "uninterruptible",
				"no_interruption", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_running"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "running")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["suspended_attack_lands_dead_target", "resumed_hold_ignores_break", "abandoned_action_deals_damage", "unrowed_source_priority", "nested_corrupts_outer"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "interruptible_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("wrestling", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "wrestling"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_85_gate PASS PARTIAL census 50 VERIFY-64-01-F18-12-85-interruption")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
