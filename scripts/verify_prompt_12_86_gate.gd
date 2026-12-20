extends SceneTree
## Prompt 12.86 gate. PASS PARTIAL naming
## VERIFY-65-01-F18-12-86-feedback, 70.60.
const Owner = preload("res://scripts/combat_feedback.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "attack_bind", "charge_attack_bind", "military_bind", "military_cancel_orders_bind", "military_ammunition_binds", "squads_move_bind", "squads_kill_bind", "squads_cancel_order_bind", "arena_morale_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["regulated_subject_evidenced", "sensed_variable_evidenced", "sensor_evidenced", "setpoint_evidenced", "comparator_evidenced", "controller_evidenced", "response_evidenced", "gain_evidenced", "delay_evidenced", "stability_evidenced", "saturation_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 72 or c["reachable"] != 72 \
			or c["impossible"] != 0 \
			or c["hazards"] != 5:
		fails.append("census 72/72/0/5")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.60") < 0:
				fails.append("template cited")
	var rg: Dictionary = Owner.evaluate({"variant": "regulated", "surface": "morale_fleeing"})
	if rg["unregulated"] or not rg["exact"]: fails.append("regulated")
	var ur: Dictionary = Owner.evaluate({"variant": "unregulated", "surface": "squad_orders_stationing"})
	if ur["regulated"] or ur["presented_regulated"]: fails.append("unregulated")
	var fb: Dictionary = Owner.evaluate({"variant": "feedback", "surface": "wounding_bleeding"})
	if fb["feedforward"] or not fb["deviation_rowed"]: fails.append("feedback")
	var ff: Dictionary = Owner.evaluate({"variant": "feedforward", "surface": "attack_defence_resolution"})
	if ff["feedback"] or not ff["before_deviation"]: fails.append("feedforward")
	var pf: Dictionary = Owner.evaluate({"variant": "positive_feedback", "surface": "morale_fleeing"})
	if pf["negative_feedback"] or not pf["amplifying"]: fails.append("positive_feedback")
	var nf: Dictionary = Owner.evaluate({"variant": "negative_feedback", "surface": "morale_fleeing"})
	if nf["positive_feedback"] or not nf["correcting"]: fails.append("negative_feedback")
	var st: Dictionary = Owner.evaluate({"variant": "stable", "surface": "squad_orders_stationing"})
	if st["oscillating"] or not st["settles"]: fails.append("stable")
	var os2: Dictionary = Owner.evaluate({"variant": "oscillating", "surface": "morale_fleeing"})
	if os2["stable"] or os2["presented_stable"]: fails.append("oscillating")
	var ov: Dictionary = Owner.evaluate({"variant": "overshooting", "surface": "attack_defence_resolution"})
	if ov["stable"] or not ov["past_setpoint"]: fails.append("overshooting")
	var sa: Dictionary = Owner.evaluate({"variant": "saturated", "surface": "ammunition_reloading"})
	if sa["responsive"] or sa["presented_responsive"] or not sa["cap_named"]: fails.append("saturated")
	var no: Dictionary = Owner.evaluate({"variant": "no_feedback", "surface": "combat_reporting"})
	if no["regulated"] or no["unregulated"]: fails.append("no_feedback")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "wounding_bleeding"})
	if uk["state"] != "unknown" or uk["assumed_stable"]: fails.append("unknown")
	var ma: Dictionary = Owner.evaluate({"variant": "morale_amplifies", "surface": "morale_fleeing"})
	if ma["amplified_beyond_comparator"] or ma["presented_correction"]: fails.append("morale_amplifies")
	var ls: Dictionary = Owner.evaluate({"variant": "lagged_saturation", "surface": "wounding_bleeding"})
	if ls["fired_after_saturation_as_timely"]: fails.append("lagged_saturation")
	var ss: Dictionary = Owner.evaluate({"variant": "saturation_silent", "surface": "ammunition_reloading"})
	if ss["silently_ended"] or ss["presented_regulated"]: fails.append("saturation_silent")
	var uu: Dictionary = Owner.evaluate({"variant": "unsensed_unrowed", "surface": "attack_defence_resolution"})
	if uu["response_applied"]: fails.append("unsensed_unrowed")
	var ig: Dictionary = Owner.evaluate({"variant": "invented_gain_delay", "surface": "squad_orders_stationing"})
	if ig["gain_applied"] or ig["delay_applied"]: fails.append("invented_gain_delay")
	var mb: Dictionary = Owner.evaluate({"variant": "morale_breaks_rally", "surface": "morale_fleeing"})
	if mb["flight_amplified_unrowed"]: fails.append("morale_breaks_rally")
	var ae: Dictionary = Owner.evaluate({"variant": "ammo_empty_reload", "surface": "ammunition_reloading"})
	if ae["response_continues_unrowed"]: fails.append("ammo_empty_reload")
	var wb: Dictionary = Owner.evaluate({"variant": "wound_bleeding_treatment", "surface": "wounding_bleeding"})
	if wb["treatment_lag_unrecorded"]: fails.append("wound_bleeding_treatment")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["regulated",
				"unregulated",
				"feedback",
				"feedforward",
				"positive_feedback",
				"negative_feedback",
				"stable",
				"oscillating",
				"overshooting",
				"saturated",
				"no_feedback",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_stable"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "stable")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["morale_amplifies_beyond_comparator", "lagged_response_after_saturation", "saturation_silently_ends_response", "unsensed_variable_unrowed_setpoint", "invented_gain_delay"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "regulated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("morale_fleeing", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "morale_fleeing"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_86_gate PASS PARTIAL census 72 VERIFY-65-01-F18-12-86-feedback")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
