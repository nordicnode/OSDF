class_name SchedulerCostForms
extends RefCounted
## Prompt 14.61 sole owner: interim
## scheduler cost forms, labour
## and travel cost, opportunity
## cost, paid credited or no-cost
## labour, cancelled-job sunk cost.
## Cites host 14.60, neighbours
## 14.46/14.47, template 70.50,
## registers 140.35/444.32 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: research
## R6 (2026-12-20) pins no rent
## and no fortress economy in
## 0.47.05 (legacy ECONOMY and
## ZERO_RENT d_init tokens are
## inert), coins no fortress use
## beyond trade, item value base
## times material times quality
## with multipliers 1 2 3 4 5 12
## and artifact 120, decorations
## added separately; research R1
## pins wear value 100 75 50 25
## percent; research R5 pins
## traffic PATH_COST 1:2:5:25.
## Shipped interface pins only a
## legacy MANAGER_WAGES bind and
## announcements GUILD_WAGES_
## CHANGED, worldgen guild
## economics, no fortress wage
## mechanic evidenced; CANCEL_JOB
## and DIG_CANCEL_WARM/DAMP
## pinned. Zero opportunity-cost,
## sunk-cost, payroll or salary
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic worker-time price,
## travel charge, assignment
## opportunity cost, paid or
## credited labour, affordability
## test or cancelled-job sunk-cost
## record for scheduled jobs
## evidenced, and no invented
## classic prices or costs.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-234-01-F18-14-61-cost,
## spec VERIFY-55.20-14-61-cost,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-234-01-F18-14-61-cost"
const SPEC_VERIFY := "VERIFY-55.20-14-61-cost"
const GENUINE := {"no_fortress_wages_or_rent_evidenced": true, "item_value_base_material_quality_evidenced": true, "quality_multipliers_1_2_3_4_5_12_artifact_120_evidenced": true, "wear_value_percent_100_75_50_25_evidenced": true, "traffic_path_cost_1_2_5_25_evidenced": true, "cancel_job_announcements_evidenced": true, "worker_time_price_evidenced": false, "travel_charge_evidenced": false, "opportunity_cost_assignment_evidenced": false, "paid_credited_labour_evidenced": false, "affordability_test_evidenced": false, "cancelled_sunk_cost_record_evidenced": false}
const SURFACES := ["job_creation_assignment", "hauling", "workshop_jobs", "cancellations"]
const COST_FORMS := ["what_it_costs", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "discount_premium", "sunk_opportunity_cost", "cost_recording"]
const FORMS := ["cost_census", "cost_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["priced", "unpriced", "paid", "unpaid", "credited", "debited", "depreciated", "appreciated", "no_cost"]
static func reachable(surface: String, cost_form: String) -> bool:
	if not SURFACES.has(surface) or not COST_FORMS.has(cost_form):
		return false
	if surface == "cancellations" and cost_form == "discount_premium":
		return false
	if surface == "cancellations" and cost_form == "affordability":
		return false
	return true
const HAZARDS := {
	"cancelled_sunk_travel_credited_as_completed_work": "repaired interim",
	"hauling_paid_where_rows_state_no_cost": "repaired interim",
	"opportunity_cost_against_unassignable_worker": "repaired interim",
	"delay_debited_with_no_bearer": "repaired interim",
	"unpriced_shown_no_cost_or_free": "repaired interim",
	"priced_paid_credited_depreciated_collapsed": "repaired interim",
}
## Genuine labour rule with interim
## recording: fortress labour is
## no-cost, no wages, rent or
## payroll; a paid, credited or
## debited labour row is refused
## as non-classic invention, and
## no-cost is stated in words,
## never left blank or shown free
## of worker time.
static func labour_settlement(kind: String) -> String:
	match kind:
		"no_cost":
			return "no_cost_labour_stated_worker_time_still_counted"
		"paid", "credited", "debited", "unpaid":
			return "refused_no_fortress_wages_evidenced"
		"unknown":
			return "unknown_not_free"
	return "refused"
## Interim worker-time and travel
## cost: time is counted in ticks
## and travel in tiles weighted by
## the genuine traffic costs, as
## an accounting record only; it
## charges nobody, negative or
## unknown inputs refused.
static func traffic_cost(traffic_class: String) -> int:
	match traffic_class:
		"high": return 1
		"normal": return 2
		"low": return 5
		"restricted": return 25
	return -1
static func travel_cost(tiles: int, traffic_class: String) -> int:
	var unit := traffic_cost(traffic_class)
	if tiles < 0 or unit < 0:
		return -1
	return tiles * unit
static func job_time_cost(work_ticks: int, travel_tiles: int, traffic_class: String) -> int:
	var travel := travel_cost(travel_tiles, traffic_class)
	if work_ticks < 0 or travel < 0:
		return -1
	return work_ticks + travel
## Interim opportunity cost: only
## an assignable worker or job
## carries one, the forgone
## alternative is named, and the
## cost is the stated difference,
## never recorded against an
## unassignable worker and never
## debited to an unnamed bearer.
static func opportunity_cost(assignable: bool, alternative_named: bool, chosen_value: int, forgone_value: int) -> String:
	if chosen_value < 0 or forgone_value < 0:
		return "refused"
	if not assignable:
		return "refused_unassignable_worker"
	if not alternative_named:
		return "refused_unnamed_alternative"
	return "opportunity_cost_" + str(maxi(0, forgone_value - chosen_value))
static func delay_debit(bearer_named: bool, delay_ticks: int) -> String:
	if delay_ticks < 0:
		return "refused"
	if delay_ticks == 0:
		return "no_delay_no_debit"
	return "delay_recorded_against_named_bearer" if bearer_named else "refused_no_bearer"
## Genuine appraisal with interim
## recording: value is base times
## material times quality, quality
## multipliers 1 2 3 4 5 12 and
## artifact 120, decorations added
## separately, wear value 100 75
## 50 25 percent exact floor;
## priced is not paid and
## depreciated is not discounted.
static func quality_multiplier(quality: String) -> int:
	match quality:
		"plain": return 1
		"well_crafted": return 2
		"finely_crafted": return 3
		"superior": return 4
		"exceptional": return 5
		"masterful": return 12
		"artifact": return 120
	return -1
static func appraised_value(base_value: int, material_value: int, quality: String, decorations_value: int) -> int:
	var mult := quality_multiplier(quality)
	if base_value < 0 or material_value < 0 or decorations_value < 0 or mult < 0:
		return -1
	return base_value * material_value * mult + decorations_value
static func worn_value(value: int, wear_level: int) -> int:
	if value < 0 or wear_level < 0 or wear_level > 3:
		return -1
	var percent: int = [100, 75, 50, 25][wear_level]
	return value * percent / 100
## Interim cancelled-job sunk cost:
## travel and work already spent
## are recorded as sunk against
## the cancelled job, never
## credited as completed work,
## never transferred to a
## replacement job, and a job
## cancelled before starting has
## no sunk cost in words.
static func sunk_cost(started: bool, spent_ticks: int, credited_as_completed: bool) -> String:
	if spent_ticks < 0:
		return "refused"
	if credited_as_completed:
		return "refused_sunk_never_credited_completed"
	if not started or spent_ticks == 0:
		return "no_sunk_cost_stated"
	return "sunk_recorded_" + str(spent_ticks) + "_against_cancelled_job"
static func settlement_state(priced: bool, settled: bool, no_cost: bool) -> String:
	if no_cost and priced:
		return "refused_no_cost_carries_no_price"
	if no_cost:
		return "no_cost"
	if not priced:
		return "unpriced_not_free"
	return "paid" if settled else "priced_unpaid"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"cost_census":
			behaviour = "every surface job creation and assignment hauling workshop jobs and cancellations crossed with every cost form what it costs who pays bears price basis exchange medium rate value appraisal depreciation appreciation affordability payment settlement credit debt discount premium sunk opportunity cost and cost recording interim, forty-eight combinations forty-six reachable two impossible printed impossible, a cancellation carries no discount premium and no affordability test so those are impossible there, priced unpriced paid unpaid credited debited depreciated appreciated and no-cost variants kept distinct, no row inherits another fields and no-cost surfaces still print their row"
		"cost_tuple":
			behaviour = "the full 70.50 cost tuple prints per row interim citing the template and restating none, what it costs who pays bears citing round 53 obligation price basis citing round 36 measurement exchange medium rate citing round 49 equivalence value appraisal depreciation appreciation affordability payment settlement credit debt discount premium sunk opportunity cost citing round 54 risk where realised harm cost recording citing rounds 46 aggregation 48 provenance 40 knowledge 41 lifecycle 47 failure 45 boundary 50 selection and 52 authority persistence across save load retire transform transfer and mode transfer unknown and unmapped cost and VERIFY per row, together with job worker hauler workshop input output assigner canceller and queue entry identities, no cost no bearer no basis no rate no appraisal no affordability no settlement no credit no discount no sunk cost and no record stated in words where ruled, priced distinct from paid unpriced from no-cost credited from paid debited from unpaid depreciated from discounted appreciated from premium-bearing sunk cost from debt"
		"creation_and_assignment":
			behaviour = "creation rows state interim charge or explicit no-cost ruling payer bearer and appraisal before and after, fortress labour is genuine no-cost with no wages rent or payroll and a paid credited or debited labour row is refused, worker time still counted in ticks and travel in tiles weighted by genuine traffic costs high one normal two low five restricted twenty-five as accounting only charging nobody, opportunity cost only against an assignable worker with the forgone alternative named as the stated difference, delay recorded only against a named bearer"
		"hauling_workshop_cancellation":
			behaviour = "hauling rows separate interim input cost from value added name discount premium basis and state immediate credited debited or unpaid settlement with hauling labour no-cost as rowed, workshop rows state depreciation appreciation drivers affordability basis and sunk spending if the outcome fails, genuine appraisal base times material times quality multipliers one two three four five twelve artifact one hundred twenty decorations added separately wear value one hundred seventy-five fifty twenty-five percent, cancellation rows state exchange medium rate where anything changes hands or no exchange and the recording surface, sunk travel and work recorded against the cancelled job never credited as completed work and never transferred to a replacement, charging waiving appraising reappraising depreciating appreciating discounting premium-marking paying settling crediting debiting writing off and recording are rowed change events with named actors payers bearers recipients and observers, transferred balances bind only as rowed, save load retire transform transfer and mode transfer preserve the tuple or print the recomputation point, joint changes compose row by row stating order and intermediate bearer, unknown cost unknown never free"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a cancelled job sunk travel credited as completed work hauling paid where rows state no-cost opportunity cost recorded against an unassignable worker and delay debited with no bearer each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, unpriced shown no-cost or free and priced paid credited depreciated collapsed likewise repaired, genuine no-wages appraisal quality wear traffic and cancel announcements printed with these rows and not ruled away, no cost form collapsed and no quirk silently preserved fixed priced waived or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job surface pending charge appraisal settlement or write-off the full 70.50 tuple and priced unpriced paid unpaid credited debited depreciated appreciated or no-cost state interim where the row grants a surface, unrowed cost shows no invented price rate bearer or balance, priced shows priced unpriced shows unpriced paid shows paid unpaid shows unpaid credited shows credited debited shows debited depreciated shows depreciated appreciated shows appreciated no-cost shows no-cost unknown shows unknown, no surface presents interim as classic priced as paid unpriced as no-cost credited as settled or unmapped cost as free, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "cost_census": "cost census interim as rowed, four surfaces twelve cost forms forty-six reachable two impossible, none classic", "cost_tuple": "cost tuple interim as rowed, citing 70.50, none classic", "creation_and_assignment": "creation and assignment interim as rowed, no-cost labour time counted, none classic", "hauling_workshop_cancellation": "hauling workshop and cancellation interim as rowed, appraisal sunk settlement, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never free, none classic", "persistence": "persistence interim, cost bearer basis appraisal settlement sunk and state carried across pause save load retire transform transfer and mode transfer, never showing unpriced as free or reviving sunk cost as completed work", "unknown_surface": "unknown surface interim, unknown cost represented unknown, never shown as free no-cost paid or classic, unrowed cost gets no invented price", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(sunk_credited: bool, hauling_paid_no_cost: bool, opportunity_unassignable: bool, delay_no_bearer: bool, unpriced_free: bool, forms_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if sunk_credited:
		flags.append("cancelled sunk travel credited as completed work")
	if hauling_paid_no_cost:
		flags.append("hauling paid where rows state no-cost")
	if opportunity_unassignable:
		flags.append("opportunity cost against unassignable worker")
	if delay_no_bearer:
		flags.append("delay debited with no bearer")
	if unpriced_free:
		flags.append("unpriced shown free")
	if forms_collapsed:
		flags.append("cost forms collapsed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in COST_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "cost_forms": COST_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * COST_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * COST_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
