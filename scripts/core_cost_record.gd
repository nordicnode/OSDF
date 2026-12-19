extends RefCounted

## Prompt 1.19 sole owner: core cost record.
## Host Prompt 1.18 cited, restated none. Template owner
## Prompt 70.50 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.50 and
## VERIFY-55.15-1-19-cost. Registers 140.35/444.32
## cited by label only. Price basis citing round 36
## measurement, exchange medium/rate citing round 49
## equivalence, who pays/bears citing round 53
## obligation, sunk/opportunity cost citing round 54
## risk, who may set or forbid a price citing round 52
## authority, rounds 46 aggregation, 48 provenance, 40
## knowledge, 41 lifecycle, 47 failure, 45 boundary and
## 50 selection cited, never restated. Genuine 0.47.05
## init/interface text checked 2026-12-19 names trade
## binds, PRICES_ALTERED, TEMPLE_VALUE_LEVELS and
## GUILDHALL_VALUE_LEVELS, and PATH_COST for pathing;
## no general creation, keeping or transfer cost, payer,
## price basis, exchange rate, appraisal, depreciation,
## affordability, settlement, credit/debt, discount,
## sunk-cost or balance-persistence rule is named, so
## no classic cost rule and no classic prices are
## claimed; every ruling below is interim,
## project-chosen, non-classic, amounts in interim
## units named by their basis in words. Hazards
## repaired, labelled interim: a balance recomputed on
## load with no recomputation row is refused (stored
## balance must equal amount less paid and written off,
## divergence refused, never silently recomputed); a
## record carrying its subject's price is refused
## (records/settings record may not be its own subject
## carrying a charge); settlement paid to the old holder
## under a new-holder row is refused (payee must be the
## current holder); mode transition extinguishing debt
## unrecorded is refused (unrowed crossing invalidates
## at the printed point, balance preserved, landing
## unknown/unmapped, never free). Priced, unpriced,
## paid, unpaid, credited, debited, depreciated,
## appreciated and no-cost never collapse; unmapped
## cost is never shown as free. No quirk preserved.

const VERIFY_ROW := "VERIFY-55.15-1-19-cost"
const TEMPLATE_OWNER := "70.50"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items",
	"records_settings", "save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["what_it_costs", "who_pays_bears",
	"price_basis", "exchange_medium_rate",
	"value_appraisal", "depreciation_appreciation",
	"affordability", "payment_settlement",
	"credit_debt", "discount_premium",
	"sunk_opportunity_cost", "cost_recording"]
const VARIANTS := ["priced", "unpriced", "paid",
	"unpaid", "credited", "debited", "depreciated",
	"appreciated", "no_cost"]
const PRICING_STATES := ["priced", "unpriced", "no_cost"]
const SETTLEMENT_STATES := ["none", "unpaid", "paid",
	"credited", "debited", "written_off", "waived"]
