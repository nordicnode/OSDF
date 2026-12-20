extends SceneTree
## Prompt 12.78 gate. PASS PARTIAL naming
## VERIFY-57-01-F18-12-78-reversibility, 70.52.
const Owner = preload("res://scripts/combat_reversibility.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token", "training_reversion_token",
			"combat_attack_bind", "combat_dodge_bind",
			"combat_chargedef_bind", "attack_bind",
			"charge_attack_bind", "military_bind",
			"cancel_orders_bind", "squads_bind",
			"squads_move_bind", "squads_kill_bind",
			"squads_cancel_order_bind", "designate_undo_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["undo_window_evidenced",
			"wound_irreversibility_evidenced",
			"kill_irreversibility_evidenced",
			"repair_compensation_evidenced",
			"retained_grudge_evidenced",
			"partial_reversal_evidenced",
			"redo_evidenced",
			"exact_restoration_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 50 or c["reachable"] != 49 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 50/49/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_reports" \
						or f != "reversal_of_reversal":
					fails.append("impossible only report redo")
				continue
			for fld in ["reversible_subject",
					"reversal_mode", "point_of_no_return",
					"reversal_window", "reverser",
					"exactness", "retained_effects",
					"partial_reversal",
					"reversal_of_reversal",
					"reversal_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.52") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var rv: Dictionary = Owner.evaluate(
			{"variant": "reversible", "surface": s,
			"stage": "ordered"})
		if rv["state"] != "reversible" or not rv["reversed"]:
			fails.append("reversible " + s)
		var acted: Dictionary = Owner.evaluate(
			{"variant": "reversible", "surface": s,
			"stage": "blow_landed"})
		if acted["state"] != "irreversible" \
				or acted["reversed"] or not acted["retained"]:
			fails.append("acted irreversible " + s)
		var ir: Dictionary = Owner.evaluate(
			{"variant": "irreversible", "surface": s,
			"stage": "killed"})
		if ir["reversed"] or not ir["retained"]:
			fails.append("irreversible " + s)
		var pr: Dictionary = Owner.evaluate(
			{"variant": "partially_reversible",
			"surface": s, "stage": "engaged"})
		if pr["state"] != "partially_reversible" \
				or not pr["retained"]:
			fails.append("partial " + s)
		var cp: Dictionary = Owner.evaluate(
			{"variant": "compensated", "surface": s,
			"stage": "killed"})
		if cp["state"] != "compensated" or cp["reversed"] \
				or cp["exact"]:
			fails.append("compensated not reversed/exact " + s)
		var rs: Dictionary = Owner.evaluate(
			{"variant": "restored", "surface": s,
			"stage": "ordered"})
		if rs["state"] != "restored" or not rs["exact"]:
			fails.append("restored " + s)
		var rd: Dictionary = Owner.evaluate(
			{"variant": "restored", "surface": s,
			"stage": "destroyed"})
		if rd["state"] != "compensated" or rd["exact"] \
				or not rd["new_identity"]:
			fails.append("destroyed replacement not exact " + s)
		var redo: Dictionary = Owner.evaluate(
			{"variant": "redo", "surface": s})
		if redo["state"] != "fresh_order" or redo["redo"]:
			fails.append("redo fresh order " + s)
		var ex: Dictionary = Owner.evaluate(
			{"variant": "expired_window", "surface": s})
		if ex["state"] != "expired_window" or ex["reversed"]:
			fails.append("expired distinct reversible " + s)
		var nr: Dictionary = Owner.evaluate(
			{"variant": "no_reversal", "surface": s})
		if nr["mode"] != "" or nr["window"] != "" \
				or nr["reverser"] != "" or nr["reversed"]:
			fails.append("no-reversal no fields " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" or uk["general_undo"]:
			fails.append("unknown never undo " + s)
	var co: Dictionary = Owner.evaluate(
		{"variant": "cancel_order",
		"surface": "attack_orders_engagement",
		"stage": "moving"})
	if not co["reversed"] or co["retained"]:
		fails.append("cancel before blow")
	var ca: Dictionary = Owner.evaluate(
		{"variant": "cancel_order",
		"surface": "attack_orders_engagement",
		"stage": "blow_landed"})
	if ca["blow_undone"] or not ca["retained"] \
			or ca["state"] != "order_cancelled_consequences_retained":
		fails.append("landed blow undone by cancel")
	var cu: Dictionary = Owner.evaluate(
		{"variant": "cancel_order",
		"surface": "attack_orders_engagement",
		"stage": "ordered", "authorised": false})
	if cu["state"] != "refused" or cu["reversed"]:
		fails.append("unauthorised cancel refused")
	var rc: Dictionary = Owner.evaluate(
		{"variant": "recall",
		"surface": "squad_orders_stationing",
		"stage": "engaged"})
	if not rc["reports_retained"] \
			or not rc["grudges_retained"]:
		fails.append("reports grudges erased recall")
	var rp: Dictionary = Owner.evaluate(
		{"variant": "repair",
		"surface": "equipment_damage_loss",
		"stage": "engaged"})
	if rp["state"] != "repaired" or not rp["same_item"] \
			or not rp["wear_retained"] or rp["exact"]:
		fails.append("repair same item wear retained")
	var rx: Dictionary = Owner.evaluate(
		{"variant": "repair",
		"surface": "equipment_damage_loss",
		"stage": "destroyed"})
	if rx["state"] != "replaced_compensation" \
			or rx["exact"] or not rx["new_identity"]:
		fails.append("replacement exact restoration")
	var dr: Dictionary = Owner.evaluate(
		{"variant": "double_reversal",
		"surface": "attack_orders_engagement"})
	if dr["state"] != "double_reversal_refused" \
			or dr["reversed"]:
		fails.append("double reversal refused")
	if Owner.evaluate({"variant": "reversible",
			"surface": "attack_orders_engagement",
			"stage": "bogus"})["ok"]:
		fails.append("unknown stage refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["reversible", "irreversible",
				"partially_reversible",
				"compensated", "restored",
				"expired_window", "no_reversal",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_general_undo"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"reversible")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["landed_blow_undone_by_cancel",
			"replacement_as_exact_restoration",
			"reports_grudges_erased_on_recall",
			"compensated_kill_reported_reversed"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "reversal_mode")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_orders_engagement", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_78_gate PASS PARTIAL census 50 VERIFY-57-01-F18-12-78-reversibility")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
