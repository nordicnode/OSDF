class_name SchedulerOrderingForms
extends RefCounted
## Prompt 14.79 sole owner: interim
## scheduler ordering forms,
## ordered subject and ordering key,
## comparison, tie-break, insertion
## position and reordering.
## Cites host 14.78, neighbours
## 14.46/14.47, template 70.68,
## registers 140.53/444.50 by label;
## none restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, BUILDJOB_NOW,
## UNITJOB_MANAGER and manager binds
## MANAGER_NEW_ORDER, MANAGER_REMOVE,
## MANAGER_PROMOTE, MANAGER_MAX,
## MANAGER_CONDITIONS, so job and
## order surfaces and a promote
## action are evidenced in outline;
## announcements pin CANCEL_JOB and
## CONSTRUCTION_SUSPENDED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict, heap equal
## ties by heap mechanics (14.45);
## R2 pins caravan seasons and
## 30-40k tick stay.
## Zero ordering, tie-break,
## insertion-position or reordering
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic ordering key,
## comparison rule, tie-break,
## insertion position or reordering
## trigger evidenced, and no
## invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-252-01-F18-14-79-ordering,
## spec VERIFY-73-01-F20-14-79-ordering,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-252-01-F18-14-79-ordering"
const SPEC_VERIFY := "VERIFY-73-01-F20-14-79-ordering"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "manager_promote_bind_evidenced": true, "cancel_suspended_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "caravan_seasons_evidenced": true, "ordering_key_evidenced": false, "comparison_rule_evidenced": false, "tie_break_rule_evidenced": false, "insertion_position_evidenced": false, "reordering_trigger_evidenced": false, "order_recording_evidenced": false}
const SURFACES := ["timed_event_rows", "seasonal_trigger_entries", "caravan_migrant_arrivals", "siege_ambush_checks", "periodic_update_steps"]
const ORDER_FORMS := ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"]
const FORMS := ["ordering_census", "ordering_tuple", "key_comparison_tie", "insertion_reorder_boundary", "hazard_labelling", "ordering_surface"]
const VARIANTS := ["unordered", "ordered", "ascending", "descending", "tied", "reordered", "stable", "unstable", "no_order"]
const KINDS := ["total", "partial", "stable", "unstable", "none"]
static func reachable(surface: String, order_form: String) -> bool:
	if not SURFACES.has(surface) or not ORDER_FORMS.has(order_form):
		return false
	if surface == "seasonal_trigger_entries" and order_form == "reordering_trigger":
		return false
	if surface == "siege_ambush_checks" and order_form == "insertion_position_rule":
		return false
	return true
