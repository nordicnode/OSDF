extends SceneTree

## Prompt 1.16 gate: core authority record. PARTIAL
## naming VERIFY-52.15-1-16-authority, template 70.47.

const Owner := preload("res://scripts/core_authority_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _grant(reg, rid: String, surface: String = "entities",
		holder: String = "manager", source: String = "office",
		duration: int = 100, rule: String = "player_wins",
		can_delegate: bool = true):
	return reg.grant(rid, surface, "fortress", "command",
		holder, source, ["workshop_a", "workshop_b"],
		duration, "player", rule, ["fortress"],
		["save", "load", "transfer"], can_delegate)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 336, "census 6x7x8=336 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["authority_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "authority_site_act_owner",
				"holder_source", "scope_duration",
				"grant_delegation_revocation",
				"contested_control", "override_refusal",
				"transfer", "player_simulation_boundary",
				"forbidden_allowed", "decider_audit",
				"crossing_persistence", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 16, "impossible printed %d" % impossible)

	# Undisturbed granted negative control, every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(_grant(reg, "g", surface)["ok"],
			"granted " + surface)
		var a = reg.attempt("g", "manager", "command",
			"workshop_a")
		check(a["allowed"] and a["state"] == "granted",
			"granted act allowed " + surface)
		check(reg.state_of("g")["boundary"] == "simulation",
			"office boundary simulation " + surface)

	# Definition refusals.
	var reg = Owner.new()
	reg.register_unknown("mystery")
	check(not reg.grant("b1", "entities", "fort", "command",
		"", "office", ["x"], 10, "player", "player_wins",
		["o"], [])["ok"], "no holder refused")
	check(not reg.grant("b2", "entities", "fort", "command",
		"mystery", "office", ["x"], 10, "player",
		"player_wins", ["o"], [])["ok"],
		"unknown holder never authorised")
	check(not reg.grant("b3", "entities", "fort", "command",
		"mgr", "divine_right", ["x"], 10, "player",
		"player_wins", ["o"], [])["ok"], "unrowed source refused")
	check(not reg.grant("b4", "entities", "fort", "command",
		"mgr", "office", [], 10, "player", "player_wins",
		["o"], [])["ok"], "no scope refused")
	check(not reg.grant("b5", "entities", "fort", "command",
		"mgr", "office", ["x"], 0, "player", "player_wins",
		["o"], [])["ok"], "no duration refused")
	check(not reg.grant("b6", "entities", "fort", "command",
		"mgr", "office", ["x"], 10, "player", "coin_flip",
		["o"], [])["ok"], "no contest rule refused")
	check(not reg.grant("b7", "nowhere", "fort", "command",
		"mgr", "office", ["x"], 10, "player", "player_wins",
		["o"], [])["ok"], "unrowed surface refused")
	check(reg.attempt("missing", "mgr", "command", "x")["state"]
		== "no_authority", "no record is no-authority")
	check(reg.attempt("missing", "mystery", "command", "x")["state"]
		== "unknown", "unknown distinct from no-authority")

	# Delegation narrows, never widens or extends;
	# delegated distinct from granted.
	_grant(reg, "main")
	check(reg.delegate("main", "sub", "clerk",
		["workshop_a"], 50, "manager")["state"] == "delegated",
		"delegated state distinct")
	check(reg.attempt("sub", "clerk", "command",
		"workshop_a")["allowed"], "delegate acts in scope")
	check(reg.attempt("sub", "clerk", "command",
		"workshop_b")["state"] == "no_authority",
		"outside delegated scope no-authority")
	check(not reg.delegate("main", "wide", "clerk",
		["workshop_a", "mine"], 50, "manager")["ok"],
		"delegation scope never widens")
	check(not reg.delegate("main", "long", "clerk",
		["workshop_a"], 200, "manager")["ok"],
		"delegation duration never extends")
	_grant(reg, "nodeleg", "entities", "broker", "ownership",
		100, "player_wins", false)
	check(not reg.delegate("nodeleg", "sub2", "clerk",
		["workshop_a"], 50, "broker")["ok"],
		"unrowed delegation refused")

	# Forbidden toggle is an authority act; forbidden
	# act refused, distinct from no-authority.
	check(not reg.set_forbidden("main", "clerk", true)["ok"],
		"non-holder toggle refused")
	check(reg.set_forbidden("main", "manager", true)["ok"],
		"holder toggle allowed")
	check(reg.attempt("main", "manager", "command",
		"workshop_a")["state"] == "refused",
		"forbidden act refused")
	reg.set_forbidden("main", "player", false)
	check(reg.attempt("main", "manager", "command",
		"workshop_a")["allowed"], "allowed toggle restores")

	# Revoked distinct from expired.
	check(reg.revoke("sub", "manager", "recalled")["state"]
		== "revoked", "revoked state")
	check(reg.attempt("sub", "clerk", "command",
		"workshop_a")["state"] == "refused",
		"revoked delegation stops acting")
	check(not reg.revoke("sub", "manager", "again")["ok"],
		"double revoke refused")
	_grant(reg, "short", "entities", "temp", "office", 10)
	_grant(reg, "perm", "entities", "elder", "office", -1)
	var t = reg.tick(10)
	check(t["expired"].has("short"), "expiry at duration")
	check(reg.state_of("short")["state"] == "expired",
		"expired distinct from revoked")
	check(reg.state_of("perm")["state"] == "granted",
		"permanent never expires")
	check(reg.state_of("sub")["state"] == "revoked",
		"revoked never becomes expired")

	# Contested control: rowed rule decides; loser
	# refused, winner leaves former overridden.
	_grant(reg, "contest1", "entities", "manager", "office",
		100, "player_wins")
	var c1 = reg.contest("contest1", "player", "player")
	check(c1["state"] == "overridden"
		and c1["holder"] == "player"
		and c1["former_holder"] == "manager",
		"player wins contest, former overridden")
	check(reg.attempt("contest1", "manager", "command",
		"workshop_a")["state"] == "no_authority",
		"overridden former holder no longer holds")
	_grant(reg, "contest2", "entities", "manager", "office",
		100, "first_holder_wins")
	var c2 = reg.contest("contest2", "rival", "office")
	check(c2["state"] == "refused"
		and c2["holder"] == "manager",
		"first holder wins, challenger refused")
	check(reg.state_of("contest2")["state"] == "granted",
		"refused contest leaves grant standing")
	check(not reg.contest("contest2", "mystery",
		"office")["ok"], "unknown challenger refused")

	# Direct override distinct from refused/revoked.
	_grant(reg, "ovr", "entities", "manager", "office")
	check(reg.override("ovr", "simulation", "simulation")["state"]
		== "overridden", "overridden state")
	check(reg.attempt("ovr", "manager", "command",
		"workshop_a")["state"] == "overridden",
		"overridden attempt distinct from refused")

	# Transfer only on death/appointment/absence,
	# scope/duration preserved.
	_grant(reg, "succ", "entities", "manager", "office", 100)
	check(not reg.transfer("succ", "heir", "sale",
		"player")["ok"], "unrowed transfer cause refused")
	check(not reg.transfer("succ", "mystery", "death",
		"player")["ok"], "unknown successor refused")
	var tr = reg.transfer("succ", "heir", "death", "player")
	check(tr["holder"] == "heir" and tr["duration"] == 100
		and tr["scope"].size() == 2,
		"death transfer preserves scope/duration")
	check(reg.attempt("succ", "heir", "command",
		"workshop_b")["allowed"], "successor acts")
	check(reg.transfer("succ", "deputy", "absence",
		"player")["holder"] == "deputy", "absence transfer")
	check(reg.transfer("succ", "mayor", "appointment",
		"player")["holder"] == "mayor", "appointment transfer")

	# Player-versus-simulation boundary rowed.
	_grant(reg, "player_rec", "entities", "player", "player")
	check(reg.state_of("player_rec")["boundary"] == "player",
		"player source boundary player")
	check(reg.state_of("main")["boundary"] == "simulation",
		"office source boundary simulation")

	# Crossing persistence rowed versus invalidation.
	var kept = reg.cross_point("main", "transfer")
	check(kept["persisted"] and kept["holder"] == "manager",
		"rowed transfer crossing persists")
	var dropped = reg.cross_point("main", "mode_transfer")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "mode_transfer",
		"unrowed crossing prints invalidation point")
	check(reg.state_of("main")["state"] == "no_authority",
		"invalidated never silently re-granted")

	# Save/load roundtrip and forged refusal.
	var reg3 = Owner.new()
	reg3.register_unknown("mystery")
	_grant(reg3, "sv")
	reg3.delegate("sv", "svsub", "clerk", ["workshop_a"],
		50, "manager")
	_grant(reg3, "svrev", "entities", "temp", "office")
	reg3.revoke("svrev", "manager", "recalled")
	_grant(reg3, "svexp", "entities", "temp2", "office", 5)
	reg3.tick(5)
	var data = reg3.serialize()
	var reg4 = Owner.new()
	check(reg4.deserialize(data)["ok"], "roundtrip loads")
	check(reg4.state_of("svsub")["state"] == "delegated",
		"roundtrip delegated kept delegated")
	check(reg4.state_of("svrev")["state"] == "revoked",
		"roundtrip revoked kept")
	check(reg4.state_of("svexp")["state"] == "expired",
		"roundtrip expired kept distinct")
	check(reg4.attempt("sv", "mystery", "command",
		"workshop_a")["state"] == "unknown",
		"roundtrip unknown never authorised")
	var bad1 = reg3.serialize()
	bad1["records"]["svsub"]["delegator"] = ""
	check(not Owner.new().deserialize(bad1)["ok"],
		"delegated without delegator refused")
	var bad2 = reg3.serialize()
	bad2["records"]["sv"]["delegator"] = "someone"
	check(not Owner.new().deserialize(bad2)["ok"],
		"delegated presented as granted refused")
	var bad3 = reg3.serialize()
	bad3["records"]["svrev"]["revoke_reason"] = ""
	check(not Owner.new().deserialize(bad3)["ok"],
		"revoked without reason refused")
	var bad4 = reg3.serialize()
	bad4["records"]["svexp"]["expires_at"] = -1
	check(not Owner.new().deserialize(bad4)["ok"],
		"expired without expiry refused")
	var bad5 = reg3.serialize()
	bad5["records"]["sv"]["holder"] = "mystery"
	check(not Owner.new().deserialize(bad5)["ok"],
		"unknown authorised in save refused")
	var bad6 = reg3.serialize()
	bad6["records"]["sv"]["scope"] = []
	check(not Owner.new().deserialize(bad6)["ok"],
		"dropped scope refused")
	var bad7 = reg3.serialize()
	bad7.erase("events")
	check(not Owner.new().deserialize(bad7)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_16_gate census=336 impossible=16")
	else:
		print("FAIL verify_prompt_1_16_gate fails=", fails)
	quit(1 if fails > 0 else 0)
