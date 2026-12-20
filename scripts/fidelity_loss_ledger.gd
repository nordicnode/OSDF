class_name FidelityLossLedger
extends RefCounted
## Prompt 14.38 sole owner: fidelity-loss ledger
## for exempt-tier freeze/catch-up choices; what
## each choice loses per field family. Cites 14.28
## exempt-tier material state (host), 14.34
## terminals, 14.35 catch-up replay order, 14.37
## cadence tiers, 70.26 scale-tier template; none
## restated. No live consumers rewired, no screen
## changed.
## Genuine evidence first: zero exempt, fidelity,
## ledger, freeze, catch-up, re-roll, stale,
## materialisation, abstraction or off-screen
## tokens in genuine 0.47.05 interface, d_init,
## init and announcements text (grep verified,
## 0 hits all four). Genuine pins only
## announcements :89 MISCHIEF_CAGE and :90
## MISCHIEF_CHAIN A_D:D_D:P:R, cage/chain as
## mischief surfaces, never a fidelity regime;
## d_init :244-249 POPULATION_CAP:200,
## STRICT_POPULATION_CAP:220, BABY_CHILD_CAP:
## 100:1000 bound counts, never a field fate.
## No classic freeze, catch-up, re-sampling or
## loss-ledger behaviour is evidenced; every
## fate below is project-chosen interim.
## Interim rows candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-204-01-F18-14-38-ledger, spec
## VERIFY-34.6-scale, deadline before consumers
## rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-204-01-F18-14-38-ledger"
const SPEC_VERIFY := "VERIFY-34.6-scale"
const GENUINE := {"mischief_cage_announcement_evidenced": true, "mischief_chain_announcement_evidenced": true, "population_caps_evidenced": true, "exempt_tier_evidenced": false, "freeze_regime_evidenced": false, "catch_up_regime_evidenced": false, "field_fate_evidenced": false, "resampling_evidenced": false, "loss_ledger_evidenced": false, "discontinuity_allowance_evidenced": false, "observation_invariance_evidenced": false}
const SURFACES := ["age", "wounds", "needs", "skills", "relationships", "inventory_condition", "timer_fields"]
const FORMS := ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"]
const REACHABLE := {
	"age": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"wounds": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"needs": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"skills": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"relationships": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"inventory_condition": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"timer_fields": ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
}
## Interim fate on return per field family; no
## family is re-rolled or reset interim, and no
## family inherits another family's fate.
const RETURN_FATE := {"age": "aged_by_elapsed", "wounds": "preserved", "needs": "aged_capped", "skills": "preserved", "relationships": "preserved", "inventory_condition": "aged_by_elapsed", "timer_fields": "aged_by_elapsed"}
## Interim discontinuity allowance on return in
## ticks of visible jump; preserved families 0.
const ALLOWANCE_TICKS := {"age": 33600, "wounds": 0, "needs": 1200, "skills": 0, "relationships": 0, "inventory_condition": 33600, "timer_fields": 33600}
const HAZARDS := {
	"field_silently_rerolled_reset_or_aged_no_ledger": "repaired interim",
	"discontinuity_beyond_printed_allowance": "repaired interim",
	"conversion_without_conservation_row": "repaired interim",
	"observation_mints_facts_unrowed": "repaired interim",
	"rival_tier_vocabulary": "repaired interim",
	"host_14_28_restated_or_reruled": "repaired interim",
}
static func return_fate(field_class: String) -> String:
	return String(RETURN_FATE.get(field_class, ""))
static func allowance_ticks(field_class: String) -> int:
	return int(ALLOWANCE_TICKS.get(field_class, -1))
## No field family is re-rolled or re-sampled on
## tier return interim; unknown classes refused.
static func rerolled_on_return(field_class: String) -> bool:
	return false if SURFACES.has(field_class) else true
## Every rate here names its 14.37 cadence tier;
## field families ride the unit tier interim.
static func cadence_tier(field_class: String) -> String:
	return "unit" if SURFACES.has(field_class) else ""
## Conservation interim: materialised plus
## remainder plus losses equals starting count.
static func conserves(start: int, materialised: int, remainder: int, losses: int) -> bool:
	return materialised + remainder + losses == start
