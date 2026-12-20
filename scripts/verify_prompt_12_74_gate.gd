extends SceneTree
## Prompt 12.74 gate. PASS PARTIAL naming
## VERIFY-53.18-12-74-obligation, 70.48.
const Owner = preload("res://scripts/combat_obligation.gd")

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
			"combat_attack_bind",
			"combat_dodge_bind",
			"combat_chargedef_bind",
			"attack_bind",
			"charge_attack_bind",
			"military_bind",
			"create_squad_bind",
			"cancel_orders_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["duty_source_evidenced",
			"obligor_obligee_evidenced",
			"standard_deadline_evidenced",
			"discharge_evidenced",
			"breach_excuse_evidenced",
			"sanction_evidenced",
			"delegation_substitution_evidenced",
			"transfer_inheritance_evidenced"]:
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
						or f not in ["delegation_substitution",
							"transfer_inheritance"]:
					fails.append("impossible only report delegate/transfer")
				continue
			for fld in ["duty_source",
					"obligor_obligee",
					"standard_deadline",
					"discharge_fulfilment",
					"breach_default",
					"excuse_impossibility",
					"sanction_remedy",
					"delegation_substitution",
					"transfer_inheritance",
					"conflicting_duties",
					"player_simulation_boundary",
					"computation_audit",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.48") < 0:
				fails.append("template cited")
	# Check legs: fulfilled, pending,
	# overdue, breached, excused,
	# discharged, transferred,
	# no-obligation.
	for duty in ["fight", "hold",
			"retreat", "protect"]:
		var met: Dictionary = Owner.evaluate(
			{"duty": duty,
			"performance": "met"})
		if met["state"] != "fulfilled":
			fails.append("fulfilled " + duty)
		var pend: Dictionary = Owner.evaluate(
			{"duty": duty,
			"performance": "pending"})
		if pend["state"] != "pending":
			fails.append("pending " + duty)
		var over: Dictionary = Owner.evaluate(
			{"duty": duty,
			"performance": "past_deadline"})
		if over["state"] != "overdue":
			fails.append("overdue distinct " + duty)
		var rel: Dictionary = Owner.evaluate(
			{"duty": duty,
			"performance": "released"})
		if rel["state"] != "discharged":
			fails.append("discharged distinct " + duty)
	var breach: Dictionary = Owner.evaluate(
		{"duty": "hold",
		"performance": "wilful_refusal"})
	if breach["state"] != "breached" \
			or breach["sanction"] \
				!= "reported_to_commander":
		fails.append("wilful refusal breached")
	var flee: Dictionary = Owner.evaluate(
		{"duty": "hold",
		"performance": "fleeing",
		"excuse": "fear"})
	if flee["state"] != "excused" \
			or flee["sanction"] != "none":
		fails.append("fear flight excused unsanctioned")
	for ex in ["wound", "berserk"]:
		var e: Dictionary = Owner.evaluate(
			{"duty": "fight",
			"performance": "pending",
			"excuse": ex})
		if e["state"] != "excused":
			fails.append("excused " + ex)
	var imp: Dictionary = Owner.evaluate(
		{"duty": "protect",
		"performance": "impossible"})
	if imp["state"] != "excused":
		fails.append("impossible excused")
	var still: Dictionary = Owner.evaluate(
		{"duty": "retreat",
		"performance": "met",
		"still_holding": true})
	if still["state"] != "pending" \
			or still["discharged"]:
		fails.append("retreat not discharged while holding")
	var tr: Dictionary = Owner.evaluate(
		{"duty": "fight",
		"performance": "commander_dies",
		"successor_named": true})
	if tr["state"] != "transferred" \
			or tr["obligors_after"] != 1 \
			or tr["vanished"] \
			or tr["duplicated"]:
		fails.append("commander death one successor")
	var ns: Dictionary = Owner.evaluate(
		{"duty": "fight",
		"performance": "commander_dies",
		"successor_named": false})
	if ns["state"] != "no_successor" \
			or ns["held_by"] != "squad" \
			or ns["vanished"] \
			or not ns["reported"]:
		fails.append("no successor reported held")
	var none: Dictionary = Owner.evaluate(
		{"duty": "none",
		"performance": "pending"})
	if none["state"] != "no_obligation" \
			or none["obligor"] != "none" \
			or none["sanction"] != "none":
		fails.append("no obligation distinct excused")
	var unk: Dictionary = Owner.evaluate(
		{"duty": "unknown",
		"performance": "pending"})
	if unk["state"] != "unknown" \
			or unk["binding"]:
		fails.append("unknown never binding")
	if Owner.evaluate({"duty": "bogus",
			"performance": "met"})["ok"]:
		fails.append("unknown duty refused")
	if Owner.evaluate({"duty": "fight",
			"performance": "bogus"})["ok"]:
		fails.append("unknown performance refused")
	if Owner.evaluate({"duty": "fight",
			"performance": "met",
			"excuse": "bogus"})["ok"]:
		fails.append("unknown excuse refused")
	var hp: Dictionary = Owner.conflict(
		"hold", "protect")
	if hp["winner"] != "protect" \
			or hp["loser_state"] != "discharged":
		fails.append("protect wins hold")
	var hr: Dictionary = Owner.conflict(
		"retreat", "hold")
	if hr["winner"] != "retreat":
		fails.append("retreat wins hold")
	if Owner.conflict("bogus", "hold")["ok"]:
		fails.append("unknown conflict refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["fulfilled", "pending",
				"overdue", "breached",
				"excused", "discharged",
				"transferred",
				"no_obligation",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_binding"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"pending")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["fleeing_sanctioned_where_excused",
			"command_duty_vanishes",
			"retreat_discharged_while_holding",
			"civilian_unprotected_no_obligor"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "duty_source")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_combat", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_74_gate PASS PARTIAL census 55 VERIFY-53.18-12-74-obligation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
