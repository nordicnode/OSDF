extends SceneTree

## Prompt 1.17 gate: core obligation record. PARTIAL
## naming VERIFY-53.15-1-17-obligation, template 70.48.

const Owner := preload("res://scripts/core_obligation_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _create(reg, rid: String, surface: String = "entities",
		obligor: String = "manager",
		source: String = "mandate", deadline: int = 100,
		rule: String = "earlier_deadline_wins",
		boundary: String = "simulation",
		can_delegate: bool = true):
	return reg.create(rid, surface, "fortress", source,
		obligor, "fortress", "produce ten beds", deadline,
		"mandate sanction named", "impossibility named",
		"player", rule, boundary, ["fortress"],
		["save", "load", "transfer", "mode_transfer"],
		can_delegate)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 528, "census 6x11x8=528 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["obligation_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "duty_site_owner",
				"duty_source", "obligor_obligee",
				"standard_deadline",
				"discharge_fulfilment", "breach_excuse",
				"sanction_remedy", "delegation_transfer",
				"conflicting_duties",
				"player_simulation_boundary",
				"decider_audit", "crossing_persistence",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 16, "impossible printed %d" % impossible)

	# Undisturbed pending negative control, every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(_create(reg, "d", surface)["ok"],
			"created " + surface)
		check(reg.state_of("d")["state"] == "pending",
			"pending " + surface)
		check(reg.state_of("d")["boundary"] == "simulation",
			"mandate boundary simulation " + surface)

	# Definition refusals and hazards.
	var reg = Owner.new()
	reg.register_unknown("mystery")
	check(not reg.create("b1", "entities", "fort",
		"mandate", "", "fortress", "x", 10, "s", "e",
		"player", "earlier_deadline_wins", "simulation",
		["o"], [])["ok"], "no obligor refused")
	check(not reg.create("b2", "entities", "fort",
		"mandate", "mgr", "", "x", 10, "s", "e",
		"player", "earlier_deadline_wins", "simulation",
		["o"], [])["ok"], "no obligee refused")
	check(not reg.create("b3", "entities", "fort",
		"mandate", "mystery", "fortress", "x", 10, "s",
		"e", "player", "earlier_deadline_wins",
		"simulation", ["o"], [])["ok"],
		"unknown obligor never bound")
	check(not reg.create("b4", "entities", "fort",
		"divine_will", "mgr", "fortress", "x", 10, "s",
		"e", "player", "earlier_deadline_wins",
		"simulation", ["o"], [])["ok"],
		"unrowed source refused")
	check(not reg.create("b5", "entities", "fort",
		"mandate", "mgr", "fortress", "", 10, "s", "e",
		"player", "earlier_deadline_wins", "simulation",
		["o"], [])["ok"], "no standard refused")
	check(not reg.create("b6", "entities", "fort",
		"mandate", "mgr", "fortress", "x", 0, "s", "e",
		"player", "earlier_deadline_wins", "simulation",
		["o"], [])["ok"], "no deadline ruling refused")
	check(not reg.create("b7", "entities", "fort",
		"mandate", "player", "fortress", "x", 10, "s",
		"e", "player", "earlier_deadline_wins",
		"simulation", ["o"], [])["ok"],
		"player bound by simulation-only duty refused")
	check(not reg.create("b8", "nowhere", "fort",
		"mandate", "mgr", "fortress", "x", 10, "s", "e",
		"player", "earlier_deadline_wins", "simulation",
		["o"], [])["ok"], "unrowed surface refused")
	check(reg.state_of("missing")["state"]
		== "no_obligation", "no record is no-obligation")

	# Fulfilled distinct from discharged; only obligor
	# performs, only obligee discharges.
	_create(reg, "main")
	check(not reg.fulfil("main", "clerk", 10)["ok"],
		"non-obligor fulfil refused")
	check(reg.fulfil("main", "manager", 10)["state"]
		== "fulfilled", "fulfilled by performance")
	check(not reg.discharge("main", "fortress",
		"waived")["ok"],
		"fulfilled cannot be discharged")
	_create(reg, "waived")
	check(not reg.discharge("waived", "manager",
		"self")["ok"], "obligor cannot discharge self")
	check(reg.discharge("waived", "fortress",
		"released")["state"] == "discharged",
		"discharged by obligee without performance")
	check(not reg.fulfil("waived", "manager", 10)["ok"],
		"discharged cannot be fulfilled")

	# Pending, overdue, breached, excused distinct.
	_create(reg, "late_duty", "entities", "manager",
		"mandate", 10)
	_create(reg, "nodeadline", "entities", "manager",
		"custom", -1)
	var t = reg.tick(11)
	check(t["overdue"].has("late_duty"),
		"overdue past deadline")
	check(reg.state_of("late_duty")["state"] == "overdue",
		"overdue distinct from pending")
	check(reg.state_of("nodeadline")["state"] == "pending",
		"no-deadline never overdue")
	check(reg.state_of("main")["state"] == "fulfilled",
		"terminal never moves on tick")
	check(not reg.breach("nodeadline", "fortress")["ok"],
		"pending cannot be breached")
	check(not reg.breach("late_duty", "manager")["ok"],
		"only obligee declares breach")
	var br = reg.breach("late_duty", "fortress")
	check(br["state"] == "breached"
		and br["sanction_applied"] != "",
		"breached with sanction applied")
	check(not reg.excuse("late_duty", "manager",
		"impossible")["ok"],
		"breached not retroactively excused")
	_create(reg, "excused_duty")
	check(reg.excuse("excused_duty", "manager",
		"workshop flooded")["state"] == "excused",
		"excused with named impossibility")
	check(reg.state_of("missing")["state"]
		== "no_obligation",
		"no-obligation distinct from excused")
	_create(reg, "late_perf", "entities", "manager",
		"debt", 5)
	reg.tick(6)
	var lp = reg.fulfil("late_perf", "manager", 6)
	check(lp["state"] == "fulfilled" and lp["late"],
		"late performance fulfilled and marked late")

	# Delegation/substitution and transfer/inheritance.
	_create(reg, "deleg")
	var dg = reg.delegate("deleg", "deleg_sub", "clerk",
		"manager")
	check(dg["state"] == "pending"
		and dg["parent_state"] == "transferred",
		"delegate pending, original transferred")
	check(reg.state_of("deleg")["state"] == "transferred",
		"transferred distinct from discharged")
	check(reg.fulfil("deleg_sub", "clerk", 10)["ok"],
		"substitute bound and fulfils")
	_create(reg, "nodeleg", "entities", "broker",
		"contract", 100, "earlier_deadline_wins",
		"simulation", false)
	check(not reg.delegate("nodeleg", "sub2", "clerk",
		"broker")["ok"], "unrowed delegation refused")
	_create(reg, "succ")
	check(not reg.transfer("succ", "heir", "sale",
		"player")["ok"], "unrowed transfer cause refused")
	check(not reg.transfer("succ", "mystery", "death",
		"player")["ok"], "unknown successor refused")
	check(not reg.transfer("succ", "player", "death",
		"player")["ok"],
		"simulation duty never transfers to player")
	var tr = reg.transfer("succ", "heir", "death",
		"player")
	check(tr["state"] == "transferred"
		and tr["obligor"] == "heir"
		and tr["deadline"] == 100
		and tr["standard"] == "produce ten beds",
		"death transfer preserves standard/deadline")
	check(reg.fulfil("succ", "heir", 10)["ok"],
		"successor bound and fulfils")
	_create(reg, "succ2")
	check(reg.transfer("succ2", "deputy", "absence",
		"player")["ok"], "absence transfer")
	check(reg.transfer("succ2", "mayor", "appointment",
		"player")["ok"], "appointment transfer")

	# Conflicting duties: rowed rule decides, loser
	# excused by conflict, never breached or dropped.
	_create(reg, "conf_early", "entities", "manager",
		"mandate", 10)
	_create(reg, "conf_late", "entities", "manager",
		"promise", 50)
	var cf = reg.resolve_conflict("conf_early", "conf_late")
	check(cf["winner"] == "conf_early"
		and cf["loser"] == "conf_late"
		and cf["loser_state"] == "excused",
		"earlier deadline wins conflict")
	check(reg.state_of("conf_early")["state"] == "pending",
		"conflict winner stays live")

	# Player-versus-simulation boundary rowed.
	_create(reg, "player_duty", "entities", "player",
		"promise", 100, "player_duty_wins", "player")
	check(reg.state_of("player_duty")["boundary"]
		== "player", "player duty boundary player")

	# Crossing persistence: same single record across a
	# mode transition, never duplicated; unrowed point
	# invalidates and prints the point.
	_create(reg, "cross")
	var before: int = reg.serialize()["records"].size()
	var kept = reg.cross_point("cross", "mode_transfer")
	check(kept["persisted"]
		and kept["record_count"] == before,
		"mode crossing persists without duplicating")
	var dropped = reg.cross_point("cross", "retire")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "retire",
		"unrowed crossing prints invalidation point")
	check(reg.state_of("cross")["state"]
		== "no_obligation",
		"invalidated never silently re-bound")

	# Save/load roundtrip and forged refusal.
	var reg3 = Owner.new()
	reg3.register_unknown("mystery")
	_create(reg3, "sv")
	reg3.delegate("sv", "svsub", "clerk", "manager")
	_create(reg3, "svful")
	reg3.fulfil("svful", "manager", 10)
	_create(reg3, "svbreach", "entities", "manager",
		"mandate", 5)
	reg3.tick(6)
	reg3.breach("svbreach", "fortress")
	_create(reg3, "svexc")
	reg3.excuse("svexc", "manager", "flooded")
	_create(reg3, "svdis")
	reg3.discharge("svdis", "fortress", "released")
	var data = reg3.serialize()
	var reg4 = Owner.new()
	check(reg4.deserialize(data)["ok"], "roundtrip loads")
	check(reg4.state_of("sv")["state"] == "transferred",
		"roundtrip transferred kept")
	check(reg4.state_of("svful")["state"] == "fulfilled",
		"roundtrip fulfilled kept")
	check(reg4.state_of("svbreach")["state"] == "breached",
		"roundtrip breached kept")
	check(reg4.state_of("svexc")["state"] == "excused",
		"roundtrip excused kept")
	check(reg4.state_of("svdis")["state"] == "discharged",
		"roundtrip discharged kept distinct")
	var bad1 = reg3.serialize()
	bad1["records"]["svful"]["fulfilled_by"] = ""
	check(not Owner.new().deserialize(bad1)["ok"],
		"fulfilled without performer refused")
	var bad2 = reg3.serialize()
	bad2["records"]["svdis"]["discharged_by"] = ""
	check(not Owner.new().deserialize(bad2)["ok"],
		"discharged without discharger refused")
	var bad3 = reg3.serialize()
	bad3["records"]["svbreach"]["sanction_applied"] = ""
	check(not Owner.new().deserialize(bad3)["ok"],
		"breached without sanction refused")
	var bad4 = reg3.serialize()
	bad4["records"]["svexc"]["excuse_reason"] = ""
	check(not Owner.new().deserialize(bad4)["ok"],
		"excused without excuse refused")
	var bad5 = reg3.serialize()
	bad5["records"]["sv"]["former_obligor"] = ""
	check(not Owner.new().deserialize(bad5)["ok"],
		"transferred without former obligor refused")
	var bad6 = reg3.serialize()
	bad6["records"]["svsub"]["obligor"] = "mystery"
	check(not Owner.new().deserialize(bad6)["ok"],
		"unknown obligor bound in save refused")
	var bad7 = reg3.serialize()
	bad7["records"]["svsub"]["obligor"] = "player"
	check(not Owner.new().deserialize(bad7)["ok"],
		"player bound by simulation duty in save refused")
	var bad8 = reg3.serialize()
	bad8["records"]["svsub"]["standard"] = ""
	check(not Owner.new().deserialize(bad8)["ok"],
		"dropped standard refused")
	var bad9 = reg3.serialize()
	bad9.erase("events")
	check(not Owner.new().deserialize(bad9)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_17_gate census=528 impossible=16")
	else:
		print("FAIL verify_prompt_1_17_gate fails=", fails)
	quit(1 if fails > 0 else 0)
