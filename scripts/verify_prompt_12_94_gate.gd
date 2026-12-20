extends SceneTree
## Prompt 12.94 gate. PASS PARTIAL naming
## VERIFY-73-01-F18-12-94-ordering, 70.68.
const Owner = preload("res://scripts/combat_ordering.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "squads_kill_bind", "log_sort_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["ordered_subject_evidenced", "ordering_key_evidenced", "order_kind_evidenced", "comparison_evidenced", "tie_break_evidenced", "insertion_position_evidenced", "reordering_trigger_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 40 or c["reachable"] != 40 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 40/40/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.68") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unordered", "surface": "combat_exchange_rows"})
	if un["ordered"] or un["tied"] or un["no_order"]: fails.append("unordered")
	var od: Dictionary = Owner.evaluate({"variant": "ordered", "surface": "squad_target_lists"})
	if not od["key_rowed"] or not od["comparison_rowed"]: fails.append("ordered")
	var asc: Dictionary = Owner.evaluate({"variant": "ascending", "surface": "combat_report_sequences"})
	if asc["direction"] != "ascending" or asc["descending"]: fails.append("ascending")
	var de: Dictionary = Owner.evaluate({"variant": "descending", "surface": "combat_report_sequences"})
	if de["direction"] != "descending" or not de["rowed"] or de["tied"]: fails.append("descending")
	var ti: Dictionary = Owner.evaluate({"variant": "tied", "surface": "combat_exchange_rows"})
	if ti["unordered"] or not ti["tie_break_named"]: fails.append("tied")
	var re: Dictionary = Owner.evaluate({"variant": "reordered", "surface": "squad_target_lists"})
	if not re["trigger_named"] or re["stable"] or re["silently_reordered"]: fails.append("reordered")
	var st: Dictionary = Owner.evaluate({"variant": "stable", "surface": "wound_reaction_entries"})
	if st["kind"] != "stable" or st["unstable"] or st["reordered"]: fails.append("stable")
	var us: Dictionary = Owner.evaluate({"variant": "unstable", "surface": "death_retreat_outcomes"})
	if us["kind"] != "unstable" or not us["rowed"] or us["no_order"]: fails.append("unstable")
	var no: Dictionary = Owner.evaluate({"variant": "no_order", "surface": "combat_report_sequences"})
	if no["unordered"] or not no["row_printed_explicitly"]: fails.append("no_order")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_exchange_rows"})
	if uk["state"] != "unknown" or uk["assumed_ordered"]: fails.append("unknown")
	var th: Dictionary = Owner.evaluate({"variant": "tied_presented_unordered_hazard", "surface": "combat_exchange_rows"})
	if not th["tie_break_decides"] or th["arrival_accident"] or th["unordered"]: fails.append("tied_presented_unordered_hazard")
	var iw: Dictionary = Owner.evaluate({"variant": "inserted_wrong_end_hazard", "surface": "squad_target_lists"})
	if not iw["rowed_position"] or iw["neighbours_shifted"]: fails.append("inserted_wrong_end_hazard")
	var uk2: Dictionary = Owner.evaluate({"variant": "unrowed_key_tiebreak_hazard", "surface": "wound_reaction_entries"})
	if not uk2["key_rowed"] or not uk2["tie_break_rowed"] or uk2["declared"]: fails.append("unrowed_key_tiebreak_hazard")
	var id2: Dictionary = Owner.evaluate({"variant": "invented_descending_hazard", "surface": "combat_report_sequences"})
	if id2["descending"] or not id2["direction_preserved"]: fails.append("invented_descending_hazard")
	var aa: Dictionary = Owner.evaluate({"variant": "arrival_accident", "surface": "combat_exchange_rows"})
	if aa["decided_by_arrival_accident"] or not aa["rule_named"]: fails.append("arrival_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unordered", "ordered", "ascending", "descending", "tied", "reordered", "stable", "unstable", "no_order", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_ordered"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unordered")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["tied_presented_unordered", "inserted_wrong_end", "unrowed_key_tiebreak", "invented_descending"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "ordered_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_exchange_rows", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_exchange_rows"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_94_gate PASS PARTIAL census 40 VERIFY-73-01-F18-12-94-ordering")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
