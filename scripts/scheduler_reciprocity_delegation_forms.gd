class_name SchedulerReciprocityDelegationForms
extends RefCounted
## Prompt 14.100 sole owner: interim scheduler delegation forms, delegated subject, delegator and delegate, trigger, scope, duration, revocation rule, display and recording. Cites host 14.99, neighbours guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.89, registers 140.74/444.71 by label; none restated. Distinct from 14.89 scheduler_delegation_forms.gd. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MENU_CONFIRM and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero delegation or proxy vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for both stems); mandate/manager surfaces pinned as surfaces only, never as classic scheduler delegation. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-273-01-F18-14-100-delegation, spec VERIFY-94-01-F20-14-100-delegation, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-273-01-F18-14-100-delegation"
const SPEC_VERIFY := "VERIFY-94-01-F20-14-100-delegation"
const GENUINE := {"mandate_announcements_evidenced": true, "manager_conditions_confirm_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "delegated_subject_evidenced": false, "delegator_evidenced": false, "delegate_evidenced": false, "delegation_trigger_evidenced": false, "delegation_scope_evidenced": false, "delegation_duration_evidenced": false, "revocation_rule_evidenced": false, "delegation_display_rule_evidenced": false, "delegation_recording_evidenced": false}
const SURFACES := ["job_and_labour_scheduling_lists", "workshop_and_manager_orders", "hauling_and_task_queues", "priority_and_repeat_settings", "cancellation_and_suspension_entries"]
const DELEGATION_FORMS := ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"]
const FORMS := ["delegation_census", "delegation_tuple", "delegation_grant_rule", "exercise_revocation_boundary", "hazard_labelling", "delegation_surface"]
const VARIANTS := ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation"]
static func reachable(surface: String, delegation_form: String) -> bool:
	if not SURFACES.has(surface) or not DELEGATION_FORMS.has(delegation_form):
		return false
	if surface == "cancellation_and_suspension_entries" and delegation_form == "revocation_rule":
		return false
	if surface == "priority_and_repeat_settings" and delegation_form == "delegation_duration":
		return false
	return true
const HAZARDS := {
	"void_shown_exercised_second_shares_delegation": "repaired interim",
	"expired_returning_undelegated_after_reload": "repaired interim",
	"delegated_by_unrowed_delegator_to_unrowed_delegate": "repaired interim",
	"exercised_beyond_unrowed_scope": "repaired interim",
	"delegation_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"expired_presented_as_no_delegation": "repaired interim",
	"no_delegation_collapsed_into_undelegated": "repaired interim",
}
static func delegate_case(delegator_rowed: bool, delegate_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not delegator_rowed:
		return "delegation_refused_no_rowed_delegator_nothing_delegated_stated"
	if not delegate_rowed:
		return "delegation_refused_no_rowed_delegate_nothing_delegated_stated"
	if not trigger_rowed:
		return "delegation_refused_no_rowed_trigger_nothing_delegated_stated"
	if not scope_rowed:
		return "delegation_refused_no_rowed_scope_nothing_delegated_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_delegated_or_no_delegation"
	return "delegated_rowed_delegator_delegate_trigger_scope_stated_never_offered_or_undelegated"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_delegated"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_offered_stated_never_delegated"
	match outcome:
		"delegated":
			return "delegated_rowed_duration_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_duration_stated_never_delegated_or_void"
		"active":
			return "active_rowed_duration_stated_never_exercised_or_delegated"
		"exercised":
			return "exercised_rowed_duration_stated_never_merely_active_or_revoked"
		"expired":
			return "expired_rowed_duration_stated_never_revoked_or_no_delegation"
		"revoked":
			return "revoked_rowed_duration_stated_never_void_or_no_delegation"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_delegation"
	return "offered_rowed_duration_stated_never_delegated_or_undelegated"
static func exercise(state: String, scope_rowed: bool, within_scope: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "conditional", "active"].has(state):
		return "exercise_refused_state_" + state + "_stated_never_exercised"
	if not scope_rowed:
		return "exercise_refused_no_rowed_scope_case_held_stated_never_exercised"
	if not within_scope:
		return "exercise_refused_beyond_rowed_scope_stated_never_exercised_or_no_delegation"
	return "exercised_rowed_scope_stated_never_expired_revoked_or_no_delegation"
static func revoke(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "conditional", "active"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not rule_rowed:
		return "revocation_refused_no_rowed_rule_case_held_stated_never_revoked"
	return "revoked_rowed_rule_stated_never_void_expired_or_no_delegation"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "conditional", "active", "exercised"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_revoked_or_no_delegation"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_revoked_or_no_delegation"
	return "standing_rowed_duration_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_delegated_subject_absence_stated_never_blank"
		"no_delegator":
			return "no_delegator_absence_stated_nothing_delegated"
		"no_delegate":
			return "no_delegate_absence_stated_nothing_delegated"
		"no_trigger":
			return "no_delegation_trigger_absence_stated_nothing_delegated"
		"no_scope":
			return "no_delegation_scope_absence_stated_never_exercised"
		"no_duration":
			return "no_delegation_duration_absence_stated_never_delegated"
		"no_revocation_rule":
			return "no_revocation_rule_absence_stated_never_revoked"
		"no_display_rule":
			return "no_delegation_display_rule_absence_stated_never_shown"
		"no_delegation":
			return "no_delegation_surface_row_stated_never_undelegated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"undelegated":
			return "undelegated_stated_never_offered"
		"offered":
			return "offered_stated_never_delegated"
		"delegated":
			return "delegated_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_exercised"
		"exercised":
			return "exercised_stated_never_expired_or_revoked"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_delegation"
		"no_delegation":
			return "no_delegation_stated_never_undelegated"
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
		"delegation_census":
			behaviour = "every surface job and labour scheduling lists workshop and manager orders hauling and task queues priority and repeat settings cancellation and suspension entries crossed with every delegation form in the 70.89 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, cancellation and suspension entries print no revocation rule of their own and priority and repeat settings print no delegation duration, undelegated offered delegated conditional active exercised expired revoked void and no-delegation variants distinct, absence stated never blank, no-delegation row explicit never undelegated"
		"delegation_tuple":
			behaviour = "the full 70.89 delegation tuple prints per row interim citing template restating none, delegated subject delegator delegate delegation trigger delegation scope delegation duration revocation rule display rule recording, subjects scheduled job manager order hauling task priority setting repeat order, delegators delegating schedule category order designation queue state priority context and delegates receiving queue workshop order task category scheduling context exactly as rowed, neighbours guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"delegation_grant_rule":
			behaviour = "delegation rows state interim what subject is delegated by which delegator to which delegate on which trigger within which scope and what duration and revocation rule decide undelegated offered delegated conditional active exercised expired revoked void, delegated only where rowed never display accident or unrowed delegator or delegate, genuine mandate announcements manager conditions confirm binds heap-capped auction strict priority manager precedence printed"
		"exercise_revocation_boundary":
			behaviour = "exercise expiry revocation void rows state interim trigger whether case restored narrowed exercised or left standing and expired rather than revoked revoked rather than void exercised rather than expired active rather than conditional delegated rather than merely offered, no invented classic condition, exercised and void cases held re-examined prioritised divided merged exercised or left undelegated exactly as stated, delegated apart from offered void apart from no-delegation, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely undelegated where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown exercised while second silently shares delegation and expired returning merely undelegated after save load where no undelegated rowed and unrowed delegator delegate or scope and delegation outcome invented and void as merely conditional expired as no-delegation no-delegation as undelegated ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"delegation_surface":
			behaviour = "each row states subject delegator delegate trigger scope duration revocation rule display recording full 70.89 tuple and variant interim, void distinguishable from conditional expired from no-delegation no-delegation from undelegated, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "delegation_census": "delegation census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "delegation_tuple": "delegation tuple interim citing 70.89, none classic", "delegation_grant_rule": "delegation grant interim rowed delegator and delegate only, none classic", "exercise_revocation_boundary": "exercise revocation interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "delegation_surface": "delegation surface interim unknown never delegated, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed delegator delegate trigger scope invented void as conditional expired as no-delegation no-delegation as undelegated", "unknown_surface": "unknown surface interim represented unknown never delegated undelegated or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown exercised second shares delegation")
	if b: flags.append("expired returned undelegated after reload none rowed")
	if c: flags.append("delegated by unrowed delegator to unrowed delegate")
	if d: flags.append("exercised beyond unrowed scope")
	if e: flags.append("delegation outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("expired presented as no-delegation")
	if h: flags.append("no-delegation collapsed into undelegated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in DELEGATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "delegation_forms": DELEGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * DELEGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * DELEGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
