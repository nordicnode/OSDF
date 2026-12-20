extends SceneTree
## Prompt 12.98 gate. PASS PARTIAL naming
## VERIFY-77-01-F18-12-98-signalling, 70.72.
const Owner = preload("res://scripts/combat_signalling.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["signalled_subject_evidenced", "sender_evidenced", "channel_medium_evidenced", "encoding_evidenced", "intended_receiver_evidenced", "reception_rule_evidenced", "distortion_loss_evidenced", "acknowledgement_rule_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.72") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unsignalled", "surface": "creature_death_fleeing"})
	if un["sent"] or un["delayed"] or un["no_signal"]: fails.append("unsignalled")
	var se: Dictionary = Owner.evaluate({"variant": "sent", "surface": "melee_ranged_attacks"})
	if not se["channel_rowed"] or se["received"]: fails.append("sent")
	var re: Dictionary = Owner.evaluate({"variant": "received", "surface": "wounds_bleeding"})
	if not re["receiver_rowed"] or re["lost"] or re["acknowledged"]: fails.append("received")
	var mi: Dictionary = Owner.evaluate({"variant": "misread", "surface": "squad_orders_stationing"})
	if mi["acknowledged"] or mi["ambiguous"] or not mi["handling_named"]: fails.append("misread")
	var lo: Dictionary = Owner.evaluate({"variant": "lost", "surface": "combat_reports"})
	if lo["received"] or not lo["handling_named"]: fails.append("lost")
	var de: Dictionary = Owner.evaluate({"variant": "delayed", "surface": "squad_orders_stationing"})
	if de["unsignalled"] or de["received_fresh"]: fails.append("delayed")
	var ac: Dictionary = Owner.evaluate({"variant": "acknowledged", "surface": "combat_reports"})
	if ac["received"] or ac["misread"] or not ac["rule_rowed"]: fails.append("acknowledged")
	var am: Dictionary = Owner.evaluate({"variant": "ambiguous", "surface": "melee_ranged_attacks"})
	if am["misread"] or am["no_signal"] or not am["handling_named"]: fails.append("ambiguous")
	var ns: Dictionary = Owner.evaluate({"variant": "no_signal", "surface": "creature_death_fleeing"})
	if ns["unsignalled"] or not ns["row_printed_explicitly"]: fails.append("no_signal")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "creature_death_fleeing"})
	if uk["state"] != "unknown" or uk["assumed_received"]: fails.append("unknown")
	var ah: Dictionary = Owner.evaluate({"variant": "ack_for_misread_order_hazard", "surface": "combat_reports"})
	if not ah["misread"] or ah["acknowledged"] or ah["second_squad_silent"]: fails.append("ack_for_misread_order_hazard")
	var dh: Dictionary = Owner.evaluate({"variant": "delayed_fresh_order_hazard", "surface": "squad_orders_stationing"})
	if not dh["delayed"] or dh["received_fresh"]: fails.append("delayed_fresh_order_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_channel_receiver_hazard", "surface": "wounds_bleeding"})
	if not uh["channel_rowed"] or not uh["receiver_rowed"] or uh["sent"]: fails.append("unrowed_channel_receiver_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_acknowledgement_hazard", "surface": "combat_reports"})
	if ih["acknowledged"] or not ih["state_preserved"]: fails.append("invented_acknowledgement_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "creature_death_fleeing"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_received"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unsignalled")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["ack_for_misread_order", "delayed_fresh_order", "unrowed_channel_receiver", "invented_acknowledgement"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "signalled_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("creature_death_fleeing", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "creature_death_fleeing"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_98_gate PASS PARTIAL census 50 VERIFY-77-01-F18-12-98-signalling")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
