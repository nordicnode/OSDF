extends SceneTree
## Prompt 12.87 gate. PASS PARTIAL naming
## VERIFY-66-01-F18-12-87-propagation, 70.61.
const Owner = preload("res://scripts/combat_propagation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_nauseated_token", "vomit_token", "vomit_blood_token", "rumor_spread_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "attack_bind", "charge_attack_bind", "military_bind", "military_cancel_orders_bind", "squads_move_bind", "squads_kill_bind", "squads_cancel_order_bind", "arena_morale_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["subject_evidenced", "source_evidenced", "medium_evidenced", "spread_rule_evidenced", "direction_reach_evidenced", "speed_evidenced", "attenuation_evidenced", "barrier_evidenced", "amplification_evidenced", "extinction_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 55 or c["reachable"] != 55 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 55/55/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.61") < 0:
				fails.append("template cited")
	var pr: Dictionary = Owner.evaluate({"variant": "propagating", "surface": "pain_nausea_unconsciousness"})
	if pr["blocked"] or pr["extinct"] or not pr["source_rowed"] or not pr["medium_rowed"]: fails.append("propagating")
	var co: Dictionary = Owner.evaluate({"variant": "contained", "surface": "morale_fleeing"})
	if co["extinct"] or co["presented_extinct"] or not co["held_in_place"]: fails.append("contained")
	var bl: Dictionary = Owner.evaluate({"variant": "blocked", "surface": "attack_defence_resolution"})
	if bl["propagating"] or bl["presented_propagating"] or not bl["barrier_named"]: fails.append("blocked")
	var at: Dictionary = Owner.evaluate({"variant": "attenuating", "surface": "wound_bleeding_onset"})
	if at["amplifying"] or not at["decaying"]: fails.append("attenuating")
	var am: Dictionary = Owner.evaluate({"variant": "amplifying", "surface": "morale_fleeing"})
	if am["attenuating"] or am["collapsed_into_attenuation"] or not am["strengthening_rowed"]: fails.append("amplifying")
	var di: Dictionary = Owner.evaluate({"variant": "diffusing", "surface": "pain_nausea_unconsciousness"})
	if di["directed"] or not di["reach_rowed"]: fails.append("diffusing")
	var dr: Dictionary = Owner.evaluate({"variant": "directed", "surface": "attack_defence_resolution"})
	if dr["diffusing"] or not dr["direction_named"]: fails.append("directed")
	var ex: Dictionary = Owner.evaluate({"variant": "extinct", "surface": "combat_state_exchanges"})
	if ex["latent"] or ex["resumes_after_load"]: fails.append("extinct")
	var la: Dictionary = Owner.evaluate({"variant": "latent", "surface": "pain_nausea_unconsciousness"})
	if la["extinct"] or la["presented_extinct"] or la["discarded"] or not la["later_spread_promised"]: fails.append("latent")
	var no: Dictionary = Owner.evaluate({"variant": "no_propagation", "surface": "combat_state_exchanges"})
	if no["propagating"] or no["latent"] or not no["row_printed_explicitly"]: fails.append("no_propagation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "wound_bleeding_onset"})
	if uk["state"] != "unknown" or uk["assumed_extinct"]: fails.append("unknown")
	var jb: Dictionary = Owner.evaluate({"variant": "jumps_bystanders", "surface": "pain_nausea_unconsciousness"})
	if jb["jumped_to_bystanders"]: fails.append("jumps_bystanders")
	var mr: Dictionary = Owner.evaluate({"variant": "morale_beyond_reach", "surface": "morale_fleeing"})
	if mr["amplified_beyond_reach"]: fails.append("morale_beyond_reach")
	var er: Dictionary = Owner.evaluate({"variant": "extinct_resumes", "surface": "combat_state_exchanges"})
	if er["resumed_after_load"]: fails.append("extinct_resumes")
	var ld: Dictionary = Owner.evaluate({"variant": "latency_discarded", "surface": "pain_nausea_unconsciousness"})
	if ld["discarded_as_extinct"]: fails.append("latency_discarded")
	var sc: Dictionary = Owner.evaluate({"variant": "syndrome_contact", "surface": "pain_nausea_unconsciousness"})
	if sc["spread_unrowed"]: fails.append("syndrome_contact")
	var wm: Dictionary = Owner.evaluate({"variant": "witnessed_death_morale", "surface": "morale_fleeing"})
	if wm["reach_exceeded"]: fails.append("witnessed_death_morale")
	var bi: Dictionary = Owner.evaluate({"variant": "barrier_interposed", "surface": "attack_defence_resolution"})
	if bi["passed_barrier_unrowed"]: fails.append("barrier_interposed")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["propagating", "contained", "blocked", "attenuating", "amplifying", "diffusing", "directed", "extinct", "latent", "no_propagation", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_extinct"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "propagating")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["jumps_to_bystanders_unrowed", "morale_amplifies_beyond_reach", "extinct_resumes_after_load", "latency_mistaken_extinction"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "propagating_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("morale_fleeing", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "morale_fleeing"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_87_gate PASS PARTIAL census 55 VERIFY-66-01-F18-12-87-propagation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
