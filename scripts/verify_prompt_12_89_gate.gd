extends SceneTree
## Prompt 12.89 gate. PASS PARTIAL naming
## VERIFY-68-01-F18-12-89-synchronisation, 70.63.
const Owner = preload("res://scripts/combat_synchronisation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "military_bind", "military_equip_bind", "military_add_armor_bind", "military_add_shield_bind", "military_add_weapon_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["barrier_evidenced", "rendezvous_evidenced", "readiness_evidenced", "wait_evidenced", "release_evidenced", "skew_evidenced", "late_missing_evidenced", "recording_evidenced"]:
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
			for fld in ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.63") < 0:
				fails.append("template cited")
	var sy: Dictionary = Owner.evaluate({"variant": "synchronised", "surface": "squad_orders_stationing"})
	if sy["skewed"] or sy["waiting"]: fails.append("synchronised")
	var wb: Dictionary = Owner.evaluate({"variant": "waiting_at_barrier", "surface": "movement_charging"})
	if wb["released"] or wb["desynchronised"] or not wb["hold_rowed"]: fails.append("waiting_at_barrier")
	var rl: Dictionary = Owner.evaluate({"variant": "released", "surface": "squad_orders_stationing"})
	if not rl["trigger_rowed"] or rl["waiting"]: fails.append("released")
	var sk: Dictionary = Owner.evaluate({"variant": "skewed", "surface": "projectile_flight"})
	if sk["presented_synchronised"] or not sk["window_named"]: fails.append("skewed")
	var la: Dictionary = Owner.evaluate({"variant": "late", "surface": "attack_defence_resolution"})
	if la["missing"] or not la["handling_named"]: fails.append("late")
	var ea: Dictionary = Owner.evaluate({"variant": "early", "surface": "movement_charging"})
	if ea["released_early_unrowed"] or not ea["handling_named"]: fails.append("early")
	var mp: Dictionary = Owner.evaluate({"variant": "missing_participant", "surface": "squad_orders_stationing"})
	if mp["treated_late"] or not mp["handling_named"]: fails.append("missing_participant")
	var ds: Dictionary = Owner.evaluate({"variant": "desynchronised", "surface": "grappling_wrestling"})
	if ds["no_synchronisation"] or ds["waiting"]: fails.append("desynchronised")
	var ns: Dictionary = Owner.evaluate({"variant": "no_synchronisation", "surface": "combat_report_generation"})
	if ns["desynchronised"] or not ns["row_printed_explicitly"]: fails.append("no_synchronisation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "attack_defence_resolution"})
	if uk["state"] != "unknown" or uk["assumed_synchronised"]: fails.append("unknown")
	var se: Dictionary = Owner.evaluate({"variant": "strike_early", "surface": "movement_charging"})
	if se["landed_before_settle"]: fails.append("strike_early")
	var ur: Dictionary = Owner.evaluate({"variant": "unrowed_release", "surface": "squad_orders_stationing"})
	if ur["released_unrowed"]: fails.append("unrowed_release")
	var uc: Dictionary = Owner.evaluate({"variant": "unready_counted", "surface": "attack_defence_resolution"})
	if uc["counted_ready_unrowed"]: fails.append("unready_counted")
	var ml: Dictionary = Owner.evaluate({"variant": "missing_as_late", "surface": "squad_orders_stationing"})
	if ml["treated_late"]: fails.append("missing_as_late")
	var ar: Dictionary = Owner.evaluate({"variant": "arrival_during_release", "surface": "squad_orders_stationing"})
	if ar["joined_unrowed"] or not ar["visibility_stated"]: fails.append("arrival_during_release")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["synchronised", "waiting_at_barrier", "released", "skewed", "late", "early", "missing_participant", "desynchronised", "no_synchronisation", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_synchronised"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "synchronised")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["strike_before_movement_settles", "unrowed_release_order", "missing_treated_late", "unrowed_release_unready", "invented_wait_hold"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "coordinating_subjects")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_orders_stationing", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "squad_orders_stationing"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_89_gate PASS PARTIAL census 54 VERIFY-68-01-F18-12-89-synchronisation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
