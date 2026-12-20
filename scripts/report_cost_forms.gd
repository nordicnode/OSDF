class_name ReportCostForms
extends RefCounted
## Prompt 13.38 sole owner: report cost forms.
## Host Prompt 13.37 cited, restated none; cites 13.10
## retention flood, 13.19 group expansion, 13.35 authority,
## 13.36 obligation, 13.37 risk, 70.50 cost template,
## registers 140.35/444.32 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## storage/attention/deprecia/apprecia/unpriced/no-cost/
## affordab/sunk/opportunity/appraisal/settlement/discount/
## premium tokens in genuine announcements, interface and
## d_init text (grep verified, 0 hits in all three; cost/
## price/value hits are PRICES_ALTERED trade announcement,
## PATH_COST traffic and TEMPLE/GUILDHALL_VALUE_LEVELS
## only). No generation, storage or attention cost, bearer,
## price basis, exchange, appraisal, depreciation,
## affordability, settlement, credit/debt, discount/premium,
## sunk/opportunity cost or cost-recording rule is evidenced
## for reports, and no classic report prices exist to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-55.19-13-38-cost,
## VERIFY-135-01-F18-13-38-cost, template 70.50.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-135-01-F18-13-38-cost"
const SPEC_VERIFY := "VERIFY-55.19-13-38-cost"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "cost_amount_evidenced": false, "who_pays_bears_evidenced": false, "price_basis_evidenced": false, "exchange_medium_rate_evidenced": false, "value_appraisal_evidenced": false, "depreciation_appreciation_evidenced": false, "affordability_evidenced": false, "payment_settlement_evidenced": false, "credit_debt_evidenced": false, "discount_premium_evidenced": false, "sunk_opportunity_cost_evidenced": false, "cost_recording_evidenced": false}
const SURFACES := ["announcements", "combat_reports", "job_cancellation_reports", "report_display_zoom"]
const FORMS := ["cost_amount", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "discount_premium", "sunk_opportunity_cost", "cost_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcements": ["cost_amount", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "discount_premium", "sunk_opportunity_cost", "cost_recording"],
	"combat_reports": ["cost_amount", "who_pays_bears", "price_basis", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "discount_premium", "sunk_opportunity_cost", "cost_recording"],
	"job_cancellation_reports": ["cost_amount", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "sunk_opportunity_cost", "cost_recording"],
	"report_display_zoom": ["cost_amount", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "discount_premium", "sunk_opportunity_cost", "cost_recording"],
}
const HAZARDS := {
	"stale_report_fresh_appraisal": "repaired interim",
	"attention_cost_as_fortress_debt": "repaired interim",
	"display_charged_no_cost_ruling": "repaired interim",
	"suppression_saving_claimed_still_stored": "repaired interim",
	"unpriced_presented_as_no_cost": "repaired interim",
	"unknown_cost_presented_free": "repaired interim",
}
## One census row interim: surface x cost form,
## full 70.50 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"cost_amount":
				behaviour = "what generating, retaining and displaying the report costs in storage and player attention is printed interim, priced distinct from paid and unpriced distinct from no-cost, a no-cost variant carrying no charge and an unpriced variant carrying no price"
			"who_pays_bears":
				behaviour = "who pays and who bears the cost is printed interim citing 13.36 obligation for who must pay and 13.35 authority for who may set or forbid a price, never applied to an unnamed party, attention cost borne by the player never recorded as fortress debt"
			"price_basis":
				behaviour = "the price basis is printed interim citing the measurement owner for what any number or unit means, no invented classic prices or costs, an interim basis never upgraded to a classic rule by repetition"
			"exchange_medium_rate":
				behaviour = "the exchange medium and rate where anything changes hands, or no exchange, is printed interim citing the equivalence owner for fungibility and substitution, never restated"
			"value_appraisal":
				behaviour = "value appraisal before and after is printed interim, a stale report never retaining a fresh appraisal, appraising and reappraising are rowed change events with named actors"
			"depreciation_appreciation":
				behaviour = "depreciation and appreciation drivers with report age are printed interim, depreciated distinct from discounted and appreciated distinct from premium-bearing"
			"affordability":
				behaviour = "the affordability basis is printed interim, unaffordable generation, retention or display handled only as rowed, never silently dropped or charged"
			"payment_settlement":
				behaviour = "immediate, credited, debited or unpaid settlement is printed interim, credited distinct from paid and debited distinct from unpaid, paying, settling, crediting, debiting and writing off are rowed change events"
			"credit_debt":
				behaviour = "credit and debt are printed interim, sunk cost distinct from debt, a transferred balance binding only as rowed and never to an unnamed party"
			"discount_premium":
				behaviour = "the discount or premium basis is printed interim, discounting and premium-marking are rowed change events, a discounted report never presented as depreciated"
			"sunk_opportunity_cost":
				behaviour = "sunk and opportunity cost are printed interim citing 13.37 risk where the cost is a realised-harm or exposure cost, sunk spending stated if the reported outcome fails, a suppression saving never claimed while the reports were still stored"
			"cost_recording":
				behaviour = "the cost recording surface is printed interim, charge, waiver, appraisal, settlement and write-off recorded in rowed form or stated unrecorded in words, unmapped cost never presented as free"
	return {"ok": true, "classic": false, "reachable": reachable, "cost_amount": "cost amount interim, no cost stated in words where that is the ruling, priced distinct from paid, unpriced distinct from no-cost", "who_pays_bears": "who pays and bears interim citing 13.36 obligation and 13.35 authority, no bearer stated in words where that is the ruling", "price_basis": "price basis interim, no basis stated in words where that is the ruling, no invented classic prices", "exchange_medium_rate": "exchange medium and rate interim, no exchange stated in words where that is the ruling", "value_appraisal": "value appraisal interim, no appraisal stated in words where that is the ruling, stale never retaining fresh appraisal", "depreciation_appreciation": "depreciation and appreciation interim, no depreciation stated in words where that is the ruling, depreciated distinct from discounted", "affordability": "affordability interim, no affordability stated in words where that is the ruling", "payment_settlement": "payment and settlement interim, no settlement stated in words where that is the ruling, credited distinct from paid, debited distinct from unpaid", "credit_debt": "credit and debt interim, no credit or debt stated in words where that is the ruling, sunk cost distinct from debt", "discount_premium": "discount and premium interim, no discount or premium stated in words where that is the ruling, appreciated distinct from premium-bearing", "sunk_opportunity_cost": "sunk and opportunity cost interim citing 13.37 risk, no sunk cost stated in words where that is the ruling", "cost_recording": "cost recording interim, no record stated in words where that is the ruling, unmapped cost never presented as free", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, cost, bearer, appraisal, settlement and balance state preserved or recomputation point printed, joint changes composing row-by-row with order and intermediate bearer stated, who decides cost state, when relative to the report governed, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped cost representation interim, unknown represented unknown, never shown free, unrowed cost gets no invented price, rate, bearer or balance", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Cost assessment interim: stale fresh appraisal,
## attention as debt, display charged no-cost,
## suppression saving still stored, unpriced as
## no-cost, unknown as free flagged.
static func assess(stale_fresh: bool, attention_debt: bool, display_charged: bool, suppression_saving: bool, unpriced_no_cost: bool, unknown_free: bool) -> Dictionary:
	var flags: Array = []
	if stale_fresh:
		flags.append("stale report retaining a fresh appraisal")
	if attention_debt:
		flags.append("attention cost recorded as fortress debt")
	if display_charged:
		flags.append("display charged under a no-cost ruling")
	if suppression_saving:
		flags.append("suppression saving claimed while reports were still stored")
	if unpriced_no_cost:
		flags.append("unpriced report presented as no-cost")
	if unknown_free:
		flags.append("unknown or unmapped cost presented as free")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 12, "label": LABEL, "verify": VERIFY}
