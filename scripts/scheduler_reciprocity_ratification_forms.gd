class_name SchedulerReciprocityRatificationForms
extends RefCounted
## Prompt 14.101 sole owner: interim scheduler ratification forms, ratified subject, ratifier and original actor, trigger, scope, effective date, refusal rule, display and recording. Cites host 14.100, neighbours delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.90, registers 140.75/444.72 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds; announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero ratification vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for ratif stem); confirm/manager/mandate surfaces pinned as surfaces only, never as classic scheduler ratification. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-274-01-F18-14-101-ratification, spec VERIFY-95-01-F20-14-101-ratification, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-274-01-F18-14-101-ratification"
const SPEC_VERIFY := "VERIFY-95-01-F20-14-101-ratification"
const GENUINE := {"menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "ratified_subject_evidenced": false, "ratifier_evidenced": false, "original_actor_evidenced": false, "ratification_trigger_evidenced": false, "ratification_scope_evidenced": false, "effective_date_evidenced": false, "refusal_rule_evidenced": false, "ratification_display_rule_evidenced": false, "ratification_recording_evidenced": false}
const SURFACES := ["scheduler_entries", "work_order_queues", "manager_orders", "repeating_order_lists", "priority_entries"]
const RATIFICATION_FORMS := ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"]
const FORMS := ["ratification_census", "ratification_tuple", "ratification_grant_rule", "refusal_revocation_boundary", "hazard_labelling", "ratification_surface"]
const VARIANTS := ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification"]
static func reachable(surface: String, ratification_form: String) -> bool:
	if not SURFACES.has(surface) or not RATIFICATION_FORMS.has(ratification_form):
		return false
	if surface == "priority_entries" and ratification_form == "effective_date":
		return false
	if surface == "repeating_order_lists" and ratification_form == "refusal_rule":
		return false
	return true
const HAZARDS := {
	"void_shown_active_second_shares_ratification": "repaired interim",
	"expired_returning_unratified_after_reload": "repaired interim",
	"ratified_by_unrowed_ratifier_for_unrowed_actor": "repaired interim",
	"confirmed_beyond_unrowed_scope_or_effective_date": "repaired interim",
	"ratification_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"expired_presented_as_no_ratification": "repaired interim",
	"no_ratification_collapsed_into_unratified": "repaired interim",
}
static func ratify_case(ratifier_rowed: bool, actor_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not ratifier_rowed:
		return "ratification_refused_no_rowed_ratifier_nothing_ratified_stated"
	if not actor_rowed:
		return "ratification_refused_no_rowed_original_actor_nothing_ratified_stated"
	if not trigger_rowed:
		return "ratification_refused_no_rowed_trigger_nothing_ratified_stated"
	if not scope_rowed:
		return "ratification_refused_no_rowed_scope_nothing_ratified_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_ratified_or_no_ratification"
	return "ratified_rowed_ratifier_actor_trigger_scope_stated_never_offered_or_unratified"
static func present(state: String, effective_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_ratified"
	if not effective_rowed:
		return "presentation_refused_no_rowed_effective_date_case_held_offered_stated_never_ratified"
	match outcome:
		"ratified":
			return "ratified_rowed_effective_date_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_effective_date_stated_never_ratified_or_void"
		"active":
			return "active_rowed_effective_date_stated_never_refused_or_ratified"
		"refused":
			return "refused_rowed_effective_date_stated_never_expired_or_no_ratification"
		"expired":
			return "expired_rowed_effective_date_stated_never_revoked_or_no_ratification"
		"revoked":
			return "revoked_rowed_effective_date_stated_never_void_or_no_ratification"
		"void":
			return "void_rowed_effective_date_stated_never_conditional_or_no_ratification"
	return "offered_rowed_effective_date_stated_never_ratified_or_unratified"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "ratified", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_ratification"
static func revoke(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["ratified", "conditional", "active"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not rule_rowed:
		return "revocation_refused_no_rowed_rule_case_held_stated_never_revoked"
	return "revoked_rowed_rule_stated_never_void_expired_or_no_ratification"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["ratified", "conditional", "active", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_revoked_or_no_ratification"
static func expire(state: String, effective_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["ratified", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not effective_rowed:
		return "expiry_refused_no_rowed_effective_date_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_effective_date_elapsed_stated_never_revoked_or_no_ratification"
	return "standing_rowed_effective_date_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_ratified_subject_absence_stated_never_blank"
		"no_ratifier":
			return "no_ratifier_absence_stated_nothing_ratified"
		"no_original_actor":
			return "no_original_actor_absence_stated_nothing_ratified"
		"no_trigger":
			return "no_ratification_trigger_absence_stated_nothing_ratified"
		"no_scope":
			return "no_ratification_scope_absence_stated_never_confirmed"
		"no_effective_date":
			return "no_effective_date_absence_stated_never_ratified"
		"no_refusal_rule":
			return "no_refusal_rule_absence_stated_never_refused"
		"no_display_rule":
			return "no_ratification_display_rule_absence_stated_never_shown"
		"no_ratification":
			return "no_ratification_surface_row_stated_never_unratified"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unratified":
			return "unratified_stated_never_offered"
		"offered":
			return "offered_stated_never_ratified"
		"ratified":
			return "ratified_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_ratification"
		"no_ratification":
			return "no_ratification_stated_never_unratified"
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
		"ratification_census":
			behaviour = "every surface scheduler entries work order queues manager orders repeating order lists priority entries crossed with every ratification form in the 70.90 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, priority entries print no effective date of their own and repeating order lists print no refusal rule, unratified offered ratified conditional active refused expired revoked void and no-ratification variants distinct, absence stated never blank, no-ratification row explicit never unratified"
		"ratification_tuple":
			behaviour = "the full 70.90 ratification tuple prints per row interim citing template restating none, ratified subject ratifier original actor ratification trigger ratification scope effective date refusal rule display rule recording, subjects scheduler entry work order manager order repeating-order figure standing priority list, ratifiers and original actors confirming scheduler designation queue or order state repeating category priority category exactly as rowed, neighbours delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"ratification_grant_rule":
			behaviour = "ratification rows state interim what subject is ratified by which ratifier for which original actor on which trigger within which scope and what effective date and refusal rule decide unratified offered ratified conditional active refused expired revoked void, ratified only where rowed never display accident or unrowed ratifier or original actor, whether confirmation is retroactive or only from effective date stated, re-ratification transfer removal replacement unavailability and binding later cases stated, genuine menu confirm manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_revocation_boundary":
			behaviour = "refusal expiry revocation void rows state interim trigger and refused rather than expired expired rather than revoked revoked rather than void active rather than conditional ratified rather than merely offered, no invented classic condition, unratified and no-ratification proceed without confirmation exactly as stated, unratified apart from offered no-ratification apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unratified where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown active while second silently shares ratification and expired returning merely unratified after save load where no unratified rowed and unrowed ratifier original actor scope or effective date and ratification outcome invented and void as merely conditional expired as no-ratification no-ratification as unratified ruled repaired candidate project-chosen non-classic, genuine binds and announcements printed not ruled away"
		"ratification_surface":
			behaviour = "each row states subject ratifier original actor trigger scope effective date refusal rule display recording full 70.90 tuple and variant interim, void distinguishable from conditional expired from no-ratification no-ratification from unratified, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "ratification_census": "ratification census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "ratification_tuple": "ratification tuple interim citing 70.90, none classic", "ratification_grant_rule": "ratification grant interim rowed ratifier and original actor only, none classic", "refusal_revocation_boundary": "refusal revocation interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "ratification_surface": "ratification surface interim unknown never ratified, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed ratifier actor trigger scope effective date invented void as conditional expired as no-ratification no-ratification as unratified", "unknown_surface": "unknown surface interim represented unknown never ratified unratified or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown active second shares ratification")
	if b: flags.append("expired returned unratified after reload none rowed")
	if c: flags.append("ratified by unrowed ratifier for unrowed original actor")
	if d: flags.append("confirmed beyond unrowed scope or effective date")
	if e: flags.append("ratification outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("expired presented as no-ratification")
	if h: flags.append("no-ratification collapsed into unratified")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in RATIFICATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "ratification_forms": RATIFICATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * RATIFICATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * RATIFICATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
