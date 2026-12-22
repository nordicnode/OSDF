class_name PanelCostForms
extends RefCounted

## Prompt 16.35 sole owner: panel cost forms
## -- designation and furnishing cost, space
## opportunity cost, room appraisal and
## upkeep charge, the cost layer only.
## Distinct file and class PanelCostForms
## from Prompt 16.34 PanelRiskForms
## (panel_risk_forms.gd) and every earlier
## panel owner 16 to 16.33 named in that
## file, whose owners stay untouched and
## are re-validated preserved in the gate;
## no earlier panel designated-area
## cost-form owner existed.
##
## Cited never restated: host Prompt 16.34
## exactly as the spec states for 16.35, the
## single cost record template 70.50
## (designation cost, furnishing cost, space
## opportunity cost, room appraisal, upkeep
## charge, price basis with round 36
## measurement cited for what any number
## means and no invented classic price
## numbers, payer and payee with round 52
## authority cited for who may levy,
## payment settlement, valuation change,
## credit and debit, no-cost ruling,
## boundary persistence, unknown and
## unmapped cost representation, VERIFY
## status per row), subordinate registers
## 140.35 and 444.32 by label only, and
## fixture contract 6.14. This insert mints
## no rival cost vocabulary and prints only
## its own rows instantiating the 70.50
## template; built before 70.50 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.50.
##
## No faithful quirk -- furniture value
## counted twice in appraisal, stockpile
## space treated as costless, rent charged
## where a no-charge ruling rows no charge,
## or undesignated furnishings credited as
## installed -- is silently preserved or
## fixed; each of the exactly 4 hazards is
## ruled repaired interim below, labelled
## interim, project-chosen and non-classic,
## and no 5th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-55.22-16-35-cost (owner Prompt
## 16.35, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 designation, furnishing, space,
## appraisal, upkeep, price, payer, payment,
## valuation, credit and no-cost rules for
## every row below are unpinned, no
## remembered classic behaviour and no
## invented classic price numbers are baked
## in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system.

