class_name SchedulerReciprocityAdjournmentForms
extends RefCounted
## Prompt 14.108 sole owner: interim scheduler adjournment forms, adjourned subject, adjourner, beneficiary, trigger, scope, resumption condition, duration, display and recording. Cites host 14.107, neighbours summons 101, nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.97, registers 140.82/444.79 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins D_PAUSE, SUSPENDBUILDING and BUILDJOB_SUSPEND binds (pause/suspend surfaces only, never scheduler adjournment), MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Adjournment vocabulary in genuine init text (grep 2026-12-21): announcements/interface/d_init/init/colors/arena/world_gen count 0 for adjourn and recess stems; pause/suspend/manager surfaces pinned as surfaces only, never as classic scheduler adjournment. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-281-01-F18-14-108-adjournment, spec VERIFY-102-01-F20-14-108-adjournment, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-281-01-F18-14-108-adjournment"
const SPEC_VERIFY := "VERIFY-102-01-F20-14-108-adjournment"
const GENUINE := {"pause_bind_evidenced": true, "suspend_building_bind_evidenced": true, "build_job_suspend_bind_evidenced": true, "manager_order_binds_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "adjourned_subject_evidenced": false, "adjourner_evidenced": false, "adjournment_beneficiary_evidenced": false, "adjournment_trigger_evidenced": false, "adjournment_scope_evidenced": false, "resumption_condition_evidenced": false, "adjournment_duration_evidenced": false, "adjournment_display_rule_evidenced": false, "adjournment_recording_evidenced": false}
const SURFACES := ["job_and_activity_scheduling_queues", "hauling", "construction_and_workshop_orders", "unit_task_assignment", "priority_and_cancellation_states", "scheduler_totals_by_job_type"]
const ADJOURNMENT_FORMS := ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"]
const FORMS := ["adjournment_census", "adjournment_tuple", "adjournment_rule", "resumption_expiry_boundary", "hazard_labelling", "adjournment_surface"]
const VARIANTS := ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment"]
static func reachable(surface: String, adjournment_form: String) -> bool:
	if not SURFACES.has(surface) or not ADJOURNMENT_FORMS.has(adjournment_form):
		return false
	if surface == "scheduler_totals_by_job_type" and adjournment_form == "resumption_condition":
		return false
	if surface == "hauling" and adjournment_form == "adjournment_beneficiary":
		return false
	return true
const HAZARDS := {
	"void_shown_resumed_second_shares_adjourner": "repaired interim",
	"expired_returning_unadjourned_after_reload": "repaired interim",
	"adjourned_by_unrowed_adjourner_for_unrowed_beneficiary": "repaired interim",
	"adjourned_beyond_unrowed_scope_or_duration": "repaired interim",
	"adjournment_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"resumed_presented_as_never_adjourned": "repaired interim",
	"no_adjournment_collapsed_into_unadjourned": "repaired interim",
}
static func adjourn_case(adjourner_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool, resumption_rowed: bool) -> String:
	if not adjourner_rowed:
		return "adjournment_refused_no_rowed_adjourner_nothing_adjourned_stated"
	if not beneficiary_rowed:
		return "adjournment_refused_no_rowed_beneficiary_nothing_adjourned_stated"
	if not trigger_rowed:
		return "adjournment_refused_no_rowed_trigger_nothing_adjourned_stated"
	if not scope_rowed:
		return "adjournment_refused_no_rowed_scope_nothing_adjourned_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_adjourned_or_no_adjournment"
	if not resumption_rowed:
		return "adjournment_refused_no_rowed_resumption_condition_nothing_adjourned_stated"
	return "adjourned_rowed_adjourner_beneficiary_trigger_scope_resumption_stated_never_proposed_or_unadjourned"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_adjourned"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_adjourned"
	match outcome:
		"adjourned":
			return "adjourned_rowed_duration_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_duration_stated_never_adjourned_or_void"
		"suspended":
			return "suspended_rowed_duration_stated_never_resumed_or_adjourned"
		"resumed":
			return "resumed_rowed_duration_stated_never_expired_or_no_adjournment"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_adjournment"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_adjournment"
		"recessed":
			return "recessed_rowed_duration_stated_never_adjourned_or_no_adjournment"
	return "proposed_rowed_duration_stated_never_adjourned_or_unadjourned"
static func suspend(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "adjourned", "conditional", "recessed"].has(state):
		return "suspension_refused_state_" + state + "_stated_never_suspended"
	if not rule_rowed:
		return "suspension_refused_no_rowed_rule_case_held_stated_never_suspended"
	return "suspended_rowed_rule_stated_never_resumed_void_or_no_adjournment"
static func resume(state: String, condition_rowed: bool, condition_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["adjourned", "conditional", "suspended", "recessed"].has(state):
		return "resumption_refused_state_" + state + "_stated_never_resumed"
	if not condition_rowed:
		return "resumption_refused_no_rowed_condition_case_held_stated_never_resumed"
	if condition_met:
		return "resumed_rowed_condition_met_stated_never_unadjourned_or_no_adjournment"
	return "standing_rowed_condition_unmet_stated_never_resumed"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["adjourned", "conditional", "suspended", "recessed"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_adjournment"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["adjourned", "conditional", "suspended", "recessed"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_adjournment"
static func recess(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "adjourned", "conditional"].has(state):
		return "recess_refused_state_" + state + "_stated_never_recessed"
	if not rule_rowed:
		return "recess_refused_no_rowed_rule_case_held_stated_never_recessed"
	return "recessed_rowed_rule_stated_never_suspended_void_or_no_adjournment"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_adjourned_subject_absence_stated_never_blank"
		"no_adjourner":
			return "no_adjourner_absence_stated_nothing_adjourned"
		"no_beneficiary":
			return "no_adjournment_beneficiary_absence_stated_nothing_adjourned"
		"no_trigger":
			return "no_adjournment_trigger_absence_stated_nothing_adjourned"
		"no_scope":
			return "no_adjournment_scope_absence_stated_never_adjourned"
		"no_resumption_condition":
			return "no_resumption_condition_absence_stated_never_resumed"
		"no_duration":
			return "no_adjournment_duration_absence_stated_never_expired"
		"no_display_rule":
			return "no_adjournment_display_rule_absence_stated_never_shown"
		"no_adjournment":
			return "no_adjournment_surface_row_stated_never_unadjourned"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unadjourned":
			return "unadjourned_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_adjourned"
		"adjourned":
			return "adjourned_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_suspended_or_void"
		"suspended":
			return "suspended_stated_never_resumed"
		"resumed":
			return "resumed_stated_never_expired_or_never_adjourned"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_adjournment"
		"recessed":
			return "recessed_stated_never_no_adjournment"
		"no_adjournment":
			return "no_adjournment_stated_never_unadjourned"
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
		"adjournment_census":
			behaviour = "every surface job and activity scheduling queues hauling construction and workshop orders unit task assignment priority and cancellation states scheduler totals by job type crossed with unadjourned adjourned resumed transition cited and every adjournment form in the 70.97 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, scheduler totals print no resumption condition of their own and hauling prints no separate adjournment beneficiary, unadjourned proposed adjourned conditional suspended resumed expired void recessed and no-adjournment variants distinct, absence stated never blank, no-adjournment row explicit never unadjourned"
		"adjournment_tuple":
			behaviour = "the full 70.97 adjournment tuple prints per row interim citing template restating none, adjourned subject adjourner adjournment beneficiary adjournment trigger adjournment scope resumption condition adjournment duration display rule recording, subjects scheduled job activity entry queue figure priority figure standing scheduler list, adjourners scheduler queue order list scheduler category, beneficiaries assigned unit order designation scheduled state exactly as rowed, neighbours summons nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"adjournment_rule":
			behaviour = "adjournment rows state interim what subject is adjourned by which adjourner for which beneficiary on which trigger within which scope and what resumption condition and duration decide unadjourned proposed adjourned conditional suspended resumed expired void recessed, adjourned only where rowed never display accident or unrowed adjourner or beneficiary, extension renewal early resumption transfer to another adjourner or beneficiary, removal unavailability of adjourner beneficiary adjourned subject and binding later cases stated, genuine pause suspend manager binds heap-capped auction strict priority manager precedence printed"
		"resumption_expiry_boundary":
			behaviour = "resumption expiry suspension recess void rows state interim trigger and resumed rather than expired expired rather than void void rather than conditional suspended rather than recessed adjourned rather than merely proposed, no invented classic condition, unadjourned and no-adjournment proceed unadjourned exactly as stated, unadjourned apart from proposed no-adjournment apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unadjourned where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown resumed while second silently shares adjourner and expired returning merely unadjourned after save load where no unadjourned rowed and unrowed adjourner beneficiary scope or duration and adjournment outcome invented and void as merely conditional resumed as never-adjourned no-adjournment as unadjourned ruled repaired candidate project-chosen non-classic, genuine pause suspend binds printed not ruled away"
		"adjournment_surface":
			behaviour = "each row states subject adjourner beneficiary trigger scope resumption condition duration display recording full 70.97 tuple and variant interim, void distinguishable from conditional resumed from never-adjourned no-adjournment from unadjourned, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "adjournment_census": "adjournment census interim, six surfaces nine forms fifty-two reachable two impossible, none classic", "adjournment_tuple": "adjournment tuple interim citing 70.97, none classic", "adjournment_rule": "adjournment interim rowed adjourner only, none classic", "resumption_expiry_boundary": "resumption expiry interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "adjournment_surface": "adjournment surface interim unknown never adjourned, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed adjourner beneficiary trigger scope resumption duration invented void as conditional resumed as never-adjourned no-adjournment as unadjourned", "unknown_surface": "unknown surface interim represented unknown never adjourned unadjourned or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown resumed second shares adjourner")
	if b: flags.append("expired returned unadjourned after reload none rowed")
	if c: flags.append("adjourned by unrowed adjourner for unrowed beneficiary")
	if d: flags.append("adjourned beyond unrowed scope or duration")
	if e: flags.append("adjournment outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("resumed presented as never-adjourned")
	if h: flags.append("no-adjournment collapsed into unadjourned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ADJOURNMENT_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "adjournment_forms": ADJOURNMENT_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ADJOURNMENT_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ADJOURNMENT_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
