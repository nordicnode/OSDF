extends SceneTree

## Prompt 1.19 gate: core cost record. PARTIAL
## naming VERIFY-55.15-1-19-cost, template 70.50.

const Owner := preload("res://scripts/core_cost_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _create(reg, rid: String, surface: String = "entities",
		amount: int = 100, can_transfer: bool = true):
	return reg.create(rid, surface, "subject of " + rid,
		amount, "fortress", "fortress", "trader",
		"interim units on a named basis citing round 36, no classic price",
		"no exchange: interim units only citing round 49",
		"appraised on named drivers",
		"affordability on named fortress stores",
		"immediate, credited, debited or unpaid as rowed",
		"credit only from the rowed creditor",
		"no discount/premium unless rowed",
		"no sunk-cost unless outcome fails",
		"fortress cost record", "player", ["fortress"],
		["save", "load", "transform", "transfer",
			"mode_transfer"],
		can_transfer)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 648, "census 6x12x9=648 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["cost_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "what_it_costs",
				"who_pays_bears", "price_basis",
				"exchange_medium_rate", "value_appraisal",
				"depreciation_appreciation",
				"affordability", "payment_settlement",
				"credit_debt", "discount_premium",
				"sunk_opportunity_cost", "cost_recording",
				"decider_audit", "crossing_persistence",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 18, "impossible printed %d" % impossible)

	# Undisturbed priced negative control, every surface;
	# priced is not paid, no row is unknown, never free.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(_create(reg, "d", surface)["ok"],
			"created " + surface)
		var st = reg.state_of("d")
		check(st["pricing_state"] == "priced"
			and st["settlement_state"] == "none"
			and st["balance"] == 100,
			"priced unpaid-uncharged " + surface)
		check(reg.state_of("missing")["state"]
			== "unknown_unmapped",
			"no row is unknown, never free " + surface)

	# Definition refusals and hazards.
	var reg = Owner.new()
	reg.register_unknown("mystery")
	check(not reg.create("b1", "entities", "asset", 0,
		"fortress", "fortress", "trader", "basis words",
		"no exchange", "appraisal", "affordability",
		"settlement", "credit", "no discount",
		"no sunk", "record", "player", ["o"], [])["ok"],
		"priced with no amount refused")
	check(not reg.create("b2", "entities", "asset", 10,
		"", "fortress", "trader", "basis words",
		"no exchange", "appraisal", "affordability",
		"settlement", "credit", "no discount",
		"no sunk", "record", "player", ["o"], [])["ok"],
		"unnamed payer refused")
	check(not reg.create("b3", "entities", "asset", 10,
		"mystery", "fortress", "trader", "basis words",
		"no exchange", "appraisal", "affordability",
		"settlement", "credit", "no discount",
		"no sunk", "record", "player", ["o"], [])["ok"],
		"unknown payer refused")
	check(not reg.create("b4", "entities", "asset", 10,
		"fortress", "fortress", "trader", "42",
		"no exchange", "appraisal", "affordability",
		"settlement", "credit", "no discount",
		"no sunk", "record", "player", ["o"], [])["ok"],
		"invented classic price basis refused")
	check(not reg.create("b5", "records_settings", "b5",
		10, "fortress", "fortress", "trader",
		"basis words", "no exchange", "appraisal",
		"affordability", "settlement", "credit",
		"no discount", "no sunk", "record", "player",
		["o"], [])["ok"],
		"record carrying its subject's price refused")
	check(not reg.create("b6", "nowhere", "asset", 10,
		"fortress", "fortress", "trader", "basis words",
		"no exchange", "appraisal", "affordability",
		"settlement", "credit", "no discount",
		"no sunk", "record", "player", ["o"], [])["ok"],
		"unrowed surface refused")
	_create(reg, "dup")
	check(not _create(reg, "dup")["ok"],
		"duplicate record refused")

	# Unpriced distinct from no-cost; neither charges;
	# unpriced may be priced, no-cost never silently.
	check(reg.create_unpriced("unp", "items", "gem",
		"examined: no price set", "cost record",
		"player", ["fortress"])["pricing_state"]
		== "unpriced", "explicit unpriced recorded")
	check(not reg.charge("unp", "player")["ok"],
		"unpriced carries no charge")
	check(reg.create_no_cost("free", "items", "air",
		"examined: charge ruled none", "cost record",
		"player", ["fortress"])["pricing_state"]
		== "no_cost", "explicit no-cost recorded")
	check(not reg.charge("free", "player")["ok"],
		"no-cost carries no charge")
	check(not reg.price("free", "player", 10, "fortress",
		"fortress", "trader", "basis words")["ok"],
		"no-cost never silently priced")
	check(reg.price("unp", "player", 40, "fortress",
		"fortress", "trader",
		"interim units on named basis")["balance"] == 40,
		"unpriced priced by rowed event")

	# Charge, credit, debit, pay: each state distinct,
	# credited/debited balances stand until paid.
	_create(reg, "main")
	check(not reg.pay("main", "fortress", "trader")["ok"],
		"priced is not paid before charge")
	check(reg.charge("main", "player")["settlement_state"]
		== "unpaid", "charged is unpaid")
	check(not reg.credit("main", "fortress")["ok"],
		"only creditor extends credit")
	check(reg.credit("main", "trader")["settlement_state"]
		== "credited", "credited distinct from paid")
	check(reg.state_of("main")["balance"] == 100,
		"credited balance stands")
	check(reg.debit("main", "trader")["settlement_state"]
		== "debited", "debited distinct from unpaid")
	check(not reg.pay("main", "manager", "trader")["ok"],
		"only rowed payer pays")
	check(not reg.pay("main", "fortress", "manager")["ok"],
		"settlement to non-holder refused")
	check(reg.pay("main", "fortress", "trader")["balance"]
		== 0, "paid settles balance")
	check(not reg.pay("main", "fortress", "trader")["ok"],
		"paid cannot be paid again")

	# Affordability, write-off, waive distinct.
	_create(reg, "poor")
	reg.charge("poor", "player")
	reg.assess_affordability("poor", "player",
		"fortress stores below rowed basis", false)
	check(not reg.pay("poor", "fortress", "trader")["ok"],
		"assessed unaffordable payment refused")
	check(not reg.write_off("poor", "fortress",
		"forgiven")["ok"], "only creditor writes off")
	check(reg.write_off("poor", "trader",
		"creditor forgives on record")["settlement_state"]
		== "written_off", "written off distinct from paid")
	_create(reg, "waived")
	check(reg.waive("waived", "trader")["settlement_state"]
		== "waived", "waived distinct from no-cost")
	check(reg.state_of("waived")["pricing_state"]
		== "priced", "waived row stays priced")

	# Discount/premium distinct from depreciation/
	# appreciation; appraisal before/after recorded.
	_create(reg, "adj", "items", 100)
	var disc = reg.adjust_price("adj", "player", -10,
		"rowed discount basis", false)
	check(disc["balance"] == 90
		and disc["appraisal_state"] == "none",
		"discounted is not depreciated")
	var prem = reg.adjust_price("adj", "player", 5,
		"rowed premium basis", true)
	check(prem["balance"] == 95
		and prem["appraisal_state"] == "none",
		"premium-bearing is not appreciated")
	check(not reg.adjust_price("adj", "player", -95,
		"rowed discount basis", false)["ok"],
		"discount to zero refused")
	var dep = reg.reappraise("adj", "player", -15,
		"wear driver named", "appraised after wear")
	check(dep["appraisal_state"] == "depreciated"
		and dep["balance"] == 80, "depreciated on driver")
	var app = reg.reappraise("adj", "player", 20,
		"scarcity driver named", "appraised after scarcity")
	check(app["appraisal_state"] == "appreciated"
		and app["balance"] == 100, "appreciated on driver")

	# Sunk spending apart from debt, failed outcome only.
	_create(reg, "sunk", "records_settings", 50)
	reg.charge("sunk", "player")
	check(not reg.record_sunk("sunk", "player", 30,
		"spending on failed outcome", false)["ok"],
		"sunk requires failed outcome")
	var sunk = reg.record_sunk("sunk", "player", 30,
		"spending on failed outcome citing round 54", true)
	check(sunk["sunk_amount"] == 30
		and sunk["balance"] == 50,
		"sunk cost distinct from debt")

	# Transfer binds new bearer/holder; settlement to
	# the old holder refused, to the new holder paid.
	_create(reg, "moved", "transformation_transfer", 60)
	reg.charge("moved", "player")
	check(not reg.transfer_balance("moved", "",
		"successor", "player")["ok"],
		"unnamed bearer refused")
	check(not reg.transfer_balance("moved", "heir",
		"mystery", "player")["ok"],
		"unknown holder refused")
	var moved = reg.transfer_balance("moved", "heir",
		"successor", "player")
	check(moved["ok"] and moved["bearer"] == "heir"
		and moved["holder"] == "successor"
		and moved["balance"] == 60
		and moved["settlement_state"] == "unpaid",
		"transferred balance binds as rowed")
	check(not reg.pay("moved", "heir", "trader")["ok"],
		"settlement to old holder refused")
	check(reg.pay("moved", "heir", "successor")["ok"],
		"settlement to new holder paid")
	_create(reg, "locked", "entities", 10, false)
	check(not reg.transfer_balance("locked", "heir",
		"successor", "player")["ok"],
		"unrowed transfer refused")

	# Crossing persistence versus invalidation: balance
	# preserved, unknown/unmapped, never free, debt
	# never extinguished unrecorded by mode transition.
	_create(reg, "crossed", "mode_transitions", 70)
	reg.charge("crossed", "player")
	var crossed = reg.cross_point("crossed",
		"mode_transfer")
	check(crossed["persisted"]
		and crossed["balance"] == 70
		and crossed["settlement_state"] == "unpaid",
		"rowed crossing preserves debt")
	_create(reg, "fragile", "mode_transitions", 70)
	reg.charge("fragile", "player")
	var dropped = reg.cross_point("fragile", "retire")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "retire"
		and dropped["state"] == "unknown_unmapped"
		and dropped["balance"] == 70,
		"unrowed crossing invalidates printed, debt kept")
	check(not reg.pay("fragile", "fortress",
		"trader")["ok"],
		"unknown/unmapped balance never settled as free")

	# Save/load roundtrip and forged-save refusal,
	# balance recomputation first.
	var reg2 = Owner.new()
	check(reg2.deserialize(reg.serialize())["ok"],
		"roundtrip loads")
	check(reg2.state_of("main")["settlement_state"]
		== "paid"
		and reg2.state_of("poor")["settlement_state"]
		== "written_off"
		and reg2.state_of("free")["pricing_state"]
		== "no_cost"
		and reg2.state_of("adj")["appraisal_state"]
		== "appreciated"
		and reg2.state_of("moved")["holder"]
		== "successor"
		and reg2.state_of("fragile")["balance"] == 70,
		"roundtrip states, holder and balance kept")
	var bad1 = reg.serialize()
	bad1["records"]["crossed"]["balance"] = 0
	check(not Owner.new().deserialize(bad1)["ok"],
		"balance recomputed on load refused")
	var bad2 = reg.serialize()
	bad2["records"]["free"]["amount"] = 10
	bad2["records"]["free"]["balance"] = 10
	check(not Owner.new().deserialize(bad2)["ok"],
		"no-cost carrying a charge refused")
	var bad3 = reg.serialize()
	bad3["records"]["moved"]["paid_to"] = "trader"
	check(not Owner.new().deserialize(bad3)["ok"],
		"settlement to old holder in save refused")
	var bad4 = reg.serialize()
	bad4["records"]["main"]["paid_by"] = ""
	check(not Owner.new().deserialize(bad4)["ok"],
		"paid without payer refused")
	var bad5 = reg.serialize()
	bad5["records"]["adj"]["appraisal_driver"] = ""
	check(not Owner.new().deserialize(bad5)["ok"],
		"appreciated without driver refused")
	var bad6 = reg.serialize()
	bad6["records"]["crossed"]["bearer"] = "mystery"
	check(not Owner.new().deserialize(bad6)["ok"],
		"unknown bearer in save refused")
	var bad7 = reg.serialize()
	bad7["records"]["crossed"]["price_basis"] = ""
	check(not Owner.new().deserialize(bad7)["ok"],
		"dropped price basis refused")
	var bad8 = reg.serialize()
	bad8.erase("events")
	check(not Owner.new().deserialize(bad8)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_19_gate census=648 impossible=18")
	else:
		print("FAIL verify_prompt_1_19_gate fails=", fails)
	quit(1 if fails > 0 else 0)
