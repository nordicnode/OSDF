extends RefCounted
## Prompt 2.27: tile cost forms. Sole owner of
## digging/construction material and labour cost,
## tile appraisal/depreciation and salvage credit.
## Host Prompt 2.26 cited, restated none.
## Template Prompt 70.50 cited, never redefined;
## registers 140.35/444.32 by label only; price
## basis cites round 36 measurement, exchange
## round 49 equivalence, who pays/bears round 53
## obligation, sunk/opportunity round 54 risk,
## price-setting authority round 52, rounds 46
## aggregation, 48 provenance, 40 knowledge, 41
## lifecycle, 47 failure, 45 boundary and 50
## selection cited. All rows interim,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-55.16-2-27-cost. Genuine 0.47.05
## init/interface checked 2026-12-19 names only
## PRICES_ALTERED announcement token,
## TEMPLE_VALUE_LEVELS/GUILDHALL_VALUE_LEVELS
## in d_init and WORLD_PARAM_ENTER_VALUE bind;
## no labour/material cost, bearer, price basis,
## exchange, appraisal, depreciation, salvage,
## affordability, settlement, credit, discount
## or sunk-cost rule is claimed, and no classic
## prices/costs are invented.

const VERIFY_ID := "VERIFY-55.16-2-27-cost"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs", "constructions",
	"designation_digging"]
const FORMS := ["what_it_costs", "who_pays_bears",
	"price_basis", "exchange_medium_rate",
	"value_appraisal", "depreciation_appreciation",
	"affordability", "payment_settlement",
	"credit_debt", "discount_premium",
	"sunk_opportunity_cost", "cost_recording"]
const VARIANTS := ["priced", "unpriced", "paid",
	"unpaid", "credited", "debited",
	"depreciated", "appreciated", "no_cost"]
const BASES := ["material_inputs", "labour_time",
	"appraisal", "exchange"]
const CONDITIONS := ["wear", "damage", "age"]
const DRIVERS := ["quality", "room", "scarcity"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason",
	"what_it_costs", "who_pays_bears",
	"price_basis", "exchange_medium_rate",
	"value_appraisal", "depreciation_appreciation",
	"affordability", "payment_settlement",
	"credit_debt", "discount_premium",
	"sunk_opportunity_cost", "cost_recording",
	"identities", "decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation", "feedback_surface",
	"verify_id", "interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_cost" and form in [
			"credit_debt", "discount_premium",
			"exchange_medium_rate",
			"affordability"]:
		return "no cost held, so nothing is " \
			+ "credited, discounted, exchanged " \
			+ "or afforded"
	if surface == "tile_types_shapes" \
			and form == "credit_debt" \
			and variant == "credited":
		return "a shape alone credits no salvage; " \
			+ "credit attaches to recovered " \
			+ "material from deconstruction"
	if surface == "designation_digging" \
			and form == "depreciation_appreciation" \
			and variant == "appreciated":
		return "a designation appreciates nothing; " \
			+ "appreciation attaches to a " \
			+ "finished tile or room"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface,
					form, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form + "/"
						+ variant,
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"what_it_costs": "material and "
						+ "labour inputs rowed, or "
						+ "no cost in words; priced "
						+ "distinct from paid, "
						+ "unpriced from no-cost",
					"who_pays_bears": "round 53 "
						+ "named payer and bearer, "
						+ "never the tile itself, "
						+ "or no bearer in words",
					"price_basis": "round 36 "
						+ "measurement basis rowed "
						+ "material/labour/appraisal/"
						+ "exchange, or no basis in "
						+ "words; no invented "
						+ "classic prices",
					"exchange_medium_rate": "round "
						+ "49 medium and rate where "
						+ "anything changes hands, "
						+ "or no exchange in words",
					"value_appraisal": "finished "
						+ "tile/room appraisal "
						+ "before and after, input "
						+ "cost separate from value "
						+ "added, or no appraisal",
					"depreciation_appreciation":
						"wear/damage/age condition "
						+ "basis for depreciation, "
						+ "quality/room/scarcity "
						+ "driver for appreciation, "
						+ "or neither in words; "
						+ "depreciated distinct "
						+ "from discounted",
					"affordability": "named "
						+ "balance against priced "
						+ "amount, or no "
						+ "affordability in words; "
						+ "unpriced never free",
					"payment_settlement":
						"immediate, credited, "
						+ "debited or unpaid "
						+ "settlement rowed, or no "
						+ "settlement in words; "
						+ "credited distinct from "
						+ "paid, debited from unpaid",
					"credit_debt": "salvage credit "
						+ "only for material "
						+ "actually recovered, "
						+ "debt named debtor, or no "
						+ "credit/debt in words; "
						+ "sunk cost distinct debt",
					"discount_premium": "discount/"
						+ "premium basis named, "
						+ "price moves appraisal "
						+ "unchanged, or no "
						+ "discount/premium in words",
					"sunk_opportunity_cost":
						"round 54 sunk spending if "
						+ "outcome fails and "
						+ "opportunity forgone "
						+ "named, or no sunk cost",
					"cost_recording": "recording "
						+ "surface and audit row, "
						+ "or no record in words; "
						+ "unmapped cost never free",
					"identities": "tile/floor/wall/"
						+ "ramp/stair/construction/"
						+ "designation/digger/builder/"
						+ "material/room/salvage "
						+ "identities",
					"decided_by": "round 52 price "
						+ "setter/forbidder at event "
						+ "time, before the charge",
					"decided_when": "at charging, "
						+ "waiving, appraising, "
						+ "depreciating, paying, "
						+ "crediting or write-off",
					"audit_record": "amount/bearer/"
						+ "payer/basis/appraisal/"
						+ "settlement/actor/tick/"
						+ "reporter/observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/retire/"
						+ "transform/transfer/mode-"
						+ "transfer, or printed "
						+ "recomputation point",
					"unknown_representation":
						"unpriced/unmapped cost is "
						+ "never shown free and "
						+ "gets no invented price, "
						+ "rate or bearer",
					"feedback_surface": "tile/"
						+ "construction/designation/"
						+ "charge/appraisal/"
						+ "settlement/write-off/state "
						+ "where rowed; interim "
						+ "never classic, states "
						+ "never collapsed",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"],
		"errors": errors}


