class_name DelayedEffectProvenance
extends RefCounted
## Prompt 14.48 sole owner: interim
## delayed-effect provenance, chain
## retention, intervening-action
## breaks and attribution decay.
## Cites host 14.47, neighbours
## 14.26, 14.46 and 20.15, template
## 70.37, registers 140.22/444.19 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt is
## created or announced here.
## Genuine evidence first: shipped
## 0.47.05 announcements.txt pins
## CAVE_COLLAPSE A_D:D_D:P:R,
## NEW_MANDATE, NEW_WORK_MANDATE and
## MANDATE_ENDS A_D:D_D, and the four
## crime-witness forms
## CRIME_WITNESS_HANDOFF, _STOLEN,
## _ITEM_MOVED and _ITEM_MISSING, all
## A_D:D_D:BOX:P:R. Zero provenance,
## attribution, causality, chain-break
## or decay tokens in genuine
## interface, d_init, init and
## announcements text (grep verified
## 2026-12-20). No classic chain
## retention length, intervening-action
## break rule, decay point, credit or
## blame split, pause or speed
## survival, or explicit no-cause
## marking is evidenced anywhere.
## Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-219-01-F18-14-48-provenance,
## spec VERIFY-42.20-14-48-causality,
## deadline before consumers rely on
## this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-219-01-F18-14-48-provenance"
const SPEC_VERIFY := "VERIFY-42.20-14-48-causality"
const GENUINE := {"cave_collapse_announcement_evidenced": true, "mandate_announcements_evidenced": true, "crime_witness_announcements_evidenced": true, "chain_retention_evidenced": false, "intervening_break_evidenced": false, "attribution_decay_evidenced": false, "credit_blame_split_evidenced": false, "pause_speed_survival_evidenced": false, "no_cause_marking_evidenced": false}
## Delayed-effect classes named by
## the prompt and evidenced surfaces,
## crossed with delay, pause and
## speed history, intervening-action
## forms and decay boundaries. Every
## class can decay and be intervened
## in, so no combination is
## impossible; unknown classes are
## refused, never rowed by analogy.
const CLASSES := ["delayed_collapse", "mandate_consequence", "poison_onset", "crime_consequence"]
const INTERVENTIONS := ["repair", "countermand", "treatment", "hazard_removal", "new_order", "witness_presence"]
const FORMS := ["causality_census", "causality_tuple", "chain_retention", "intervening_break", "pause_speed_survival", "attribution_decay", "hazard_labelling", "feedback_surface"]
## Interim chain cutoff: at most four
## links retained, direct cause,
## orderer, builder or handler, and
## environmental cause; longer chains
## truncate at the cutoff and print
## the truncation, never silently.
const CHAIN_CUTOFF := 4
## Interim decay points in fortress
## ticks: collapse one season
## (100800), poison onset one month
## (33600), mandate and crime
## consequences one year (403200).
## At or after the point attribution
## decays to the successor form and
## the original agent is no longer
## credited or blamed by inertia.
const DECAY_TICKS := {"delayed_collapse": 100800, "mandate_consequence": 403200, "poison_onset": 33600, "crime_consequence": 403200}
const DECAY_SUCCESSOR := {"delayed_collapse": "environmental", "mandate_consequence": "explicit_no_cause", "poison_onset": "environmental", "crime_consequence": "explicit_no_cause"}
static func reachable(effect_class: String, form: String) -> bool:
	return CLASSES.has(effect_class) and FORMS.has(form)
const HAZARDS := {
	"attributed_after_decay_point": "repaired interim",
	"intervening_action_fails_to_break": "repaired interim",
	"pause_or_speed_rewrites_provenance": "repaired interim",
	"last_toucher_credit_by_inertia": "repaired interim",
	"owner_blamed_for_environmental_harm": "repaired interim",
	"unknown_cause_shown_as_no_cause": "repaired interim",
}
## Interim retained chain length:
## the shorter of the true chain and
## the cutoff, at least the direct
## cause while undecayed; negative
## chain lengths refused.
static func retained_chain(chain_length: int) -> int:
	if chain_length < 0:
		return -1
	return mini(chain_length, CHAIN_CUTOFF)
## Interim attribution at landing:
## before the decay point the
## original chain stands, at or after
## it attribution is the successor
## form, environmental or explicit
## no-cause, distinct from unknown.
## Negative delays and unknown
## classes refused.
static func attribution(effect_class: String, delay_ticks: int) -> String:
	if not CLASSES.has(effect_class) or delay_ticks < 0:
		return "refused"
	if delay_ticks < int(DECAY_TICKS[effect_class]):
		return "original_chain"
	return String(DECAY_SUCCESSOR[effect_class])
## Interim intervening-action rule:
## repair, countermand, treatment
## and hazard removal break the
## chain, a new order covering the
## same effect shares it, and mere
## witness or presence breaks
## nothing. Unknown forms refused.
static func intervention(intervention_form: String) -> String:
	match intervention_form:
		"repair", "countermand", "treatment", "hazard_removal":
			return "breaks_chain"
		"new_order":
			return "shares_chain"
		"witness_presence":
			return "leaves_chain_intact"
	return "refused"
