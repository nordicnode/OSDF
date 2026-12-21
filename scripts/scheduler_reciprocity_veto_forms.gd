class_name SchedulerReciprocityVetoForms
extends RefCounted
## Prompt 14.110 sole owner: interim scheduler veto forms, veto subject, vetoer, beneficiary, trigger, scope, override rule, duration, display and recording. Cites host 14.109, neighbours quorum 103, adjournment 102, summons 101, nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.99, registers 140.84/444.81 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins D_PAUSE, SUSPENDBUILDING and BUILDJOB_SUSPEND binds (pause/suspend surfaces only, never scheduler veto), MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Veto vocabulary in genuine init text (grep 2026-12-21): announcements/interface/d_init/init/colors/arena/world_gen count 0 for veto stem; pause/suspend/manager surfaces pinned as surfaces only, never as classic scheduler veto. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-283-01-F18-14-110-veto, spec VERIFY-104-01-F20-14-110-veto, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-283-01-F18-14-110-veto"
const SPEC_VERIFY := "VERIFY-104-01-F20-14-110-veto"
const GENUINE := {"pause_bind_evidenced": true, "suspend_building_bind_evidenced": true, "build_job_suspend_bind_evidenced": true, "manager_order_binds_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "veto_subject_evidenced": false, "vetoer_evidenced": false, "veto_beneficiary_evidenced": false, "veto_trigger_evidenced": false, "veto_scope_evidenced": false, "override_rule_evidenced": false, "veto_duration_evidenced": false, "veto_display_rule_evidenced": false, "veto_recording_evidenced": false}
const SURFACES := ["job_scheduler_list", "workshop_order", "manager_order", "repeat_order", "queue_position", "completion_totals"]
const VETO_FORMS := ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"]
const FORMS := ["veto_census", "veto_tuple", "veto_rule", "override_withdrawal_boundary", "hazard_labelling", "veto_surface"]
const VARIANTS := ["unvetoed", "proposed", "vetoed", "conditional", "suspended", "overridden", "expired", "void", "withdrawn", "no_veto"]
static func reachable(surface: String, veto_form: String) -> bool:
	if not SURFACES.has(surface) or not VETO_FORMS.has(veto_form):
		return false
	if surface == "completion_totals" and veto_form == "override_rule":
		return false
	if surface == "queue_position" and veto_form == "veto_beneficiary":
		return false
	return true
const HAZARDS := {
	"unvetoed_shown_void_veto_second_shares_vetoer": "repaired interim",
	"expired_returning_unvetoed_after_reload": "repaired interim",
	"blocked_by_unrowed_vetoer_for_unrowed_beneficiary": "repaired interim",
	"vetoed_beyond_unrowed_scope_override_or_duration": "repaired interim",
	"veto_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"overridden_presented_as_never_vetoed": "repaired interim",
	"no_veto_collapsed_into_unvetoed": "repaired interim",
}
static func block_case(vetoer_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool, override_rowed: bool) -> String:
	if not vetoer_rowed:
		return "veto_refused_no_rowed_vetoer_nothing_blocked_stated"
	if not beneficiary_rowed:
		return "veto_refused_no_rowed_beneficiary_nothing_blocked_stated"
	if not trigger_rowed:
		return "veto_refused_no_rowed_trigger_nothing_blocked_stated"
	if not scope_rowed:
		return "veto_refused_no_rowed_scope_nothing_blocked_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_vetoed_or_no_veto"
	if not override_rowed:
		return "veto_refused_no_rowed_override_rule_nothing_blocked_stated"
	return "vetoed_rowed_vetoer_beneficiary_trigger_scope_override_stated_never_proposed_or_unvetoed"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_vetoed"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_vetoed"
	match outcome:
		"vetoed":
			return "vetoed_rowed_duration_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_duration_stated_never_vetoed_or_void"
		"suspended":
			return "suspended_rowed_duration_stated_never_overridden_or_vetoed"
		"overridden":
			return "overridden_rowed_duration_stated_never_expired_or_no_veto"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_veto"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_veto"
		"withdrawn":
			return "withdrawn_rowed_duration_stated_never_vetoed_or_no_veto"
	return "proposed_rowed_duration_stated_never_vetoed_or_unvetoed"
static func suspend(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "vetoed", "conditional"].has(state):
		return "suspension_refused_state_" + state + "_stated_never_suspended"
	if not rule_rowed:
		return "suspension_refused_no_rowed_rule_case_held_stated_never_suspended"
	return "suspended_rowed_rule_stated_never_overridden_void_or_no_veto"
static func override(state: String, override_rowed: bool, override_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["vetoed", "conditional", "suspended"].has(state):
		return "override_refused_state_" + state + "_stated_never_overridden"
	if not override_rowed:
		return "override_refused_no_rowed_override_rule_case_held_stated_never_overridden"
	if not override_met:
		return "standing_rowed_override_unmet_stated_never_overridden"
	return "overridden_rowed_override_met_stated_never_unvetoed_or_no_veto"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["vetoed", "conditional", "suspended"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_veto"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["vetoed", "conditional", "suspended"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_veto"
static func withdraw(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "vetoed", "conditional"].has(state):
		return "withdrawal_refused_state_" + state + "_stated_never_withdrawn"
	if not rule_rowed:
		return "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn"
	return "withdrawn_rowed_rule_stated_never_suspended_void_or_no_veto"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_veto_subject_absence_stated_never_blank"
		"no_vetoer":
			return "no_vetoer_absence_stated_nothing_blocked"
		"no_beneficiary":
			return "no_veto_beneficiary_absence_stated_nothing_blocked"
		"no_trigger":
			return "no_veto_trigger_absence_stated_nothing_blocked"
		"no_scope":
			return "no_veto_scope_absence_stated_never_vetoed"
		"no_override_rule":
			return "no_override_rule_absence_stated_never_vetoed"
		"no_duration":
			return "no_veto_duration_absence_stated_never_expired"
		"no_display_rule":
			return "no_veto_display_rule_absence_stated_never_shown"
		"no_veto":
			return "no_veto_surface_row_stated_never_unvetoed"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unvetoed":
			return "unvetoed_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_vetoed"
		"vetoed":
			return "vetoed_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_suspended_or_void"
		"suspended":
			return "suspended_stated_never_overridden"
		"overridden":
			return "overridden_stated_never_expired_or_never_vetoed"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_veto"
		"withdrawn":
			return "withdrawn_stated_never_no_veto"
		"no_veto":
			return "no_veto_stated_never_unvetoed"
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
		"veto_census":
			behaviour = "every surface job scheduler list workshop order manager order repeat order queue position completion totals crossed with unvetoed vetoed overridden transition cited and every veto form in the 70.99 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, completion totals print no override rule of their own and queue position prints no separate veto beneficiary, unvetoed proposed vetoed conditional suspended overridden expired void withdrawn and no-veto variants distinct, absence stated never blank, no-veto row explicit never unvetoed"
		"veto_tuple":
			behaviour = "the full 70.99 veto tuple prints per row interim citing template restating none, veto subject vetoer veto beneficiary veto trigger veto scope override rule veto duration display rule recording, subjects individual scheduler entry scheduler category figure standing scheduler list scheduler total, vetoers scheduler designation scheduler list scheduler category, beneficiaries scheduler designation scheduler state original scheduler category exactly as rowed, neighbours quorum adjournment summons nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"veto_rule":
			behaviour = "veto rows state interim what subject can be vetoed blocked by which vetoer for which beneficiary on which trigger within which scope and what override rule and duration decide unvetoed proposed vetoed conditional suspended overridden expired void withdrawn, vetoed only where rowed never display accident or unrowed vetoer or beneficiary, withdrawn veto differing from expired veto in scope override rule or duration stated, removal unavailability of vetoer beneficiary veto subject and binding later cases stated, genuine pause suspend manager binds heap-capped auction strict priority manager precedence printed"
		"override_withdrawal_boundary":
			behaviour = "override withdrawal expiry suspension void rows state interim trigger and overridden rather than expired expired rather than void void rather than conditional suspended rather than withdrawn vetoed rather than merely proposed, no invented classic override rule, unvetoed and no-veto proceed without a veto exactly as stated, unvetoed apart from proposed no-veto apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unvetoed where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, unvetoed shown whose rowed veto was void while second silently shares vetoer and expired returning merely unvetoed after save load where no unvetoed rowed and unrowed vetoer beneficiary scope override rule or duration and veto outcome invented and void as merely conditional overridden as never-vetoed no-veto as unvetoed ruled repaired candidate project-chosen non-classic, genuine pause suspend binds printed not ruled away"
		"veto_surface":
			behaviour = "each row states subject vetoer beneficiary trigger scope override duration display recording full 70.99 tuple and variant interim, void distinguishable from conditional overridden from never-vetoed no-veto from unvetoed, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "veto_census": "veto census interim, six surfaces nine forms fifty-two reachable two impossible, none classic", "veto_tuple": "veto tuple interim citing 70.99, none classic", "veto_rule": "veto interim rowed vetoer only, none classic", "override_withdrawal_boundary": "override withdrawal interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "veto_surface": "veto surface interim unknown never vetoed, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed vetoer beneficiary trigger scope override duration invented void as conditional overridden as never-vetoed no-veto as unvetoed", "unknown_surface": "unknown surface interim represented unknown never vetoed unvetoed or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("unvetoed shown void veto second shares vetoer")
	if b: flags.append("expired returned unvetoed after reload none rowed")
	if c: flags.append("blocked by unrowed vetoer for unrowed beneficiary")
	if d: flags.append("vetoed beyond unrowed scope override or duration")
	if e: flags.append("veto outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("overridden presented as never-vetoed")
	if h: flags.append("no-veto collapsed into unvetoed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in VETO_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "veto_forms": VETO_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * VETO_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * VETO_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