# Registry state: {costs: {id: cost}, audit: [],
# seq: int}. Cost: {id, tile, surface, kind,
# amount, inputs, labour, bearer, payer, basis,
# appraisal, depreciation, condition, driver,
# paid_amount, outstanding, salvage_recovered,
# salvage_credited, debtor, discount, premium,
# sunk, state, created_tick}.
static func new_state() -> Dictionary:
	return {"costs": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func assess(state: Dictionary, id: String,
		tile: String, surface: String,
		kind: String, inputs: int, labour: int,
		bearer: String, basis: String,
		tick: int) -> Dictionary:
	if not surface in SURFACES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed surface"}
	if kind not in ["priced", "unpriced",
			"no_cost"]:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed cost kind"}
	if state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate cost id"}
	if inputs < 0 or labour < 0:
		return {"ok": false, "outcome": "refused",
			"reason": "negative input/labour"}
	var amount := inputs + labour
	if kind == "priced":
		if amount <= 0:
			return {"ok": false,
				"outcome": "refused",
				"reason": "priced with no amount; "
					+ "use no-cost explicitly"}
		if bearer == "" or bearer == "unknown":
			return {"ok": false,
				"outcome": "refused",
				"reason": "unnamed bearer refused"}
		if bearer == tile:
			# Repaired, interim: digging labour is
			# never debited to the tile itself.
			return {"ok": false,
				"outcome": "refused",
				"reason": "labour debited to the "
					+ "tile refused; bearer is a "
					+ "named party (round 53)"}
		if not basis in BASES:
			return {"ok": false,
				"outcome": "refused",
				"reason": "unrowed price basis"}
	elif kind == "no_cost":
		if amount != 0:
			return {"ok": false,
				"outcome": "refused",
				"reason": "no-cost carrying a charge"}
	else:
		# Unpriced distinct from no-cost: inputs may
		# stand, no price, rate or bearer invented.
		amount = -1
		bearer = ""
		basis = ""
	var cost := {"id": id, "tile": tile,
		"surface": surface, "kind": kind,
		"amount": amount, "inputs": inputs,
		"labour": labour, "bearer": bearer,
		"payer": "", "basis": basis,
		"appraisal": -1, "depreciation": 0,
		"condition": "", "driver": "",
		"paid_amount": 0,
		"outstanding": amount if kind == "priced"
			else 0,
		"salvage_recovered": 0,
		"salvage_credited": 0, "debtor": "",
		"discount": 0, "premium": 0, "sunk": 0,
		"state": kind, "created_tick": tick}
	state["costs"][id] = cost
	_audit(state, {"act": "assess", "id": id,
		"tile": tile, "tick": tick,
		"outcome": kind, "amount": amount})
	return {"ok": true, "outcome": kind,
		"amount": amount}


static func pay(state: Dictionary, id: String,
		payer: String, amount: int,
		tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to pay"}
	var c: Dictionary = state["costs"][id]
	if c["kind"] != "priced":
		return {"ok": false, "outcome": "refused",
			"reason": "only priced costs are paid; "
				+ str(c["kind"]) + " distinct"}
	if payer == "" or payer == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "unnamed payer refused"}
	if amount <= 0 \
			or amount > int(c["outstanding"]):
		return {"ok": false, "outcome": "refused",
			"reason": "payment outside outstanding"}
	c["paid_amount"] = int(c["paid_amount"]) + amount
	c["outstanding"] = int(c["outstanding"]) - amount
	c["payer"] = payer
	c["state"] = "paid" if int(c["outstanding"]) == 0 \
		else "unpaid"
	_audit(state, {"act": "pay", "id": id,
		"payer": payer, "amount": amount,
		"tick": tick, "outcome": c["state"]})
	return {"ok": true, "outcome": c["state"],
		"outstanding": c["outstanding"]}


static func credit_salvage(state: Dictionary,
		id: String, recovered: int,
		tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to credit"}
	var c: Dictionary = state["costs"][id]
	# Repaired, interim: salvage is credited only
	# for material actually recovered, never more
	# than the material inputs that went in.
	if recovered <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "salvage credited for "
				+ "material never recovered"}
	if int(c["salvage_recovered"]) + recovered \
			> int(c["inputs"]):
		return {"ok": false, "outcome": "refused",
			"reason": "salvage exceeds material "
				+ "inputs recovered"}
	c["salvage_recovered"] = \
		int(c["salvage_recovered"]) + recovered
	c["salvage_credited"] = \
		int(c["salvage_credited"]) + recovered
	if c["kind"] == "priced":
		c["outstanding"] = maxi(0,
			int(c["outstanding"]) - recovered)
	c["state"] = "credited"
	_audit(state, {"act": "credit_salvage",
		"id": id, "recovered": recovered,
		"tick": tick, "outcome": "credited"})
	return {"ok": true, "outcome": "credited",
		"credited": c["salvage_credited"],
		"outstanding": c["outstanding"]}


static func debit(state: Dictionary, id: String,
		debtor: String, amount: int,
		tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to debit"}
	var c: Dictionary = state["costs"][id]
	if c["kind"] != "priced":
		return {"ok": false, "outcome": "refused",
			"reason": "only priced costs debit"}
	if debtor == "" or debtor == "unknown" \
			or debtor == c["tile"]:
		return {"ok": false, "outcome": "refused",
			"reason": "debt binds a named party, "
				+ "never the tile"}
	if amount <= 0 \
			or amount > int(c["outstanding"]):
		return {"ok": false, "outcome": "refused",
			"reason": "debit outside outstanding"}
	c["debtor"] = debtor
	c["state"] = "debited"
	_audit(state, {"act": "debit", "id": id,
		"debtor": debtor, "amount": amount,
		"tick": tick, "outcome": "debited"})
	return {"ok": true, "outcome": "debited",
		"debtor": debtor}


static func appraise(state: Dictionary,
		id: String, value: int, tick: int) \
		-> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to appraise"}
	var c: Dictionary = state["costs"][id]
	if value < 0:
		return {"ok": false, "outcome": "refused",
			"reason": "negative appraisal"}
	# Repaired, interim: a construction appraised
	# below its inputs needs a depreciation row;
	# the shortfall is never silent.
	if value < int(c["inputs"]) + int(c["labour"]) \
			and int(c["depreciation"]) == 0:
		return {"ok": false, "outcome": "refused",
			"reason": "appraised below inputs with "
				+ "no depreciation row"}
	var prior := int(c["appraisal"])
	c["appraisal"] = value
	if prior >= 0 and value > prior:
		c["state"] = "appreciated"
	elif prior >= 0 and value < prior:
		c["state"] = "depreciated"
	_audit(state, {"act": "appraise", "id": id,
		"value": value, "prior": prior,
		"tick": tick, "outcome": c["state"]})
	return {"ok": true, "outcome": c["state"],
		"appraisal": value}


static func depreciate(state: Dictionary,
		id: String, amount: int,
		condition: String, tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to depreciate"}
	var c: Dictionary = state["costs"][id]
	# Repaired, interim: wear depreciation needs a
	# named condition basis, never bare assertion.
	if not condition in CONDITIONS:
		return {"ok": false, "outcome": "refused",
			"reason": "depreciation with no "
				+ "condition basis refused"}
	if amount <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "non-positive depreciation"}
	if int(c["appraisal"]) < 0:
		c["appraisal"] = int(c["inputs"]) \
			+ int(c["labour"])
	c["depreciation"] = int(c["depreciation"]) \
		+ amount
	c["condition"] = condition
	c["appraisal"] = maxi(0,
		int(c["appraisal"]) - amount)
	c["state"] = "depreciated"
	_audit(state, {"act": "depreciate", "id": id,
		"amount": amount, "condition": condition,
		"tick": tick, "outcome": "depreciated"})
	return {"ok": true, "outcome": "depreciated",
		"appraisal": c["appraisal"]}


static func appreciate(state: Dictionary,
		id: String, amount: int, driver: String,
		tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to appreciate"}
	var c: Dictionary = state["costs"][id]
	if not driver in DRIVERS:
		return {"ok": false, "outcome": "refused",
			"reason": "appreciation with no "
				+ "rowed driver refused"}
	if amount <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "non-positive appreciation"}
	if int(c["appraisal"]) < 0:
		c["appraisal"] = int(c["inputs"]) \
			+ int(c["labour"])
	c["driver"] = driver
	c["appraisal"] = int(c["appraisal"]) + amount
	c["state"] = "appreciated"
	_audit(state, {"act": "appreciate", "id": id,
		"amount": amount, "driver": driver,
		"tick": tick, "outcome": "appreciated"})
	return {"ok": true, "outcome": "appreciated",
		"appraisal": c["appraisal"]}


static func adjust_price(state: Dictionary,
		id: String, delta: int, basis: String,
		tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to adjust"}
	var c: Dictionary = state["costs"][id]
	if c["kind"] != "priced":
		return {"ok": false, "outcome": "refused",
			"reason": "discount/premium on "
				+ str(c["kind"]) + " refused"}
	if basis == "":
		return {"ok": false, "outcome": "refused",
			"reason": "discount/premium with no "
				+ "basis refused"}
	if delta == 0 or int(c["amount"]) + delta < 0:
		return {"ok": false, "outcome": "refused",
			"reason": "adjustment outside price"}
	# Discounted distinct from depreciated: price
	# moves, appraisal stands.
	c["amount"] = int(c["amount"]) + delta
	c["outstanding"] = maxi(0,
		int(c["outstanding"]) + delta)
	if delta < 0:
		c["discount"] = int(c["discount"]) - delta
	else:
		c["premium"] = int(c["premium"]) + delta
	_audit(state, {"act": "adjust_price", "id": id,
		"delta": delta, "basis": basis,
		"tick": tick, "outcome": c["state"]})
	return {"ok": true, "outcome": c["state"],
		"amount": c["amount"],
		"appraisal": c["appraisal"]}


static func can_afford(state: Dictionary,
		id: String, balance: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to afford"}
	var c: Dictionary = state["costs"][id]
	if c["kind"] == "unpriced":
		return {"ok": true, "outcome": "unpriced",
			"reason": "unpriced never shown free"}
	if c["kind"] == "no_cost":
		return {"ok": true, "outcome": "no_cost"}
	return {"ok": true,
		"outcome": "affordable"
			if balance >= int(c["outstanding"])
			else "unaffordable",
		"outstanding": c["outstanding"]}


static func write_off(state: Dictionary,
		id: String, tick: int) -> Dictionary:
	if not state["costs"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no cost row to write off"}
	var c: Dictionary = state["costs"][id]
	# Sunk spending named, distinct from debt:
	# what was spent stays recorded, outstanding
	# closes without payment.
	c["sunk"] = int(c["paid_amount"]) \
		+ int(c["salvage_credited"])
	c["outstanding"] = 0
	c["state"] = "written_off"
	_audit(state, {"act": "write_off", "id": id,
		"sunk": c["sunk"], "tick": tick,
		"outcome": "written_off"})
	return {"ok": true, "outcome": "written_off",
		"sunk": c["sunk"]}


static func claim_hazard(claim: String) \
		-> Dictionary:
	var hazards := {
		"below_inputs_no_depreciation":
			"shortfall needs a depreciation row",
		"salvage_never_recovered":
			"credit only recovered material",
		"labour_debited_to_tile":
			"bearer is a named party",
		"wear_no_condition_basis":
			"condition basis required",
		"priced_as_paid":
			"priced stands until payment",
		"unpriced_as_no_cost":
			"unpriced never shown free",
		"credited_as_settled":
			"credit distinct from settlement",
		"debited_as_unpaid":
			"debt names its debtor",
		"depreciated_as_discounted":
			"appraisal and price move apart",
		"appreciated_as_premium":
			"driver distinct from price basis",
		"sunk_as_debt":
			"sunk spending is not owed",
		"no_cost_carrying_charge":
			"no-cost carries no amount",
	}
	if hazards.has(claim):
		return {"ok": false, "outcome": "refused",
			"reason": hazards[claim]}
	return {"ok": false, "outcome": "refused",
		"reason": "unrowed hazard claim"}


static func serialize(state: Dictionary) \
		-> Dictionary:
	return {"costs": state["costs"].duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func deserialize(data: Dictionary) \
		-> Dictionary:
	if not data.has("costs") \
			or not data.has("audit") \
			or not data.has("seq"):
		return {"ok": false, "reason": "missing fields"}
	for id in data["costs"]:
		var c: Dictionary = data["costs"][id]
		for field in ["tile", "surface", "kind",
				"amount", "inputs", "labour",
				"bearer", "basis", "appraisal",
				"depreciation", "condition",
				"paid_amount", "outstanding",
				"salvage_recovered",
				"salvage_credited", "state"]:
			if not c.has(field):
				return {"ok": false,
					"reason": "missing " + field}
		if not c["surface"] in SURFACES:
			return {"ok": false,
				"reason": "forged surface"}
		if c["kind"] == "no_cost" \
				and int(c["amount"]) != 0:
			return {"ok": false,
				"reason": "no-cost carrying charge"}
		if c["kind"] == "unpriced" \
				and int(c["amount"]) != -1:
			return {"ok": false,
				"reason": "unpriced carrying price"}
		if c["kind"] == "priced" \
				and (c["bearer"] == ""
					or c["bearer"] == "unknown"
					or c["bearer"] == c["tile"]):
			return {"ok": false,
				"reason": "forged bearer"}
		if c["state"] == "paid" \
				and int(c["outstanding"]) != 0:
			return {"ok": false,
				"reason": "paid with outstanding"}
		if int(c["salvage_credited"]) \
				> int(c["salvage_recovered"]):
			return {"ok": false,
				"reason": "salvage credited beyond "
					+ "recovered"}
		if int(c["depreciation"]) > 0 \
				and not c["condition"] \
					in CONDITIONS:
			return {"ok": false,
				"reason": "depreciation without "
					+ "condition basis"}
		if int(c["appraisal"]) >= 0 \
				and int(c["appraisal"]) \
					< int(c["inputs"]) \
						+ int(c["labour"]) \
				and int(c["depreciation"]) == 0:
			return {"ok": false,
				"reason": "below inputs with no "
					+ "depreciation row"}
	return {"ok": true, "state": {
		"costs": data["costs"].duplicate(true),
		"audit": data["audit"].duplicate(true),
		"seq": data["seq"]}}
