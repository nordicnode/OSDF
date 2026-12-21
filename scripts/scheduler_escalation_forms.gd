class_name SchedulerEscalationForms
extends RefCounted
## Prompt 14.86 sole owner: interim
## scheduler escalation forms,
## escalated subject and source,
## kind, trigger, step, ceiling,
## de-escalation and display.
## Cites host 14.85, neighbours
## 14.46/14.47, template 70.75,
## registers 140.60/444.57 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_PAUSE, BUILDJOB_NOW and
## MANAGER_NEW_ORDER, so job,
## pause, do-it-now and manager
## surfaces are evidenced in
## outline; announcements pin
## CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero escalation, de-escalation
## or ceiling vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20).
## No classic scheduler escalated
## subject, escalation source,
## kind, trigger threshold, step,
## ceiling or cap, de-escalation
## trigger, display rule or
## recording evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-259-01-F18-14-86-escalation,
## spec VERIFY-80-01-F20-14-86-escalation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-259-01-F18-14-86-escalation"
const SPEC_VERIFY := "VERIFY-80-01-F20-14-86-escalation"
const GENUINE := {"joblist_bind_evidenced": true, "pause_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_evidenced": true, "escalated_subject_evidenced": false, "escalation_source_evidenced": false, "escalation_kind_evidenced": false, "trigger_threshold_evidenced": false, "escalation_step_evidenced": false, "ceiling_cap_evidenced": false, "de_escalation_trigger_evidenced": false, "display_rule_evidenced": false, "escalation_recording_evidenced": false}
const SURFACES := ["job_task_queues", "scheduled_orders_manager_entries", "workshop_construction_queues", "hauling_labour_lists", "pause_priority_entries"]
const ESCALATION_FORMS := ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"]
const FORMS := ["escalation_census", "escalation_tuple", "trigger_step_rule", "ceiling_de_escalation_boundary", "hazard_labelling", "escalation_surface"]
const VARIANTS := ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation"]
static func reachable(surface: String, escalation_form: String) -> bool:
	if not SURFACES.has(surface) or not ESCALATION_FORMS.has(escalation_form):
		return false
	if surface == "hauling_labour_lists" and escalation_form == "ceiling_or_cap":
		return false
	if surface == "pause_priority_entries" and escalation_form == "de_escalation_trigger":
		return false
	return true
const HAZARDS := {
	"peak_resolved_second_shares_escalation": "repaired interim",
	"suppressed_dormant_after_reload_no_dormancy": "repaired interim",
	"escalated_from_unrowed_source": "repaired interim",
	"stepped_by_unrowed_trigger": "repaired interim",
	"ceiling_invented_contrary_rows": "repaired interim",
	"resolved_presented_as_peak": "repaired interim",
	"suppressed_presented_as_dormant": "repaired interim",
	"no_escalation_collapsed_into_dormant": "repaired interim",
}
## Interim triggering: a case is
## triggered only from the rowed
## source with the rowed kind
## when the rowed threshold is
## crossed; unrowed source, kind
## or threshold refused with
## nothing escalated, and an
## uncrossed threshold stays
## watching stated, never
## triggered by display accident.
static func trigger(source_rowed: bool, kind_rowed: bool, threshold_crossed: bool) -> String:
	if not source_rowed:
		return "trigger_refused_no_rowed_source_nothing_escalated_stated"
	if not kind_rowed:
		return "trigger_refused_no_rowed_kind_nothing_escalated_stated"
	if not threshold_crossed:
		return "watching_threshold_uncrossed_stated_never_triggered"
	return "triggered_rowed_source_kind_threshold_stated_never_escalating"
