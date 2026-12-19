extends SceneTree
## Prompt 2.26 gate: tile risk forms. Self-test
## plus staged in-memory exposed/unexposed/
## mitigated/residual/accepted/realised/averted/
## no-risk legs, PARTIAL naming
## VERIFY-54.16-2-26-risk and Prompt 70.49.
## No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_risk_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 352, "352 census rows")
	check(int(v["impossible"]) == 14,
		"14 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# No-risk distinct from unexposed.
	var nr = Owner.assess(s, "n1", "t0",
		"tile_types_shapes", "none", "digger0",
		"", 0, -1, "minor", true, 0)
	check(nr["ok"] and nr["outcome"] == "no_risk"
		and not s["risks"].has("n1"),
		"no hazard rowed is no-risk")
	check(not Owner.is_exposed(s, "t0", "digger0"),
		"unexposed party, hazard none standing")
	check(not Owner.assess(s, "x1", "t1",
		"designation_digging", "invented",
		"digger1", "below", 0, 100, "major",
		true, 0)["ok"]
		and not Owner.assess(s, "x2", "t1",
			"designation_digging", "cave_in",
			"unknown", "below", 0, 100, "major",
			true, 0)["ok"]
		and not Owner.assess(s, "x3", "t1",
			"designation_digging", "flood",
			"digger1", "", 0, 100, "major",
			true, 0)["ok"]
		and not Owner.assess(s, "x4", "t1",
			"designation_digging", "cave_in",
			"digger1", "below", 100, 100,
			"major", true, 0)["ok"],
		"unrowed hazard/unknown/no pathway/"
			+ "empty window refused")
	# Exposed digger, warning issued, realised harm
	# recorded against its exposure.
	check(Owner.assess(s, "r1", "t1",
		"designation_digging", "cave_in", "digger1",
		"below_unsupported", 10, 100, "fatal",
		true, 0)["outcome"] == "exposed",
		"digger exposed under unsupported tile")
	check(Owner.is_exposed(s, "t1", "digger1")
		and not Owner.is_exposed(s, "t1",
			"occupant9"),
		"exposed party distinct unexposed")
	check(Owner.warn(s, "r1", true, "office",
		11)["outcome"] == "issued",
		"warning issued on detection pathway")
	check(not Owner.realise(s, "r1", "occupant9",
		50)["ok"],
		"harm against wrong exposure refused")
	var real = Owner.realise(s, "r1", "digger1", 50)
	check(real["ok"] and real["outcome"] == "realised"
		and str(real["harm"]).contains("cave_in"),
		"realised harm recorded")
	check(not Owner.realise(s, "ghost", "digger1",
		51)["ok"],
		"realised with no prior row refused")
	# Undetectable occupant: warning withheld,
	# exposure stands, never presented warned.
	check(Owner.assess(s, "r2", "t2",
		"floors_walls_ramps_stairs", "fall",
		"occupant1", "removal_below", 0, 100,
		"major", false, 0)["ok"], "occupant exposed")
	var w = Owner.warn(s, "r2", true, "office", 5)
	check(not w["ok"]
		and s["risks"]["r2"]["warning"]
			== "withheld_undetectable"
		and s["risks"]["r2"]["state"] == "exposed",
		"undetectable warning withheld")
	# Flood through dug connection: exposure row
	# first, exclusion mitigation, residual named,
	# acceptance within tolerance, then averted.
	check(Owner.assess(s, "r3", "t3",
		"designation_digging", "flood", "occupant2",
		"dug_connection", 0, 200, "major",
		true, 0)["ok"], "flood exposure rowed first")
	check(not Owner.avert(s, "r3", 10)["ok"],
		"averted with no mitigation refused")
	var mit = Owner.mitigate(s, "r3", "exclusion", 10)
	check(mit["ok"] and mit["outcome"] == "mitigated"
		and str(mit["residual"]) != "",
		"exclusion mitigates, residual named")
	check(s["risks"]["r3"]["state"] == "mitigated",
		"mitigated distinct residual/accepted")
	check(not Owner.accept(s, "r3", "occupant2",
		"major", 11)["ok"],
		"acceptance only rowed authority")
	check(not Owner.accept(s, "r3", "office",
		"minor", 11)["ok"],
		"severity beyond tolerance refused")
	var acc = Owner.accept(s, "r3", "office",
		"major", 12)
	check(acc["ok"] and acc["outcome"] == "accepted"
		and str(acc["residual"]) != "",
		"residual accepted within tolerance")
	check(Owner.avert(s, "r3", 20)["outcome"]
		== "averted", "mitigated flood averted")
	# Supported construction not imminently
	# collapsing: realisation averted by support.
	check(Owner.assess(s, "r4", "t4",
		"constructions", "unsupported_construction",
		"builder1", "unsupported_span", 0, 500,
		"structural", true, 0)["ok"],
		"unsupported construction exposed")
	check(Owner.mitigate(s, "r4", "support",
		5)["ok"], "support mitigation")
	var av = Owner.realise(s, "r4", "builder1", 50)
	check(av["ok"] and av["outcome"] == "averted"
		and s["risks"]["r4"]["state"] == "averted",
		"supported not imminent collapse")
	# Transfer/shared binds named bearer; unnamed
	# refused; window close leaves unexposed.
	check(Owner.assess(s, "r5", "t5",
		"constructions", "fall", "builder2",
		"beside_ramp", 0, 30, "minor", true,
		0)["ok"], "fall exposure")
	check(not Owner.transfer(s, "r5", "unknown",
		false, 5)["ok"]
		and not Owner.transfer(s, "r5", "",
			true, 5)["ok"],
		"transfer to unnamed refused")
	var tr = Owner.transfer(s, "r5", "builder3",
		true, 6)
	check(tr["ok"] and tr["bearer"] == "builder3"
		and tr["shared"], "shared risk binds bearer")
	var late = Owner.realise(s, "r5", "builder3", 31)
	check(not late["ok"]
		and late["outcome"] == "unexposed"
		and s["risks"]["r5"]["state"] == "unexposed",
		"window closed unexposed not no-risk")
	# Sequencing mitigation leg.
	check(Owner.assess(s, "r6", "t6",
		"floors_walls_ramps_stairs", "cave_in",
		"digger2", "above_removal", 0, 100,
		"major", true, 0)["ok"], "above exposed")
	check(Owner.mitigate(s, "r6", "sequencing",
		5)["outcome"] == "mitigated",
		"sequencing mitigation")
	check(not Owner.mitigate(s, "r6", "hope",
		6)["ok"], "unrowed mitigation refused")
	# Hazard claims refused by name.
	for claim in [
			"digger_under_unsupported_no_warning",
			"occupant_undetectable_presented_warned",
			"flood_no_prior_exposure_row",
			"supported_treated_imminent_collapse",
			"unknown_shown_safe",
			"mitigated_as_no_risk",
			"residual_as_accepted",
			"accepted_as_averted",
			"realised_as_averted",
			"no_risk_carrying_hazard",
			"unexposed_as_no_risk",
			"transfer_to_unnamed"]:
		check(not Owner.claim_hazard(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim, forged saves refused.
	var data = Owner.serialize(s)
	var back = Owner.deserialize(data)
	check(back["ok"]
		and back["state"]["risks"]["r1"]["state"]
			== "realised"
		and back["state"]["risks"]["r3"]["state"]
			== "averted"
		and back["state"]["risks"]["r5"]["bearer"]
			== "builder3",
		"roundtrip verbatim")
	var forged = data.duplicate(true)
	forged["risks"]["r1"]["harm"] = ""
	check(not Owner.deserialize(forged)["ok"],
		"forged realised-no-harm refused")
	forged = data.duplicate(true)
	forged["risks"]["r3"]["mitigation"] = ""
	check(not Owner.deserialize(forged)["ok"],
		"forged averted-no-mitigation refused")
	forged = data.duplicate(true)
	forged["risks"]["r2"]["warning"] = "issued"
	check(not Owner.deserialize(forged)["ok"],
		"forged warned-no-pathway refused")
	forged = data.duplicate(true)
	forged["risks"]["r6"]["state"] = "no_risk"
	check(not Owner.deserialize(forged)["ok"],
		"forged no-risk carrying hazard refused")
	forged = data.duplicate(true)
	forged["risks"]["r6"]["bearer"] = "unknown"
	check(not Owner.deserialize(forged)["ok"],
		"forged unknown bearer refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains("ID: VERIFY-54.16-2-26-risk"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_26_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_26_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
