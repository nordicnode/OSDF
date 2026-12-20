class_name ReportWaiverForms
extends RefCounted
## Prompt 13.79 sole owner: report waiver and
## relinquishment forms (70.91 tuple).
## Host Prompt 13.78 cited, restated none; cites
## ratification 95, delegation 94; guarantee 93,
## commitment 92; consent 91, reciprocity 90;
## reward 89, sanction 88; exemption 87,
## appeal 86; authority 52, obligation 53;
## identity 58, failure 47; absence 43,
## signalling 77, 70.91 waiver template,
## registers 140.76/444.73 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report waiver rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero waiv/relinquish/
## exempt tokens in genuine announcements, interface
## and d_init text (grep verified, 0 hits in all
## three). No waived subject, waiving party, waiver
## trigger, waiver scope, waiver duration,
## reinstatement rule, waiver consequence, waiver
## display rule or waiver recording rule is evidenced
## for reports, and no classic report waiver behaviour
## exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-96-01-F19-13-79-waiver,
## VERIFY-176-01-F18-13-79-waiver, template 70.91.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-176-01-F18-13-79-waiver"
const SPEC_VERIFY := "VERIFY-96-01-F19-13-79-waiver"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "waived_subject_evidenced": false, "waiving_party_evidenced": false, "waiver_trigger_evidenced": false, "waiver_scope_evidenced": false, "waiver_duration_evidenced": false, "reinstatement_rule_evidenced": false, "waiver_consequence_evidenced": false, "waiver_display_rule_evidenced": false, "waiver_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_entries", "combat_report_entries", "hunting_entries", "report_detail_panels"]
const FORMS := ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"announcement_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"combat_report_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"hunting_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule"],
	"report_detail_panels": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule"],
}
const HAZARDS := {
	"active_waiver_displayed_void_second_shares_waiver": "repaired interim",
	"expired_waiver_returns_unwaived_after_reload_none_rowed": "repaired interim",
	"waived_unrowed_waiving_party": "repaired interim",
	"held_waived_beyond_unrowed_scope_or_duration": "repaired interim",
	"waiver_outcome_invented_contrary_to_rows": "repaired interim",
	"no_waiver_collapsed_unwaived": "repaired interim",
}
## One census row interim: surface x waiver form,
## full 70.91 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"waived_subject":
				behaviour = "the waived subject, a report entry, an announcement record, a combat entry, a hunting figure, a standing report list or no waived subject at all exactly as rowed and never assumed, is printed interim citing ratification (round 95) and delegation (round 94), unwaived distinct from offered, offered from waived, waived from conditional, conditional from active, active from refused, refused from expired, expired from reinstated, reinstated from void, void from no-waiver, waived from unwaived, absence of a waived subject, a waiving party, a waiver trigger, a waiver scope, a waiver duration, a reinstatement rule, a waiver consequence or a waiver display rule stated in words never left blank, a surface with no waiver at all printing its no-waiver row explicitly, a report list never displaying active waiver for a case whose rowed waiver was void while a second case silently shares that waiver"
			"waiving_party":
				behaviour = "the waiving party, the waiving report designation, announcement or combat state, hunting category, detail category or no waiving party as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), relinquishment only by the rowed waiving party, never by display accident, a case never waived by an unrowed waiving party"
			"waiver_trigger":
				behaviour = "the waiver trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or waived, a case never held waived beyond unrowed scope or duration"
			"waiver_scope":
				behaviour = "the waiver scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, waived and conditional presentation only where rowed, whether an active waiver binds later cases or only the rowed case stated, void never presented as merely conditional"
			"waiver_duration":
				behaviour = "the waiver duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), waiver outcomes never invented contrary to rows, waived kept strictly apart from offered, void strictly apart from no-waiver, whether re-waiver or transfer to another waiving party is rowed stated"
			"reinstatement_rule":
				behaviour = "the reinstatement rule, what happens on refusal, expiry, reinstatement and voiding, and when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered are printed interim citing failure (round 47) and absence (round 43), whether the waived case is restored, narrowed, relinquished or left standing, and what happens when waiving party or waived subject is removed, replaced or unavailable, stated"
			"waiver_consequence":
				behaviour = "the waiver consequence, what relinquishment does to the waived subject and later cases, is printed interim citing sanction (round 88) and exemption (round 87), consequence stated before a case counts as active, refused kept apart from expired, reinstated apart from void"
			"waiver_display_rule":
				behaviour = "the waiver display rule is printed interim citing signalling (round 77), whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, stated, no-waiver never collapsed into unwaived, expired never shown as no-waiver"
			"waiver_recording":
				behaviour = "waiver recording is printed interim citing commitment (round 92), whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-waiver never carrying a waived subject, waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule or waiver consequence"
	return {"ok": true, "classic": false, "reachable": reachable, "waived_subject": "waived subject interim (report entry/announcement record/combat entry/hunting figure/standing report list/no waived subject as rowed), no waived subject stated in words where that is the ruling, unwaived distinct from offered, waived from conditional, void from no-waiver", "waiving_party": "waiving party interim (waiving report designation/announcement or combat state/hunting category/detail category/no waiving party as rowed), no waiving party stated in words where that is the ruling, case never waived by an unrowed waiving party", "waiver_trigger": "waiver trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never held waived beyond unrowed scope or duration", "waiver_scope": "waiver scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "waiver_duration": "waiver duration interim exactly as rowed, no duration stated in words where that is the ruling, waiver outcomes never invented contrary to rows", "reinstatement_rule": "reinstatement rule interim, no reinstatement stated in words where that is the ruling, expired/reinstated/void/refused/active/conditional/waived/offered stated before counting", "waiver_consequence": "waiver consequence interim, no consequence stated in words where that is the ruling, refused distinct from expired, reinstated from void", "waiver_display_rule": "waiver display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-waiver never collapsed into unwaived, expired never shown as no-waiver", "waiver_recording": "waiver recording interim, no record stated in words where that is the ruling, no-waiver never carrying a waived subject, waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule or waiver consequence", "persistence": "persistence across save, load and transfer interim, waived subject, waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence and waiver display state preserved or recomputation point printed, unratified/ratified/refused rowed transitions, a reload neither returning an expired waiver as merely unwaived where none was rowed nor displaying active waiver for a void case, a contradicted row reopens its Check", "unknown_waiver": "unknown waiver interim, unknown represented unknown, never shown as unwaived, offered, waived, conditional, active, refused, expired, reinstated, void or no-waiver, unrowed waiver gets no invented waiving party, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Waiver assessment interim: active for void,
## expired returning unwaived, unrowed waiving party,
## beyond unrowed scope or duration, invented outcome,
## no-waiver collapsed flagged.
static func assess(active_waiver_displayed_void_second_shares_waiver: bool, expired_waiver_returns_unwaived_after_reload_none_rowed: bool, waived_unrowed_waiving_party: bool, held_waived_beyond_unrowed_scope_or_duration: bool, waiver_outcome_invented_contrary_to_rows: bool, no_waiver_collapsed_unwaived: bool) -> Dictionary:
	var flags: Array = []
	if active_waiver_displayed_void_second_shares_waiver:
		flags.append("a report list displaying active waiver for a case whose rowed waiver was void while a second case silently shares that waiver")
	if expired_waiver_returns_unwaived_after_reload_none_rowed:
		flags.append("an expired report waiver returning as merely unwaived after save and load where no unwaived state was rowed")
	if waived_unrowed_waiving_party:
		flags.append("a case waived by an unrowed waiving party")
	if held_waived_beyond_unrowed_scope_or_duration:
		flags.append("a case held waived beyond unrowed scope or duration")
	if waiver_outcome_invented_contrary_to_rows:
		flags.append("a waiver outcome invented contrary to rows")
	if no_waiver_collapsed_unwaived:
		flags.append("no-waiver collapsed into unwaived")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