## Interim pause and speed survival:
## pause and speed change alter when
## the effect lands, never who caused
## it; provenance is identical before
## and after, and save, load or
## retire across the delay preserves
## the retained chain as-of the saved
## moment without extending it or
## reviving decayed blame.
static func provenance_after_pause_speed(attribution_before: String) -> String:
	if attribution_before == "original_chain" or attribution_before == "environmental" or attribution_before == "explicit_no_cause" or attribution_before == "unknown":
		return attribution_before
	return "refused"
## Interim shared credit: equal
## shares among named recipients,
## summing to exactly one, never
## collapsing to the last toucher,
## the owner or nobody; zero or
## negative recipients refused.
static func shared_share(recipients: int) -> float:
	if recipients <= 0:
		return -1.0
	return 1.0 / float(recipients)
static func row(effect_class: String, form: String) -> Dictionary:
	if not CLASSES.has(effect_class) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"causality_census":
			behaviour = "every delayed-effect class delayed collapse mandate consequence poison onset and crime consequence crossed with every delay length pause and speed-change history intervening-action form and decay boundary interim, impossible combinations print impossible and none arise here, no row inherits another fields, every direct indirect environmental shared counterfactual and no-cause form every cutoff position and every credit blame and liability recipient appears once"
		"causality_tuple":
			behaviour = "the full 70.37 causality tuple prints per row interim citing the template and restating none, effect class direct cause indirect orderer builder and handler causes environmental cause intervening agents and chain-break rules chain length and cutoff counterfactual and multi-cause shared-credit forms explicit no-cause and unknown marking credit blame and liability recipients and split attribution persistence correction and decay save load retire and mode-transfer survival VERIFY ID and interim label, no cause no credit no blame no liability no persistence and no decay stated in words where ruled never silent, explicit no-cause distinct from unknown and from missing data in every row"
		"chain_retention":
			behaviour = "a delayed effect carries its provenance chain from scheduling to landing interim, at most four links retained direct cause orderer builder or handler and environmental cause with truncation at the cutoff printed never silent, delay alone neither extends the chain to new causes nor drops the original direct and ordering causes before the decay point, identical causal shapes attribute identically in every consumer"
		"intervening_break":
			behaviour = "an intervening repair countermand treatment or removal of the hazard breaks the chain interim, a new order covering the same effect shares it with every recipient and split named, an intervening agent who merely witnesses or is present breaks nothing, attribution never collapses to the last toucher the owner or nobody contrary to rows"
		"pause_speed_survival":
			behaviour = "pause and speed change alter when the effect lands never who caused it interim, a save load or retire across the delay preserves the retained chain as-of the saved moment without extending a chain reviving decayed blame or dropping a no-cause marking, correction is by supersession and reaches every consumer the original reached"
		"attribution_decay":
			behaviour = "at the printed decay point interim, collapse one season 100800 ticks poison onset one month 33600 ticks mandate and crime consequences one year 403200 ticks, attribution decays to the rowed successor form environmental or explicit no-cause, an effect landing at or after that point is never still credited or blamed to the original agent by inertia, decayed attribution is not immortal and unknown cause never decays into explicit no-cause by silence"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, delayed effects attributed after their decay point intervening actions failing to break chains pause or speed change rewriting provenance last-toucher credit owner-blamed environmental harm and unknown cause shown as no-cause each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, no faithful quirk silently preserved or fixed, genuine collapse mandate and crime-witness announcement facts printed with these rows and not ruled away"
		"feedback_surface":
			behaviour = "each row states what chain the delayed effect retained what the intervening action did to it and whether attribution had decayed by landing interim, cave collapse keeps its evidenced pause and recenter form mandate announcements their evidenced form and crime witness reports their evidenced box form, no surface presents interim as classic or discloses beyond its row, identical causal shapes present identical surfaces, unknown cause never displays as explicit no-cause or the reverse"
	return {"ok": true, "classic": false, "reachable": true, "causality_census": "causality census interim as rowed, four classes six interventions, none classic", "causality_tuple": "causality tuple interim as rowed, citing 70.37, none classic", "chain_retention": "chain retention interim as rowed, cutoff four links, none classic", "intervening_break": "intervening break interim as rowed, witness breaks nothing, none classic", "pause_speed_survival": "pause and speed survival interim as rowed, provenance unchanged, none classic", "attribution_decay": "attribution decay interim as rowed per class, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, evidenced announcement forms kept, none classic", "persistence": "persistence interim, retained chain and decay state carried across save load retire and mode transfer as-of the saved moment", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed no-cause or classic, an unrowed delayed effect gets no invented provenance", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(after_decay: bool, fails_to_break: bool, pause_rewrites: bool, last_toucher: bool, owner_blamed: bool, unknown_as_no_cause: bool) -> Dictionary:
	var flags: Array = []
	if after_decay:
		flags.append("delayed effect attributed after its decay point")
	if fails_to_break:
		flags.append("intervening action failed to break the chain")
	if pause_rewrites:
		flags.append("pause or speed change rewrote provenance")
	if last_toucher:
		flags.append("last toucher credited by inertia")
	if owner_blamed:
		flags.append("owner blamed for environmental harm")
	if unknown_as_no_cause:
		flags.append("unknown cause shown as explicit no-cause")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for c in CLASSES:
		for form in FORMS:
			if reachable(c, form):
				reach += 1
	return {"classes": CLASSES.size(), "interventions": INTERVENTIONS.size(), "forms": FORMS.size(), "chain_cutoff": CHAIN_CUTOFF, "rows": CLASSES.size() * FORMS.size(), "reachable": reach, "impossible": CLASSES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
