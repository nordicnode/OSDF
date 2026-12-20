class_name ReportQuorumForms
extends RefCounted
## Prompt 13.86 sole owner: report quorum and
## attendance-threshold forms (70.98 tuple).
## Host Prompt 13.85 cited, restated none; cites
## adjournment 102, summons 101; nomination 100,
## registration 99; attestation 98, custody 97;
## waiver 96, ratification 95; delegation 94;
## guarantee 93, commitment 92; consent 91;
## reciprocity 90, reward 89; sanction 88,
## exemption 87; appeal 86, authority 52;
## obligation 53, identity 58; failure 47,
## absence 43; signalling 77, 70.98 quorum template,
## registers 140.83/444.80 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report quorum rule);
## interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero quorum/attend/threshold tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three). No quorum subject,
## quorum counter, quorum beneficiary, quorum trigger,
## quorum scope, quorum threshold, quorum duration,
## quorum display rule or quorum recording rule is
## evidenced for reports, and no classic report
## quorum behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-103-01-F19-13-86-quorum,
## VERIFY-183-01-F18-13-86-quorum, template 70.98.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-183-01-F18-13-86-quorum"
const SPEC_VERIFY := "VERIFY-103-01-F19-13-86-quorum"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "quorum_subject_evidenced": false, "quorum_counter_evidenced": false, "quorum_beneficiary_evidenced": false, "quorum_trigger_evidenced": false, "quorum_scope_evidenced": false, "quorum_threshold_evidenced": false, "quorum_duration_evidenced": false, "quorum_display_rule_evidenced": false, "quorum_recording_evidenced": false}
const SURFACES := ["announcement_report", "combat_report", "report_list", "report_filter", "scroll_position", "report_totals"]
const FORMS := ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_report": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"combat_report": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"report_list": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"report_filter": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule"],
	"scroll_position": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule"],
	"report_totals": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_display_rule", "quorum_recording"],
}
const HAZARDS := {
	"quorate_displayed_void_second_shares_quorum_counter": "repaired interim",
	"expired_quorum_returns_unquorate_after_reload_none_rowed": "repaired interim",
	"quorate_unrowed_counter_or_beneficiary": "repaired interim",
	"quorate_beyond_unrowed_scope_threshold_or_duration": "repaired interim",
	"quorum_outcome_invented_contrary_to_rows": "repaired interim",
	"no_quorum_collapsed_unquorate": "repaired interim",
}
## One census row interim: surface x quorum form,
## full 70.98 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"quorum_subject":
				behaviour = "the quorum subject, a report entry, a report category, a filter figure, a scroll figure, a standing report list or no quorum subject at all exactly as rowed and never assumed, is printed interim citing adjournment (round 102) and summons (round 101), unquorate distinct from proposed, proposed from quorate, quorate from conditional, conditional from suspended, suspended from lapsed, lapsed from expired, expired from void, void from recessed, recessed from no-quorum, quorate from unquorate, absence of a quorum subject, a quorum counter, a quorum beneficiary, a quorum trigger, a quorum scope, a quorum threshold, a quorum duration or a quorum display rule stated in words never left blank, a surface with no quorum at all printing its no-quorum row explicitly, a report list never displaying a quorate case whose rowed quorum was void while a second case silently shares that quorum counter"
			"quorum_counter":
				behaviour = "the quorum counter, the report list, the filter state, the category designation or no quorum counter as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), quorum counted only by the rowed counter, never by display accident, a case never counted quorate by an unrowed quorum counter, whether recount, transfer to another counter or a recessed count differing from a full quorum is rowed stated"
			"quorum_beneficiary":
				behaviour = "the quorum beneficiary, the original report, the report designation, the filter state or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), quorum only for the rowed beneficiary, a case never counted quorate for an unrowed beneficiary, transfer to another beneficiary only where rowed"
			"quorum_trigger":
				behaviour = "the quorum trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or quorate, a case never counted quorate beyond unrowed scope, threshold or duration"
			"quorum_scope":
				behaviour = "the quorum scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, quorate and conditional presentation only where rowed, whether a quorate count binds later cases or only the rowed case stated, void never presented as merely conditional, lapsed never shown as never-quorate"
			"quorum_threshold":
				behaviour = "the quorum threshold exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), quorum outcomes never invented contrary to rows, quorate kept strictly apart from proposed, void strictly apart from no-quorum, whether a recessed count differs from a full quorum in threshold stated, threshold never assumed from a displayed total"
			"quorum_duration":
				behaviour = "the quorum duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), what happens when quorum counter, beneficiary or quorum subject is removed or unavailable stated, whether extension or renewal past the duration is rowed stated, expired never shown as no-quorum"
			"quorum_display_rule":
				behaviour = "the quorum display rule is printed interim citing signalling (round 77), whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, stated, no-quorum never collapsed into unquorate, expired never shown as no-quorum"
			"quorum_recording":
				behaviour = "quorum recording is printed interim citing commitment (round 92), whether each proposal, count, condition, suspension, lapsing, expiry, voiding and recess event is recorded, where, and whether it survives save, load and transfer stated, no-quorum never carrying a quorum subject, quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold or quorum duration"
	return {"ok": true, "classic": false, "reachable": reachable, "quorum_subject": "quorum subject interim (report entry/report category/filter figure/scroll figure/standing report list/no quorum subject as rowed), no quorum subject stated in words where that is the ruling, unquorate distinct from proposed, quorate from conditional, void from no-quorum", "quorum_counter": "quorum counter interim (report list/filter state/category designation/no quorum counter as rowed), no quorum counter stated in words where that is the ruling, case never counted quorate by an unrowed quorum counter", "quorum_beneficiary": "quorum beneficiary interim (original report/report designation/filter state/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never counted quorate for an unrowed beneficiary", "quorum_trigger": "quorum trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never counted quorate beyond unrowed scope, threshold or duration", "quorum_scope": "quorum scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional, lapsed never shown as never-quorate", "quorum_threshold": "quorum threshold interim exactly as rowed, no threshold stated in words where that is the ruling, quorum outcomes never invented contrary to rows, threshold never assumed from a displayed total", "quorum_duration": "quorum duration interim exactly as rowed, no duration stated in words where that is the ruling, expired never shown as no-quorum", "quorum_display_rule": "quorum display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-quorum never collapsed into unquorate, expired never shown as no-quorum", "quorum_recording": "quorum recording interim, no record stated in words where that is the ruling, no-quorum never carrying a quorum subject, quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold or quorum duration", "persistence": "persistence across save, load and transfer interim, quorum subject, quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold, quorum duration and quorum display state preserved or recomputation point printed, a reload neither returning an expired quorum as merely unquorate where none was rowed nor displaying a quorate case whose rowed quorum was void, a contradicted row reopens its Check", "unknown_quorum": "unknown quorum interim, unknown represented unknown, never shown as unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed or no-quorum, unrowed quorum gets no invented counter, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Quorum assessment interim: quorate for void,
## expired returning unquorate, unrowed counter
## or beneficiary, beyond unrowed scope/threshold/
## duration, invented outcome, no-quorum collapsed.
static func assess(quorate_displayed_void_second_shares_quorum_counter: bool, expired_quorum_returns_unquorate_after_reload_none_rowed: bool, quorate_unrowed_counter_or_beneficiary: bool, quorate_beyond_unrowed_scope_threshold_or_duration: bool, quorum_outcome_invented_contrary_to_rows: bool, no_quorum_collapsed_unquorate: bool) -> Dictionary:
	var flags: Array = []
	if quorate_displayed_void_second_shares_quorum_counter:
		flags.append("a report list displaying a quorate case whose rowed quorum was void while a second case silently shares that quorum counter")
	if expired_quorum_returns_unquorate_after_reload_none_rowed:
		flags.append("an expired report quorum returning as merely unquorate after save and load where no unquorate state was rowed")
	if quorate_unrowed_counter_or_beneficiary:
		flags.append("a case counted quorate by an unrowed quorum counter or for an unrowed beneficiary")
	if quorate_beyond_unrowed_scope_threshold_or_duration:
		flags.append("a case counted quorate beyond unrowed scope, threshold or duration")
	if quorum_outcome_invented_contrary_to_rows:
		flags.append("a quorum outcome invented contrary to rows")
	if no_quorum_collapsed_unquorate:
		flags.append("no-quorum collapsed into unquorate")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
