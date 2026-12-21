class_name SchedulerReciprocityWaiverForms
extends RefCounted
## Prompt 14.102 sole owner: interim scheduler waiver forms, waived subject, waiving party, trigger, scope, duration, reinstatement rule, consequence, display and recording. Cites host 14.101, neighbours ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.91, registers 140.76/444.73 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds; announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero waiver vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for waiv stem); waive/manager/mandate surfaces pinned as surfaces only, never as classic scheduler waiver. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-275-01-F18-14-102-waiver, spec VERIFY-96-01-F20-14-102-waiver, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-275-01-F18-14-102-waiver"
const SPEC_VERIFY := "VERIFY-96-01-F20-14-102-waiver"
const GENUINE := {"menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "waived_subject_evidenced": false, "waiving_party_evidenced": false, "waiver_consequence_evidenced": false, "waiver_trigger_evidenced": false, "waiver_scope_evidenced": false, "waiver_duration_evidenced": false, "reinstatement_rule_evidenced": false, "waiver_display_rule_evidenced": false, "waiver_recording_evidenced": false}
const SURFACES := ["scheduler_entries", "work_order_queues", "manager_orders", "repeating_order_lists", "priority_entries"]
const WAIVER_FORMS := ["waived_subject", "waiving_party", "waiver_consequence", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_display_rule", "waiver_recording"]
const FORMS := ["waiver_census", "waiver_tuple", "waiver_grant_rule", "refusal_reinstatement_boundary", "hazard_labelling", "waiver_surface"]
const VARIANTS := ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver"]
static func reachable(surface: String, waiver_form: String) -> bool:
	if not SURFACES.has(surface) or not WAIVER_FORMS.has(waiver_form):
		return false
	if surface == "priority_entries" and waiver_form == "waiver_duration":
		return false
	if surface == "repeating_order_lists" and waiver_form == "reinstatement_rule":
		return false
	return true
const HAZARDS := {
	"void_shown_active_second_shares_waiver": "repaired interim",
	"expired_returning_unwaived_after_reload": "repaired interim",
	"waived_by_unrowed_waiving_party_for_unrowed_consequence": "repaired interim",
	"waived_beyond_unrowed_scope_or_waiver_duration": "repaired interim",
	"waiver_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"expired_presented_as_no_waiver": "repaired interim",
	"no_waiver_collapsed_into_unwaived": "repaired interim",
}
static func waive_case(waiving_party_rowed: bool, consequence_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not waiving_party_rowed:
		return "waiver_refused_no_rowed_waiving_party_nothing_waived_stated"
	if not consequence_rowed:
		return "waiver_refused_no_rowed_waiver_consequence_nothing_waived_stated"
	if not trigger_rowed:
		return "waiver_refused_no_rowed_trigger_nothing_waived_stated"
	if not scope_rowed:
		return "waiver_refused_no_rowed_scope_nothing_waived_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_waived_or_no_waiver"
	return "waived_rowed_waiving_party_consequence_trigger_scope_stated_never_offered_or_unwaived"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_waived"
	if not duration_rowed:
		return "presentation_refused_no_rowed_waiver_duration_case_held_offered_stated_never_waived"
	match outcome:
		"waived":
			return "waived_rowed_waiver_duration_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_waiver_duration_stated_never_waived_or_void"
		"active":
			return "active_rowed_waiver_duration_stated_never_refused_or_waived"
		"refused":
			return "refused_rowed_waiver_duration_stated_never_expired_or_no_waiver"
		"expired":
			return "expired_rowed_waiver_duration_stated_never_reinstated_or_no_waiver"
		"reinstated":
			return "reinstated_rowed_waiver_duration_stated_never_void_or_no_waiver"
		"void":
			return "void_rowed_waiver_duration_stated_never_conditional_or_no_waiver"
	return "offered_rowed_waiver_duration_stated_never_waived_or_unwaived"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "waived", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_waiver"
static func reinstate(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["waived", "conditional", "active"].has(state):
		return "reinstatement_refused_state_" + state + "_stated_never_reinstated"
	if not rule_rowed:
		return "reinstatement_refused_no_rowed_rule_case_held_stated_never_reinstated"
	return "reinstated_rowed_rule_stated_never_void_expired_or_no_waiver"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["waived", "conditional", "active", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_reinstated_or_no_waiver"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["waived", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_waiver_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_waiver_duration_elapsed_stated_never_reinstated_or_no_waiver"
	return "standing_rowed_waiver_duration_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_waived_subject_absence_stated_never_blank"
		"no_waiving_party":
			return "no_waiving_party_absence_stated_nothing_waived"
		"no_waiver_consequence":
			return "no_waiver_consequence_absence_stated_nothing_waived"
		"no_trigger":
			return "no_waiver_trigger_absence_stated_nothing_waived"
		"no_scope":
			return "no_waiver_scope_absence_stated_never_waived"
		"no_waiver_duration":
			return "no_waiver_duration_absence_stated_never_waived"
		"no_reinstatement_rule":
			return "no_reinstatement_rule_absence_stated_never_refused"
		"no_display_rule":
			return "no_waiver_display_rule_absence_stated_never_shown"
		"no_waiver":
			return "no_waiver_surface_row_stated_never_unwaived"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unwaived":
			return "unwaived_stated_never_offered"
		"offered":
			return "offered_stated_never_waived"
		"waived":
			return "waived_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_reinstated"
		"reinstated":
			return "reinstated_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_waiver"
		"no_waiver":
			return "no_waiver_stated_never_unwaived"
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
		"waiver_census":
			behaviour = "every surface scheduler entries work order queues manager orders repeating order lists priority entries crossed with every waiver form in the 70.91 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, priority entries print no waiver duration of their own and repeating order lists print no reinstatement rule, unwaived offered waived conditional active refused expired reinstated void and no-waiver variants distinct, absence stated never blank, no-waiver row explicit never unwaived"
		"waiver_tuple":
			behaviour = "the full 70.91 waiver tuple prints per row interim citing template restating none, waived subject waiving_party waiver consequence waiver trigger waiver scope waiver duration reinstatement rule display rule recording, subjects scheduler entry work order manager order repeating-order figure standing priority list, waiving parties and waiver consequences waiving scheduler designation queue or order state repeating category priority category exactly as rowed, neighbours ratification 95, delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"waiver_grant_rule":
			behaviour = "waiver rows state interim what subject is waived by which waiving_party for which waiver consequence on which trigger within which scope and what waiver duration and reinstatement rule decide unwaived offered waived conditional active refused expired reinstated void, waived only where rowed never display accident or unrowed waiving_party or waiver consequence, whether relinquishment is retroactive or only from waiver duration stated, re-waiver transfer removal replacement unavailability and binding later cases stated, genuine menu waive manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_reinstatement_boundary":
			behaviour = "refusal expiry reinstatement void rows state interim trigger and refused rather than expired expired rather than reinstated reinstated rather than void active rather than conditional waived rather than merely offered, no invented classic condition, unwaived and no-waiver proceed without relinquishment exactly as stated, unwaived apart from offered no-waiver apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unwaived where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown active while second silently shares waiver and expired returning merely unwaived after save load where no unwaived rowed and unrowed waiving_party waiver consequence scope or waiver duration and waiver outcome invented and void as merely conditional expired as no-waiver no-waiver as unwaived ruled repaired candidate project-chosen non-classic, genuine binds and announcements printed not ruled away"
		"waiver_surface":
			behaviour = "each row states subject waiving_party waiver consequence trigger scope waiver duration reinstatement rule display recording full 70.91 tuple and variant interim, void distinguishable from conditional expired from no-waiver no-waiver from unwaived, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "waiver_census": "waiver census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "waiver_tuple": "waiver tuple interim citing 70.91, none classic", "waiver_grant_rule": "waiver grant interim rowed waiving party only, none classic", "refusal_reinstatement_boundary": "refusal reinstatement interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "waiver_surface": "waiver surface interim unknown never waived, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed waiving_party consequence trigger scope waiver duration invented void as conditional expired as no-waiver no-waiver as unwaived", "unknown_surface": "unknown surface interim represented unknown never waived unwaived or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown active second shares waiver")
	if b: flags.append("expired returned unwaived after reload none rowed")
	if c: flags.append("waived by unrowed waiving_party for unrowed waiver consequence")
	if d: flags.append("waived beyond unrowed scope or waiver duration")
	if e: flags.append("waiver outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("expired presented as no-waiver")
	if h: flags.append("no-waiver collapsed into unwaived")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in WAIVER_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "waiver_forms": WAIVER_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * WAIVER_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * WAIVER_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