const PROMPT_OWNER := "16.35"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-55.22-16-35-cost"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"rooms", "zones", "stockpiles", "burrows", "location_designation"]
const FORMS: Array[String] = [
	"designation_cost",
	"furnishing_cost",
	"space_opportunity_cost",
	"room_appraisal",
	"upkeep_charge",
	"price_basis",
	"payer_payee",
	"payment_settlement",
	"valuation_change",
	"credit_debit",
	"no_cost_ruling"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
const MATRIX := {
	"rooms": {
		"designation_cost": "designation_rooms",
		"furnishing_cost": "furnishing_rooms",
		"space_opportunity_cost": "space_rooms",
		"room_appraisal": "appraisal_rooms",
		"upkeep_charge": "upkeep_rooms",
		"price_basis": "price_rooms",
		"payer_payee": "payer_rooms",
		"payment_settlement": "payment_rooms",
		"valuation_change": "valuation_rooms",
		"credit_debit": "credit_rooms",
		"no_cost_ruling": "nocost_rooms"},
	"zones": {
		"designation_cost": "designation_zones",
		"furnishing_cost": "furnishing_zones",
		"space_opportunity_cost": "space_zones",
		"room_appraisal": "appraisal_zones",
		"upkeep_charge": "upkeep_zones",
		"price_basis": "price_zones",
		"payer_payee": "payer_zones",
		"payment_settlement": "payment_zones",
		"valuation_change": "valuation_zones",
		"credit_debit": "credit_zones",
		"no_cost_ruling": "nocost_zones"},
	"stockpiles": {
		"designation_cost": "designation_stockpiles",
		"furnishing_cost": "furnishing_stockpiles",
		"space_opportunity_cost": "space_stockpiles",
		"room_appraisal": "appraisal_stockpiles",
		"upkeep_charge": "upkeep_stockpiles",
		"price_basis": "price_stockpiles",
		"payer_payee": "payer_stockpiles",
		"payment_settlement": "payment_stockpiles",
		"valuation_change": "valuation_stockpiles",
		"credit_debit": "credit_stockpiles",
		"no_cost_ruling": "nocost_stockpiles"},
	"burrows": {
		"designation_cost": "designation_burrows",
		"furnishing_cost": "furnishing_burrows",
		"space_opportunity_cost": "space_burrows",
		"room_appraisal": "appraisal_burrows",
		"upkeep_charge": "upkeep_burrows",
		"price_basis": "price_burrows",
		"payer_payee": "payer_burrows",
		"payment_settlement": "payment_burrows",
		"valuation_change": "valuation_burrows",
		"credit_debit": "credit_burrows",
		"no_cost_ruling": "nocost_burrows"},
	"location_designation": {
		"designation_cost": "designation_location",
		"furnishing_cost": "furnishing_location",
		"space_opportunity_cost": "space_location",
		"room_appraisal": "appraisal_location",
		"upkeep_charge": "upkeep_location",
		"price_basis": "price_location",
		"payer_payee": "payer_location",
		"payment_settlement": "payment_location",
		"valuation_change": "valuation_location",
		"credit_debit": "credit_location",
		"no_cost_ruling": "nocost_location"}}
const SURFACE_ROWS := {
	"rooms": {
		"identity": "cost identity interim: 1 room by room, assigned-owner and furnishing identity, with its designated tiles and installed furnishings named",
		"designation": "designation interim: designating, resizing or reassigning the room carries only a rowed designation cost or no designation cost in words; assignment alone invents no rent",
		"furnishing": "furnishing interim: only furnishings designated and installed in the room are credited as installed furnishings; undesignated furnishings merely present are never credited as installed and add no furnishing value",
		"space": "space interim: the room tiles carry a rowed space opportunity cost for the use they displace, or no space cost in words where a no-cost ruling rows it, never silently costless by omission",
		"appraisal": "appraisal interim: room appraisal counts each installed furnishing value exactly once; furniture value counted twice in appraisal is rejected, and undesignated furnishings are excluded from the appraisal",
		"upkeep": "upkeep interim: upkeep and any rent charge print only where rowed for the assigned owner and period; where a no-charge ruling rows rent at no charge, no rent is charged and the ruling prints in words",
		"price": "price interim: the price basis names its source and date or prints unpriced in words; no invented classic price numbers",
		"payer": "payer interim: payer and payee are named parties or no payer in words; the assigned owner is never debited merely by assignment",
		"payment": "payment interim: paid is distinct from unpaid and from credited; an unpaid charge remains unpaid in words until a rowed settlement",
		"valuation": "valuation interim: depreciated is distinct from appreciated and from reappraised; valuation change prints its basis or no valuation change in words",
		"credit": "credit interim: credited is distinct from debited; a credit to the owner never also debits the same furnishing value",
		"nocost": "nocost interim: no-cost prints only under a rowed no-cost or no-charge ruling naming its scope; silence is unpriced, never no-cost",
		"display": "cost display interim: the panel states designation cost, furnishing cost, space opportunity cost, room appraisal, upkeep charge and priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost state"},
	"zones": {
		"identity": "cost identity interim: 1 zone by zone and designated-tile identity, with its gathering, dumping or meeting purpose named",
		"designation": "designation interim: designating or redrawing the zone carries only a rowed designation cost or no designation cost in words",
		"furnishing": "furnishing interim: furnishings in a zone are credited only where designated and installed for that zone; undesignated furnishings are never credited as installed",
		"space": "space interim: zone tiles carry a rowed space opportunity cost for displaced use or a rowed no-cost ruling, never silently costless",
		"appraisal": "appraisal interim: any zone appraisal counts installed furnishing value exactly once, never twice, and excludes undesignated furnishings",
		"upkeep": "upkeep interim: upkeep prints only where rowed; a no-charge ruling means no upkeep or rent charge is levied for that scope",
		"price": "price interim: the price basis names source and date or prints unpriced in words; no invented classic price numbers",
		"payer": "payer interim: payer and payee are named or no payer in words; citizens gathered by the zone are never debited merely by gathering",
		"payment": "payment interim: paid distinct from unpaid and credited; unpaid zone charges stay unpaid until rowed settlement",
		"valuation": "valuation interim: depreciated distinct from appreciated; change prints basis or none in words",
		"credit": "credit interim: credited distinct from debited, each entry naming its party and reason",
		"nocost": "nocost interim: no-cost only under a rowed no-cost ruling; omission is unpriced, not no-cost",
		"display": "cost display interim: the panel states designation, furnishing, space, appraisal, upkeep and priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost state"},
	"stockpiles": {
		"identity": "cost identity interim: 1 stockpile by stockpile and designated-tile identity, with its accepted goods named",
		"designation": "designation interim: designating or resizing the stockpile carries only a rowed designation cost or no designation cost in words",
		"furnishing": "furnishing interim: bins, barrels and other furnishings are credited only where designated and installed in the pile; undesignated furnishings are never credited as installed",
		"space": "space interim: stockpile space is never treated as costless by default: its tiles carry a rowed space opportunity cost for displaced use, or an explicit no-cost ruling in words, and stockpile space costless by omission is rejected",
		"appraisal": "appraisal interim: stockpile appraisal counts stored and installed furnishing value exactly once, never twice, excluding undesignated furnishings",
		"upkeep": "upkeep interim: upkeep prints only where rowed for the pile and period; a no-charge ruling levies no rent or upkeep for that scope",
		"price": "price interim: the price basis names source and date or prints unpriced in words; no invented classic price numbers",
		"payer": "payer interim: payer and payee are named or no payer in words; haulers are never debited merely by hauling",
		"payment": "payment interim: paid distinct from unpaid and credited; unpaid pile charges remain unpaid until rowed settlement",
		"valuation": "valuation interim: stored value depreciated distinct from appreciated, with basis or none in words",
		"credit": "credit interim: credited distinct from debited; stored goods credited once, never also debited as furnishing",
		"nocost": "nocost interim: no-cost stockpile space only under a rowed no-cost ruling naming the pile; silence is unpriced space, never costless space",
		"display": "cost display interim: the panel states designation, furnishing, space opportunity cost, appraisal, upkeep and priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost state"},
	"burrows": {
		"identity": "cost identity interim: 1 burrow by burrow and assigned-citizen identity, with its refuge tiles named",
		"designation": "designation interim: designating the burrow carries only a rowed designation cost or no designation cost in words; refuge designation invents no rent",
		"furnishing": "furnishing interim: furnishings credited only where designated and installed in the burrow; undesignated furnishings never credited as installed",
		"space": "space interim: burrow tiles carry a rowed space opportunity cost or explicit no-cost ruling, never silently costless",
		"appraisal": "appraisal interim: burrow appraisal counts installed furnishing value exactly once, never twice, excluding undesignated furnishings",
		"upkeep": "upkeep interim: upkeep or rent only where rowed; under a no-charge ruling no rent is charged to assignees and the ruling prints",
		"price": "price interim: price basis named with source and date or unpriced in words; no invented classic price numbers",
		"payer": "payer interim: payer and payee named or no payer in words; assignees never debited merely by assignment",
		"payment": "payment interim: paid distinct from unpaid and credited; unpaid charges stay unpaid until rowed settlement",
		"valuation": "valuation interim: depreciated distinct from appreciated, basis rowed or none in words",
		"credit": "credit interim: credited distinct from debited, party and reason named",
		"nocost": "nocost interim: no-cost only under rowed no-cost ruling; silence is unpriced",
		"display": "cost display interim: the panel states designation, furnishing, space, appraisal, upkeep and priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost state"},
	"location_designation": {
		"identity": "cost identity interim: 1 location by location, role-holder and furnishing identity, with tavern, temple or library designation named",
		"designation": "designation interim: founding or redesignating the location carries only a rowed designation cost or no designation cost in words",
		"furnishing": "furnishing interim: location furnishings credited only where designated and installed; undesignated furnishings never credited as installed",
		"space": "space interim: location tiles carry rowed space opportunity cost for displaced use or explicit no-cost ruling, never silently costless",
		"appraisal": "appraisal interim: location appraisal counts installed furnishing value exactly once, never twice, excluding undesignated furnishings",
		"upkeep": "upkeep interim: upkeep and rent only where rowed for role holder and period; a no-charge ruling charges no rent and prints in words",
		"price": "price interim: price basis named or unpriced in words; no invented classic price numbers",
		"payer": "payer interim: payer and payee named or no payer in words; visitors never debited merely by attending",
		"payment": "payment interim: paid distinct from unpaid and credited; unpaid location charges remain unpaid until rowed settlement",
		"valuation": "valuation interim: depreciated distinct from appreciated, basis or none in words",
		"credit": "credit interim: credited distinct from debited, never the same value both ways",
		"nocost": "nocost interim: no-cost only under rowed ruling; omission is unpriced, not no-cost",
		"display": "cost display interim: the panel states designation, furnishing, space, appraisal, upkeep and priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost state"}
}
const FORM_ROWS := {
	"designation_cost": {
		"template_form": "designation cost interim in 70.50 terms: what designating itself costs, distinct from furnishing and space",
		"behaviour": "behaviour interim: every designation prints its designation cost or no designation cost in words; priced distinct from unpriced and from no-cost; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"furnishing_cost": {
		"template_form": "furnishing cost interim in 70.50 terms: cost and credit of designated installed furnishings, distinct from designation",
		"behaviour": "behaviour interim: only designated installed furnishings are credited; undesignated furnishings credited as installed is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"space_opportunity_cost": {
		"template_form": "space opportunity cost interim in 70.50 terms: value of displaced use of designated tiles, distinct from upkeep",
		"behaviour": "behaviour interim: space prints a rowed opportunity cost or explicit no-cost ruling; stockpile space costless by omission is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"room_appraisal": {
		"template_form": "room appraisal interim in 70.50 terms: appraised value of the designated area and its installed furnishings, distinct from price basis",
		"behaviour": "behaviour interim: appraisal counts each furnishing value exactly once; furniture value counted twice in appraisal is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"upkeep_charge": {
		"template_form": "upkeep charge interim in 70.50 terms: recurring upkeep or rent charge and its period, distinct from designation cost",
		"behaviour": "behaviour interim: upkeep charges only where rowed; rent charged where a no-charge ruling rows no charge is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"price_basis": {
		"template_form": "price basis interim in 70.50 terms: source and date of any price, round 36 measurement cited for what a number means, distinct from appraisal",
		"behaviour": "behaviour interim: priced prints its basis, unpriced prints in words, and no invented classic price numbers are printed; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"payer_payee": {
		"template_form": "payer and payee interim in 70.50 terms: who pays and who receives, round 52 authority cited for who may levy, distinct from settlement",
		"behaviour": "behaviour interim: a charge names payer and payee or no payer in words; an unnamed payer is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"payment_settlement": {
		"template_form": "payment settlement interim in 70.50 terms: paid or unpaid state and settlement, distinct from credit and debit",
		"behaviour": "behaviour interim: paid distinct from unpaid; unpaid never prints as paid, credited or no-cost; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"valuation_change": {
		"template_form": "valuation change interim in 70.50 terms: depreciated or appreciated movement with basis, distinct from appraisal",
		"behaviour": "behaviour interim: depreciated distinct from appreciated; a change with no basis is unknown, never invented; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"credit_debit": {
		"template_form": "credit and debit interim in 70.50 terms: credited or debited entries with party and reason, distinct from payment",
		"behaviour": "behaviour interim: credited distinct from debited; the same value credited and debited in 1 entry is rejected; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"},
	"no_cost_ruling": {
		"template_form": "no-cost ruling interim in 70.50 terms: an explicit ruling that a scope carries no cost or no charge, distinct from unpriced",
		"behaviour": "behaviour interim: no-cost prints only under a rowed ruling; unpriced never collapses into no-cost without a row; priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost each print as themselves"}
}
const UNKNOWN := "unknown and unmapped interim: a designation, furnishing, space, appraisal, upkeep, price, payer, payment, valuation or credit fact that is unmapped prints unknown cost with the missing fact named, distinct from unpriced, where no price is rowed, and from no-cost, where a ruling rows no charge; unknown cost is never shown as no-cost and gets no invented price, payer or charge"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve designation, furnishing, space, appraisal, upkeep, price basis, payer, payment, valuation, credit, debit and no-cost state exactly as rowed, or print the recomputation point; no boundary silently creates, ends, pays, credits, debits, depreciates, appreciates or waives a cost"
const JOINT := "joint cost interim: joint changes compose row-by-row per surface, form and step, and overlapping designations each print their own designation, furnishing, space, appraisal and upkeep ruling, never ordering accident, and no designation silently pays, credits or waives another designation cost"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a cost, appraisal, upkeep, payment or credit claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides cost state at designation, furnishing installation, appraisal, upkeep charge, price basis, payment settlement, valuation change, credit, debit and no-cost ruling commit, before any act it gates; the surviving record names the designation, designation cost, furnishing cost, space opportunity cost, appraisal, upkeep charge, price basis, payer, payee, payment state, valuation change, credit or debit entry, no-cost ruling, observers and boundary outcome, so a disputed charge is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"furniture_value_counted_twice_in_appraisal": "repaired",
	"stockpile_space_treated_costless": "repaired",
	"rent_charged_where_no_charge_ruling": "repaired",
	"undesignated_furnishings_credited_installed": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"priced", "unpriced", "paid", "unpaid",
	"credited", "debited", "depreciated",
	"appreciated", "no_cost"]

