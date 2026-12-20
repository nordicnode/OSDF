extends SceneTree
## Prompt 12.75 gate. PASS PARTIAL naming
## VERIFY-54.18-12-75-risk, 70.49.
const Owner = preload("res://scripts/combat_risk.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"berserk_citizen_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"citizen_tantrum_token",
			"agreement_warning_token",
			"combat_attack_bind",
			"combat_dodge_bind",
			"combat_chargedef_bind",
			"attack_bind",
			"charge_attack_bind",
			"military_bind",
			"create_squad_bind",
			"cancel_orders_bind",
			"alerts_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["hazard_source_evidenced",
			"exposed_party_evidenced",
			"exposure_pathway_evidenced",
			"probability_basis_evidenced",
			"severity_evidenced",
			"warning_evidenced",
			"mitigation_evidenced",
			"residual_acceptance_evidenced",
			"transfer_sharing_evidenced",
			"realised_harm_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 55 or c["reachable"] != 53 \
			or c["impossible"] != 2 \
			or c["hazards"] != 4:
		fails.append("census 55/53/2/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_reports" \
						or f not in ["mitigation_prevention",
							"transfer_sharing"]:
					fails.append("impossible only report mitigate/transfer")
				continue
			for fld in ["hazard_source",
					"exposed_party_asset",
					"exposure_window_pathway",
					"probability_likelihood_basis",
					"severity_consequence",
					"detectability_warning",
					"mitigation_prevention",
					"residual_risk",
					"acceptance_tolerance",
					"transfer_sharing",
					"realised_harm_recording",
					"computation_audit",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.49") < 0:
				fails.append("template cited")
	# Check legs: exposed, unexposed,
	# mitigated, residual, accepted,
	# realised, averted, no-risk.
	for hz in ["friendly_fire", "fall",
			"equipment_failure",
			"charge_collision"]:
		var ex: Dictionary = Owner.evaluate(
			{"variant": "exposed",
			"hazard": hz})
		if ex["state"] != "exposed" \
				or not ex["exposed"]:
			fails.append("exposed " + hz)
		var un: Dictionary = Owner.evaluate(
			{"variant": "unexposed",
			"hazard": hz})
		if un["state"] != "unexposed" \
				or un["exposed"] or un["safe"]:
			fails.append("unexposed distinct no-risk " + hz)
	for mit in ["positioning", "equipment",
			"skill"]:
		var mi: Dictionary = Owner.evaluate(
			{"variant": "exposed",
			"hazard": "friendly_fire",
			"mitigation": mit})
		if mi["state"] != "mitigated" \
				or not mi["residual"]:
			fails.append("mitigated residual stands " + mit)
	var res: Dictionary = Owner.evaluate(
		{"variant": "residual",
		"hazard": "fall",
		"mitigation": "skill"})
	if res["state"] != "residual" \
			or res["accepted"]:
		fails.append("residual distinct accepted")
	var acc: Dictionary = Owner.evaluate(
		{"variant": "accepted",
		"hazard": "friendly_fire",
		"mitigation": "positioning"})
	if acc["state"] != "accepted" \
			or not acc["residual"]:
		fails.append("accepted within tolerance")
	var over: Dictionary = Owner.evaluate(
		{"variant": "accepted",
		"hazard": "friendly_fire",
		"tolerance_exceeded": true})
	if over["state"] != "acceptance_refused" \
			or not over["reported"]:
		fails.append("acceptance beyond tolerance refused")
	var real: Dictionary = Owner.evaluate(
		{"variant": "realised",
		"hazard": "friendly_fire",
		"prior_row": true,
		"attribution": "friendly_source"})
	if real["state"] != "realised" \
			or not real["recorded"] \
			or real["attribution"] \
				!= "friendly_source":
		fails.append("realised recorded attributed")
	var unrowed: Dictionary = Owner.evaluate(
		{"variant": "realised",
		"hazard": "friendly_fire",
		"prior_row": false,
		"attribution": "friendly_source"})
	if unrowed["state"] != "realised_unrowed" \
			or not unrowed["reported"]:
		fails.append("realised unrowed flagged")
	var av: Dictionary = Owner.evaluate(
		{"variant": "averted",
		"hazard": "charge_collision",
		"mitigation": "positioning"})
	if av["state"] != "averted" \
			or av["residual"]:
		fails.append("averted with mitigation")
	var avu: Dictionary = Owner.evaluate(
		{"variant": "averted",
		"hazard": "charge_collision"})
	if avu["state"] != "averted_unrowed" \
			or not avu["reported"]:
		fails.append("averted unrowed flagged")
	var nr: Dictionary = Owner.evaluate(
		{"variant": "no_risk",
		"hazard": "none"})
	if nr["state"] != "no_risk" \
			or not nr["safe"] or nr["exposed"]:
		fails.append("no-risk distinct unexposed")
	var nbad: Dictionary = Owner.evaluate(
		{"variant": "no_risk",
		"hazard": "fall"})
	if nbad["state"] != "invalid_no_risk" \
			or nbad["safe"]:
		fails.append("no-risk carrying hazard invalid")
	var unk: Dictionary = Owner.evaluate(
		{"variant": "unknown",
		"hazard": "friendly_fire"})
	if unk["state"] != "unknown" \
			or unk["safe"]:
		fails.append("unknown never safe")
	var tr: Dictionary = Owner.evaluate(
		{"variant": "transfer",
		"hazard": "fall",
		"bearer_named": true})
	if tr["state"] != "transferred" \
			or not tr["bound"]:
		fails.append("transfer binds named bearer")
	var tru: Dictionary = Owner.evaluate(
		{"variant": "transfer",
		"hazard": "fall",
		"bearer_named": false})
	if tru["state"] != "transfer_refused" \
			or tru["bound"]:
		fails.append("transfer unnamed refused")
	if Owner.evaluate({"variant": "bogus",
			"hazard": "fall"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.evaluate({"variant": "exposed",
			"hazard": "bogus"})["ok"]:
		fails.append("unknown hazard refused")
	if Owner.evaluate({"variant": "exposed",
			"hazard": "fall",
			"mitigation": "bogus"})["ok"]:
		fails.append("unknown mitigation refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["exposed", "unexposed",
				"mitigated", "residual",
				"accepted", "realised",
				"averted", "no_risk",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_safe"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"exposed")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["bystander_friendly_fire_unrowed",
			"dodge_into_hazard_safe",
			"armour_failure_no_mitigation",
			"realised_harm_wrong_combatant"]:
		var hz2: Dictionary = Owner.hazard(h)
		if not hz2["ok"]: fails.append("hazard ok")
		if hz2["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz2["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "hazard_source")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_combat", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_75_gate PASS PARTIAL census 55 VERIFY-54.18-12-75-risk")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