## Interim stepping: only a
## triggered or escalating case
## steps, only on the rowed
## trigger, one rowed step at a
## time; at the rowed ceiling it
## is peak stated and steps no
## further, never past the cap.
static func step(state: String, trigger_rowed: bool, at_ceiling: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["triggered", "escalating"].has(state):
		return "step_refused_state_" + state + "_stated_never_escalating"
	if not trigger_rowed:
		return "step_refused_no_rowed_trigger_case_held_stated_never_escalating"
	if at_ceiling:
		return "peak_rowed_ceiling_reached_stated_never_escalating"
	return "escalating_rowed_step_stated_never_peak"
## Interim de-escalation: only
## an escalating, peak or
## de-escalating case de-escalates,
## only on the rowed trigger;
## reaching the floor resolves
## stated, resolved never peak,
## and a suppressed case never
## de-escalates into dormant.
static func de_escalate(state: String, trigger_rowed: bool, at_floor: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["escalating", "peak", "de_escalating"].has(state):
		return "de_escalation_refused_state_" + state + "_stated_never_resolved"
	if not trigger_rowed:
		return "de_escalation_refused_no_rowed_trigger_case_held_stated_never_de_escalating"
	if at_floor:
		return "resolved_rowed_floor_reached_stated_never_peak"
	return "de_escalating_rowed_trigger_stated_never_resolved"
## Interim suppression: only
## where suppression is rowed,
## and only a watching, triggered
## or escalating case; suppressed
## stays suppressed stated, never
## resolved and never dormant.
static func suppress(state: String, suppression_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not suppression_rowed:
		return "suppression_refused_not_rowed_case_held_stated_never_suppressed"
	if not ["watching", "triggered", "escalating"].has(state):
		return "suppression_refused_state_" + state + "_stated_never_suppressed"
	return "suppressed_rowed_stated_never_dormant"
## Interim boundary rows: absence
## of a subject, a source, a
## kind, a threshold, a step, a
## ceiling or a de-escalation
## trigger is stated in words,
## never blank, and a surface
## with no escalation prints its
## no-escalation row explicitly.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_escalated_subject_absence_stated_never_blank"
		"no_source":
			return "no_escalation_source_absence_stated_nothing_escalated"
		"no_kind":
			return "no_escalation_kind_absence_stated_nothing_escalated"
		"no_threshold":
			return "no_trigger_threshold_absence_stated_never_triggered"
		"no_step":
			return "no_escalation_step_absence_stated_never_escalating"
		"no_ceiling":
			return "no_ceiling_or_cap_absence_stated_never_peak"
		"no_de_escalation_trigger":
			return "no_de_escalation_trigger_absence_stated_never_resolved"
		"no_escalation":
			return "no_escalation_surface_row_stated_never_dormant"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"dormant":
			return "dormant_stated_never_watching"
		"watching":
			return "watching_stated_never_triggered"
		"triggered":
			return "triggered_stated_never_escalating"
		"escalating":
			return "escalating_stated_never_peak"
		"peak":
			return "peak_stated_never_de_escalating"
		"de_escalating":
			return "de_escalating_stated_never_resolved"
		"resolved":
			return "resolved_stated_never_suppressed"
		"suppressed":
			return "suppressed_stated_never_no_escalation"
		"no_escalation":
			return "no_escalation_stated_never_dormant"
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
		"escalation_census":
			behaviour = "every surface job and task queues scheduled orders and manager entries workshop and construction queues hauling and labour lists and pause and priority entries crossed with every escalation form in the 70.75 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, hauling and labour lists print no ceiling or cap of their own and pause and priority entries print no de-escalation trigger, dormant watching triggered escalating peak de-escalating resolved suppressed and no-escalation variants kept distinct, no row inherits another fields and absence of an escalated subject an escalation source an escalation kind a trigger threshold an escalation step a ceiling or cap or a de-escalation trigger is stated never blank, a surface with no escalation prints its no-escalation row explicitly rather than folding it into dormant"
		"escalation_tuple":
			behaviour = "the full 70.75 escalation tuple prints per row interim citing the template and restating none, escalated subject escalation source escalation kind trigger threshold escalation step ceiling or cap de-escalation trigger escalation display rule and escalation recording, escalated subjects a queued entry an order entry a workshop queue a hauling entry or a priority state and escalation sources queue designation manager order workshop state or a priority category exactly as rowed, kind threshold and step stated exactly as rowed never blended or unnamed, neighbours exception boundary feedback propagation risk contention failure absence and signalling cited by label, absent fields stated in words, dormant distinct from watching watching from triggered triggered from escalating escalating from peak peak from de-escalating de-escalating from resolved resolved from suppressed suppressed from no-escalation triggered from dormant"
		"trigger_step_rule":
			behaviour = "trigger and step rows state interim what subject escalates from which escalation source with which escalation kind and what trigger threshold escalation step and ceiling or cap decide the case before it counts as watching triggered escalating peak de-escalating resolved or suppressed, escalating only on the rowed escalation rule never by display accident or an unrowed source, peak or suppressed presentation only where rowed at its rowed kind with its rowed threshold outcome, genuine job-list pause do-it-now and manager binds and the heap-capped auction with strict designation priority printed with these rows"
		"ceiling_de_escalation_boundary":
			behaviour = "ceiling and de-escalation rows state interim the de-escalation trigger what is kept what is withdrawn and when a case counts as resolved rather than de-escalating with no invented classic threshold, peak and suppressed cases are held stepped capped released resolved or left dormant exactly as stated keeping peak strictly apart from escalating and suppressed strictly apart from resolved, boundary rows state no subject no source no kind no threshold no step no ceiling no de-escalation trigger and no escalation in words never blank, save load transform and transfer preserve subject source kind threshold step ceiling de-escalation display and recording or print the recomputation point so a suppressed escalation never returns as merely dormant where no dormancy was rowed"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a scheduler list displaying a peak escalation for a queued entry whose rowed escalation was resolved while a second case silently shares that escalation and a suppressed scheduler escalation returning as merely dormant after save load where no dormancy was rowed and a case escalated from an unrowed source or stepped by an unrowed trigger and ceiling invented contrary to rows and resolved presented as peak and suppressed presented as dormant and no-escalation collapsed into dormant are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no escalation form collapsed and no quirk silently preserved fixed or presented as classic"
		"escalation_surface":
			behaviour = "each row states the subject source kind threshold step ceiling de-escalation display rule or recording flag the full 70.75 tuple and dormant watching triggered escalating peak de-escalating resolved suppressed or no-escalation state interim where the row grants a surface, resolved is distinguishable from peak suppressed from dormant and no-escalation from dormant, unrowed escalation shows no invented peak, dormant shows dormant watching shows watching triggered shows triggered escalating shows escalating peak shows peak de-escalating shows de-escalating resolved shows resolved suppressed shows suppressed no-escalation shows no-escalation unknown shows unknown, no surface presents interim as classic resolved as peak suppressed as dormant or no-escalation as dormant, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "escalation_census": "escalation census interim as rowed, five surfaces nine escalation forms forty-three reachable two impossible, none classic", "escalation_tuple": "escalation tuple interim as rowed, citing 70.75, none classic", "trigger_step_rule": "trigger and step interim as rowed, rowed source only, none classic", "ceiling_de_escalation_boundary": "ceiling de-escalation and boundary interim as rowed, resolved never peak, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "escalation_surface": "escalation surface interim as rowed, unknown never escalated, none classic", "persistence": "persistence interim, subject source kind threshold step ceiling de-escalation display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, unrowed step trigger, invented ceiling, resolved shown peak, suppressed as dormant, or no-escalation as dormant", "unknown_surface": "unknown surface interim, unknown escalation represented unknown, never shown as escalating dormant or classic, unrowed escalation gets no invented peak", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(peak_resolved_second: bool, suppressed_dormant_reload: bool, unrowed_source: bool, unrowed_step: bool, ceiling_invented: bool, resolved_peak: bool, suppressed_dormant: bool, no_escalation_dormant: bool) -> Dictionary:
	var flags: Array = []
	if peak_resolved_second:
		flags.append("peak shown resolved second shares escalation")
	if suppressed_dormant_reload:
		flags.append("suppressed returned dormant after reload no dormancy rowed")
	if unrowed_source:
		flags.append("escalated from unrowed source")
	if unrowed_step:
		flags.append("stepped by unrowed trigger")
	if ceiling_invented:
		flags.append("ceiling invented contrary to rows")
	if resolved_peak:
		flags.append("resolved presented as peak")
	if suppressed_dormant:
		flags.append("suppressed presented as dormant")
	if no_escalation_dormant:
		flags.append("no-escalation collapsed into dormant")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ESCALATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "escalation_forms": ESCALATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ESCALATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ESCALATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
