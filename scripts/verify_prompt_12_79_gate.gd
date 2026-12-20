extends SceneTree
## Prompt 12.79 gate. PASS PARTIAL naming
## VERIFY-58-01-F18-12-79-identity, 70.53.
const Owner = preload("res://scripts/combat_identity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token",
			"combat_attack_bind", "combat_dodge_bind",
			"combat_chargedef_bind", "attack_bind",
			"charge_attack_bind", "assume_identity_binds",
			"military_bind", "cancel_orders_bind",
			"squads_bind", "squads_move_bind",
			"squads_kill_bind",
			"squads_cancel_order_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["bearer_evidenced", "marks_evidenced",
			"continuity_evidenced",
			"duplicate_report_evidenced",
			"mistaken_attribution_evidenced",
			"recognition_evidenced",
			"loss_transfer_evidenced",
			"recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 40 or c["reachable"] != 39 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 40/39/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "equipment_damage_loss" \
						or f != "recognition":
					fails.append("impossible only equipment recognition")
				continue
			for fld in ["identity_bearer",
					"identifying_marks",
					"continuity_through_change",
					"duplicates_copies",
					"mistaken_identity",
					"recognition",
					"identity_loss_transfer",
					"identity_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.53") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var sm: Dictionary = Owner.evaluate(
			{"variant": "same", "surface": s})
		if not sm["same_bearer"] or sm["new_bearer"] \
				or sm["counted"] != 1:
			fails.append("same " + s)
		for v in ["duplicate", "copy"]:
			var dp: Dictionary = Owner.evaluate(
				{"variant": v, "surface": s})
			if dp["same_bearer"] or dp["counted"] != 1:
				fails.append(v + " not same counted once " + s)
		var mk: Dictionary = Owner.evaluate(
			{"variant": "mistaken", "surface": s})
		if mk["recognised"] or not mk["marked"] \
				or mk["silently_rebound"]:
			fails.append("mistaken marked " + s)
		var rc: Dictionary = Owner.evaluate(
			{"variant": "recognised", "surface": s})
		if not rc["recognised"]:
			fails.append("recognised " + s)
		var ur: Dictionary = Owner.evaluate(
			{"variant": "unrecognised", "surface": s})
		if ur["recognised"]:
			fails.append("unrecognised " + s)
		var tr: Dictionary = Owner.evaluate(
			{"variant": "transferred", "surface": s})
		if tr["prior_bearer_bound"] \
				or not tr["transferred"]:
			fails.append("transferred prior unbound " + s)
		var ls: Dictionary = Owner.evaluate(
			{"variant": "lost", "surface": s})
		if ls["live_bearer"] or ls["transferred"]:
			fails.append("lost no live bearer " + s)
		var ni: Dictionary = Owner.evaluate(
			{"variant": "no_identity", "surface": s})
		if ni["bearer"] != "" or ni["marks"] != "" \
				or ni["recognised"] or ni["transferred"]:
			fails.append("no-identity no fields " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["freely_transferable"]:
			fails.append("unknown never transferable " + s)
	var nk: Dictionary = Owner.evaluate(
		{"variant": "namesake_kill",
		"surface": "wounding_killing"})
	if nk["namesake_attributed"] or not nk["marked"]:
		fails.append("kill attributed to namesake")
	var dr: Dictionary = Owner.evaluate(
		{"variant": "duplicate_report",
		"surface": "combat_reports"})
	if dr["doubled"] or dr["counted"] != 1:
		fails.append("duplicate report doubles blow")
	var ws: Dictionary = Owner.evaluate(
		{"variant": "weapon_swap",
		"surface": "equipment_damage_loss"})
	if ws["swapped"] or not ws["same_bearer"]:
		fails.append("dropped weapon swapped identical")
	var cg: Dictionary = Owner.evaluate(
		{"variant": "corpse_ghost_memorial",
		"surface": "wounding_killing"})
	if cg["separate_live"] or cg["live_combatants"] != 0:
		fails.append("corpse ghost memorial live")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["same", "duplicate", "copy",
				"mistaken", "recognised",
				"unrecognised", "transferred",
				"lost", "no_identity", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_freely_transferable"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus", "same")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["kill_attributed_to_namesake",
			"duplicate_report_doubles_blow",
			"dropped_weapon_swapped_identical",
			"corpse_ghost_memorial_live_combatants"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "identity_bearer")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_orders_engagement", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_reports"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_79_gate PASS PARTIAL census 40 VERIFY-58-01-F18-12-79-identity")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