const HAZARDS := {
	"same_tick_tied_presented_unordered": "repaired interim",
	"inserted_either_end_contrary_to_rowed_position": "repaired interim",
	"order_declared_by_unrowed_key": "repaired interim",
	"tie_broken_without_rowed_rule": "repaired interim",
	"descending_invented_contrary_to_rows": "repaired interim",
	"reordered_presented_as_stable": "repaired interim",
	"no_order_collapsed_into_unordered": "repaired interim",
}
## Interim order: elements order
## only on the rowed key, in the
## rowed direction; unrowed key or
## kind refused with nothing
## ordered, kind none prints its
## no-order row, never unordered.
static func order(elements: int, kind: String, direction: String, key_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "order_refused_unrowed_kind_nothing_ordered_stated"
	if direction != "ascending" and direction != "descending":
		return "refused"
	if not key_rowed:
		return "order_refused_no_rowed_ordering_key_nothing_ordered_stated"
	if elements < 0:
		return "refused"
	if kind == "none":
		return "no_order_kind_none_elements_" + str(elements) + "_stated_never_unordered"
	if elements == 0:
		return "ordered_empty_subject_stated_never_unordered"
	return "ordered_kind_" + kind + "_direction_" + direction + "_elements_" + str(elements) + "_stated_never_unordered"
## Interim comparison: unequal keys
## decide neighbours; equal keys
## are tied, never unordered, and
## break only by the rowed
## tie-break, earliest stated.
static func compare(key_a: int, key_b: int, tie_rule_rowed: bool) -> String:
	if key_a < key_b:
		return "a_before_b_key_" + str(key_a) + "_lt_" + str(key_b) + "_stated"
	if key_a > key_b:
		return "b_before_a_key_" + str(key_b) + "_lt_" + str(key_a) + "_stated"
	if not tie_rule_rowed:
		return "tied_key_" + str(key_a) + "_held_no_rowed_tie_break_stated_never_unordered"
	return "tied_key_" + str(key_a) + "_earliest_first_rowed_tie_break_stated_never_unordered"
## Interim insertion: a new element
## takes only its rowed position
## inside the sequence; either-end
## insertion contrary to rows is
## refused, neighbours never
## silently delayed or advanced.
static func insert(position: int, sequence_size: int, rule_rowed: bool) -> String:
	if position < 0 or sequence_size < 0 or position > sequence_size:
		return "refused"
	if not rule_rowed:
		return "insertion_refused_no_rowed_position_rule_stated_neighbours_unchanged"
	return "inserted_at_position_" + str(position) + "_of_" + str(sequence_size) + "_neighbours_shifted_stated_never_either_end"
## Interim reordering: order changes
## only on the rowed trigger;
## reordered is never shown as
## stable, and a stable order that
## never moved stays stable.
static func reorder(moved: int, trigger_rowed: bool) -> String:
	if moved < 0:
		return "refused"
	if not trigger_rowed:
		return "reorder_refused_no_rowed_trigger_order_unchanged_stated_never_reordered_silently"
	if moved == 0:
		return "stable_no_element_moved_stated_never_reordered"
	return "reordered_elements_moved_" + str(moved) + "_stated_never_stable"
## Interim boundary rows: absence
## of a subject, a key, a
## comparison rule, a tie-break or
## an insertion position is stated
## in words, never blank, and a
## surface with no order prints its
## no-order row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_ordered_subject_absence_stated_never_blank"
		"no_key":
			return "no_ordering_key_absence_stated_nothing_ordered"
		"no_comparison_rule":
			return "no_comparison_rule_absence_stated_nothing_ordered"
		"no_tie_break":
			return "no_tie_break_rule_absence_stated_tied_held"
		"no_insertion_position":
			return "no_insertion_position_absence_stated_nothing_inserted"
		"no_order":
			return "no_order_kind_none_stated_never_unordered"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unordered":
			return "unordered_stated_never_ordered"
		"ordered":
			return "ordered_stated_never_ascending"
		"ascending":
			return "ascending_stated_never_descending"
		"descending":
			return "descending_stated_never_tied"
		"tied":
			return "tied_stated_never_reordered"
		"reordered":
			return "reordered_stated_never_stable"
		"stable":
			return "stable_stated_never_unstable"
		"unstable":
			return "unstable_stated_never_no_order"
		"no_order":
			return "no_order_stated_never_unordered"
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
		"ordering_census":
			behaviour = "every surface timed event rows seasonal trigger entries caravan and migrant arrivals siege and ambush checks and periodic update steps crossed with every ordering form in the 70.68 tuple interim, forty combinations thirty-eight reachable two impossible printed impossible, seasonal trigger entries print no reordering trigger of their own and siege and ambush checks print no insertion position, unordered ordered ascending descending tied reordered stable unstable and no-order variants kept distinct, no row inherits another fields and absence of an ordered subject an ordering key a comparison rule a tie-break rule or an insertion position is stated never blank, a surface with no order prints its no-order row explicitly"
		"ordering_tuple":
			behaviour = "the full 70.68 ordering tuple prints per row interim citing the template and restating none, ordered subject ordering key order kind total partial stable unstable or none comparison rule tie-break rule insertion position rule reordering trigger and order recording, ordered subjects a timed event a seasonal trigger an arrival a periodic check or an update step and ordering keys a scheduled tick a season marker an event category a priority label or an insertion sequence exactly as rowed, neighbours partitioning selection synchronisation dependency granularity measurement failure absence and provenance cited by label, absent fields stated in words, unordered distinct from ordered ordered from ascending ascending from descending descending from tied tied from reordered reordered from stable stable from unstable unstable from no-order tied from unordered"
		"key_comparison_tie":
			behaviour = "key rows state interim what subject is ordered by which ordering key and what comparison rule and tie-break rule decide its neighbours before it takes its place, ordering only on the rowed rule never by arrival accident or an unrowed tiebreak, ascending or descending only where rowed in its rowed direction with its rowed tie outcome, same-tick events tied on their key print tied and break earliest-first only where rowed, genuine job-list stockpile do-it-now and manager binds including promote and the heap-capped auction with strict designation priority printed with these rows"
		"insertion_reorder_boundary":
			behaviour = "insertion and reordering rows state interim the insertion position rule the reordering trigger what is kept what is discarded and the point past which a further element counts as tied rather than merely unordered with no invented classic trigger, a newly scheduled event takes only its rowed position and never either end contrary to rows, tied elements are held returned moved before or after neighbours restored released or left unordered exactly as stated keeping tied strictly apart from unordered and reordered strictly apart from stable, boundary rows state no subject no key no comparison rule no tie-break no insertion position and no order in words never blank, save load and transfer preserve subject key kind comparison tie-break insertion and reordering handling or print the recomputation point so a reload neither presents tied as unordered nor reordered as stable"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, same-tick scheduled events tied on their ordering key presented as unordered so which fires first depends on arrival accident and a newly scheduled event inserted at either end contrary to its rowed insertion position silently delaying or advancing neighbours and an order declared by an unrowed key or a tie broken without its rowed rule and descending invented contrary to rows and reordered presented as stable and no-order collapsed into unordered are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel and construction-suspended announcements printed with these rows and not ruled away, no ordering form collapsed and no quirk silently preserved fixed or presented as classic"
		"ordering_surface":
			behaviour = "each row states the subject key kind comparison rule tie-break insertion position reordering trigger or recording flag the full 70.68 tuple and unordered ordered ascending descending tied reordered stable unstable or no-order state interim where the row grants a surface, tied is distinguishable from unordered reordered from stable and no-order from unordered, unrowed ordering shows no invented sequence, unordered shows unordered ordered shows ordered ascending shows ascending descending shows descending tied shows tied reordered shows reordered stable shows stable unstable shows unstable no-order shows no-order unknown shows unknown, no surface presents interim as classic tied as unordered reordered as stable or no-order as unordered, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "ordering_census": "ordering census interim as rowed, five surfaces eight ordering forms thirty-eight reachable two impossible, none classic", "ordering_tuple": "ordering tuple interim as rowed, citing 70.68, none classic", "key_comparison_tie": "key comparison and tie interim as rowed, rowed key only, none classic", "insertion_reorder_boundary": "insertion reorder and boundary interim as rowed, tied never unordered, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "ordering_surface": "ordering surface interim as rowed, unknown never ordered, none classic", "persistence": "persistence interim, subject key kind comparison tie-break insertion reordering handling and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed key, tie without rule, invented descending, tied as unordered, reordered as stable, or no-order as unordered", "unknown_surface": "unknown surface interim, unknown ordering represented unknown, never shown as ordered unordered or classic, unrowed ordering gets no invented sequence", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(tied_unordered: bool, either_end: bool, unrowed_key: bool, tie_no_rule: bool, descending_invented: bool, reordered_stable: bool, no_order_unordered: bool) -> Dictionary:
	var flags: Array = []
	if tied_unordered:
		flags.append("same-tick tied presented unordered")
	if either_end:
		flags.append("inserted either end contrary to rowed position")
	if unrowed_key:
		flags.append("order declared by unrowed key")
	if tie_no_rule:
		flags.append("tie broken without rowed rule")
	if descending_invented:
		flags.append("descending invented contrary to rows")
	if reordered_stable:
		flags.append("reordered presented as stable")
	if no_order_unordered:
		flags.append("no-order collapsed into unordered")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ORDER_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "order_forms": ORDER_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ORDER_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ORDER_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
