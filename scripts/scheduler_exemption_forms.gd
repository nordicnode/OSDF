class_name SchedulerExemptionForms
extends RefCounted
## Prompt 14.93 sole owner: interim scheduler exemption forms, exempted subject and grantor, exemption kind, eligibility, scope, duration, revocation, display and recording. Cites host 14.92, neighbours appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.82, registers 140.67/444.64 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins D_JOBLIST, D_BURROWS and MANAGER_NEW_ORDER; announcements pin CANCEL_JOB and QUOTA_FILLED A_D:D_D. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict. Research R16 pins manager precedence 160, manager binds 7, condition binds 11, standing-order binds 42, job-list x removes worker; queue surfaces pinned as surfaces only, never as classic exemption. Zero exemption vocabulary in genuine interface/d_init/init/announcements (grep 2026-12-20). Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-266-01-F18-14-93-exemption, spec VERIFY-87-01-F20-14-93-exemption, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-266-01-F18-14-93-exemption"
const SPEC_VERIFY := "VERIFY-87-01-F20-14-93-exemption"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "exempted_subject_evidenced": false, "exemption_grantor_evidenced": false, "exemption_kind_evidenced": false, "eligibility_condition_evidenced": false, "exemption_scope_evidenced": false, "duration_expiry_rule_evidenced": false, "revocation_trigger_evidenced": false, "exemption_display_rule_evidenced": false, "exemption_recording_evidenced": false}
const SURFACES := ["job_queue_entries", "labour_assignments", "workshop_orders", "hauling_tasks", "schedule_priority_lists"]
const EXEMPTION_FORMS := ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"]
const FORMS := ["exemption_census", "exemption_tuple", "exemption_grant_rule", "scope_revocation_boundary", "hazard_labelling", "exemption_surface"]
const VARIANTS := ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption"]
static func reachable(surface: String, exemption_form: String) -> bool:
	if not SURFACES.has(surface) or not EXEMPTION_FORMS.has(exemption_form):
		return false
	if surface == "hauling_tasks" and exemption_form == "duration_expiry_rule":
		return false
	if surface == "schedule_priority_lists" and exemption_form == "revocation_trigger":
		return false
	return true
const HAZARDS := {
	"revoked_shown_live_second_shares_grant": "repaired interim",
	"denied_returning_no_exemption_after_reload": "repaired interim",
	"exempted_by_unrowed_grantor": "repaired interim",
	"accepted_beyond_unrowed_eligibility": "repaired interim",
	"scope_outcome_invented_contrary_rows": "repaired interim",
	"revoked_presented_as_merely_expired": "repaired interim",
	"denied_presented_as_no_exemption": "repaired interim",
	"no_exemption_collapsed_into_unexempted": "repaired interim",
}
static func grant(grantor_rowed: bool, kind_rowed: bool, eligibility_rowed: bool, scope_rowed: bool, within_eligibility: bool) -> String:
	if not grantor_rowed:
		return "exemption_refused_no_rowed_grantor_nothing_exempted_stated"
	if not kind_rowed:
		return "exemption_refused_no_rowed_kind_nothing_exempted_stated"
	if not eligibility_rowed:
		return "exemption_refused_no_rowed_eligibility_nothing_exempted_stated"
	if not scope_rowed:
		return "exemption_refused_no_rowed_scope_nothing_exempted_stated"
	if not within_eligibility:
		return "denied_beyond_rowed_eligibility_stated_never_exempt_or_no_exemption"
	return "exempt_rowed_grantor_kind_eligibility_scope_stated_never_applying_or_unexempted"
