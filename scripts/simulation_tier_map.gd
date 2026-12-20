class_name SimulationTierMap
extends RefCounted
## Prompt 14.37 sole owner: simulation-tier map
## by distance, load state and entity class;
## this insert is the cadence owner every other
## entry cites for update rate. Cites 14.15 tick
## phases, 14.22 missed cadence, 14.30 decision
## cadence, 70.1 world activation clock, 70.26
## scale-tier template; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: zero tier, cadence,
## abstraction, materialisation, off-screen or
## level-of-detail tokens in genuine 0.47.05
## interface, d_init, init and announcements
## text (grep verified, 0 hits all four).
## Genuine pins only init :91 FPS_CAP:100 and
## :95 G_FPS_CAP:50, cap 0 uncapped, frame-rate
## caps never tier cadences; d_init :244-249
## POPULATION_CAP:200, STRICT_POPULATION_CAP:220
## and BABY_CHILD_CAP:100:1000 bound counts,
## never a cadence or grain rule. No classic
## tier map, promotion trigger, remainder fate
## or loss ledger is evidenced; every cadence
## below is project-chosen interim.
## Interim rows candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-203-01-F18-14-37-tiers, spec
## VERIFY-34.5-scale, deadline before consumers
## rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-203-01-F18-14-37-tiers"
const SPEC_VERIFY := "VERIFY-34.5-scale"
const GENUINE := {"fps_cap_evidenced": true, "g_fps_cap_evidenced": true, "population_caps_evidenced": true, "tier_map_evidenced": false, "cadence_by_class_evidenced": false, "promotion_trigger_evidenced": false, "demotion_trigger_evidenced": false, "remainder_fate_evidenced": false, "loss_ledger_evidenced": false, "observation_invariance_evidenced": false, "coincident_tier_order_evidenced": false}
const SURFACES := ["tile", "unit", "travelling_party", "site_population", "civilisation", "world_field"]
const FORMS := ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"]
const REACHABLE := {
	"tile": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"unit": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"travelling_party": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"site_population": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"civilisation": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
	"world_field": ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling"],
}
## Interim cadence tier per class in ticks;
## world_field event-only prints 0, never a
## per-tick rate. Unknown classes refused.
const CADENCE_TICKS := {"tile": 1, "unit": 1, "travelling_party": 100, "site_population": 1200, "civilisation": 33600, "world_field": 0}
const REPRESENTATION := {"tile": "full_individuals", "unit": "full_individuals", "travelling_party": "named_individuals", "site_population": "count", "civilisation": "pooled_quantity", "world_field": "pooled_quantity"}
## Coincident tiers resolve in this printed
## order interim, never iteration order.
const TIER_ORDER := ["tile", "unit", "travelling_party", "site_population", "civilisation", "world_field"]
const HAZARDS := {
	"class_simulated_without_tier_row": "repaired interim",
	"tier_change_alters_rates_silently": "repaired interim",
	"coincident_tier_order_by_iteration": "repaired interim",
	"two_representations_one_member": "repaired interim",
	"observation_changes_outcome_unrowed": "repaired interim",
	"rival_tier_vocabulary": "repaired interim",
}
static func cadence_ticks(entity_class: String) -> int:
	return int(CADENCE_TICKS.get(entity_class, -1))
static func representation(entity_class: String) -> String:
	return String(REPRESENTATION.get(entity_class, ""))
static func tier_priority(entity_class: String) -> int:
	return TIER_ORDER.find(entity_class)
static func coincident_order(classes: Array) -> Array:
	var sorted := classes.duplicate()
	sorted.sort_custom(func(a: String, b: String) -> bool:
		return tier_priority(a) < tier_priority(b))
	var fired: Array = []
	for c in sorted:
		if tier_priority(String(c)) < 0:
			continue
		if not fired.has(c):
			fired.append(c)
	return fired
## Conservation interim: materialised plus
## remainder plus losses equals the starting
## count; any other split is a defect.
static func conserves(start: int, materialised: int, remainder: int, losses: int) -> bool:
	return materialised + remainder + losses == start
## Observation alone never changes the tuple
## interim; zoom, look and follow mint no
## facts and alter no rate.
static func observation_changes_tuple() -> bool:
	return false
