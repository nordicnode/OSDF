extends SceneTree

## Prompt 1.18 gate: core risk record. PARTIAL
## naming VERIFY-54.15-1-18-risk, template 70.49.

const Owner := preload("res://scripts/core_risk_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _create(reg, rid: String, surface: String = "entities",
		tolerance_level: int = 2,
		can_transfer: bool = true):
	return reg.create(rid, surface, "fortress records",
		"save corruption across transition", "fortress",
		"save/load window via staging pathway",
		"basis in words citing round 38 draw and round 36 measurement, no classic number",
		"loss of fortress records", 4,
		"warning named before transition",
		"verified copy kept until load checks pass",
		"residual within interim tolerance",
		tolerance_level, "player", "player",
		["fortress"],
		["save", "load", "transform", "transfer",
			"mode_transfer"],
		can_transfer)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 528, "census 6x11x8=528 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["risk_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "hazard_source",
				"exposed_party_asset",
				"exposure_window_pathway",
				"probability_basis",
				"severity_consequence",
				"detectability_warning",
				"mitigation_prevention",
				"residual_risk",
				"acceptance_tolerance",
				"transfer_sharing",
				"realised_harm_recording",
				"decider_audit", "crossing_persistence",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 16, "impossible printed %d" % impossible)

	# Undisturbed exposed negative control, every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(_create(reg, "d", surface)["ok"],
			"created " + surface)
		check(reg.state_of("d")["state"] == "exposed",
			"exposed " + surface)
		check(reg.state_of("missing")["state"]
			== "unknown_unmapped",
			"no row is unknown, never safe " + surface)

	# Definition refusals and hazards.
	var reg = Owner.new()
	reg.register_unknown("mystery")
	check(not reg.create("b1", "entities", "asset",
		"", "fortress", "window", "basis in words",
		"loss", 3, "warn", "mitigate", "tol", 2,
		"player", "player", ["o"], [])["ok"],
		"no hazard source refused")
	check(not reg.create("b2", "entities", "asset",
		"corruption", "", "window", "basis in words",
		"loss", 3, "warn", "mitigate", "tol", 2,
		"player", "player", ["o"], [])["ok"],
		"no exposed party refused")
	check(not reg.create("b3", "entities", "asset",
		"corruption", "mystery", "window",
		"basis in words", "loss", 3, "warn",
		"mitigate", "tol", 2, "player", "player",
		["o"], [])["ok"],
		"unknown/unmapped party refused")
	check(not reg.create("b4", "entities", "asset",
		"corruption", "fortress", "",
		"basis in words", "loss", 3, "warn",
		"mitigate", "tol", 2, "player", "player",
		["o"], [])["ok"], "no window/pathway refused")
	check(not reg.create("b5", "entities", "asset",
		"corruption", "fortress", "window", "42",
		"loss", 3, "warn", "mitigate", "tol", 2,
		"player", "player", ["o"], [])["ok"],
		"invented classic risk number refused")
	check(not reg.create("b6", "nowhere", "asset",
		"corruption", "fortress", "window",
		"basis in words", "loss", 3, "warn",
		"mitigate", "tol", 2, "player", "player",
		["o"], [])["ok"], "unrowed surface refused")
	_create(reg, "dup")
	check(not _create(reg, "dup")["ok"],
		"duplicated record never authoritative")

	# Warning issued/withheld distinct, reason required.
	check(reg.warn("dup", "player", true)["warning_state"]
		== "issued", "warning issued")
	check(not reg.warn("dup", "player", false)["ok"],
		"withheld warning needs reason")
	check(reg.warn("dup", "player", false,
		"no channel during handover")["warning_state"]
		== "withheld", "warning withheld with reason")

	# Mitigated, residual, accepted within tolerance;
	# beyond tolerance and wrong acceptor refused.
	_create(reg, "main")
	check(not reg.avert("main", "player")["ok"],
		"averted with no mitigation row refused")
	check(not reg.accept("main", "player")["ok"],
		"exposed cannot be accepted unassessed")
	check(reg.mitigate("main", "manager",
		"verified copy kept")["state"] == "mitigated",
		"mitigated distinct from residual")
	check(reg.assess_residual("main", "manager",
		"small residual loss exposure", 1)["state"]
		== "residual", "residual distinct from accepted")
	check(not reg.accept("main", "manager")["ok"],
		"only named acceptor accepts")
	check(reg.accept("main", "player")["state"]
		== "accepted", "accepted within tolerance")
	_create(reg, "hot", "save_load", 1)
	reg.mitigate("hot", "manager", "partial copy")
	reg.assess_residual("hot", "manager",
		"large residual exposure", 4)
	check(not reg.accept("hot", "player")["ok"],
		"residual beyond tolerance refused")
	check(reg.state_of("hot")["state"] == "residual",
		"beyond-tolerance stays residual")

	# Realised needs prior row and harm recording;
	# averted needs mitigation; unexposed distinct.
	check(not reg.realise("ghost", "player",
		"harm")["ok"],
		"realised with no prior exposure row refused")
	_create(reg, "hit", "transformation_transfer")
	check(not reg.realise("hit", "player", "")["ok"],
		"realised harm unrecorded refused")
	check(reg.realise("hit", "player",
		"records lost in transformation, attributed to prior form")["state"]
		== "realised", "realised with harm recorded")
	check(not reg.avert("hit", "player")["ok"],
		"realised cannot become averted")
	_create(reg, "saved", "mode_transitions")
	reg.mitigate("saved", "manager", "handover copy verified")
	check(reg.avert("saved", "player")["state"]
		== "averted", "averted after mitigation")
	_create(reg, "passed", "items")
	check(reg.close_window("passed", "player")["state"]
		== "unexposed", "window passed is unexposed")
	check(not reg.realise("passed", "player",
		"late harm")["ok"],
		"unexposed cannot be realised")

	# No-risk explicit, distinct from unexposed/unknown;
	# unknown asset never no-risk.
	check(reg.create_no_risk("safe", "records_settings",
		"examined setting", "examined: no hazard source",
		"player", ["fortress"])["state"] == "no_risk",
		"explicit no-risk recorded")
	check(not reg.realise("safe", "player", "harm")["ok"],
		"no-risk cannot be realised")
	check(not reg.create_no_risk("safe2", "entities",
		"mystery", "examined", "player",
		["fortress"])["ok"],
		"unknown asset never no-risk")

	# Transfer/sharing to named bearer only, where rowed.
	_create(reg, "shared")
	check(not reg.transfer_risk("shared", "",
		"player")["ok"], "unnamed bearer refused")
	check(not reg.transfer_risk("shared", "mystery",
		"player")["ok"], "unknown bearer refused")
	var moved = reg.transfer_risk("shared", "successor",
		"player")
	check(moved["ok"] and moved["bearer"] == "successor"
		and moved["state"] == "exposed",
		"transferred risk binds new bearer, state kept")
	_create(reg, "locked", "entities", 2, false)
	check(not reg.transfer_risk("locked", "successor",
		"player")["ok"], "unrowed transfer refused")

	# Crossing persistence versus invalidation to
	# unknown/unmapped, never silently dropped or safe.
	var crossed = reg.cross_point("shared", "transform")
	check(crossed["persisted"]
		and crossed["state"] == "exposed"
		and crossed["bearer"] == "successor",
		"rowed crossing preserves exposure and bearer")
	_create(reg, "fragile")
	var dropped = reg.cross_point("fragile", "retire")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "retire"
		and dropped["state"] == "unknown_unmapped",
		"unrowed crossing invalidates printed, never safe")

	# Save/load roundtrip and forged-save refusal.
	var reg2 = Owner.new()
	check(reg2.deserialize(reg.serialize())["ok"],
		"roundtrip loads")
	check(reg2.state_of("main")["state"] == "accepted"
		and reg2.state_of("hit")["state"] == "realised"
		and reg2.state_of("safe")["state"] == "no_risk"
		and reg2.state_of("passed")["state"]
			== "unexposed"
		and reg2.state_of("shared")["bearer"]
			== "successor",
		"roundtrip states and bearer preserved")
	var bad1 = reg.serialize()
	bad1["records"]["hit"]["harm_record"] = ""
	check(not Owner.new().deserialize(bad1)["ok"],
		"realised harm unrecorded refused")
	var bad2 = reg.serialize()
	bad2["records"]["saved"]["mitigation_applied"] = ""
	check(not Owner.new().deserialize(bad2)["ok"],
		"averted without mitigation refused")
	var bad3 = reg.serialize()
	bad3["records"]["main"]["accepted_by"] = "manager"
	check(not Owner.new().deserialize(bad3)["ok"],
		"accepted by non-acceptor refused")
	var bad4 = reg.serialize()
	bad4["records"]["main"]["residual_level"] = 5
	check(not Owner.new().deserialize(bad4)["ok"],
		"accepted beyond tolerance refused")
	var bad5 = reg.serialize()
	bad5["records"]["safe"]["hazard"] = "corruption"
	check(not Owner.new().deserialize(bad5)["ok"],
		"no-risk carrying hazard refused")
	var bad6 = reg.serialize()
	bad6["records"]["shared"]["bearer"] = "mystery"
	check(not Owner.new().deserialize(bad6)["ok"],
		"unknown bearer bound in save refused")
	var bad7 = reg.serialize()
	bad7["records"]["shared"]["hazard"] = ""
	check(not Owner.new().deserialize(bad7)["ok"],
		"dropped hazard refused")
	var bad8 = reg.serialize()
	bad8.erase("events")
	check(not Owner.new().deserialize(bad8)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_18_gate census=528 impossible=16")
	else:
		print("FAIL verify_prompt_1_18_gate fails=", fails)
	quit(1 if fails > 0 else 0)
