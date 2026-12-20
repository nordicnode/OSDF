class_name ReportExceptionForms
extends RefCounted
## Prompt 13.62 sole owner: report exception forms.
## Host Prompt 13.61 cited, restated none; cites
## retention 78, scope 76 (persistence,
## applicability), classification 75, authority 52
## (typing, permission), obligation 53, boundary 45
## (duty, thresholds), failure 47, absence 43 (loss
## handling, absence), signalling 77 (exception
## display transmission), 70.74 exception template,
## registers 140.59/444.56 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :275/:276
## CONSTRUCTION_SUSPENDED/LINKAGE_SUSPENDED A_D:D_D
## announcements (construction/linkage, not report
## exceptions); interface.txt :1099 D_REPORTS KEY:r,
## :1600 ORDERS_EXCEPTIONS KEY:x (standing-orders
## exceptions bind, not a report exception rule),
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log
## only; capture 17 flat listed rows, duplicates
## uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero excepted/exempt/precedence/revok/
## exception_source/exception_kind/conflict_handling
## tokens in genuine announcements, interface and
## d_init text (grep verified, 0 hits in all three).
## No excepted subject, exception source, exception
## kind, applicability condition, precedence rule,
## expiry or revocation trigger, conflict-handling
## rule, exception display rule or exception
## recording rule is evidenced for reports, and no
## classic report exception behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-79-01-F19-13-62-exception,
## VERIFY-159-01-F18-13-62-exception, template 70.74.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-159-01-F18-13-62-exception"
const SPEC_VERIFY := "VERIFY-79-01-F19-13-62-exception"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "excepted_subject_evidenced": false, "exception_source_evidenced": false, "exception_kind_evidenced": false, "applicability_condition_evidenced": false, "precedence_rule_evidenced": false, "expiry_or_revocation_trigger_evidenced": false, "conflict_handling_evidenced": false, "exception_display_rule_evidenced": false, "exception_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_reports", "report_category_and_filter_entries", "unread_and_read_markers", "historical_and_saved_report_entries"]
const FORMS := ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"combat_and_hunting_reports": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"report_category_and_filter_entries": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "exception_display_rule", "exception_recording"],
	"unread_and_read_markers": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"historical_and_saved_report_entries": ["excepted_subject", "exception_source", "exception_kind", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
}
const HAZARDS := {
	"live_exemption_expired_second_shares_exception": "repaired interim",
	"revoked_returns_suspended_after_reload_no_suspension_rowed": "repaired interim",
	"excepted_unrowed_source": "repaired interim",
	"overridden_unrowed_trigger": "repaired interim",
	"precedence_invented_contrary_to_rows": "repaired interim",
	"no_exception_collapsed_general": "repaired interim",
}
## One census row interim: surface x exception form,
## full 70.74 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"excepted_subject":
				behaviour = "the excepted subject, a report entry, an announcement case, a combat-report case, a summary entry or no excepted subject at all exactly as rowed and never assumed, is printed interim citing retention (round 78) and scope (round 76), general distinct from excepted, excepted from exempt, exempt from conditional, conditional from overridden, overridden from suspended, suspended from expired, expired from revoked, revoked from no-exception, conditional from general, absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule stated in words never left blank, a surface with no exception at all printing its no-exception row explicitly, a report surface never presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception"
			"exception_source":
				behaviour = "the exception source, a rowed report definition, a rowed announcement category, a rowed report state, a rowed summary category or no exception source as rowed and never assumed, is printed interim citing classification (round 75) and authority (round 52), excepting only on the rowed rule, never by display accident or an unrowed source, a case never excepted from an unrowed source"
			"exception_kind":
				behaviour = "the exception kind exactly as rowed and never a blended or unnamed kind is printed interim citing classification (round 75), conditional or suspended presentation only where rowed, at its rowed kind and with its rowed precedence outcome, expired never presented as live"
			"applicability_condition":
				behaviour = "the applicability condition exactly as rowed and never a blended or unnamed condition is printed interim citing scope (round 76) and boundary (round 45), with no invented classic condition, condition failure stated with its conflict handling, conditional kept strictly apart from general and from overridden"
			"precedence_over_general_rule":
				behaviour = "the precedence over the general rule exactly as rowed and never a blended or unnamed precedence is printed interim citing obligation (round 53) and authority (round 52), precedence never invented contrary to rows, a case never overridden by an unrowed trigger, overridden kept strictly apart from conditional"
			"expiry_or_revocation_trigger":
				behaviour = "the expiry or revocation trigger deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked is printed interim citing retention (round 78) and failure (round 47), whether overridden and suspended cases are held, returned, prioritised, merged, released or left general stated, suspended kept strictly apart from revoked, expired from conditional where expiry replaces it"
			"conflict_handling":
				behaviour = "the conflict handling, what is kept or withdrawn on condition failure, expiry and revocation, and where expired replaces conditional are printed interim citing failure (round 47) and absence (round 43), with no invented trigger, revoked never presented as suspended, a revoked exception never returning as suspended after save and load where no suspension was rowed"
			"exception_display_rule":
				behaviour = "the exception display rule is printed interim citing signalling (round 77), whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, stated, no-exception never collapsed into general"
			"exception_recording":
				behaviour = "exception recording is printed interim citing retention (round 78), whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction stated, no-exception never carrying an excepted subject, exception source, exception kind, applicability condition, precedence rule, expiry or revocation trigger or conflict-handling rule"
	return {"ok": true, "classic": false, "reachable": reachable, "excepted_subject": "excepted subject interim (report entry/announcement case/combat-report case/summary entry/no excepted subject as rowed), no excepted subject stated in words where that is the ruling, general distinct from excepted, revoked from no-exception, conditional from general", "exception_source": "exception source interim (rowed report definition/rowed announcement category/rowed report state/rowed summary category/no exception source as rowed), no exception source stated in words where that is the ruling, case never excepted from an unrowed source", "exception_kind": "exception kind interim exactly as rowed, no exception kind stated in words where that is the ruling, never a blended or unnamed kind, expired distinct from live", "applicability_condition": "applicability condition interim exactly as rowed, no condition stated in words where that is the ruling, no invented classic condition, conditional distinct from general", "precedence_over_general_rule": "precedence over the general rule interim exactly as rowed, no precedence rule stated in words where that is the ruling, precedence never invented contrary to rows, case never overridden by an unrowed trigger", "expiry_or_revocation_trigger": "expiry or revocation trigger interim, no trigger stated in words where that is the ruling, overridden and suspended cases held/returned/prioritised/merged/released/left general as rowed", "conflict_handling": "conflict handling interim, what is kept or withdrawn on condition failure, expiry and revocation stated, revoked distinct from suspended", "exception_display_rule": "exception display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-exception never collapsed into general", "exception_recording": "exception recording interim, no record stated in words where that is the ruling, no-exception never carrying an excepted subject, exception source, exception kind, applicability condition, precedence rule, expiry or revocation trigger or conflict-handling rule", "persistence": "persistence across save, load, transform and transfer interim, excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display state preserved or recomputation point printed, grant/apply/expire/revoke rowed transitions, a reload neither returning a revoked exception as suspended where no suspension was rowed nor presenting a live exemption for an expired case, a contradicted row reopens its Check", "unknown_exception": "unknown exception interim, unknown represented unknown, never shown as general, excepted, exempt, conditional, overridden, suspended, expired, revoked or no-exception, unrowed exception gets no invented source, condition or precedence ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Exception assessment interim: live exemption for
## expired case, revoked returning suspended, unrowed
## source, unrowed override, invented precedence,
## no-exception collapsed flagged.
static func assess(live_exemption_expired_second_shares_exception: bool, revoked_returns_suspended_after_reload_no_suspension_rowed: bool, excepted_unrowed_source: bool, overridden_unrowed_trigger: bool, precedence_invented_contrary_to_rows: bool, no_exception_collapsed_general: bool) -> Dictionary:
	var flags: Array = []
	if live_exemption_expired_second_shares_exception:
		flags.append("a report surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception")
	if revoked_returns_suspended_after_reload_no_suspension_rowed:
		flags.append("a revoked report exception returning as suspended after save and load where no suspension was rowed")
	if excepted_unrowed_source:
		flags.append("a case excepted from an unrowed source")
	if overridden_unrowed_trigger:
		flags.append("a case overridden by an unrowed trigger")
	if precedence_invented_contrary_to_rows:
		flags.append("precedence invented contrary to rows")
	if no_exception_collapsed_general:
		flags.append("no-exception collapsed into general")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
