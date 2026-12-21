class_name LookPanelCostForms
extends RefCounted
## Prompt 15.33 sole owner: look-panel cost
## forms. Host Prompt 15.32 cited, none restated.
## Cost template Prompt 70.50 cited (what a
## thing costs, who pays/bears citing round 53
## obligation for who must pay, price basis
## citing round 36 measurement for what any
## number or unit means, exchange medium/rate
## citing round 49 equivalence for fungibility
## and substitution, value appraisal,
## depreciation/appreciation, affordability,
## payment/settlement, credit/debt,
## discount/premium, sunk/opportunity cost
## citing round 54 risk where the cost is a
## realised-harm or exposure cost, cost
## recording, who may set or forbid a price
## citing round 52 authority, rounds 46
## aggregation, 48 provenance, 40 knowledge,
## 41 lifecycle, 47 failure, 45 boundary and
## 50 selection cited, never restated;
## registers 140.35/444.32 by label only).
## Built before 70.50 lands, rows are interim
## and report PARTIAL naming 70.50.
## PARTIAL naming VERIFY-55.21-15-33-cost: no
## staged genuine 0.47.05 observation pins
## inspection time or charge, displayed price
## basis, unit versus item appraisal, or value
## change between inspections, and no
## remembered classic cost, price, exchange or
## value behaviour and no invented classic
## price or cost is baked in.
## Interim rows are project-chosen, non-classic:
## inspection itself is strictly no-cost on
## every surface, opening, refreshing, paging
## and closing the panel charge no currency,
## no item and no in-game time, repeated
## inspection is likewise no-cost, and no
## affordability check ever gates looking;
## no-cost inspection is distinct from an
## unpriced subject, a unit is unpriced and is
## never priced by an item-only row, and an
## item with unknown value is unpriced in
## words, never shown as worth nothing; a
## displayed appraisal is not a price and not
## payment, it states its basis (the item,
## its material, quality, condition and
## quantity as known, provenance and
## measurement cited) and its inspection
## time, an appraisal on an unstated basis is
## not shown, and a stale value is marked
## stale with its time, never presented as
## current, reappraisal on refresh stating
## value before and after; value change
## between inspections is depreciation or
## appreciation only with a named driver
## (wear, damage, repair, quantity or
## condition change as known), distinct from
## discount or premium, which are trade
## price adjustments rowed only in the
## contents listing context and never applied
## by looking; looking creates no payment, no
## settlement, no credit and no debt, credited
## is distinct from paid, debited from unpaid,
## and any settlement state shown for a listed
## content belongs to that content's own
## transaction, stated immediate, credited,
## debited or unpaid, never to the inspection;
## the listing separates input cost from value
## added and never double-counts a container
## and its contents, aggregation cited; sunk
## and opportunity cost of inspecting is the
## player's own time and attention, recorded
## as sunk where an outcome based on the
## inspection fails, never converted into an
## in-game charge or a debt; priced is
## distinct from paid, unpriced from no-cost,
## depreciated from discounted, appreciated
## from premium-bearing, and sunk cost from
## debt; unknown or unmapped cost is printed
## unknown and is never shown as free; cost,
## basis, appraisal, settlement and recording
## state persist exactly across save, load,
## retire, transform, transfer and mode
## transfer, or the recomputation point
## prints, and no boundary charges, settles,
## depreciates or makes a stale value current.
const SURFACES := ["look_mode",
	"tile_contents_listing",
	"unit_item_inspection"]
