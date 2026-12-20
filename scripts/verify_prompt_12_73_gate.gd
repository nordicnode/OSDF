extends SceneTree
## Prompt 12.73 gate. PASS PARTIAL naming
## VERIFY-52.18-12-73-authority, 70.47.
const Owner = preload("res://scripts/combat_authority.gd")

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
			"cancel_orders_bind",
			"squads_bind", "squads_move_bind",
			"squads_kill_bind",
			"squads_kill_list_bind",
			"squads_kill_rect_bind",
			"squads_cancel_order_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["holder_source_scope_evidenced",
			"grant_delegation_revocation_evidenced",
			"contested_control_evidenced",
			"override_refusal_evidenced",
			"transfer_death_absence_evidenced",
			"player_simulation_boundary_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 35 or c["reachable"] != 34 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 35/34/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_reports" \
						or f != "forbidden_allowed_toggles":
					fails.append("impossible only report toggle")
				continue
			for fld in ["authority_site_holder",
					"source_scope_duration",
					"grant_delegation_revocation",
					"contested_control",
					"override_refusal",
					"transfer_death_absence",
					"player_simulation_boundary",
					"forbidden_allowed_toggles",
					"computation_audit",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.47") < 0:
				fails.append("template cited")
	# Check legs: granted, delegated,
	# revoked, contested, overridden,
	# refused, expired, no-authority.
	var granted: Dictionary = Owner.order(
		{"holder": "player",
		"variant": "granted"})
	if not granted["executed"] \
			or granted["state"] != "granted":
		fails.append("granted executes")
	var delegated: Dictionary = Owner.order(
		{"holder": "captain",
		"variant": "delegated"})
	if not delegated["executed"] \
			or delegated["state"] != "delegated":
		fails.append("delegated executes distinct")
	var revoked: Dictionary = Owner.order(
		{"holder": "captain",
		"variant": "revoked"})
	if revoked["executed"] \
			or revoked["state"] != "revoked":
		fails.append("revoked stops")
	var expired: Dictionary = Owner.order(
		{"holder": "captain",
		"variant": "expired"})
	if expired["executed"] \
			or expired["state"] != "expired":
		fails.append("expired distinct revoked")
	var contested: Dictionary = Owner.order(
		{"holder": "player",
		"variant": "contested",
		"simulation": "loyalty"})
	if not contested["executed"] \
			or contested["state"] != "contested" \
			or contested["winner"] != "player":
		fails.append("loyalty contested player wins")
	var berserk: Dictionary = Owner.order(
		{"holder": "player",
		"variant": "granted",
		"simulation": "berserk"})
	if berserk["executed"] \
			or berserk["state"] != "overridden" \
			or berserk["seized_by"] != "berserk" \
			or not berserk["reported"]:
		fails.append("berserk overrides reported")
	var tantrum: Dictionary = Owner.order(
		{"holder": "captain",
		"variant": "delegated",
		"simulation": "tantrum"})
	if tantrum["executed"] \
			or tantrum["state"] != "overridden":
		fails.append("tantrum overrides")
	var refused: Dictionary = Owner.order(
		{"holder": "player",
		"variant": "granted",
		"soldier_refuses": true})
	if refused["executed"] \
			or refused["state"] != "refused" \
			or not refused["reported"]:
		fails.append("refusal reported not overridden")
	var noauth: Dictionary = Owner.order(
		{"holder": "none",
		"variant": "granted"})
	if noauth["executed"] \
			or noauth["state"] != "no_authority":
		fails.append("no authority refused")
	var soldier: Dictionary = Owner.order(
		{"holder": "soldier",
		"variant": "granted"})
	if soldier["executed"] \
			or soldier["state"] != "no_authority":
		fails.append("soldier no order authority")
	var unknown: Dictionary = Owner.order(
		{"holder": "unknown",
		"variant": "granted"})
	if unknown["executed"] \
			or unknown["state"] != "no_authority":
		fails.append("unknown never authorised")
	if Owner.order({"holder": "bogus",
			"variant": "granted"})["ok"]:
		fails.append("unknown holder refused")
	if Owner.order({"holder": "player",
			"variant": "bogus"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.order({"holder": "player",
			"variant": "granted",
			"simulation": "bogus"})["ok"]:
		fails.append("unknown simulation refused")
	for ev in ["captain_dies",
			"captain_absent", "appointment"]:
		var tr: Dictionary = \
			Owner.transfer(ev, true)
		if tr["state"] != "transferred" \
				or tr["holders_after"] != 1 \
				or tr["vanished"] \
				or tr["duplicated"]:
			fails.append("transfer one holder " + ev)
		var ns: Dictionary = \
			Owner.transfer(ev, false)
		if ns["state"] != "no_successor" \
				or not ns["reported"]:
			fails.append("no successor reported " + ev)
	if Owner.transfer("bogus", true)["ok"]:
		fails.append("unknown transfer refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["granted", "delegated",
				"revoked", "contested",
				"overridden", "refused",
				"expired", "no_authority",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_authorised"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"granted")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["kill_ordered_no_authority",
			"squad_authority_vanishes_duplicates",
			"refusal_flight_silently_overridden",
			"simulation_seizes_unrowed"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "contested_control")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_combat", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_73_gate PASS PARTIAL census 35 VERIFY-52.18-12-73-authority")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
