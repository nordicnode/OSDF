class_name SchedulerSanctionForms
extends RefCounted
## Prompt 14.94 sole owner: interim scheduler sanction forms, sanctioned subject and authority, trigger, sanction kind, severity, duration, remission, display and recording. Cites host 14.93, neighbours exemption 87, appeal 86, authority 52, obligation 53, failure 47, absence 43, signalling 77, template 70.83, registers 140.68/444.65 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE and CRIME_WITNESS_* A_D:D_D (crime forms BOX:P:R); interface pins D_JOBLIST, MANAGER_NEW_ORDER and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero sanction vocabulary in genuine init text (grep 2026-12-21); queue surfaces pinned as surfaces only, never as classic scheduler sanction. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-267-01-F18-14-94-sanction, spec VERIFY-88-01-F20-14-94-sanction, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-267-01-F18-14-94-sanction"
const SPEC_VERIFY := "VERIFY-88-01-F20-14-94-sanction"
const GENUINE := {"mandate_announcements_evidenced": true, "crime_witness_announcements_evidenced": true, "joblist_manager_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "sanctioned_subject_evidenced": false, "sanctioning_authority_evidenced": false, "sanction_trigger_evidenced": false, "sanction_kind_evidenced": false, "severity_or_amount_evidenced": false, "sanction_duration_evidenced": false, "remission_rule_evidenced": false, "sanction_display_rule_evidenced": false, "sanction_recording_evidenced": false}
const SURFACES := ["job_scheduler_queues", "scheduled_job_entries", "labour_assignment_queues", "repeating_order_schedules", "manager_order_queues"]
const SANCTION_FORMS := ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"]
const FORMS := ["sanction_census", "sanction_tuple", "sanction_impose_rule", "remission_escalation_boundary", "hazard_labelling", "sanction_surface"]
const VARIANTS := ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction"]
static func reachable(surface: String, sanction_form: String) -> bool:
	if not SURFACES.has(surface) or not SANCTION_FORMS.has(sanction_form):
		return false
	if surface == "labour_assignment_queues" and sanction_form == "sanction_duration":
		return false
	if surface == "repeating_order_schedules" and sanction_form == "remission_rule":
		return false
	return true
const HAZARDS := {
	"remitted_shown_live_second_shares_sanction": "repaired interim",
	"dismissed_returning_no_sanction_after_reload": "repaired interim",
	"sanctioned_by_unrowed_authority": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"severity_outcome_invented_contrary_rows": "repaired interim",
	"remitted_presented_as_merely_expired": "repaired interim",
	"dismissed_presented_as_no_sanction": "repaired interim",
	"no_sanction_collapsed_into_unsanctioned": "repaired interim",
}
static func impose(authority_rowed: bool, trigger_rowed: bool, kind_rowed: bool, severity_rowed: bool, within_trigger: bool) -> String:
	if not authority_rowed:
		return "sanction_refused_no_rowed_authority_nothing_sanctioned_stated"
	if not trigger_rowed:
		return "sanction_refused_no_rowed_trigger_nothing_sanctioned_stated"
	if not kind_rowed:
		return "sanction_refused_no_rowed_kind_nothing_sanctioned_stated"
	if not severity_rowed:
		return "sanction_refused_no_rowed_severity_nothing_sanctioned_stated"
	if not within_trigger:
		return "dismissed_beyond_rowed_trigger_stated_never_sanctioned_or_no_sanction"
	return "sanctioned_rowed_authority_trigger_kind_severity_stated_never_charged_or_unsanctioned"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "charged":
		return "presentation_refused_state_" + state + "_stated_never_sanctioned"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_charged_stated_never_sanctioned"
	match outcome:
		"sanctioned":
			return "sanctioned_rowed_duration_stated_never_serving_or_charged"
		"serving":
			return "serving_rowed_duration_stated_never_merely_sanctioned"
		"dismissed":
			return "dismissed_rowed_duration_stated_never_no_sanction_or_unsanctioned"
	return "charged_rowed_duration_stated_never_sanctioned_or_dismissed"
static func remit(state: String, rule_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["sanctioned", "serving"].has(state):
		return "remission_refused_state_" + state + "_stated_never_remitted"
	if not rule_rowed:
		return "remission_refused_no_rowed_rule_case_held_stated_never_remitted"
	if complete:
		return "remitted_rowed_remission_complete_stated_never_expired_or_no_sanction"
	return "remitting_rowed_rule_stated_never_remitted"
static func escalate(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["charged", "sanctioned", "serving"].has(state):
		return "escalation_refused_state_" + state + "_stated_never_escalated"
	if not trigger_rowed:
		return "escalation_refused_no_rowed_trigger_case_held_stated_never_escalated"
	return "escalated_rowed_trigger_stated_never_dismissed_or_no_sanction"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_sanctioned_subject_absence_stated_never_blank"
		"no_authority":
			return "no_sanctioning_authority_absence_stated_nothing_sanctioned"
		"no_trigger":
			return "no_sanction_trigger_absence_stated_nothing_sanctioned"
		"no_kind":
			return "no_sanction_kind_absence_stated_nothing_sanctioned"
		"no_severity":
			return "no_severity_or_amount_absence_stated_never_sanctioned"
		"no_duration":
			return "no_sanction_duration_absence_stated_never_expired"
		"no_remission":
			return "no_remission_rule_absence_stated_never_remitted"
		"no_display_rule":
			return "no_sanction_display_rule_absence_stated_never_shown"
		"no_sanction":
			return "no_sanction_surface_row_stated_never_unsanctioned"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unsanctioned":
			return "unsanctioned_stated_never_charged"
		"charged":
			return "charged_stated_never_sanctioned"
		"sanctioned":
			return "sanctioned_stated_never_serving"
		"serving":
			return "serving_stated_never_remitted_or_merely_sanctioned"
		"remitted":
			return "remitted_stated_never_expired"
		"expired":
			return "expired_stated_never_escalated"
		"escalated":
			return "escalated_stated_never_dismissed"
		"dismissed":
			return "dismissed_stated_never_no_sanction"
		"no_sanction":
			return "no_sanction_stated_never_unsanctioned"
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
		"sanction_census":
			behaviour = "every surface job scheduler queues scheduled job entries labour assignment queues repeating order schedules manager order queues crossed with every sanction form in the 70.83 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, labour assignment queues print no sanction duration of their own and repeating order schedules print no remission rule, unsanctioned charged sanctioned serving remitted expired escalated dismissed and no-sanction variants distinct, absence stated never blank, no-sanction row explicit never unsanctioned"
		"sanction_tuple":
			behaviour = "the full 70.83 sanction tuple prints per row interim citing template restating none, sanctioned subject authority trigger kind severity or amount duration remission rule display rule recording, subjects scheduled job queue entry labour assignment repeating order manager order, authorities scheduler designation queue category order state assignment state exactly as rowed, neighbours exemption appeal authority obligation failure absence signalling cited by label, absent fields stated, variants distinct"
		"sanction_impose_rule":
			behaviour = "sanction rows state interim what is sanctioned by which authority on which trigger in which kind and what severity duration and remission decide unsanctioned charged sanctioned serving remitted expired escalated dismissed, sanctioned and serving only where rowed never display accident or unrowed authority, genuine mandate and crime-witness announcements job-list manager binds heap-capped auction strict priority manager precedence printed"
		"remission_escalation_boundary":
			behaviour = "remission expiry escalation rows state interim trigger whether case restored narrowed released or left standing and remitted rather than expired dismissed rather than escalated serving rather than merely sanctioned, no invented classic condition, dismissed and escalated cases held re-examined prioritised divided merged released or left unsanctioned exactly as stated, sanctioned apart from charged dismissed apart from no-sanction, boundary absences stated, save load transfer preserve tuple or recomputation point, dismissed never returns merely no-sanction where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, remitted shown live while second silently shares sanction and dismissed returning merely no-sanction after save load where no no-sanction rowed and unrowed authority or trigger and severity outcome invented and remitted as merely expired dismissed as no-sanction no-sanction as unsanctioned ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"sanction_surface":
			behaviour = "each row states subject authority trigger kind severity duration remission display recording full 70.83 tuple and variant interim, remitted distinguishable from expired dismissed from no-sanction no-sanction from unsanctioned, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "sanction_census": "sanction census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "sanction_tuple": "sanction tuple interim citing 70.83, none classic", "sanction_impose_rule": "sanction impose interim rowed authority only, none classic", "remission_escalation_boundary": "remission escalation interim, remitted never merely expired, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "sanction_surface": "sanction surface interim unknown never sanctioned, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed authority trigger severity invented remitted as expired dismissed as no-sanction no-sanction as unsanctioned", "unknown_surface": "unknown surface interim represented unknown never sanctioned unsanctioned or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("remitted shown live second shares sanction")
	if b: flags.append("dismissed returned no-sanction after reload none rowed")
	if c: flags.append("sanctioned by unrowed authority")
	if d: flags.append("accepted beyond unrowed trigger")
	if e: flags.append("severity outcome invented contrary to rows")
	if f: flags.append("remitted presented as merely expired")
	if g: flags.append("dismissed presented as no-sanction")
	if h: flags.append("no-sanction collapsed into unsanctioned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SANCTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "sanction_forms": SANCTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SANCTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SANCTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