const APPRAISAL_STATES := ["none", "depreciated",
	"appreciated"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/payment_settlement":
		"save/load itself settles nothing; the rowed balance, payer, bearer, creditor and holder persist verbatim across the round trip or invalidate at the printed point, and any settlement was rowed at its own site before saving",
	"mode_transitions/discount_premium":
		"a mode transition itself grants no discount and marks no premium; discount/premium basis was rowed before the handover or the balance crosses at its rowed amount, never repriced by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"cost_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"what_it_costs": "what a thing costs named in interim units with basis in words, or no cost in words; no invented classic prices, priced distinct from paid and unpriced from no-cost",
					"who_pays_bears": "payer, bearer, creditor, debtor and holder named citing round 53 obligation, or no bearer in words; cost applied to an unnamed party refused",
					"price_basis": "price basis named in words citing round 36 measurement for what any number or unit means, or no basis in words",
					"exchange_medium_rate": "exchange medium and rate named citing round 49 equivalence, or no exchange in words; unrowed cost gets no invented rate",
					"value_appraisal": "value appraisal before and after named, or no appraisal in words; input cost separated from value added on items rows",
					"depreciation_appreciation": "depreciation/appreciation drivers named, or no depreciation/appreciation in words; depreciated distinct from discounted, appreciated from premium-bearing",
					"affordability": "affordability basis named, or no affordability in words; interim basis never upgraded to a classic rule by repetition",
					"payment_settlement": "payment/settlement immediate, credited, debited or unpaid named with payer and current holder, or no settlement in words; credited distinct from paid, debited from unpaid",
					"credit_debt": "credit/debt created, carried or extinguished named with creditor and debtor, or no credit in words; transferred balances bind only as rowed",
					"discount_premium": "discount/premium basis named, or no discount/premium in words; a no-cost variant carrying a charge and an unpriced variant carrying a price are refused",
					"sunk_opportunity_cost": "sunk/opportunity cost named citing round 54 risk where realised-harm or exposure, or no sunk-cost in words; sunk cost distinct from debt",
					"cost_recording": "cost recording surface named, or no record in words; a record carrying its subject's price refused, balance recomputed on load with no recomputation row refused",
					"decider_audit": "who sets or forbids a price citing round 52 authority, when relative to the charge governed, and what record survives for audit, named per row",
					"crossing_persistence": "balance, payer, bearer, creditor, holder and appraisal after save/load/retire/transform/transfer/mode-transfer stated per row, or the recomputation/invalidation point printed; invalidation preserves balance and lands unknown/unmapped, never free, mode transition never extinguishes debt unrecorded",
					"distinction": "priced/unpriced/paid/unpaid/credited/debited/depreciated/appreciated/no-cost never merge without a row; unmapped cost never shown as free",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _records := {} # record_id -> cost record
var _unknown := {} # party/subject id -> true, unmapped
var _events: Array = [] # rowed change events
var _seq := 0


# Unknown/unmapped cost is explicit and never free: a
# registered unknown party/subject cannot be charged,
# pay, bear or hold a balance until mapped.
func register_unknown(party_id: String) -> Dictionary:
	if party_id == "" or _unknown.has(party_id):
		return {"ok": false,
			"reason": "duplicate or blank party id"}
	_unknown[party_id] = true
	return {"ok": true, "party_id": party_id,
		"state": "unknown_unmapped"}


func _base(record_id: String, surface: String,
		subject: String, actor: String,
		observers: Array, persists_across: Array) -> Dictionary:
	_seq += 1
	return {
		"record_id": record_id, "surface": surface,
		"subject": subject, "amount": 0, "balance": 0,
		"paid_amount": 0, "credited_amount": 0,
		"debited_amount": 0, "written_off_amount": 0,
		"sunk_amount": 0, "payer": "", "bearer": "",
		"former_bearer": "", "creditor": "",
		"debtor": "", "holder": "", "former_holder": "",
		"price_basis": "", "exchange": "",
		"appraisal": "", "appraisal_before": "",
		"appraisal_after": "", "affordability": "",
		"affordable": true, "affordability_assessed": false,
		"settlement_terms": "", "credit_terms": "",
		"discount_basis": "", "premium_basis": "",
		"sunk_basis": "", "recording": "",
		"pricing_state": "unpriced",
		"settlement_state": "none",
		"appraisal_state": "none",
		"appraisal_driver": "", "paid_by": "",
		"paid_to": "", "credited_by": "",
		"debited_by": "", "written_off_by": "",
		"write_off_reason": "", "waived_by": "",
		"unknown_unmapped": false,
		"invalidation_point": "",
		"can_transfer": false, "created_seq": _seq,
		"observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
	}


func _check_common(record_id: String, surface: String,
		subject: String, actor: String,
		observers: Array,
		persists_across: Array) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if record_id == "" or _records.has(record_id):
		return {"ok": false,
			"reason": "duplicate or blank record id"}
	if subject == "" or actor == "":
		return {"ok": false,
			"reason": "subject and actor required"}
	if _unknown.has(subject):
		return {"ok": false, "reason":
			"unknown/unmapped subject; map before cost row, never free"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	return {"ok": true}


# Open a priced row: amount in interim units, payer,
# bearer, creditor/holder, price basis, exchange,
# appraisal, affordability, settlement and credit
# terms, discount/premium and sunk basis, recording
# surface all rowed in words; bare invented classic
# price, unnamed payer/bearer/holder and a record
# carrying its own subject's price are refused.
func create(record_id: String, surface: String,
		subject: String, amount: int, payer: String,
		bearer: String, holder: String,
		price_basis: String, exchange: String,
		appraisal: String, affordability: String,
		settlement_terms: String, credit_terms: String,
		discount_premium_basis: String,
		sunk_basis: String, recording: String,
		actor: String, observers: Array,
		persists_across: Array,
		can_transfer: bool = false) -> Dictionary:
	var common := _check_common(record_id, surface,
		subject, actor, observers, persists_across)
	if not common["ok"]:
		return common
	if amount <= 0:
		return {"ok": false, "reason":
			"priced amount in interim units required; no-cost and unpriced are separate rows"}
	if payer == "" or bearer == "" or holder == "":
		return {"ok": false, "reason":
			"payer, bearer and holder required citing round 53 obligation; unnamed party refused"}
	if _unknown.has(payer) or _unknown.has(bearer) \
			or _unknown.has(holder):
		return {"ok": false, "reason":
			"unknown/unmapped payer, bearer or holder; never bound"}
	if surface == "records_settings" \
			and subject == record_id:
		return {"ok": false, "reason":
			"record carrying its subject's price refused"}
	for text in [price_basis, exchange, appraisal,
			affordability, settlement_terms,
			credit_terms, discount_premium_basis,
			sunk_basis, recording]:
		if String(text) == "" \
				or not _has_letter(String(text)):
			return {"ok": false, "reason":
				"basis, exchange, appraisal, affordability, settlement, credit, discount/premium, sunk and recording required in words, none stated where that is the ruling; no invented classic prices"}
	var rec := _base(record_id, surface, subject,
		actor, observers, persists_across)
	rec["amount"] = amount
	rec["balance"] = amount
	rec["payer"] = payer
	rec["bearer"] = bearer
	rec["creditor"] = holder
	rec["debtor"] = bearer
	rec["holder"] = holder
	rec["price_basis"] = price_basis
	rec["exchange"] = exchange
	rec["appraisal"] = appraisal
	rec["appraisal_before"] = appraisal
	rec["appraisal_after"] = appraisal
	rec["affordability"] = affordability
	rec["settlement_terms"] = settlement_terms
	rec["credit_terms"] = credit_terms
	rec["discount_basis"] = discount_premium_basis
	rec["sunk_basis"] = sunk_basis
	rec["recording"] = recording
	rec["pricing_state"] = "priced"
	rec["can_transfer"] = can_transfer
	_records[record_id] = rec
	_events.append({"event": "priced",
		"record_id": record_id, "actor": actor,
		"payer": payer, "bearer": bearer,
		"recipient": holder, "amount": amount,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"pricing_state": "priced",
		"settlement_state": "none", "balance": amount}


# Explicit unpriced: examined, no price set yet.
# Distinct from no-cost; carries no price or charge,
# may be priced later by a rowed pricing event.
func create_unpriced(record_id: String, surface: String,
		subject: String, examination: String,
		recording: String, actor: String,
		observers: Array,
		persists_across: Array = []) -> Dictionary:
	var common := _check_common(record_id, surface,
		subject, actor, observers, persists_across)
	if not common["ok"]:
		return common
	if examination == "" or recording == "":
		return {"ok": false, "reason":
			"examination basis and recording required"}
	var rec := _base(record_id, surface, subject,
		actor, observers, persists_across)
	rec["price_basis"] = "no basis: unpriced, " + examination
	rec["exchange"] = "no exchange: unpriced"
	rec["appraisal"] = "no appraisal: unpriced"
	rec["affordability"] = "no affordability: unpriced"
	rec["settlement_terms"] = "no settlement: unpriced"
	rec["credit_terms"] = "no credit: unpriced"
	rec["discount_basis"] = "no discount/premium: unpriced"
	rec["sunk_basis"] = "no sunk-cost: unpriced"
	rec["recording"] = recording
	_records[record_id] = rec
	_events.append({"event": "unpriced_recorded",
		"record_id": record_id, "actor": actor,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"pricing_state": "unpriced", "balance": 0}


# Explicit no-cost: examined, charge ruled none.
# Distinct from unpriced; carrying a charge refused.
func create_no_cost(record_id: String, surface: String,
		subject: String, examination: String,
		recording: String, actor: String,
		observers: Array,
		persists_across: Array = []) -> Dictionary:
	var common := _check_common(record_id, surface,
		subject, actor, observers, persists_across)
	if not common["ok"]:
		return common
	if examination == "" or recording == "":
		return {"ok": false, "reason":
			"examination basis and recording required"}
	var rec := _base(record_id, surface, subject,
		actor, observers, persists_across)
	rec["price_basis"] = "no basis: no cost, " + examination
	rec["exchange"] = "no exchange: no cost"
	rec["appraisal"] = "no appraisal: no cost"
	rec["affordability"] = "no affordability: no cost"
	rec["settlement_terms"] = "no settlement: no cost"
	rec["credit_terms"] = "no credit: no cost"
	rec["discount_basis"] = "no discount/premium: no cost"
	rec["sunk_basis"] = "no sunk-cost: no cost"
	rec["recording"] = recording
	rec["pricing_state"] = "no_cost"
	_records[record_id] = rec
	_events.append({"event": "no_cost_recorded",
		"record_id": record_id, "actor": actor,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"pricing_state": "no_cost", "balance": 0}


static func _has_letter(text: String) -> bool:
	for i in text.length():
		var c := text.unicode_at(i)
		if (c >= 65 and c <= 90) or (c >= 97 and c <= 122):
			return true
	return false


func _live(record_id: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or bool(rec["unknown_unmapped"]):
		return {}
	return rec


# Price an unpriced row by a rowed event; no-cost rows
# are never silently priced, priced rows never
# repriced without discount/premium/appraisal rows.
func price(record_id: String, actor: String,
		amount: int, payer: String, bearer: String,
		holder: String, price_basis: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if String(rec["pricing_state"]) != "unpriced":
		return {"ok": false, "reason":
			"only an unpriced row is priced; no-cost never silently priced"}
	if amount <= 0 or payer == "" or bearer == "" \
			or holder == "" or price_basis == "" \
			or not _has_letter(price_basis):
		return {"ok": false, "reason":
			"amount, payer, bearer, holder and price basis in words required"}
	if _unknown.has(payer) or _unknown.has(bearer) \
			or _unknown.has(holder):
		return {"ok": false,
			"reason": "unknown party never bound"}
	rec["amount"] = amount
	rec["balance"] = amount
	rec["payer"] = payer
	rec["bearer"] = bearer
	rec["creditor"] = holder
	rec["debtor"] = bearer
	rec["holder"] = holder
	rec["price_basis"] = price_basis
	rec["pricing_state"] = "priced"
	_events.append({"event": "priced",
		"record_id": record_id, "actor": actor,
		"payer": payer, "bearer": bearer,
		"recipient": holder, "amount": amount,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "pricing_state": "priced",
		"balance": amount}


# Charge a priced row: priced becomes unpaid, debtor
# is the bearer, creditor the current holder. Unpriced
# and no-cost rows carry no charge.
func charge(record_id: String, actor: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if String(rec["pricing_state"]) != "priced" \
			or String(rec["settlement_state"]) != "none":
		return {"ok": false, "reason":
			"only a priced, uncharged row is charged; unpriced/no-cost carry no charge"}
	rec["settlement_state"] = "unpaid"
	_events.append({"event": "charged",
		"record_id": record_id, "actor": actor,
		"payer": String(rec["payer"]),
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "settlement_state": "unpaid",
		"balance": int(rec["balance"])}


# Affordability assessed on a named basis; assessed
# unaffordable payment is refused, never assumed.
func assess_affordability(record_id: String,
		actor: String, basis: String,
		affordable: bool) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "" or basis == "" \
			or not _has_letter(basis):
		return {"ok": false, "reason":
			"record, actor and affordability basis in words required"}
	if String(rec["pricing_state"]) != "priced":
		return {"ok": false,
			"reason": "only a priced row is assessed"}
	rec["affordability"] = basis
	rec["affordable"] = affordable
	rec["affordability_assessed"] = true
	_events.append({"event": "affordability_assessed",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"affordable": affordable,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "affordable": affordable}


# Pay the current holder in full: unpaid, credited or
# debited becomes paid, balance zero. Settlement to
# the old holder under a new-holder row, payment by a
# non-payer, and assessed-unaffordable payment refused.
func pay(record_id: String, payer: String,
		recipient: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or payer == "" or recipient == "":
		return {"ok": false,
			"reason": "record, payer and recipient required"}
	if String(rec["settlement_state"]) not in \
			["unpaid", "credited", "debited"]:
		return {"ok": false, "reason":
			"only an unpaid, credited or debited balance is paid; priced is not paid"}
	if payer != String(rec["payer"]):
		return {"ok": false,
			"reason": "only the rowed payer pays"}
	if recipient != String(rec["holder"]):
		return {"ok": false, "reason":
			"settlement paid to the old holder under a new-holder row refused; payee must be current holder"}
	if bool(rec["affordability_assessed"]) \
			and not bool(rec["affordable"]):
		return {"ok": false, "reason":
			"assessed unaffordable on its rowed basis; payment refused"}
	rec["paid_amount"] = int(rec["amount"]) \
		- int(rec["written_off_amount"])
	rec["balance"] = 0
	rec["paid_by"] = payer
	rec["paid_to"] = recipient
	rec["settlement_state"] = "paid"
	_events.append({"event": "paid",
		"record_id": record_id, "actor": payer,
		"payer": payer, "bearer": String(rec["bearer"]),
		"recipient": recipient,
		"amount": int(rec["paid_amount"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "settlement_state": "paid",
		"balance": 0}


# Credit extended by the creditor: unpaid becomes
# credited, balance stands; credited is not settled.
func credit(record_id: String, actor: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if actor != String(rec["creditor"]):
		return {"ok": false,
			"reason": "only the rowed creditor extends credit"}
	if String(rec["settlement_state"]) != "unpaid":
		return {"ok": false,
			"reason": "only an unpaid balance is credited"}
	rec["credited_amount"] = int(rec["balance"])
	rec["credited_by"] = actor
	rec["settlement_state"] = "credited"
	_events.append({"event": "credited",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "settlement_state": "credited",
		"balance": int(rec["balance"])}


# Debit recorded against the bearer: unpaid or credited
# becomes debited, balance stands until paid or
# written off; debited is distinct from unpaid.
func debit(record_id: String, actor: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if String(rec["settlement_state"]) not in \
			["unpaid", "credited"]:
		return {"ok": false, "reason":
			"only an unpaid or credited balance is debited"}
	rec["debited_amount"] = int(rec["balance"])
	rec["debited_by"] = actor
	rec["settlement_state"] = "debited"
	_events.append({"event": "debited",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "settlement_state": "debited",
		"balance": int(rec["balance"])}


# Write off by the creditor with a named reason:
# balance extinguished on the record, never silently,
# distinct from paid and from waived.
func write_off(record_id: String, actor: String,
		reason: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "" or reason == "":
		return {"ok": false, "reason":
			"record, actor and write-off reason required"}
	if actor != String(rec["creditor"]):
		return {"ok": false,
			"reason": "only the rowed creditor writes off"}
	if String(rec["settlement_state"]) not in \
			["unpaid", "credited", "debited"]:
		return {"ok": false, "reason":
			"only an outstanding balance is written off"}
	rec["written_off_amount"] = int(rec["balance"])
	rec["balance"] = 0
	rec["written_off_by"] = actor
	rec["write_off_reason"] = reason
	rec["settlement_state"] = "written_off"
	_events.append({"event": "written_off",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"reason": reason,
		"observers": rec["observers"].duplicate()})
	return {"ok": true,
		"settlement_state": "written_off", "balance": 0}


# Waive a priced, uncharged row by the holder: waived
# distinct from no-cost and from written off.
func waive(record_id: String, actor: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if actor != String(rec["holder"]):
		return {"ok": false,
			"reason": "only the current holder waives"}
	if String(rec["pricing_state"]) != "priced" \
			or String(rec["settlement_state"]) != "none":
		return {"ok": false, "reason":
			"only a priced, uncharged row is waived"}
	rec["written_off_amount"] = int(rec["amount"])
	rec["balance"] = 0
	rec["waived_by"] = actor
	rec["settlement_state"] = "waived"
	_events.append({"event": "waived",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "settlement_state": "waived",
		"balance": 0}


# Discount or premium on a named basis before
# settlement: amount and balance move together,
# appraisal state untouched; discounted is not
# depreciated and premium-bearing is not appreciated.
func adjust_price(record_id: String, actor: String,
		delta: int, basis: String,
		premium: bool) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "" or basis == "" \
			or not _has_letter(basis):
		return {"ok": false, "reason":
			"record, actor and discount/premium basis in words required"}
	if String(rec["pricing_state"]) != "priced" \
			or String(rec["settlement_state"]) in \
			["paid", "written_off", "waived"]:
		return {"ok": false, "reason":
			"only a priced, unsettled row is discounted or premium-marked"}
	if premium and delta <= 0:
		return {"ok": false,
			"reason": "premium delta must be positive"}
	if not premium and delta >= 0:
		return {"ok": false,
			"reason": "discount delta must be negative"}
	if int(rec["amount"]) + delta <= 0:
		return {"ok": false, "reason":
			"discount to zero or below refused; waive or no-cost are separate rows"}
	rec["amount"] = int(rec["amount"]) + delta
	rec["balance"] = int(rec["balance"]) + delta
	if premium:
		rec["premium_basis"] = basis
	else:
		rec["discount_basis"] = basis
	_events.append({"event":
		"premium_marked" if premium else "discounted",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"delta": delta, "balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "amount": int(rec["amount"]),
		"balance": int(rec["balance"]),
		"appraisal_state": String(rec["appraisal_state"])}


# Depreciate or appreciate on a named driver:
# appraisal before/after recorded, amount and balance
# move together before settlement; depreciated is not
# discounted and appreciated is not premium-bearing.
func reappraise(record_id: String, actor: String,
		delta: int, driver: String,
		appraisal_after: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "" or driver == "" \
			or appraisal_after == "":
		return {"ok": false, "reason":
			"record, actor, driver and appraisal after required"}
	if String(rec["pricing_state"]) != "priced" \
			or String(rec["settlement_state"]) in \
			["paid", "written_off", "waived"]:
		return {"ok": false, "reason":
			"only a priced, unsettled row is reappraised"}
	if delta == 0 or int(rec["amount"]) + delta <= 0:
		return {"ok": false, "reason":
			"reappraisal delta must move amount and stay positive"}
	rec["appraisal_before"] = String(rec["appraisal_after"])
	rec["appraisal_after"] = appraisal_after
	rec["appraisal"] = appraisal_after
	rec["appraisal_driver"] = driver
	rec["appraisal_state"] = "appreciated" if delta > 0 \
		else "depreciated"
	rec["amount"] = int(rec["amount"]) + delta
	rec["balance"] = int(rec["balance"]) + delta
	_events.append({"event": String(rec["appraisal_state"]),
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"recipient": String(rec["holder"]),
		"delta": delta, "driver": driver,
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true,
		"appraisal_state": String(rec["appraisal_state"]),
		"amount": int(rec["amount"]),
		"balance": int(rec["balance"])}


# Sunk spending recorded where the outcome failed:
# sunk amount stands apart, balance and debt unmoved;
# sunk cost is never debt.
func record_sunk(record_id: String, actor: String,
		amount: int, basis: String,
		outcome_failed: bool) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "" or basis == "" \
			or not _has_letter(basis):
		return {"ok": false, "reason":
			"record, actor and sunk-cost basis in words required"}
	if not outcome_failed:
		return {"ok": false, "reason":
			"sunk spending recorded only where the outcome failed"}
	if amount <= 0:
		return {"ok": false,
			"reason": "sunk amount must be positive"}
	rec["sunk_amount"] = int(rec["sunk_amount"]) + amount
	rec["sunk_basis"] = basis
	_events.append({"event": "sunk_recorded",
		"record_id": record_id, "actor": actor,
		"bearer": String(rec["bearer"]),
		"amount": amount,
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true,
		"sunk_amount": int(rec["sunk_amount"]),
		"balance": int(rec["balance"])}


# Transfer the balance where rowed: new bearer and new
# holder bind as rowed, former parties recorded,
# balance and settlement state preserved; settlement
# afterwards must go to the new holder.
func transfer_balance(record_id: String,
		new_bearer: String, new_holder: String,
		actor: String) -> Dictionary:
	var rec := _live(record_id)
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if not bool(rec["can_transfer"]):
		return {"ok": false, "reason":
			"balance transfer not rowed on record"}
	if new_bearer == "" or new_holder == "" \
			or _unknown.has(new_bearer) \
			or _unknown.has(new_holder):
		return {"ok": false, "reason":
			"balance transferred to an unnamed or unknown party refused"}
	if String(rec["pricing_state"]) != "priced":
		return {"ok": false, "reason":
			"only a priced balance transfers; unpriced/no-cost carry none"}
	rec["former_bearer"] = String(rec["bearer"])
	rec["former_holder"] = String(rec["holder"])
	rec["bearer"] = new_bearer
	rec["debtor"] = new_bearer
	rec["payer"] = new_bearer
	rec["holder"] = new_holder
	rec["creditor"] = new_holder
	_events.append({"event": "balance_transferred",
		"record_id": record_id, "actor": actor,
		"former_bearer": String(rec["former_bearer"]),
		"bearer": new_bearer,
		"former_holder": String(rec["former_holder"]),
		"recipient": new_holder,
		"balance": int(rec["balance"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "bearer": new_bearer,
		"holder": new_holder,
		"balance": int(rec["balance"]),
		"settlement_state": String(rec["settlement_state"])}


func state_of(record_id: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		# No row is unknown/unmapped, never free.
		return {"ok": true, "state": "unknown_unmapped",
			"pricing_state": "unknown_unmapped",
			"settlement_state": "unknown_unmapped",
			"appraisal_state": "unknown_unmapped"}
	return {"ok": true,
		"state": "unknown_unmapped" \
			if bool(rec["unknown_unmapped"]) \
			else String(rec["pricing_state"]),
		"pricing_state": String(rec["pricing_state"]),
		"settlement_state": String(rec["settlement_state"]),
		"appraisal_state": String(rec["appraisal_state"]),
		"amount": int(rec["amount"]),
		"balance": int(rec["balance"]),
		"sunk_amount": int(rec["sunk_amount"]),
		"payer": String(rec["payer"]),
		"bearer": String(rec["bearer"]),
		"holder": String(rec["holder"]),
		"creditor": String(rec["creditor"]),
		"debtor": String(rec["debtor"])}


func events() -> Array:
	return _events.duplicate(true)


# Crossing a persistence point: rowed points preserve
# balance, payer, bearer, creditor, holder and
# appraisal verbatim; unrowed points invalidate
# explicitly, print the point, preserve the balance
# and land unknown/unmapped, never free and never
# extinguishing debt unrecorded.
func cross_point(record_id: String,
		point: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() \
			or not PERSISTENCE_POINTS.has(point):
		return {"ok": false, "reason":
			"unrowed record or persistence point"}
	if rec["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"pricing_state": String(rec["pricing_state"]),
			"settlement_state":
				String(rec["settlement_state"]),
			"balance": int(rec["balance"]),
			"bearer": String(rec["bearer"]),
			"holder": String(rec["holder"]),
			"record_count": _records.size()}
	rec["unknown_unmapped"] = true
	rec["invalidation_point"] = point
	_events.append({"event": "invalidated",
		"record_id": record_id, "actor": "simulation",
		"point": point, "balance": int(rec["balance"]),
		"bearer": String(rec["bearer"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "persisted": false,
		"invalidation_point": point,
		"state": "unknown_unmapped",
		"balance": int(rec["balance"])}


func serialize() -> Dictionary:
	return {
		"records": _records.duplicate(true),
		"unknown": _unknown.duplicate(true),
		"events": _events.duplicate(true),
		"seq": _seq,
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


# Load verbatim; forged records refused: balance
# divergent from amount less paid and written off
# (recomputed on load with no recomputation row),
# record carrying its subject's price, settlement to
# the old holder, no-cost carrying a charge, unpriced
# carrying a price, paid without payer/payee,
# credited without creditor, debited without debit
# record, depreciated/appreciated without driver,
# unknown party bound, dropped basis/bearer/recording,
# truncated sets.
func deserialize(data: Dictionary) -> Dictionary:
	for field in ["records", "unknown", "events"]:
		if not data.has(field):
			return {"ok": false,
				"reason": "truncated cost record"}
	var records: Dictionary = data["records"]
	var unknown: Dictionary = data["unknown"]
	for record_id in records:
		var rec: Dictionary = records[record_id]
		if not SURFACES.has(String(rec.get("surface", ""))):
			return {"ok": false, "reason":
				"unrowed cost surface on load"}
		var pricing := String(rec.get("pricing_state", ""))
		var settlement := String(
			rec.get("settlement_state", ""))
		var appraisal_state := String(
			rec.get("appraisal_state", ""))
		if not PRICING_STATES.has(pricing) \
				or not SETTLEMENT_STATES.has(settlement) \
				or not APPRAISAL_STATES.has(appraisal_state):
			return {"ok": false, "reason":
				"unrowed cost state on load"}
		var amount := int(rec.get("amount", -1))
		var balance := int(rec.get("balance", -1))
		var expected := amount \
			- int(rec.get("paid_amount", 0)) \
			- int(rec.get("written_off_amount", 0))
		if balance != expected or balance < 0:
			return {"ok": false, "reason":
				"balance recomputed on load with no recomputation row refused; stored balance divergent"}
		if pricing == "no_cost" and (amount != 0 \
				or settlement != "none"):
			return {"ok": false, "reason":
				"no-cost variant carrying a charge on load"}
		if pricing == "unpriced" and (amount != 0 \
				or settlement != "none"):
			return {"ok": false, "reason":
				"unpriced variant carrying a price on load"}
		if pricing == "priced":
			if amount <= 0 \
					or String(rec.get("payer", "")) == "" \
					or String(rec.get("bearer", "")) == "" \
					or String(rec.get("holder", "")) == "" \
					or String(rec.get("price_basis", "")) == "" \
					or String(rec.get("recording", "")) == "":
				return {"ok": false, "reason":
					"priced row with dropped payer/bearer/holder/basis/recording on load"}
			if String(rec.get("surface", "")) \
					== "records_settings" \
					and String(rec.get("subject", "")) \
					== String(record_id):
				return {"ok": false, "reason":
					"record carrying its subject's price on load"}
		for party_field in ["payer", "bearer", "holder"]:
			var party := String(rec.get(party_field, ""))
			if party != "" and unknown.has(party):
				return {"ok": false, "reason":
					"unknown party bound on load"}
		if settlement == "paid" and (
				String(rec.get("paid_by", "")) == ""
				or String(rec.get("paid_to", "")) == ""
				or balance != 0):
			return {"ok": false, "reason":
				"paid without payer, payee or zero balance on load"}
		if settlement == "paid" and String(
				rec.get("paid_to", "")) \
				!= String(rec.get("holder", "")):
			return {"ok": false, "reason":
				"settlement paid to the old holder under a new-holder row on load"}
		if settlement == "credited" and (
				String(rec.get("credited_by", "")) == ""
				or int(rec.get("credited_amount", 0)) <= 0):
			return {"ok": false, "reason":
				"credited without creditor on load"}
		if settlement == "debited" and (
				String(rec.get("debited_by", "")) == ""
				or int(rec.get("debited_amount", 0)) <= 0):
			return {"ok": false, "reason":
				"debited without debit record on load"}
		if settlement == "written_off" and (
				String(rec.get("written_off_by", "")) == ""
				or String(rec.get("write_off_reason", "")) == ""):
			return {"ok": false, "reason":
				"written off without creditor or reason on load"}
		if appraisal_state != "none" and String(
				rec.get("appraisal_driver", "")) == "":
			return {"ok": false, "reason":
				"depreciated/appreciated without driver on load"}
	_records = records.duplicate(true)
	_unknown = unknown.duplicate(true)
	_events = Array(data["events"]).duplicate(true)
	_seq = int(data.get("seq", records.size()))
	return {"ok": true}