static func observation_changes_tuple() -> bool:
	return false
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"class_transition_census":
				behaviour = "every field family prints its row interim, age, wounds, needs, skills, relationships, inventory condition and timer fields crossed with entry to an exempt tier, residence there, return to full simulation and catch-up replay, representation before and after as count, named individuals, full individuals, pooled quantity or explicitly absent, no class inheriting another class's grain by default, terminals cited from 14.34 and replay order from 14.35, none restated"
			"scale_tier_tuple":
				behaviour = "the full scale-tier tuple prints per row interim citing the 70.26 template and restating none, grain, cadence tier cited from 14.37 with the unit tier named for every field family, materialisation and dematerialisation trigger, loss ledger, count-versus-individual boundary and conservation equation, with fate per field family, elapsed-time basis, re-sampling moment and stream, and observable discontinuity allowed, observation alone never changing the tuple"
			"field_fate_ledger":
				behaviour = "the ledger names what freeze versus catch-up loses interim, fields fixed before the transition, sampled at it, carried through it and discarded by it listed separately, age, inventory condition and timer fields aged by elapsed time on return, needs aged but capped, wounds, skills and relationships preserved exactly, no field family re-rolled, reset or re-sampled on return, sampling moment and stream printed where sampling occurs and none occurs interim"
			"boundary_remainder":
				behaviour = "the exact trigger and moment representation changes prints per row interim, or the explicit verdict that it does not change, relative to the 14.28 host transitions cited and restated none, the un-materialised remainder retained as a count, frozen or aged exactly as its ledger row prints, the loss ledger naming every field that fate destroys or degrades, two representations of one member at once a defect"
			"discontinuity_allowance":
				behaviour = "the observable discontinuity allowed on return prints per family interim, aged families jumping by at most the elapsed absence up to 33600 ticks, needs jumping at most 1200 ticks however long the absence, preserved families jumping not at all, discontinuity larger than the printed allowance a defect, never a silent re-roll dressed as catch-up"
			"conservation_equation":
				behaviour = "the equation accounts for every member at every stage interim, materialised plus remainder plus losses equals the starting count, or the row prints the exact non-count quantity conserved instead, counts, pools and individuals never converting with no conservation row, genuine population caps bounding counts and never substituting for the equation"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, a field silently re-rolled, reset or aged on tier return with no ledger row and discontinuity larger than the printed allowance each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, neither silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source, dependents reporting PARTIAL naming this insert"
			"observable_surface":
				behaviour = "the observable surface prints per row interim, unit and item panels, look-mode lines and announcements at the moment of return citing owning surface prompts and restating none of their fields, no surface printing detail finer than the grain that produced it, a count-resolved process showing counts and bands and an individual-resolved process individuals, a stale marker or missing required trace a defect"
			"unevidenced_labelling":
				behaviour = "classic scale, abstraction, freeze, catch-up and re-sampling behaviour unpinned for every row interim, zero exempt, fidelity, ledger, freeze or catch-up tokens in genuine interface, d_init, init and announcements text, remembered materialisation or off-screen rules never baked in, absence in classic evidence printing as absence, not a guessed rule, no row described as reproducing classic fidelity loss"
	return {"ok": true, "classic": false, "reachable": reachable, "class_transition_census": "class transition census interim as rowed, seven field families, none classic", "scale_tier_tuple": "scale-tier tuple interim as rowed, citing 70.26 and 14.37, none classic", "field_fate_ledger": "field fate ledger interim as rowed, nothing re-rolled, none classic", "boundary_remainder": "boundary and remainder interim as rowed, retained as count, none classic", "discontinuity_allowance": "discontinuity allowance interim as rowed, capped jump, none classic", "conservation_equation": "conservation equation interim as rowed, members accounted, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "observable_surface": "observable surface interim as rowed, grain ceiling, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, field fates, remainder count and loss ledger survive save and load, a reload neither re-rolling preserved fields nor re-ageing aged ones nor duplicating a remainder", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, preserved or classic, an unrowed field family gets no invented fate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(silent_reroll: bool, beyond_allowance: bool, no_conservation: bool, observation_mints: bool, rival_vocabulary: bool, host_restated: bool) -> Dictionary:
	var flags: Array = []
	if silent_reroll:
		flags.append("field silently re-rolled, reset or aged on tier return with no ledger row")
	if beyond_allowance:
		flags.append("discontinuity larger than the printed allowance")
	if no_conservation:
		flags.append("counts, pools and individuals converting with no conservation row")
	if observation_mints:
		flags.append("observation changing outcomes or minting facts without a printed row")
	if rival_vocabulary:
		flags.append("rival tier vocabulary against the 70.26 template")
	if host_restated:
		flags.append("host content from 14.28 restated or re-ruled")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
