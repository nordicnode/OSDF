class_name SchedulerGuaranteeForms
extends RefCounted
## Prompt 14.99 sole owner: interim scheduler guarantee forms, guaranteed subject and guarantor, trigger, scope, coverage, duration, claim rule, display and recording. Cites host 14.98, neighbours commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.88, registers 140.73/444.70 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MENU_CONFIRM and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero guarantee or warranty vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for both words); mandate/manager surfaces pinned as surfaces only, never as classic scheduler guarantee. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-272-01-F18-14-99-guarantee, spec VERIFY-93-01-F20-14-99-guarantee, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-272-01-F18-14-99-guarantee"
const SPEC_VERIFY := "VERIFY-93-01-F20-14-99-guarantee"
const GENUINE := {"mandate_announcements_evidenced": true, "manager_conditions_confirm_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "guaranteed_subject_evidenced": false, "guarantor_evidenced": false, "guarantee_trigger_evidenced": false, "guarantee_scope_evidenced": false, "guarantee_coverage_evidenced": false, "guarantee_duration_evidenced": false, "claim_rule_evidenced": false, "guarantee_display_rule_evidenced": false, "guarantee_recording_evidenced": false}
const SURFACES := ["job_queue_and_schedule_rows", "workshop_order_listings", "manager_and_work_order_entries", "priority_and_repeat_states", "cancellation_and_completion_totals"]
const GUARANTEE_FORMS := ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"]
const FORMS := ["guarantee_census", "guarantee_tuple", "guarantee_grant_rule", "claim_honour_boundary", "hazard_labelling", "guarantee_surface"]
const VARIANTS := ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee"]
static func reachable(surface: String, guarantee_form: String) -> bool:
	if not SURFACES.has(surface) or not GUARANTEE_FORMS.has(guarantee_form):
		return false
	if surface == "cancellation_and_completion_totals" and guarantee_form == "claim_rule":
		return false
	if surface == "priority_and_repeat_states" and guarantee_form == "guarantee_duration":
		return false
	return true
const HAZARDS := {
	"void_shown_honoured_second_shares_guarantee": "repaired interim",
	"expired_returning_unguaranteed_after_reload": "repaired interim",
	"guaranteed_by_unrowed_guarantor": "repaired interim",
	"claimed_beyond_unrowed_scope_coverage": "repaired interim",
	"guarantee_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"expired_presented_as_no_guarantee": "repaired interim",
	"no_guarantee_collapsed_into_unguaranteed": "repaired interim",
}
static func guarantee(guarantor_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope_coverage: bool) -> String:
	if not guarantor_rowed:
		return "guarantee_refused_no_rowed_guarantor_nothing_guaranteed_stated"
	if not trigger_rowed:
		return "guarantee_refused_no_rowed_trigger_nothing_guaranteed_stated"
	if not scope_rowed:
		return "guarantee_refused_no_rowed_scope_nothing_guaranteed_stated"
	if not within_scope_coverage:
		return "refused_beyond_rowed_scope_coverage_stated_never_guaranteed_or_no_guarantee"
	return "guaranteed_rowed_guarantor_trigger_scope_stated_never_offered_or_unguaranteed"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_guaranteed"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_offered_stated_never_guaranteed"
	match outcome:
		"guaranteed":
			return "guaranteed_rowed_duration_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_duration_stated_never_guaranteed_or_void"
		"active":
			return "active_rowed_duration_stated_never_claimed_or_guaranteed"
		"claimed":
			return "claimed_rowed_duration_stated_never_merely_active_or_honoured"
		"honoured":
			return "honoured_rowed_duration_stated_never_merely_claimed_or_void"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_guarantee"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_guarantee"
	return "offered_rowed_duration_stated_never_guaranteed_or_unguaranteed"
static func claim(state: String, rule_rowed: bool, within_scope_coverage: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["guaranteed", "conditional", "active"].has(state):
		return "claim_refused_state_" + state + "_stated_never_claimed"
	if not rule_rowed:
		return "claim_refused_no_rowed_rule_case_held_stated_never_claimed"
	if not within_scope_coverage:
		return "claim_refused_beyond_rowed_scope_coverage_stated_never_claimed_or_no_guarantee"
	return "claimed_rowed_rule_stated_never_honoured_expired_or_no_guarantee"
static func honour(state: String, coverage_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "claimed":
		return "honour_refused_state_" + state + "_stated_never_honoured"
	if not coverage_rowed:
		return "honour_refused_no_rowed_coverage_case_held_claimed_stated_never_honoured"
	return "honoured_rowed_coverage_stated_never_merely_claimed_void_or_no_guarantee"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["guaranteed", "conditional", "active", "claimed"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_guarantee"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["guaranteed", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_guarantee"
	return "standing_rowed_duration_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_guaranteed_subject_absence_stated_never_blank"
		"no_guarantor":
			return "no_guarantor_absence_stated_nothing_guaranteed"
		"no_trigger":
			return "no_guarantee_trigger_absence_stated_nothing_guaranteed"
		"no_scope":
			return "no_guarantee_scope_absence_stated_nothing_guaranteed"
		"no_coverage":
			return "no_guarantee_coverage_absence_stated_never_honoured"
		"no_duration":
			return "no_guarantee_duration_absence_stated_never_guaranteed"
		"no_claim_rule":
			return "no_claim_rule_absence_stated_never_claimed"
		"no_display_rule":
			return "no_guarantee_display_rule_absence_stated_never_shown"
		"no_guarantee":
			return "no_guarantee_surface_row_stated_never_unguaranteed"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unguaranteed":
			return "unguaranteed_stated_never_offered"
		"offered":
			return "offered_stated_never_guaranteed"
		"guaranteed":
			return "guaranteed_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_claimed"
		"claimed":
			return "claimed_stated_never_honoured"
		"honoured":
			return "honoured_stated_never_expired_or_void"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_guarantee"
		"no_guarantee":
			return "no_guarantee_stated_never_unguaranteed"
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
		"guarantee_census":
			behaviour = "every surface job queue and schedule rows workshop order listings manager and work-order entries priority and repeat states cancellation and completion totals crossed with every guarantee form in the 70.88 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, cancellation and completion totals print no claim rule of their own and priority and repeat states print no guarantee duration, unguaranteed offered guaranteed conditional active claimed honoured expired void and no-guarantee variants distinct, absence stated never blank, no-guarantee row explicit never unguaranteed"
		"guarantee_tuple":
			behaviour = "the full 70.88 guarantee tuple prints per row interim citing template restating none, guaranteed subject guarantor guarantee trigger guarantee scope guarantee coverage guarantee duration claim rule display rule recording, subjects schedule row work order queue entry priority state completion total, guarantors guaranteeing scheduler owner manager designation order assignment priority category queue state exactly as rowed, neighbours commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"guarantee_grant_rule":
			behaviour = "guarantee rows state interim what subject is guaranteed by which guarantor on which trigger within which scope and coverage and what duration and claim rule decide unguaranteed offered guaranteed conditional active claimed honoured expired void, guaranteed only where rowed never display accident or unrowed guarantor, genuine mandate announcements manager conditions confirm binds heap-capped auction strict priority manager precedence printed"
		"claim_honour_boundary":
			behaviour = "claim honour expiry void rows state interim trigger whether case restored narrowed compensated replaced or left standing and expired rather than void void rather than conditional honoured rather than merely claimed active rather than conditional guaranteed rather than merely offered, no invented classic condition, claimed and void cases held re-examined prioritised divided merged released or left unguaranteed exactly as stated, guaranteed apart from offered void apart from no-guarantee, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unguaranteed where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown honoured while second silently shares guarantee and expired returning merely unguaranteed after save load where no unguaranteed rowed and unrowed guarantor or scope coverage and guarantee outcome invented and void as merely conditional expired as no-guarantee no-guarantee as unguaranteed ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"guarantee_surface":
			behaviour = "each row states subject guarantor trigger scope coverage duration claim rule display recording full 70.88 tuple and variant interim, void distinguishable from conditional expired from no-guarantee no-guarantee from unguaranteed, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "guarantee_census": "guarantee census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "guarantee_tuple": "guarantee tuple interim citing 70.88, none classic", "guarantee_grant_rule": "guarantee grant interim rowed guarantor only, none classic", "claim_honour_boundary": "claim honour interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "guarantee_surface": "guarantee surface interim unknown never guaranteed, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed guarantor trigger scope invented void as conditional expired as no-guarantee no-guarantee as unguaranteed", "unknown_surface": "unknown surface interim represented unknown never guaranteed unguaranteed or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown honoured second shares guarantee")
	if b: flags.append("expired returned unguaranteed after reload none rowed")
	if c: flags.append("guaranteed by unrowed guarantor")
	if d: flags.append("claimed beyond unrowed scope coverage")
	if e: flags.append("guarantee outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("expired presented as no-guarantee")
	if h: flags.append("no-guarantee collapsed into unguaranteed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in GUARANTEE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "guarantee_forms": GUARANTEE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * GUARANTEE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * GUARANTEE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
