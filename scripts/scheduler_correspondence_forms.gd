class_name SchedulerCorrespondenceForms
extends RefCounted
## Prompt 14.68 sole owner: interim
## scheduler correspondence forms,
## mapped pair and mapping kind,
## key, totality, collision,
## inverse lookup, drift and
## reconciliation.
## Cites host 14.67, neighbours
## 14.46/14.47, template 70.57,
## registers 140.42/444.39 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins MANAGER binds
## new order, remove, promote,
## conditions and details, and
## WORK_ORDER condition binds add
## item, add order, item type,
## material, traits, inequality,
## number, delete, order
## activation, reagents and
## products, so an order watching
## items, reagents, products or
## another order is evidenced in
## outline; announcements pin
## CANCEL_JOB A_D:D_D. Research
## R1 (2026-12-20) pins manager
## orders validated in the office
## before workshop tasks are
## added, repeating orders checked
## daily monthly seasonally or
## yearly, quantity as batch size.
## Zero correspondence, mapping,
## mapped, inverse, drift,
## reconcile, orphan, unmapped or
## totality vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20; sole
## collision hit is an unrelated
## announcement token). No classic
## mapped pair, mapping kind,
## key, totality, collision,
## inverse, drift, reconciliation
## or recording rule evidenced,
## and no invented classic
## behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-241-01-F18-14-68-correspondence,
## spec VERIFY-62-01-F20-14-68-correspondence,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-241-01-F18-14-68-correspondence"
const SPEC_VERIFY := "VERIFY-62-01-F20-14-68-correspondence"
const GENUINE := {"manager_conditions_binds_evidenced": true, "work_order_condition_binds_evidenced": true, "cancel_job_announcements_evidenced": true, "manager_validation_outline_evidenced": true, "mapping_kind_evidenced": false, "mapping_key_evidenced": false, "totality_coverage_evidenced": false, "collision_ambiguity_evidenced": false, "inverse_lookup_evidenced": false, "drift_desync_evidenced": false, "reconciliation_repair_evidenced": false, "mapping_recording_evidenced": false}
const SURFACES := ["order_creation", "condition_setup", "validation_activation", "job_spawning", "completion_cancellation", "repeating_renewal"]
const CORRESPONDENCE_FORMS := ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"]
const FORMS := ["correspondence_census", "correspondence_tuple", "mapping_totality", "collision_inverse_drift", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["mapped", "unmapped", "partially_mapped", "colliding", "ambiguous", "drifted", "desynced", "reconciled", "orphaned", "no_mapping"]
static func reachable(surface: String, correspondence_form: String) -> bool:
	if not SURFACES.has(surface) or not CORRESPONDENCE_FORMS.has(correspondence_form):
		return false
	if surface == "order_creation" and correspondence_form == "drift_desync":
		return false
	if surface == "completion_cancellation" and correspondence_form == "reconciliation_repair":
		return false
	return true
const HAZARDS := {
	"condition_fires_on_empty_stockpile": "repaired interim",
	"two_orders_same_workshop_slot": "repaired interim",
	"completed_jobs_block_repeat": "repaired interim",
	"source_two_targets_contrary": "repaired interim",
	"inverse_disagrees_forward": "repaired interim",
	"drift_undetected_ungranted_repair": "repaired interim",
}
## Interim mapping: an order maps
## to the jobs it spawns, a
## condition to the trigger it
## watches, a scheduled entry back
## to its workshop, item or
## stockpile, each by a stated key
## and kind; a source with no
## target where one is rowed is
## unmapped stated, never mapped
## to an invented target.
static func map_pair(source: String, target: String, kind: String, key: String) -> String:
	if source == "" or key == "" or not ["one_to_one", "one_to_many", "many_to_one", "many_to_many", "partial"].has(kind):
		return "refused"
	if target == "":
		return "unmapped_stated_no_target_invented"
	return "mapped_" + source + "_to_" + target + "_" + kind + "_by_" + key
## Interim collision: a second
## target for a one-to-one source
## collides and is refused stated;
## one-to-many admits distinct
## targets, and the same target
## twice is ambiguous stated,
## never silently merged.
static func collision(kind: String, existing_target: String, new_target: String) -> String:
	if new_target == "" or not ["one_to_one", "one_to_many", "many_to_one", "many_to_many", "partial"].has(kind):
		return "refused"
	if existing_target == "":
		return "mapped_no_collision_stated"
	if existing_target == new_target:
		return "ambiguous_same_target_twice_stated_never_merged"
	if kind == "one_to_one" or kind == "many_to_one":
		return "collision_refused_existing_" + existing_target + "_stated"
	return "mapped_additional_target_" + new_target + "_stated"
## Interim inverse lookup: defined
## only where rowed, and it must
## agree with the forward mapping;
## disagreement is refused stated,
## never resolved by picking a side.
static func inverse_lookup(forward_target: String, inverse_source: String, expected_source: String) -> String:
	if forward_target == "" or expected_source == "":
		return "refused"
	if inverse_source == "":
		return "inverse_undefined_stated_never_invented"
	if inverse_source != expected_source:
		return "inverse_disagrees_forward_refused_stated"
	return "inverse_agrees_forward_" + expected_source + "_stated"
## Interim drift: renaming,
## resizing or deleting the watched
## stockpile, deconstructing the
## workshop, or unrelated work
## consuming counted items drifts
## the mapping stated and forces a
## recount at a named moment; a
## destroyed side orphans it stated,
## never leaves it mapped to nothing.
static func drift(event: String, side_alive: bool) -> String:
	if not ["renamed", "resized", "deleted", "deconstructed", "consumed_by_unrelated", "moved", "split", "merged"].has(event):
		return "refused"
	if not side_alive or event == "deleted" or event == "deconstructed":
		return "orphaned_" + event + "_stated_never_mapped_to_nothing"
	return "drifted_" + event + "_recount_at_named_moment_stated"
## Interim reconciliation: only a
## granted repairer, only within
## the rowed sides; repair beyond
## scope or by an ungranted actor
## is refused stated, and an
## orphaned mapping is reissued as
## new, never repaired back to life.
static func reconcile(state: String, repairer_granted: bool, within_scope: bool) -> String:
	if not ["drifted", "desynced", "colliding", "ambiguous", "orphaned", "mapped"].has(state):
		return "refused"
	if state == "mapped":
		return "already_reconciled_stated"
	if state == "orphaned":
		return "reconcile_refused_orphaned_reissue_as_new_stated"
	if not repairer_granted:
		return "reconcile_refused_ungranted_actor_stated"
	if not within_scope:
		return "reconcile_refused_beyond_rowed_sides_stated"
	return "reconciled_" + state + "_within_rowed_sides_stated"
## Interim condition threshold: the
## counted thing, where and at
## what moment are named, so a
## crossing is a rowed event; a
## count exactly at the threshold
## fires only under a stated
## at-or-above inequality, and a
## stockpile no longer holding what
## is counted fires nothing.
static func threshold(count: int, limit: int, inequality: String, counted_present: bool) -> String:
	if count < 0 or limit < 0 or not ["at_or_above", "above", "at_or_below", "below"].has(inequality):
		return "refused"
	if not counted_present:
		return "condition_fires_nothing_counted_absent_stated"
	match inequality:
		"at_or_above":
			return "condition_fires_stated" if count >= limit else "condition_holds_stated"
		"above":
			return "condition_fires_stated" if count > limit else "condition_holds_stated"
		"at_or_below":
			return "condition_fires_stated" if count <= limit else "condition_holds_stated"
		"below":
			return "condition_fires_stated" if count < limit else "condition_holds_stated"
	return "refused"
## Interim boundary rows: zero
## remaining quantity spawns
## nothing, a repeating order
## whose workshop vanished is
## orphaned stated, validation
## with no manager appointed is
## refused stated, and a completed
## order's jobs unmap so they
## never block its repeat.
static func boundary(event: String) -> String:
	match event:
		"zero_remaining":
			return "spawns_nothing_zero_remaining_stated"
		"workshop_vanished":
			return "orphaned_workshop_vanished_stated"
		"no_manager":
			return "validation_refused_no_manager_stated"
		"completed_jobs":
			return "completed_jobs_unmapped_repeat_unblocked_stated"
		"cancelled_jobs":
			return "cancelled_jobs_unmapped_stated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"mapped":
			return "mapped_both_sides_stated"
		"unmapped":
			return "unmapped_stated_never_no_mapping"
		"partially_mapped":
			return "partially_mapped_stated_never_total"
		"colliding":
			return "colliding_stated_never_resolved"
		"ambiguous":
			return "ambiguous_stated_never_colliding"
		"drifted":
			return "drifted_stated_never_desynced"
		"desynced":
			return "desynced_stated_never_drifted"
		"reconciled":
			return "reconciled_stated_never_orphaned"
		"orphaned":
			return "orphaned_stated_never_mapped"
		"no_mapping":
			return "no_mapping_stated_never_unmapped"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"correspondence_census":
			behaviour = "every surface order creation condition setup validation and activation job spawning completion or cancellation and repeating-order renewal crossed with every correspondence form in the 70.57 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, a newly created order has no target yet to drift from and a completed or cancelled mapping is closed and reissued as new rather than reconciled, mapped unmapped partially-mapped colliding ambiguous drifted desynced reconciled orphaned and no-mapping variants kept distinct, no row inherits another fields and unmapped orphaned and no-mapping rows print explicitly"
		"correspondence_tuple":
			behaviour = "the full 70.57 correspondence tuple prints per row interim citing the template and restating none, mapped subject pair source side and target side mapping kind one-to-one one-to-many many-to-one many-to-many or partial mapping key id name position index or designation totality and coverage collision and ambiguity inverse lookup drift and desync between sides reconciliation and repair and mapping recording, neighbours identity precedence aggregation absence provenance selection authority capacity reversibility representation dependency and custody cited by label, together with order condition trigger spawned job workshop item stockpile manager repeat count and successor order, no pair no kind no key no coverage no collision no inverse no drift no reconciliation and no recording ruling stated in words where ruled, mapped distinct from partially-mapped unmapped distinct from no-mapping colliding distinct from ambiguous drifted distinct from desynced reconciled distinct from orphaned"
		"mapping_totality":
			behaviour = "mapping rows state interim an order maps to the jobs it spawns a condition to the trigger it watches and a scheduled entry back to the workshop item or stockpile it concerns, direction kind and key named and whether the mapping is created moved or destroyed at creation arming validation spawning completion cancellation and renewal, totality rows state which sources and targets must map and which may legitimately stay unmapped stated with no target invented, condition-to-stockpile rows name what is counted where and at what moment so a threshold crossing is a rowed event and a count exactly at the threshold fires only under a stated at-or-above inequality, genuine manager and work-order condition binds and manager validation printed with these rows"
		"collision_inverse_drift":
			behaviour = "collision rows state interim a second target for a one-to-one source collides and is refused stated one-to-many admits distinct targets and the same target twice is ambiguous stated never silently merged, inverse rows state lookup defined only where rowed and agreeing with the forward mapping or refused stated never resolved by picking a side, drift rows state renaming resizing or deleting the watched stockpile deconstructing the workshop or unrelated work consuming counted items drifts the mapping stated and forces a recount at a named moment with a destroyed side orphaning it stated, reconciliation rows allow only a granted repairer within the rowed sides with an orphaned mapping reissued as new, boundary rows state zero remaining quantity spawns nothing a vanished workshop orphans the repeat validation with no manager is refused stated and a completed order's jobs unmap so they never block its repeat, save load and transfer preserve the tuple or print the recomputation point"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a condition firing on a stockpile that no longer holds what it counts and spawning jobs mapped to no live order two orders claiming the same workshop queue slot and a completed order's jobs still mapped as active blocking its repeat are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, a source mapped to two targets at once contrary to rows or to none where a mapping is rowed inverse lookup disagreeing with the forward mapping and drift undetected or repair beyond the rowed sides or by an ungranted actor likewise repaired, genuine binds and cancel announcements printed with these rows and not ruled away, no correspondence form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the source target kind key coverage and collision or drift flag successor mapping the full 70.57 tuple and mapped unmapped partially-mapped colliding ambiguous drifted desynced reconciled orphaned or no-mapping state interim where the row grants a surface, unrowed correspondence shows no invented target, mapped shows mapped unmapped shows unmapped partially-mapped shows partially-mapped colliding shows colliding ambiguous shows ambiguous drifted shows drifted desynced shows desynced reconciled shows reconciled orphaned shows orphaned no-mapping shows no-mapping unknown shows unknown, no surface presents interim as classic partial as total colliding or ambiguous as resolved drifted or desynced as reconciled or orphaned unmapped and no-mapping as still mapped, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "correspondence_census": "correspondence census interim as rowed, six surfaces nine correspondence forms fifty-two reachable two impossible, none classic", "correspondence_tuple": "correspondence tuple interim as rowed, citing 70.57, none classic", "mapping_totality": "mapping and totality interim as rowed, stated key counted moment named, none classic", "collision_inverse_drift": "collision inverse and drift interim as rowed, refused stated recount named, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never mapped, none classic", "persistence": "persistence interim, pair kind key coverage collision inverse drift reconciliation and recording carried across pause save load retire transform transfer and re-judged on load, never firing on an empty stockpile, two orders one slot, completed jobs blocking a repeat, a source mapped contrary to rows, inverse disagreeing, or drift undetected or repaired ungranted", "unknown_surface": "unknown surface interim, unknown correspondence represented unknown, never shown as mapped total resolved reconciled or classic, unrowed correspondence gets no invented target", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(fires_empty: bool, same_slot: bool, completed_blocks: bool, two_targets: bool, inverse_disagrees: bool, drift_ungranted: bool) -> Dictionary:
	var flags: Array = []
	if fires_empty:
		flags.append("condition fires on empty stockpile")
	if same_slot:
		flags.append("two orders same workshop slot")
	if completed_blocks:
		flags.append("completed jobs block repeat")
	if two_targets:
		flags.append("source two targets contrary")
	if inverse_disagrees:
		flags.append("inverse disagrees forward")
	if drift_ungranted:
		flags.append("drift undetected ungranted repair")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CORRESPONDENCE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "correspondence_forms": CORRESPONDENCE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CORRESPONDENCE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CORRESPONDENCE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
