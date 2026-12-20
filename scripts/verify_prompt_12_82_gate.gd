extends SceneTree
## Prompt 12.82 gate. PASS PARTIAL naming
## VERIFY-61-01-F18-12-82-custody, 70.56.
const Owner = preload("res://scripts/combat_custody.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token",
			"combat_attack_bind", "status_wrestle_bind",
			"attack_bind", "charge_attack_bind",
			"draw_weapon_bind", "inv_drop_bind",
			"throw_bind", "military_equip_bind",
			"add_armor_bind", "add_shield_bind",
			"add_weapon_bind", "squads_kill_bind",
			"setup_reclaim_is_embark"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["holder_evidenced",
			"custody_kind_evidenced",
			"acquisition_evidenced",
			"transfer_evidenced",
			"loss_seizure_evidenced",
			"contested_claim_evidenced",
			"reclaim_evidenced",
			"recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 54 or c["reachable"] != 53 \
			or c["impossible"] != 1 \
			or c["hazards"] != 6:
		fails.append("census 54/53/1/6")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "projectile" \
						or f != "contested_claim_resolution":
					fails.append("impossible only projectile contest")
				continue
			for fld in ["held_subject",
					"holder_custodian",
					"custody_kind",
					"acquisition_mode",
					"transfer_handover_trigger",
					"loss_seizure_theft",
					"contested_claim_resolution",
					"reclaim_return",
					"custody_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.56") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var ow: Dictionary = Owner.evaluate(
			{"variant": "owned", "surface": s})
		if ow["holder"] != "owner":
			fails.append("owned holder " + s)
		for v in ["possessed", "carried", "stored"]:
			var pv: Dictionary = Owner.evaluate(
				{"variant": v, "surface": s})
			if pv["presented_owned"]:
				fails.append(v + " never owned " + s)
		var cl: Dictionary = Owner.evaluate(
			{"variant": "claimed", "surface": s})
		if cl["settled"]:
			fails.append("claimed never settled " + s)
		var ct: Dictionary = Owner.evaluate(
			{"variant": "contested", "surface": s})
		if ct["resolved"] \
				or not ct["interim_holder_named"]:
			fails.append("contested unresolved named " + s)
		var sz: Dictionary = Owner.evaluate(
			{"variant": "seized", "surface": s})
		if sz["voluntary"] or sz["holder"] != "seizer":
			fails.append("seized involuntary " + s)
		var ab: Dictionary = Owner.evaluate(
			{"variant": "abandoned", "surface": s})
		if ab["holder"] != "" or ab["claim_survives"]:
			fails.append("abandoned no claim " + s)
		var uh: Dictionary = Owner.evaluate(
			{"variant": "unheld", "surface": s})
		if uh["holder"] != "" or uh["abandoned"]:
			fails.append("unheld distinct abandoned " + s)
		var nc: Dictionary = Owner.evaluate(
			{"variant": "no_custody", "surface": s})
		if nc["holder"] != "" or nc["abandoned"]:
			fails.append("no-custody distinct " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["assumed_held"]:
			fails.append("unknown never held " + s)
	var tw: Dictionary = Owner.evaluate(
		{"variant": "two_wielders",
		"surface": "wielded_weapon"})
	if tw["holders"] != 1:
		fails.append("two wielders one holder")
	var pf: Dictionary = Owner.evaluate(
		{"variant": "projectile_flight",
		"surface": "projectile"})
	if pf["holder"] != "" or pf["abandoned"]:
		fails.append("projectile unheld by row")
	var cs: Dictionary = Owner.evaluate(
		{"variant": "corpse_shield",
		"surface": "shield"})
	if cs["corpse_retains"]:
		fails.append("corpse retains no shield")
	var ti: Dictionary = Owner.evaluate(
		{"variant": "transfer_interrupted",
		"surface": "dropped_or_lodged_item"})
	if ti["duplicated"] or ti["dropped"]:
		fails.append("transfer never drops duplicates")
	var cr: Dictionary = Owner.evaluate(
		{"variant": "contest_resolved",
		"surface": "wielded_weapon"})
	if cr["holders"] != 1 or not cr["loser_recorded"]:
		fails.append("contest one holder loser recorded")
	var rn: Dictionary = Owner.evaluate(
		{"variant": "reclaim_no_claim",
		"surface": "wielded_weapon"})
	if rn["reclaim_accepted"] \
			or not rn["custody_unchanged"]:
		fails.append("reclaim no claim refused")
	var rr: Dictionary = Owner.evaluate(
		{"variant": "reclaim_rowed",
		"surface": "shield"})
	if not rr["reclaim_accepted"] or rr["holders"] != 1:
		fails.append("rowed reclaim accepted")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["owned", "possessed",
				"carried", "stored",
				"claimed", "contested",
				"seized", "abandoned",
				"unheld", "no_custody",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_held"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "owned")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["two_wielders_one_weapon",
			"projectile_unheld_in_flight",
			"corpse_retains_seized_shield",
			"transfer_drops_duplicates",
			"contest_unfavoured_or_never",
			"reclaim_no_claim"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "held_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("wielded_weapon", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "wielded_weapon"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_82_gate PASS PARTIAL census 54 VERIFY-61-01-F18-12-82-custody")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