static func present(state: String, scope_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "applying":
		return "presentation_refused_state_" + state + "_stated_never_exempt"
	if not scope_rowed:
		return "presentation_refused_no_rowed_scope_case_held_applying_stated_never_exempt"
	match outcome:
		"exempt":
			return "exempt_rowed_scope_stated_never_partially_exempt_or_applying"
		"partially_exempt":
			return "partially_exempt_rowed_scope_part_bound_stated_never_full_exempt"
		"denied":
			return "denied_rowed_scope_stated_never_no_exemption_or_unexempted"
	return "applying_rowed_scope_stated_never_exempt_or_denied"
static func revoke(state: String, trigger_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["exempt", "partially_exempt"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked"
	if complete:
		return "revoked_rowed_revocation_complete_stated_never_expired_or_no_exemption"
	return "revoking_rowed_trigger_stated_never_revoked"
static func lapse(state: String, lapse_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["applying", "exempt", "partially_exempt"].has(state):
		return "lapse_refused_state_" + state + "_stated_never_lapsed"
	if not lapse_rowed:
		return "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed"
	return "lapsed_rowed_lapse_stated_never_denied_or_no_exemption"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_exempted_subject_absence_stated_never_blank"
		"no_grantor":
			return "no_exemption_grantor_absence_stated_nothing_exempted"
		"no_kind":
			return "no_exemption_kind_absence_stated_nothing_exempted"
		"no_eligibility":
			return "no_eligibility_condition_absence_stated_nothing_exempted"
		"no_scope":
			return "no_exemption_scope_absence_stated_never_exempt"
		"no_duration":
			return "no_duration_expiry_rule_absence_stated_never_expired"
		"no_revocation":
			return "no_revocation_trigger_absence_stated_never_revoked"
		"no_display_rule":
			return "no_exemption_display_rule_absence_stated_never_shown"
		"no_exemption":
			return "no_exemption_surface_row_stated_never_unexempted"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unexempted":
			return "unexempted_stated_never_applying"
		"applying":
			return "applying_stated_never_exempt"
		"exempt":
			return "exempt_stated_never_partially_exempt"
		"partially_exempt":
			return "partially_exempt_stated_never_expired_or_full_exempt"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_denied_or_merely_expired"
		"denied":
			return "denied_stated_never_lapsed_or_no_exemption"
		"lapsed":
			return "lapsed_stated_never_no_exemption"
		"no_exemption":
			return "no_exemption_stated_never_unexempted"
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
		"exemption_census":
			behaviour = "every surface job-queue entries labour assignments workshop orders hauling tasks schedule priority lists crossed with every exemption form in the 70.82 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, hauling tasks print no duration or expiry rule of their own and schedule priority lists print no revocation trigger, unexempted applying exempt partially-exempt expired revoked denied lapsed and no-exemption variants distinct, absence stated never blank, no-exemption row explicit never unexempted"
		"exemption_tuple":
			behaviour = "the full 70.82 exemption tuple prints per row interim citing template restating none, exempted subject grantor kind eligibility condition scope duration or expiry rule revocation trigger display rule recording, subjects queued job labour assignment workshop order hauling task priority entry, grantors prior queue designation labour category order state priority category exactly as rowed, neighbours appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"exemption_grant_rule":
			behaviour = "exemption rows state interim what is exempted by which grantor in which kind and what eligibility scope and duration decide unexempted applying exempt partially-exempt expired revoked denied lapsed, exempt and partially-exempt only where rowed never display accident or unrowed grantor, partial scope states which part exempt which part bound, genuine job-list burrow manager binds heap-capped auction strict priority manager precedence printed"
		"scope_revocation_boundary":
			behaviour = "scope revocation rows state interim trigger whether case restored narrowed left exempt or returned unexempted and revoked rather than expired lapsed rather than denied partially-exempt rather than merely applying, no invented classic condition, denied and revoked cases held reconsidered prioritised divided merged released or left unexempted exactly as stated, exempt apart from applying revoked apart from no-exemption, boundary absences stated, save load transfer preserve tuple or recomputation point, denied never returns merely no-exemption where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, revoked shown live while second silently shares grant and denied returning merely no-exemption after save load where no no-exemption rowed and unrowed grantor or eligibility and scope outcome invented and revoked as merely expired denied as no-exemption no-exemption as unexempted ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"exemption_surface":
			behaviour = "each row states subject grantor kind eligibility scope duration revocation display recording full 70.82 tuple and variant interim, revoked distinguishable from expired denied from no-exemption no-exemption from unexempted, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "exemption_census": "exemption census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "exemption_tuple": "exemption tuple interim citing 70.82, none classic", "exemption_grant_rule": "exemption grant interim rowed grantor only, none classic", "scope_revocation_boundary": "scope revocation interim, revoked never merely expired, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "exemption_surface": "exemption surface interim unknown never exempt, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed grantor eligibility scope invented revoked as expired denied as no-exemption no-exemption as unexempted", "unknown_surface": "unknown surface interim represented unknown never exempt unexempted or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("revoked shown live second shares grant")
	if b: flags.append("denied returned no-exemption after reload none rowed")
	if c: flags.append("exempted by unrowed grantor")
	if d: flags.append("accepted beyond unrowed eligibility")
	if e: flags.append("scope outcome invented contrary to rows")
	if f: flags.append("revoked presented as merely expired")
	if g: flags.append("denied presented as no-exemption")
	if h: flags.append("no-exemption collapsed into unexempted")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in EXEMPTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "exemption_forms": EXEMPTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * EXEMPTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * EXEMPTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