const FORMS := ["cost_amount",
	"payer_bearer", "price_basis",
	"exchange_medium_rate", "value_appraisal",
	"depreciation_appreciation",
	"affordability", "payment_settlement",
	"credit_debt", "discount_premium",
	"sunk_opportunity_cost", "cost_recording"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["priced", "unpriced",
	"paid", "unpaid", "credited", "debited",
	"depreciated", "appreciated", "no_cost"]
# Rowed crossings; every other crossing is
# impossible because it would collapse a
# distinction the census exists to keep (look
# mode names no entry and no transaction, so
# it settles nothing, credits and debits
# nobody and discounts nothing; inspection
# appraises but applies no trade discount or
# premium by looking).
const ROWED := {
	"look_mode": ["cost_amount",
		"payer_bearer", "price_basis",
		"exchange_medium_rate", "value_appraisal",
		"depreciation_appreciation",
		"affordability", "sunk_opportunity_cost",
		"cost_recording"],
	"tile_contents_listing": [
		"cost_amount", "payer_bearer",
		"price_basis", "exchange_medium_rate",
		"value_appraisal",
		"depreciation_appreciation",
		"affordability", "payment_settlement",
		"credit_debt", "discount_premium",
		"sunk_opportunity_cost", "cost_recording"],
	"unit_item_inspection": [
		"cost_amount", "payer_bearer",
		"price_basis", "exchange_medium_rate",
		"value_appraisal",
		"depreciation_appreciation",
		"affordability", "payment_settlement",
		"credit_debt", "sunk_opportunity_cost",
		"cost_recording"],
}
const AMOUNT := {
	"look_mode": "what it costs at the cursor tile: inspection is strictly no-cost, opening, refreshing and closing look mode charge no currency, no item and no in-game time, stated in words; a no-cost variant carries no charge and repeated looking stays no-cost",
	"tile_contents_listing": "what it costs in the listing: listing contents is no-cost; each listed content's own cost or appraisal, where known, is stated per entry with input cost separated from value added, never summed into a charge for looking, aggregation cited from round 46",
	"unit_item_inspection": "what it costs at inspection: inspecting a unit or item is no-cost; the subject's appraisal, where rowed, is a value statement about the subject, never a charge for inspecting it",
}
const PAYER := {
	"look_mode": "who pays/bears at the tile: nobody pays and nobody bears a charge for looking, stated in words, round 53 obligation cited for who must pay where a cost exists; the player's own time and attention are sunk/opportunity cost, never a payer balance",
	"tile_contents_listing": "who pays/bears in the listing: no payer or bearer for the listing itself; a listed content's cost names its own payer and bearer where a transaction exists, and an unnamed party is never charged, credited or debited",
	"unit_item_inspection": "who pays/bears at inspection: nobody pays to inspect; where the inspected item carries a transaction cost its payer and bearer are named in that row, and a unit bears no price by being inspected",
}
const BASIS := {
	"look_mode": "price basis at the tile: no price is set by looking, so no basis is claimed; any appraisal shown for the tile or its contents states its basis and inspection time, round 36 measurement cited for what a number or unit would mean, and an unstated basis means the appraisal is not shown",
	"tile_contents_listing": "price basis in the listing: each entry's price or appraisal basis is stated per entry, material, quality, condition and quantity as known with provenance cited from round 48; entries on different bases are never silently added, and who may set or forbid a price cites round 52 authority",
	"unit_item_inspection": "price basis at inspection: an item appraisal states its basis in words; a unit is unpriced, no item-only basis is ever applied to a unit, and unknown value is unpriced, never a basis of nothing",
}
const EXCHANGE := {
	"look_mode": "exchange medium/rate at the tile: no exchange takes place by looking, no medium and no rate, stated in words; round 49 equivalence cited for fungibility and substitution where an exchange is rowed elsewhere, never restated",
	"tile_contents_listing": "exchange medium/rate in the listing: looking exchanges nothing; where a listed content's own transaction names a medium or rate it is shown as that transaction's, with equivalence and substitution cited, and no rate is invented to convert an appraisal into a price",
	"unit_item_inspection": "exchange medium/rate at inspection: inspection is not an exchange, no medium, no rate and no substitution is offered or implied; an appraisal is never converted at an unrowed rate",
}
const APPRAISAL := {
	"look_mode": "value appraisal at the tile: appraisal before and after inspection is the same unless a named driver changed it, both stated with basis and inspection time; a stale appraisal is marked stale, never presented as current, and refresh reappraises or says it cannot",
	"tile_contents_listing": "value appraisal in the listing: each entry appraised on its stated basis at its inspection time, container and contents never double-counted, unknown entries unpriced in words; a listing total, where shown, states what it includes and excludes",
	"unit_item_inspection": "value appraisal at inspection: an item is appraised on its stated basis, a unit is not appraised as an item and carries no price; appraisal is distinct from price and from payment, and unknown identity, condition or quality limits the appraisal in words, knowledge cited from round 40",
}
const DEPRECIATION := {
	"look_mode": "depreciation/appreciation at the tile: value change between inspections only with a named driver, wear, damage, repair, quantity or condition change as known, before and after stated; change with no driver is marked unknown, never smoothed over, lifecycle cited from round 41",
	"tile_contents_listing": "depreciation/appreciation in the listing: each entry's change since last inspection states its driver or unknown; depreciated is distinct from discounted and appreciated from premium-bearing, and listing order never changes a value",
	"unit_item_inspection": "depreciation/appreciation at inspection: the inspected item's drivers are named per inspection, wear, damage, repair or condition change; a unit's worth is not depreciated or appreciated as an item, and reinspection alone changes no value",
}
const AFFORDABILITY := {
	"look_mode": "affordability at the tile: no affordability check gates looking, stated in words; affordability belongs to a later purchase or order and is never inferred from the panel being open",
	"tile_contents_listing": "affordability in the listing: listing a content never tests whether anyone can afford it; where a transaction row states an affordability basis it is that transaction's, and an unaffordable content is still listed",
	"unit_item_inspection": "affordability at inspection: inspection is no-cost so there is nothing to afford; affordability of acquiring the inspected item, where rowed, states its basis and never blocks the inspection itself",
}
const SETTLEMENT := {
	"look_mode": "no payment/settlement row, stated in words: look mode names no entry and no transaction, so nothing is paid or settled there; settlement is rowed where a content's own transaction exists",
	"tile_contents_listing": "payment/settlement in the listing: settlement state shown belongs to a listed content's own transaction, stated immediate, credited, debited or unpaid; the listing itself settles nothing and priced is distinct from paid",
	"unit_item_inspection": "payment/settlement at inspection: inspecting pays and settles nothing; where the inspected item carries a settlement state it is shown as that transaction's, paid distinct from credited and unpaid distinct from debited",
}
const CREDIT := {
	"look_mode": "no credit/debt row, stated in words: looking extends no credit and creates no debt for the player or any citizen; a no-cost surface never debits an unnamed party",
	"tile_contents_listing": "credit/debt in the listing: credit or debt shown belongs to a listed content's own transaction, creditor and debtor named; credited is distinct from paid, debited from unpaid, and the listing creates neither",
	"unit_item_inspection": "credit/debt at inspection: inspection creates no credit and no debt; an inspected item's existing credit or debt state, where rowed, names its parties and is never transferred by looking",
}
const DISCOUNT := {
	"look_mode": "no discount/premium row, stated in words: look mode sets no price, so it discounts and premium-marks nothing; a discount is a trade price adjustment, never a value change",
	"tile_contents_listing": "discount/premium in the listing: discount or premium basis is named where a listed content's transaction applies one, distinct from depreciation and appreciation; the panel applies no discount or premium by listing",
	"unit_item_inspection": "no discount/premium row, stated in words: inspection appraises, it does not set a trade price, so no discount or premium is applied or implied at inspection",
}
const SUNK := {
	"look_mode": "sunk/opportunity cost at the tile: the player's time and attention spent looking, and the opportunity forgone, are sunk where an outcome based on the inspection fails, recorded as such, round 54 risk cited where the cost is realised harm; sunk cost is distinct from debt and is never charged in game",
	"tile_contents_listing": "sunk/opportunity cost in the listing: time spent reading the listing and any input cost already spent on a listed content are sunk, separated from value added; sunk input cost never inflates a current appraisal",
	"unit_item_inspection": "sunk/opportunity cost at inspection: spending already sunk into the inspected item, and the player's inspection time, stay sunk if the outcome fails; sunk spending is recorded, never recovered by reappraisal and never converted to debt",
}
const RECORDING := {
	"look_mode": "cost recording at the tile: the record that survives is surface, cursor tile, no-cost ruling, appraisal basis and time, value before and after and outcome, so a disputed charge or stale value can be audited rather than reconstructed",
	"tile_contents_listing": "cost recording in the listing: per entry, basis, appraisal and time, input cost, value added, discount or premium basis, settlement, credit or debt state and outcome are recorded; a charge with no record is unrowed",
	"unit_item_inspection": "cost recording at inspection: inspected unit or item, basis, appraisal and time, drivers of any change, affordability basis and sunk spending are recorded; a unit recorded with an item price is a recording error, never a price",
}
const PERSISTENCE := {
	"look_mode": "no-cost ruling, appraisal basis and time, and value before and after persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never charges for looking or makes a stale value current, round 45 boundary cited",
	"tile_contents_listing": "per-entry cost, basis, appraisal, settlement, credit, debt, discount and recording state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; transferred balances bind only as rowed to a named party",
	"unit_item_inspection": "the inspected subject's cost and appraisal state persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary prices a unit, settles a balance or depreciates a value by itself",
}
const UNKNOWN := {
	"look_mode": "unknown or unmapped cost is printed unknown and is never shown as free; a tile with no recorded cost state is worded cost unknown, distinct from the rowed no-cost ruling for inspection itself",
	"tile_contents_listing": "a content with unknown or unmapped cost lists with cost unknown in words; unknown is distinct from unpriced and from no-cost, and the listing never invents a price, basis, rate or balance for it",
	"unit_item_inspection": "inspection showing unknown cost marks it unknown in words; unknown is never presented as free, paid or settled, and inspection never fills it in by resemblance to another item",
}
const AUDIT := {
	"look_mode": "audit record: cost state is decided at panel open and refresh, before the presentation it governs; the record that survives is surface, tile, no-cost ruling, basis, appraisal time and outcome",
	"tile_contents_listing": "audit record: the listing cost check runs per entry at open and refresh, before any transaction is ordered from it; the record that survives names each entry, basis, appraisal, settlement state, payer, bearer and outcome",
	"unit_item_inspection": "audit record: inspection cost state is decided at open and refresh, before the player acts on the appraisal; the record that survives names the inspected unit or item, basis, appraisal time, drivers and outcome",
}
const HAZARDS := [
	{"hazard": "a panel showing appraisal on an unstated basis", "ruling": "repaired interim project-chosen non-classic: an appraisal states its basis and inspection time in words or it is not shown; no basis is inferred from resemblance and no appraisal is presented as a classic price; VERIFY-55.21-15-33-cost"},
	{"hazard": "inspection charged under a no-cost ruling", "ruling": "repaired interim project-chosen non-classic: inspection is strictly no-cost on every surface, a charge under that ruling is unrowed, and a no-cost variant carries no charge, credit or debt; VERIFY-55.21-15-33-cost"},
	{"hazard": "a stale value presented as current", "ruling": "repaired interim project-chosen non-classic: every appraisal carries its inspection time, a stale value is marked stale, refresh reappraises stating before and after or says it cannot, and no boundary makes stale current; VERIFY-55.21-15-33-cost"},
	{"hazard": "a unit priced by an item-only row", "ruling": "repaired interim project-chosen non-classic: a unit is unpriced and no item-only basis, appraisal or depreciation row is applied to a unit; unpriced is distinct from no-cost inspection; VERIFY-55.21-15-33-cost"},
]
# One cost case. Context fields: unknown_cost,
# charged_under_no_cost, unstated_basis,
# stale_as_current, unit_item_priced, no_cost,
# unpriced, depreciated, appreciated,
# credited, debited, paid, unpaid, priced.
# The 9 variants stay distinct.
static func cost(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"inspection_charge":
			"no-cost: looking charges no currency, no item and no in-game time",
		"appraisal_basis":
			"stated in words with inspection time, or the appraisal is not shown",
		"unknown_free": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_cost", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped cost printed unknown in words, never shown as free, paid or settled; no invented price, basis, rate or balance"
		return base
	if bool(ctx.get("charged_under_no_cost",
			false)):
		base["verdict"] = "unrowed"
		base["reason"] = "inspection charged under the no-cost ruling is unrowed; a no-cost variant carries no charge, and the charge is never recorded against an unnamed payer"
		return base
	if bool(ctx.get("unstated_basis", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a panel showing appraisal on an unstated basis is unrowed; the appraisal states its basis and inspection time or it is not shown"
		return base
	if bool(ctx.get("stale_as_current", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a stale value presented as current is unrowed; stale is marked stale with its inspection time and refresh reappraises stating before and after"
		return base
	if bool(ctx.get("unit_item_priced", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a unit priced by an item-only row is unrowed; a unit is unpriced, distinct from no-cost inspection, and no item basis is applied to a unit"
		return base
	if bool(ctx.get("no_cost", false)):
		base["verdict"] = "no_cost"
		base["reason"] = "inspection itself is strictly no-cost, no currency, item or in-game time charged and no affordability gate; no-cost is distinct from an unpriced subject"
		return base
	if bool(ctx.get("unpriced", false)):
		base["verdict"] = "unpriced"
		base["reason"] = "the subject is unpriced, a unit or an item of unknown value stated in words, never shown as worth nothing; unpriced is distinct from no-cost and an unpriced variant carries no price"
		return base
	if bool(ctx.get("depreciated", false)):
		base["verdict"] = "depreciated"
		base["reason"] = "value fell between inspections with a named driver, wear, damage, quantity or condition change, before and after stated; depreciated is distinct from discounted, a trade price adjustment"
		return base
	if bool(ctx.get("appreciated", false)):
		base["verdict"] = "appreciated"
		base["reason"] = "value rose between inspections with a named driver, repair, quantity or condition change, before and after stated; appreciated is distinct from premium-bearing, a trade price adjustment"
		return base
	if bool(ctx.get("credited", false)):
		base["verdict"] = "credited"
		base["reason"] = "a credit stands in the named party's favour on the content's own transaction; credited is distinct from paid, and looking created no credit"
		return base
	if bool(ctx.get("debited", false)):
		base["verdict"] = "debited"
		base["reason"] = "a debit stands against the named party on the content's own transaction; debited is distinct from unpaid, and looking created no debt"
		return base
	if bool(ctx.get("paid", false)):
		base["verdict"] = "paid"
		base["reason"] = "the priced amount was paid and settled by the named payer; paid is distinct from priced, which states an amount, and from credited"
		return base
	if bool(ctx.get("unpaid", false)):
		base["verdict"] = "unpaid"
		base["reason"] = "a priced amount stands due and unsettled against the named payer; unpaid is distinct from debited and from unpriced, where no amount is stated"
		return base
	base["verdict"] = "priced"
	base["reason"] = "a price or appraisal amount is stated on its named basis at its inspection time and nothing has been paid, credited or settled by stating it; priced is distinct from paid"
	return base
# Cost change events, each distinct.
static func cost_event(event: String) \
		-> Dictionary:
	var rows := {
		"charging": ["priced", "a charge is stated against a named payer on a named basis; charging inspection itself under the no-cost ruling is unrowed"],
		"waiving": ["no_cost", "a stated charge is waived by a named actor and recorded; waived is distinct from written off and from never priced"],
		"appraising": ["appraised", "an item is appraised on its stated basis at the inspection time; appraisal is distinct from price and from payment"],
		"reappraising": ["appraised", "refresh reappraises stating value before and after and the driver of any change; a stale value is never silently carried as current"],
		"depreciating": ["depreciated", "value falls with a named driver between inspections; distinct from discounting"],
		"appreciating": ["appreciated", "value rises with a named driver between inspections; distinct from premium-marking"],
		"discounting": ["discounted", "a trade price is reduced on a named discount basis in the listing transaction context; distinct from depreciation and never applied by looking"],
		"premium_marking": ["premium", "a trade price is raised on a named premium basis in the listing transaction context; distinct from appreciation"],
		"paying": ["paid", "the named payer pays the priced amount; paying is distinct from settling a credit or debit balance"],
		"settling": ["settled", "a credit, debit or unpaid balance is settled as rowed between named parties; settled is distinct from paid at the point of pricing"],
		"crediting": ["credited", "a credit is entered in a named party's favour; distinct from paid"],
		"debiting": ["debited", "a debit is entered against a named party; distinct from unpaid"],
		"writing_off": ["written_off", "an unpaid or debited balance is written off by a named actor and recorded; written off is distinct from paid, waived and no-cost"],
		"recording": ["recorded", "cost, basis, appraisal time, payer, bearer, settlement state and outcome are written to the audit record; a charge with no record is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel, appraiser, payer, bearer or named transaction party per event",
		"reporter": "the cost check that decided the event, named in the record",
		"observers": "player, panel listing and any open inspection of the affected subject",
		"label_kind":
			"interim project-chosen non-classic"}
# Cost across a boundary, preserved exactly.
static func cost_boundary(variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"charged_by_boundary": false,
		"settled_by_boundary": false,
		"depreciated_by_boundary": false,
		"unknown_made_free": false,
		"stale_made_current": false}
# Full 70.50 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed cost form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed cost forms of this surface into another form" % [form, surface],
		"cost_amount": AMOUNT[surface],
		"payer_bearer": PAYER[surface],
		"price_basis": BASIS[surface],
		"exchange_medium_rate": EXCHANGE[surface],
		"value_appraisal": APPRAISAL[surface],
		"depreciation_appreciation":
			DEPRECIATION[surface],
		"affordability": AFFORDABILITY[surface],
		"payment_settlement": SETTLEMENT[surface],
		"credit_debt": CREDIT[surface],
		"discount_premium": DISCOUNT[surface],
		"sunk_opportunity_cost": SUNK[surface],
		"cost_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "look cursor, tile, contents entry, unit, item, inspector, displayed value and inspection time identities, cost, payer, bearer, basis, rate, appraisal, settlement, credit, debit, discount, premium and sunk-cost markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under cost form %s across boundary %s exactly as rowed: cursor tile, contents entry, unit, item, inspector, displayed value and inspection time, pending charge, appraisal, settlement or write-off, and priced/unpriced/paid/unpaid/credited/debited/depreciated/appreciated/no-cost state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background; interim never presented as classic, priced never as paid, unpriced never as no-cost, credited never as settled, depreciated never as discounted, appreciated never as premium-bearing, stale never as current, unknown cost never as free; unrowed cost shows no invented price, rate, bearer or balance" % [surface, form, boundary],
		"verify": "VERIFY-55.21-15-33-cost",
		"interim_label": "interim project-chosen non-classic; Prompt 70.50 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason", "cost_amount",
						"payer_bearer", "price_basis",
						"exchange_medium_rate",
						"value_appraisal",
						"depreciation_appreciation",
						"affordability",
						"payment_settlement",
						"credit_debt",
						"discount_premium",
						"sunk_opportunity_cost",
						"cost_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 96 or impossible != 12:
		e.append("census 96/12 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "cost_amount")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "cost_amount",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 9 variants, each reachable and
	# distinct, plus unknown never free.
	var cases := {
		"priced": {},
		"unpriced": {"unpriced": true},
		"paid": {"paid": true},
		"unpaid": {"unpaid": true},
		"credited": {"credited": true},
		"debited": {"debited": true},
		"depreciated": {"depreciated": true},
		"appreciated": {"appreciated": true},
		"no_cost": {"no_cost": true},
	}
	for v in cases:
		if cost(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := cost({"unknown_cost": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_free"]:
		e.append("unknown free")
	# Hazards as negative controls: charging
	# under no-cost, unstated-basis appraisal,
	# stale-as-current and unit priced by an
	# item-only row are all unrowed.
	if cost({"charged_under_no_cost": true})[
			"verdict"] != "unrowed" \
			or cost({"unstated_basis": true})[
			"verdict"] != "unrowed" \
			or cost({"stale_as_current": true})[
			"verdict"] != "unrowed" \
			or cost({"unit_item_priced": true})[
			"verdict"] != "unrowed":
		e.append("hazard controls")
	# Change events distinct, parties named.
	var expect := {"charging": "priced",
		"waiving": "no_cost",
		"appraising": "appraised",
		"reappraising": "appraised",
		"depreciating": "depreciated",
		"appreciating": "appreciated",
		"discounting": "discounted",
		"premium_marking": "premium",
		"paying": "paid", "settling": "settled",
		"crediting": "credited",
		"debiting": "debited",
		"writing_off": "written_off",
		"recording": "recorded"}
	for ev in expect:
		if cost_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if cost_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var cb := cost_boundary(v, b)
			if cb["variant"] != v \
					or cb["charged_by_boundary"] \
					or cb["settled_by_boundary"] \
					or cb["depreciated_by_boundary"] \
					or cb["unknown_made_free"] \
					or cb["stale_made_current"]:
				e.append("boundary " + v + b)
	if cost_boundary("priced",
			"sideways")["verdict"] != "unrowed" \
			or cost_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
