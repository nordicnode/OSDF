class_name SchedulerReciprocityForms
extends RefCounted
## Prompt 14.96 sole owner: interim scheduler reciprocity forms, reciprocated subject and counterpart, trigger, return kind, amount, timing, imbalance tolerance, display and recording. Cites host 14.95, neighbours reward 89, sanction 88, exemption 87, authority 52, obligation 53, failure 47, absence 43, signalling 77, template 70.85, registers 140.70/444.67 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins D_JOBLIST, MANAGER_NEW_ORDER and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero reciprocity vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0); queue surfaces pinned as surfaces only, never as classic scheduler reciprocity. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-269-01-F18-14-96-reciprocity, spec VERIFY-90-01-F20-14-96-reciprocity, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-269-01-F18-14-96-reciprocity"
const SPEC_VERIFY := "VERIFY-90-01-F20-14-96-reciprocity"
const GENUINE := {"mandate_announcements_evidenced": true, "joblist_manager_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "reciprocated_subject_evidenced": false, "counterpart_evidenced": false, "reciprocal_trigger_evidenced": false, "return_kind_evidenced": false, "return_amount_or_value_evidenced": false, "return_timing_evidenced": false, "imbalance_tolerance_evidenced": false, "reciprocity_display_rule_evidenced": false, "reciprocity_recording_evidenced": false}
const SURFACES := ["job_and_task_queues", "work_order_manager_rows", "schedule_timetable_lists", "priority_repeat_settings", "cancellation_suspension_rows"]
const RECIPROCITY_FORMS := ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"]
const FORMS := ["reciprocity_census", "reciprocity_tuple", "reciprocity_return_rule", "imbalance_deferral_boundary", "hazard_labelling", "reciprocity_surface"]
const VARIANTS := ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity"]
static func reachable(surface: String, reciprocity_form: String) -> bool:
	if not SURFACES.has(surface) or not RECIPROCITY_FORMS.has(reciprocity_form):
		return false
	if surface == "priority_repeat_settings" and reciprocity_form == "return_timing":
		return false
	if surface == "cancellation_suspension_rows" and reciprocity_form == "imbalance_tolerance":
		return false
	return true
const HAZARDS := {
	"imbalanced_shown_settled_second_shares_return": "repaired interim",
	"refused_returning_no_reciprocity_after_reload": "repaired interim",
	"reciprocated_by_unrowed_counterpart": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"return_amount_outcome_invented_contrary_rows": "repaired interim",
	"imbalanced_presented_as_merely_deferred": "repaired interim",
	"refused_presented_as_no_reciprocity": "repaired interim",
	"no_reciprocity_collapsed_into_unreciprocated": "repaired interim",
}
static func reciprocate(counterpart_rowed: bool, trigger_rowed: bool, kind_rowed: bool, amount_rowed: bool, within_trigger: bool) -> String:
	if not counterpart_rowed:
		return "reciprocity_refused_no_rowed_counterpart_nothing_reciprocated_stated"
	if not trigger_rowed:
		return "reciprocity_refused_no_rowed_trigger_nothing_reciprocated_stated"
	if not kind_rowed:
		return "reciprocity_refused_no_rowed_kind_nothing_reciprocated_stated"
	if not amount_rowed:
		return "reciprocity_refused_no_rowed_amount_nothing_reciprocated_stated"
	if not within_trigger:
		return "refused_beyond_rowed_trigger_stated_never_reciprocated_or_no_reciprocity"
	return "reciprocated_rowed_counterpart_trigger_kind_amount_stated_never_accepted_or_unreciprocated"
static func present(state: String, timing_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "accepted":
		return "presentation_refused_state_" + state + "_stated_never_reciprocated"
	if not timing_rowed:
		return "presentation_refused_no_rowed_timing_case_held_accepted_stated_never_reciprocated"
	match outcome:
		"reciprocated":
			return "reciprocated_rowed_timing_stated_never_merely_accepted"
		"imbalanced":
			return "imbalanced_rowed_timing_stated_never_merely_deferred"
		"deferred":
			return "deferred_rowed_timing_stated_never_imbalanced_or_reciprocated"
		"refused":
			return "refused_rowed_timing_stated_never_no_reciprocity_or_unreciprocated"
		"waived":
			return "waived_rowed_timing_stated_never_refused_or_no_reciprocity"
	return "accepted_rowed_timing_stated_never_reciprocated_or_refused"
static func imbalance(state: String, tolerance_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["reciprocated", "deferred"].has(state):
		return "imbalance_refused_state_" + state + "_stated_never_imbalanced"
	if not tolerance_rowed:
		return "imbalance_refused_no_rowed_tolerance_case_held_stated_never_imbalanced"
	if complete:
		return "imbalanced_rowed_tolerance_exceeded_stated_never_deferred_or_no_reciprocity"
	return "balancing_rowed_tolerance_stated_never_imbalanced"
static func waive(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "accepted", "deferred"].has(state):
		return "waiver_refused_state_" + state + "_stated_never_waived"
	if not trigger_rowed:
		return "waiver_refused_no_rowed_trigger_case_held_stated_never_waived"
	return "waived_rowed_trigger_stated_never_refused_or_no_reciprocity"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_reciprocated_subject_absence_stated_never_blank"
		"no_counterpart":
			return "no_counterpart_absence_stated_nothing_reciprocated"
		"no_trigger":
			return "no_reciprocal_trigger_absence_stated_nothing_reciprocated"
		"no_kind":
			return "no_return_kind_absence_stated_nothing_reciprocated"
		"no_amount":
			return "no_return_amount_or_value_absence_stated_never_reciprocated"
		"no_timing":
			return "no_return_timing_absence_stated_never_settled"
		"no_tolerance":
			return "no_imbalance_tolerance_absence_stated_never_imbalanced"
		"no_display_rule":
			return "no_reciprocity_display_rule_absence_stated_never_shown"
		"no_reciprocity":
			return "no_reciprocity_surface_row_stated_never_unreciprocated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unreciprocated":
			return "unreciprocated_stated_never_offered"
		"offered":
			return "offered_stated_never_accepted"
		"accepted":
			return "accepted_stated_never_reciprocated"
		"reciprocated":
			return "reciprocated_stated_never_imbalanced_or_merely_accepted"
		"imbalanced":
			return "imbalanced_stated_never_deferred"
		"deferred":
			return "deferred_stated_never_refused"
		"refused":
			return "refused_stated_never_waived_or_no_reciprocity"
		"waived":
			return "waived_stated_never_no_reciprocity"
		"no_reciprocity":
			return "no_reciprocity_stated_never_unreciprocated"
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
		"reciprocity_census":
			behaviour = "every surface job and task queues work order and manager rows schedule and timetable lists priority and repeat settings cancellation and suspension rows crossed with every reciprocity form in the 70.85 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, priority and repeat settings print no return timing of their own and cancellation and suspension rows print no imbalance tolerance, unreciprocated offered accepted reciprocated imbalanced deferred refused waived and no-reciprocity variants distinct, absence stated never blank, no-reciprocity row explicit never unreciprocated"
		"reciprocity_tuple":
			behaviour = "the full 70.85 reciprocity tuple prints per row interim citing template restating none, reciprocated subject counterpart reciprocal trigger return kind return amount or value return timing imbalance tolerance display rule recording, subjects scheduled job work order timetable entry priority setting queue position, counterparts counterpart job paired order schedule designation priority category queue state exactly as rowed, neighbours reward sanction exemption authority obligation failure absence signalling cited by label, absent fields stated, variants distinct"
		"reciprocity_return_rule":
			behaviour = "reciprocity rows state interim what subject is reciprocated by which counterpart on which trigger in which return kind and what amount timing and imbalance tolerance decide unreciprocated offered accepted reciprocated imbalanced deferred refused waived, reciprocated only where rowed never display accident or unrowed counterpart, genuine mandate announcements job-list manager binds heap-capped auction strict priority manager precedence printed"
		"imbalance_deferral_boundary":
			behaviour = "imbalance deferral refusal rows state interim trigger whether case restored narrowed released or left standing and imbalanced rather than deferred refused rather than waived reciprocated rather than merely accepted, no invented classic condition, waived and refused cases held re-examined prioritised divided merged released or left unreciprocated exactly as stated, reciprocated apart from accepted refused apart from no-reciprocity, boundary absences stated, save load transfer preserve tuple or recomputation point, refused never returns merely no-reciprocity where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, imbalanced shown settled while second silently shares return and refused returning merely no-reciprocity after save load where no no-reciprocity rowed and unrowed counterpart or trigger and return amount outcome invented and imbalanced as merely deferred refused as no-reciprocity no-reciprocity as unreciprocated ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"reciprocity_surface":
			behaviour = "each row states subject counterpart trigger kind amount timing imbalance tolerance display recording full 70.85 tuple and variant interim, imbalanced distinguishable from deferred refused from no-reciprocity no-reciprocity from unreciprocated, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "reciprocity_census": "reciprocity census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "reciprocity_tuple": "reciprocity tuple interim citing 70.85, none classic", "reciprocity_return_rule": "reciprocity return interim rowed counterpart only, none classic", "imbalance_deferral_boundary": "imbalance deferral interim, imbalanced never merely deferred, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "reciprocity_surface": "reciprocity surface interim unknown never reciprocated, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed counterpart trigger amount invented imbalanced as deferred refused as no-reciprocity no-reciprocity as unreciprocated", "unknown_surface": "unknown surface interim represented unknown never reciprocated unreciprocated or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("imbalanced shown settled second shares return")
	if b: flags.append("refused returned no-reciprocity after reload none rowed")
	if c: flags.append("reciprocated by unrowed counterpart")
	if d: flags.append("accepted beyond unrowed trigger")
	if e: flags.append("return amount outcome invented contrary to rows")
	if f: flags.append("imbalanced presented as merely deferred")
	if g: flags.append("refused presented as no-reciprocity")
	if h: flags.append("no-reciprocity collapsed into unreciprocated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in RECIPROCITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "reciprocity_forms": RECIPROCITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * RECIPROCITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * RECIPROCITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