## Promotion interim: entering the loaded
## locus or a player order naming the member;
## demotion: leaving it with no live order.
## Unknown classes refused a trigger.
static func promotion_trigger(entity_class: String) -> String:
	match entity_class:
		"tile", "unit":
			return "already_full_individual"
		"travelling_party", "site_population", "civilisation", "world_field":
			return "enters_loaded_locus_or_named_by_order"
	return ""
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"class_transition_census":
				behaviour = "every class prints its row interim, tile, unit, travelling party, site population, civilisation and world field crossed with per-tick, reduced-cadence, daily or seasonal and event-only update plus promotion and demotion between tiers, representation before and after as count, named individuals, full individuals, pooled quantity or explicitly absent, no class inheriting another class's grain by default, missed cadence cited from 14.22, decision cadence from 14.30 and the world activation clock from 70.1, none restated"
			"scale_tier_tuple":
				behaviour = "the full scale-tier tuple prints per row interim citing the 70.26 template and restating none, grain, cadence tier owned here, materialisation and dematerialisation trigger, loss ledger, count-versus-individual boundary and conservation equation, with locus, state updated at that cadence and coincident-tier phase slot, fields fixed before, sampled at, carried through and discarded by the transition named separately with sampling moment and stream, observation alone never changing the tuple"
			"cadence_assignment":
				behaviour = "cadence tiers assign by class and locus interim, tile and unit per tick, travelling party every 100 ticks, site population every 1200, civilisation every 33600 and world field event-only, every other entry citing these values rather than re-deriving rates, genuine FPS_CAP:100 and G_FPS_CAP:50 frame-rate caps never read as tier cadences, no rate lawful unless it names the tier it runs at"
			"boundary_trigger_remainder":
				behaviour = "the exact trigger and moment representation changes prints per row interim, or the explicit verdict that it does not change, relative to 14.15 phases cited and restated none, promotion on entering the loaded locus or being named by a player order and demotion on leaving it with no live order, the un-materialised remainder retained as a count at every partial transition, two representations of one member at once a defect"
			"loss_ledger":
				behaviour = "the loss ledger names every field the remainder fate destroys or degrades interim, fields fixed before the transition, sampled at it, carried through it and discarded by it listed separately, a count-resolved remainder keeping no individual wounds, thoughts or relationships, sampling moment and stream printed where sampling occurs, no field silently re-rolled on promotion"
			"conservation_equation":
				behaviour = "the equation accounts for every member at every stage interim, materialised plus remainder plus losses equals the starting count, or the row prints the exact non-count quantity conserved instead, counts, pools and individuals never converting with no conservation row, genuine population caps bounding counts and never substituting for the equation"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, any class simulated at a cadence or fidelity with no tier row, tier change altering rates silently and coincident-tier ordering left to iteration order each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, neither silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source, dependents reporting PARTIAL naming this insert"
			"observable_surface":
				behaviour = "the observable surface prints per row interim, observable rates and as-of state for hunger, rot, travel and growth citing owning surface prompts and restating none of their fields, no surface implying per-tick fidelity for abstract classes and none printing detail finer than the grain that produced it, a count-resolved process showing counts and bands and an individual-resolved process individuals, a stale marker or missing required trace a defect"
			"unevidenced_labelling":
				behaviour = "classic tier, cadence, materialisation, aggregation, pooling and off-screen behaviour unpinned for every row interim, zero tier or cadence tokens in genuine interface, d_init, init and announcements text, remembered abstraction rules never baked in, absence in classic evidence printing as absence, not a guessed rule, no row described as reproducing classic tiering"
	return {"ok": true, "classic": false, "reachable": reachable, "class_transition_census": "class transition census interim as rowed, six classes, none classic", "scale_tier_tuple": "scale-tier tuple interim as rowed, citing 70.26, none classic", "cadence_assignment": "cadence assignment interim as rowed, owned here, none classic", "boundary_trigger_remainder": "boundary trigger and remainder interim as rowed, retained as count, none classic", "loss_ledger": "loss ledger interim as rowed, field fates named, none classic", "conservation_equation": "conservation equation interim as rowed, members accounted, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "observable_surface": "observable surface interim as rowed, grain ceiling, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, tier, representation, remainder count and loss ledger survive save and load, a reload neither promoting nor demoting a member nor re-rolling sampled fields nor duplicating a remainder", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, tiered or classic, an unrowed class gets no invented cadence", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(no_tier_row: bool, silent_rate_change: bool, iteration_order: bool, two_representations: bool, observation_changes: bool, rival_vocabulary: bool) -> Dictionary:
	var flags: Array = []
	if no_tier_row:
		flags.append("class simulated at a cadence or fidelity with no tier row")
	if silent_rate_change:
		flags.append("tier change altering rates silently")
	if iteration_order:
		flags.append("coincident-tier ordering left to iteration order")
	if two_representations:
		flags.append("two representations of one member at once")
	if observation_changes:
		flags.append("observation changing outcomes or minting facts without a printed row")
	if rival_vocabulary:
		flags.append("rival tier vocabulary against the 70.26 template")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
