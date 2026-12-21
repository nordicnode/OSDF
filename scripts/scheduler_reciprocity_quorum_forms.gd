class_name SchedulerReciprocityQuorumForms
extends RefCounted
## Prompt 14.109 sole owner: interim scheduler quorum forms, quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration, display and recording. Cites host 14.108, neighbours adjournment 102, summons 101, nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.98, registers 140.83/444.80 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins D_PAUSE, SUSPENDBUILDING and BUILDJOB_SUSPEND binds (pause/suspend surfaces only, never scheduler quorum), MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Quorum vocabulary in genuine init text (grep 2026-12-21): announcements/interface/d_init/init/colors/arena/world_gen count 0 for quorum stem; pause/suspend/manager surfaces pinned as surfaces only, never as classic scheduler quorum. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-282-01-F18-14-109-quorum, spec VERIFY-103-01-F20-14-109-quorum, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-282-01-F18-14-109-quorum"
const SPEC_VERIFY := "VERIFY-103-01-F20-14-109-quorum"
const GENUINE := {"pause_bind_evidenced": true, "suspend_building_bind_evidenced": true, "build_job_suspend_bind_evidenced": true, "manager_order_binds_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "quorum_subject_evidenced": false, "quorum_counter_evidenced": false, "quorum_beneficiary_evidenced": false, "quorum_trigger_evidenced": false, "quorum_scope_evidenced": false, "quorum_threshold_evidenced": false, "quorum_duration_evidenced": false, "quorum_display_rule_evidenced": false, "quorum_recording_evidenced": false}
const SURFACES := ["job_and_activity_scheduling_queues", "hauling", "construction_and_workshop_orders", "unit_task_assignment", "priority_and_cancellation_states", "scheduler_totals_by_job_type"]
const QUORUM_FORMS := ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"]
const FORMS := ["quorum_census", "quorum_tuple", "quorum_rule", "threshold_lapse_boundary", "hazard_labelling", "quorum_surface"]
const VARIANTS := ["unquorate", "proposed", "quorate", "conditional", "suspended", "lapsed", "expired", "void", "recessed", "no_quorum"]
static func reachable(surface: String, quorum_form: String) -> bool:
	if not SURFACES.has(surface) or not QUORUM_FORMS.has(quorum_form):
		return false
	if surface == "scheduler_totals_by_job_type" and quorum_form == "quorum_threshold":
		return false
	if surface == "hauling" and quorum_form == "quorum_beneficiary":
		return false
	return true
const HAZARDS := {
	"void_shown_quorate_second_shares_counter": "repaired interim",
	"expired_returning_unquorate_after_reload": "repaired interim",
	"counted_by_unrowed_counter_for_unrowed_beneficiary": "repaired interim",
	"quorate_beyond_unrowed_scope_threshold_or_duration": "repaired interim",
	"quorum_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"lapsed_presented_as_never_quorate": "repaired interim",
	"no_quorum_collapsed_into_unquorate": "repaired interim",
}
static func count_case(counter_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool, threshold_rowed: bool, threshold_met: bool) -> String:
	if not counter_rowed:
		return "quorum_refused_no_rowed_counter_nothing_counted_stated"
	if not beneficiary_rowed:
		return "quorum_refused_no_rowed_beneficiary_nothing_counted_stated"
	if not trigger_rowed:
		return "quorum_refused_no_rowed_trigger_nothing_counted_stated"
	if not scope_rowed:
		return "quorum_refused_no_rowed_scope_nothing_counted_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_quorate_or_no_quorum"
	if not threshold_rowed:
		return "quorum_refused_no_rowed_threshold_nothing_counted_stated"
	if not threshold_met:
		return "unquorate_rowed_threshold_unmet_stated_never_quorate_or_no_quorum"
	return "quorate_rowed_counter_beneficiary_trigger_scope_threshold_stated_never_proposed_or_unquorate"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_quorate"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_quorate"
	match outcome:
		"quorate":
			return "quorate_rowed_duration_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_duration_stated_never_quorate_or_void"
		"suspended":
			return "suspended_rowed_duration_stated_never_lapsed_or_quorate"
		"lapsed":
			return "lapsed_rowed_duration_stated_never_expired_or_no_quorum"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_quorum"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_quorum"
		"recessed":
			return "recessed_rowed_duration_stated_never_quorate_or_no_quorum"
	return "proposed_rowed_duration_stated_never_quorate_or_unquorate"
static func suspend(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "quorate", "conditional", "recessed"].has(state):
		return "suspension_refused_state_" + state + "_stated_never_suspended"
	if not rule_rowed:
		return "suspension_refused_no_rowed_rule_case_held_stated_never_suspended"
	return "suspended_rowed_rule_stated_never_lapsed_void_or_no_quorum"
static func lapse(state: String, threshold_rowed: bool, threshold_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["quorate", "conditional", "suspended", "recessed"].has(state):
		return "lapse_refused_state_" + state + "_stated_never_lapsed"
	if not threshold_rowed:
		return "lapse_refused_no_rowed_threshold_case_held_stated_never_lapsed"
	if threshold_met:
		return "standing_rowed_threshold_met_stated_never_lapsed"
	return "lapsed_rowed_threshold_unmet_stated_never_unquorate_or_no_quorum"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["quorate", "conditional", "suspended", "recessed"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_quorum"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["quorate", "conditional", "suspended", "recessed"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_quorum"
static func recess(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "quorate", "conditional"].has(state):
		return "recess_refused_state_" + state + "_stated_never_recessed"
	if not rule_rowed:
		return "recess_refused_no_rowed_rule_case_held_stated_never_recessed"
	return "recessed_rowed_rule_stated_never_suspended_void_or_no_quorum"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_quorum_subject_absence_stated_never_blank"
		"no_counter":
			return "no_quorum_counter_absence_stated_nothing_counted"
		"no_beneficiary":
			return "no_quorum_beneficiary_absence_stated_nothing_counted"
		"no_trigger":
			return "no_quorum_trigger_absence_stated_nothing_counted"
		"no_scope":
			return "no_quorum_scope_absence_stated_never_quorate"
		"no_threshold":
			return "no_quorum_threshold_absence_stated_never_quorate"
		"no_duration":
			return "no_quorum_duration_absence_stated_never_expired"
		"no_display_rule":
			return "no_quorum_display_rule_absence_stated_never_shown"
		"no_quorum":
			return "no_quorum_surface_row_stated_never_unquorate"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unquorate":
			return "unquorate_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_quorate"
		"quorate":
			return "quorate_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_suspended_or_void"
		"suspended":
			return "suspended_stated_never_lapsed"
		"lapsed":
			return "lapsed_stated_never_expired_or_never_quorate"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_quorum"
		"recessed":
			return "recessed_stated_never_no_quorum"
		"no_quorum":
			return "no_quorum_stated_never_unquorate"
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
		"quorum_census":
			behaviour = "every surface job scheduler list workshop order manager order repeat order queue position completion totals crossed with unquorate quorate lapsed transition cited and every quorum form in the 70.98 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, scheduler totals print no quorum threshold of their own and hauling prints no separate quorum beneficiary, unquorate proposed quorate conditional suspended lapsed expired void recessed and no-quorum variants distinct, absence stated never blank, no-quorum row explicit never unquorate"
		"quorum_tuple":
			behaviour = "the full 70.98 quorum tuple prints per row interim citing template restating none, quorum subject quorum counter quorum beneficiary quorum trigger quorum scope quorum threshold quorum duration display rule recording, subjects scheduled entry order entry queue figure repeat figure standing schedule list, counters workshop designation manager list order category, beneficiaries original order schedule designation queue state exactly as rowed, neighbours adjournment summons nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"quorum_rule":
			behaviour = "quorum rows state interim what subject requires a quorum counted by which quorum counter for which beneficiary on which trigger within which scope and what threshold and duration decide unquorate proposed quorate conditional suspended lapsed expired void recessed, quorate only where rowed never display accident or unrowed counter or beneficiary, recessed count differing from full quorum in scope threshold or duration stated, removal unavailability of counter beneficiary quorum subject and binding later cases stated, genuine pause suspend manager binds heap-capped auction strict priority manager precedence printed"
		"threshold_lapse_boundary":
			behaviour = "threshold lapse expiry suspension recess void rows state interim trigger and lapsed rather than expired expired rather than void void rather than conditional suspended rather than recessed quorate rather than merely proposed, no invented classic threshold, unquorate and no-quorum proceed without a quorum exactly as stated, unquorate apart from proposed no-quorum apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unquorate where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown quorate while second silently shares quorum counter and expired returning merely unquorate after save load where no unquorate rowed and unrowed counter beneficiary scope threshold or duration and quorum outcome invented and void as merely conditional lapsed as never-quorate no-quorum as unquorate ruled repaired candidate project-chosen non-classic, genuine pause suspend binds printed not ruled away"
		"quorum_surface":
			behaviour = "each row states subject counter beneficiary trigger scope threshold duration display recording full 70.98 tuple and variant interim, void distinguishable from conditional lapsed from never-quorate no-quorum from unquorate, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "quorum_census": "quorum census interim, six surfaces nine forms fifty-two reachable two impossible, none classic", "quorum_tuple": "quorum tuple interim citing 70.98, none classic", "quorum_rule": "quorum interim rowed counter only, none classic", "threshold_lapse_boundary": "threshold lapse interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "quorum_surface": "quorum surface interim unknown never quorate, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed counter beneficiary trigger scope threshold duration invented void as conditional lapsed as never-quorate no-quorum as unquorate", "unknown_surface": "unknown surface interim represented unknown never quorate unquorate or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown quorate second shares counter")
	if b: flags.append("expired returned unquorate after reload none rowed")
	if c: flags.append("counted by unrowed counter for unrowed beneficiary")
	if d: flags.append("quorate beyond unrowed scope threshold or duration")
	if e: flags.append("quorum outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("lapsed presented as never-quorate")
	if h: flags.append("no-quorum collapsed into unquorate")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in QUORUM_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "quorum_forms": QUORUM_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * QUORUM_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * QUORUM_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