static func cost_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "standing":
		behaviour += "; step standing interim: designation, furnishing, space, appraisal, upkeep, price, payer, payment, valuation, credit and no-cost state prints as rowed"
	elif step == "on_change":
		behaviour += "; step on change interim: designation, furnishing installation or removal, appraisal, upkeep charge, payment, valuation change, credit, debit and no-cost ruling are rowed change events decided before any act they gate"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve cost state exactly as rowed or print the recomputation point, and never silently create, end, pay, credit, debit, depreciate, appreciate or waive a cost at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"cost_form": str(f["template_form"]),
		"designation_cost": str(s["designation"]),
		"furnishing_cost": str(s["furnishing"]),
		"space_opportunity_cost": str(s["space"]),
		"room_appraisal": str(s["appraisal"]),
		"upkeep_charge": str(s["upkeep"]),
		"price_basis": str(s["price"]),
		"payer_payee": str(s["payer"]),
		"payment_settlement": str(s["payment"]),
		"valuation_change": str(s["valuation"]),
		"credit_debit": str(s["credit"]),
		"no_cost_ruling": str(s["nocost"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_cost": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed cost shows no invented price, payer or charge, where a row grants no surface no surface prints in words, and no surface presents interim as classic",
		"template_cited": "70.50",
		"host_cited": "16.34",
		"parallel_registers_cited": "140.35 and 444.32 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged priced, unpriced, paid, unpaid, credited, debited, depreciated, appreciated and no-cost rooms, zones, stockpiles, burrows and locations taken through designation, furnishing, appraisal, upkeep, payment, valuation and boundary steps as negative controls for each other",
			"negative_assertions": [
				"furniture value is counted twice in appraisal",
				"stockpile space is treated as costless by omission",
				"rent is charged where a no-charge ruling rows no charge",
				"undesignated furnishings are credited as installed",
				"priced collapses with unpriced, paid with unpaid, credited with debited, depreciated with appreciated, or no-cost with unpriced without a row",
				"an unpaid charge prints as paid, credited or no-cost",
				"a charge names no payer or payee, or debits a citizen merely by assignment, gathering, hauling or attending",
				"valuation changes with no basis, or the same value is credited and debited in 1 entry",
				"unknown cost prints as no-cost, or an invented classic price number is printed",
				"rival vocabulary against 70.50, host 16.34 restated, a row lacks 70.50 fields, or an interim cost rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(cost_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"designation_rows": int(by_prefix.get("designation", 0)),
		"furnishing_rows": int(by_prefix.get("furnishing", 0)),
		"space_rows": int(by_prefix.get("space", 0)),
		"appraisal_rows": int(by_prefix.get("appraisal", 0)),
		"upkeep_rows": int(by_prefix.get("upkeep", 0)),
		"price_rows": int(by_prefix.get("price", 0)),
		"payer_rows": int(by_prefix.get("payer", 0)),
		"payment_rows": int(by_prefix.get("payment", 0)),
		"valuation_rows": int(by_prefix.get("valuation", 0)),
		"credit_rows": int(by_prefix.get("credit", 0)),
		"nocost_rows": int(by_prefix.get("nocost", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 165 \
			or int(c["designation_rows"]) != 15 \
			or int(c["furnishing_rows"]) != 15 \
			or int(c["space_rows"]) != 15 \
			or int(c["appraisal_rows"]) != 15 \
			or int(c["upkeep_rows"]) != 15 \
			or int(c["price_rows"]) != 15 \
			or int(c["payer_rows"]) != 15 \
			or int(c["payment_rows"]) != 15 \
			or int(c["valuation_rows"]) != 15 \
			or int(c["credit_rows"]) != 15 \
			or int(c["nocost_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := cost_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["cost_form"]).is_empty() \
						or not str(r["designation_cost"]).contains("designation") \
						or not str(r["furnishing_cost"]).contains("undesignated furnishings") \
						or not str(r["space_opportunity_cost"]).contains("space") \
						or not str(r["room_appraisal"]).contains("exactly once") \
						or not str(r["upkeep_charge"]).contains("upkeep") \
						or not str(r["price_basis"]).contains("no invented classic price numbers") \
						or not str(r["payer_payee"]).contains("payer") \
						or not str(r["payment_settlement"]).contains("paid") \
						or not str(r["valuation_change"]).contains("depreciated") \
						or not str(r["credit_debit"]).contains("credited") \
						or not str(r["no_cost_ruling"]).contains("no-cost") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as no-cost") \
						or not str(r["joint_cost"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented price, payer or charge") \
						or str(r["template_cited"]) != "70.50" \
						or str(r["host_cited"]) != "16.34" \
						or str(r["parallel_registers_cited"]) != "140.35 and 444.32 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var room := cost_row("rooms", "room_appraisal", "standing")
	if not str(room["room_appraisal"]).contains("furniture value counted twice in appraisal is rejected") \
			or not str(room["furnishing_cost"]).contains("never credited as installed") \
			or not str(room["upkeep_charge"]).contains("no rent is charged"):
		errs.append("room appraisal")
	var pile := cost_row("stockpiles", "space_opportunity_cost", "standing")
	if not str(pile["space_opportunity_cost"]).contains("never treated as costless") \
			or not str(pile["no_cost_ruling"]).contains("never costless space"):
		errs.append("stockpile space")
	var boundary := cost_row("rooms", "upkeep_charge", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently create, end, pay, credit, debit, depreciate, appreciate or waive"):
		errs.append("boundary cost")
	if str(cost_row("nope", "designation_cost", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(cost_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(cost_row("rooms", "designation_cost", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

