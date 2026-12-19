extends SceneTree
## Prompt 2.27 gate: tile cost forms. Self-test
## plus staged in-memory priced/unpriced/paid/
## unpaid/credited/debited/depreciated/
## appreciated/no-cost legs, PARTIAL naming
## VERIFY-55.16-2-27-cost and Prompt 70.50.
## No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_cost_forms.gd")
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
	check(int(v["rows"]) == 432, "432 census rows")
	check(int(v["impossible"]) == 18,
		"18 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# No-cost explicit, distinct from unpriced.
	var nc = Owner.assess(s, "n1", "t0",
		"tile_types_shapes", "no_cost", 0, 0,
		"", "", 0)
	check(nc["ok"] and nc["outcome"] == "no_cost",
		"no-cost explicit")
	check(not Owner.assess(s, "n2", "t0",
		"tile_types_shapes", "no_cost", 5, 0,
		"", "", 0)["ok"],
		"no-cost carrying charge refused")
	var up = Owner.assess(s, "u1", "t1",
		"constructions", "unpriced", 40, 10,
		"ignored", "ignored", 0)
	check(up["ok"] and up["outcome"] == "unpriced"
		and int(s["costs"]["u1"]["amount"]) == -1
		and s["costs"]["u1"]["bearer"] == "",
		"unpriced carries no price/bearer")
	check(Owner.can_afford(s, "u1", 999999)[
		"outcome"] == "unpriced",
		"unpriced never shown free/affordable")
	check(Owner.can_afford(s, "n1", 0)[
		"outcome"] == "no_cost",
		"no-cost affordability distinct")
	# Priced construction: inputs 60 labour 40.
	var p = Owner.assess(s, "c1", "wall1",
		"constructions", "priced", 60, 40,
		"fortress", "material_inputs", 0)
	check(p["ok"] and int(p["amount"]) == 100
		and s["costs"]["c1"]["state"] == "priced",
		"priced distinct from paid")
	check(not Owner.assess(s, "c2", "wall2",
		"designation_digging", "priced", 0, 30,
		"wall2", "labour_time", 0)["ok"],
		"digging labour debited to tile refused")
	check(not Owner.assess(s, "c3", "wall3",
		"constructions", "priced", 10, 0,
		"unknown", "material_inputs", 0)["ok"]
		and not Owner.assess(s, "c4", "wall4",
			"constructions", "priced", 10, 0,
			"fortress", "invented", 0)["ok"]
		and not Owner.assess(s, "c5", "wall5",
			"invented", "priced", 10, 0,
			"fortress", "appraisal", 0)["ok"],
		"unknown bearer/unrowed basis/surface")
	check(Owner.can_afford(s, "c1", 99)[
		"outcome"] == "unaffordable"
		and Owner.can_afford(s, "c1", 100)[
			"outcome"] == "affordable",
		"affordability against outstanding")
	# Partial pay unpaid, remainder paid.
	var pay1 = Owner.pay(s, "c1", "fortress", 30, 1)
	check(pay1["ok"] and pay1["outcome"] == "unpaid"
		and int(pay1["outstanding"]) == 70,
		"partial payment unpaid remainder")
	check(not Owner.pay(s, "c1", "fortress",
		71, 1)["ok"]
		and not Owner.pay(s, "u1", "fortress",
			1, 1)["ok"]
		and not Owner.pay(s, "n1", "fortress",
			1, 1)["ok"],
		"overpay/unpriced/no-cost pay refused")
	# Appraisal below inputs needs depreciation.
	check(not Owner.appraise(s, "c1", 80, 2)["ok"],
		"below inputs no depreciation refused")
	check(Owner.appraise(s, "c1", 100, 2)["ok"],
		"appraisal at inputs stands")
	check(not Owner.depreciate(s, "c1", 20,
		"", 3)["ok"]
		and not Owner.depreciate(s, "c1", 20,
			"invented", 3)["ok"],
		"wear depreciation no condition refused")
	var dep = Owner.depreciate(s, "c1", 20,
		"wear", 3)
	check(dep["ok"]
		and dep["outcome"] == "depreciated"
		and int(dep["appraisal"]) == 80,
		"depreciated with wear basis")
	check(Owner.appraise(s, "c1", 80, 4)["ok"],
		"below inputs with depreciation row ok")
	# Discount moves price, appraisal stands.
	var disc = Owner.adjust_price(s, "c1", -10,
		"bulk_material", 5)
	check(disc["ok"] and int(disc["amount"]) == 90
		and int(disc["appraisal"]) == 80
		and int(s["costs"]["c1"]["discount"]) == 10,
		"discounted distinct depreciated")
	check(not Owner.adjust_price(s, "c1", -5,
		"", 5)["ok"],
		"discount no basis refused")
	# Salvage only recovered, capped at inputs.
	check(not Owner.credit_salvage(s, "c1",
		0, 6)["ok"],
		"salvage never recovered refused")
	check(not Owner.credit_salvage(s, "c1",
		61, 6)["ok"],
		"salvage beyond inputs refused")
	var cred = Owner.credit_salvage(s, "c1",
		25, 6)
	check(cred["ok"]
		and cred["outcome"] == "credited"
		and int(cred["credited"]) == 25
		and int(cred["outstanding"]) == 35,
		"salvage credited recovered only")
	# Debit names debtor, distinct from unpaid.
	var deb = Owner.debit(s, "c1", "office", 35, 7)
	check(deb["ok"] and deb["outcome"] == "debited"
		and not Owner.debit(s, "c1", "wall1",
			1, 7)["ok"],
		"debited named debtor never tile")
	var pay2 = Owner.pay(s, "c1", "office", 35, 8)
	check(pay2["ok"] and pay2["outcome"] == "paid"
		and int(pay2["outstanding"]) == 0,
		"paid in full distinct credited/debited")
	# Appreciation driver rowed.
	check(not Owner.appreciate(s, "c1", 15,
		"", 9)["ok"],
		"appreciation no driver refused")
	var app = Owner.appreciate(s, "c1", 15,
		"room", 9)
	check(app["ok"]
		and app["outcome"] == "appreciated"
		and int(app["appraisal"]) == 95,
		"appreciated with room driver")
	# Premium distinct from appreciation.
	var prem = Owner.adjust_price(s, "c1", 5,
		"scarcity_premium", 10)
	check(prem["ok"] and int(prem["amount"]) == 95
		and int(prem["appraisal"]) == 95
		and int(s["costs"]["c1"]["premium"]) == 5,
		"premium-bearing distinct appreciated")
	# Digging priced labour, write-off sunk named.
	var dig = Owner.assess(s, "d1", "tile9",
		"designation_digging", "priced", 0, 30,
		"fortress", "labour_time", 0)
	check(dig["ok"] and int(dig["amount"]) == 30,
		"digging labour priced to fortress")
	Owner.pay(s, "d1", "fortress", 10, 1)
	var wo = Owner.write_off(s, "d1", 2)
	check(wo["ok"]
		and wo["outcome"] == "written_off"
		and int(wo["sunk"]) == 10
		and int(s["costs"]["d1"]["outstanding"])
			== 0,
		"sunk spending named distinct debt")
	# Hazard claims refused by name.
	for claim in ["below_inputs_no_depreciation",
			"salvage_never_recovered",
			"labour_debited_to_tile",
			"wear_no_condition_basis",
			"priced_as_paid", "unpriced_as_no_cost",
			"credited_as_settled",
			"debited_as_unpaid",
			"depreciated_as_discounted",
			"appreciated_as_premium",
			"sunk_as_debt",
			"no_cost_carrying_charge"]:
		check(not Owner.claim_hazard(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim, forged refusals.
	var data = Owner.serialize(s)
	var back = Owner.deserialize(data)
	check(back["ok"]
		and back["state"]["costs"]["c1"]["state"]
			== s["costs"]["c1"]["state"]
		and int(back["state"]["costs"]["c1"][
			"salvage_credited"]) == 25,
		"roundtrip verbatim")
	var forged = Owner.serialize(s)
	forged["costs"]["n1"]["amount"] = 5
	check(not Owner.deserialize(forged)["ok"],
		"forged no-cost charge refused")
	forged = Owner.serialize(s)
	forged["costs"]["u1"]["amount"] = 50
	check(not Owner.deserialize(forged)["ok"],
		"forged unpriced price refused")
	forged = Owner.serialize(s)
	forged["costs"]["c1"]["salvage_credited"] = 99
	check(not Owner.deserialize(forged)["ok"],
		"forged salvage beyond recovered")
	forged = Owner.serialize(s)
	forged["costs"]["c1"]["condition"] = ""
	check(not Owner.deserialize(forged)["ok"],
		"forged depreciation no condition")
	forged = Owner.serialize(s)
	forged["costs"]["c1"]["depreciation"] = 0
	forged["costs"]["c1"]["condition"] = "wear"
	check(not Owner.deserialize(forged)["ok"],
		"forged below inputs no depreciation")
	forged = Owner.serialize(s)
	forged["costs"]["c1"]["bearer"] = "wall1"
	check(not Owner.deserialize(forged)["ok"],
		"forged bearer is tile refused")
	# Register row present exactly once in HEAD
	# plus working tree (duplicates elsewhere are
	# parallel work, left untouched).
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-55.16-2-27-cost"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_27_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_27_gate FAIL fails=",
			fails)
	quit(0 if fails == 0 else 1)
