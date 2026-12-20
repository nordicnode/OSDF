class_name ReportNominationForms
extends RefCounted
## Prompt 13.83 sole owner: report nomination and
## election forms (70.95 tuple).
## Host Prompt 13.82 cited, restated none; cites
## registration 99, attestation 98; custody 97,
## waiver 96; ratification 95, delegation 94;
## guarantee 93, commitment 92; consent 91,
## reciprocity 90; reward 89, sanction 88;
## exemption 87, appeal 86; authority 52,
## obligation 53; identity 58, failure 47;
## absence 43, signalling 77, 70.95 nomination
## template, registers 140.80/444.77 by label;
## none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D (a mayoral election announcement exists; it
## is not a report nomination rule), :325
## PETITION_IGNORED A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :1113 D_PETITIONS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17
## flat listed rows, duplicates uncollapsed, Enter:
## View report; capture 16 announcement repeat-collapse
## x395/x20 (announcements surface only, exact count
## shown). Zero nominat tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three). No nominated
## subject, nominator, nominee, nomination
## beneficiary, nomination trigger, nomination scope,
## nomination term, withdrawal rule, nomination
## display rule or nomination recording rule is
## evidenced for reports, and no classic report
## nomination behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-100-01-F19-13-83-nomination,
## VERIFY-180-01-F18-13-83-nomination, template 70.95.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-180-01-F18-13-83-nomination"
const SPEC_VERIFY := "VERIFY-100-01-F19-13-83-nomination"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "nominated_subject_evidenced": false, "nominator_evidenced": false, "nominee_evidenced": false, "nomination_beneficiary_evidenced": false, "nomination_trigger_evidenced": false, "nomination_scope_evidenced": false, "nomination_term_evidenced": false, "withdrawal_rule_evidenced": false, "nomination_display_rule_evidenced": false, "nomination_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_event_reports", "justice_and_mandate_reports", "stock_and_status_reports", "report_export_entries"]
const FORMS := ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"combat_and_event_reports": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule"],
	"justice_and_mandate_reports": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"stock_and_status_reports": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule"],
	"report_export_entries": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
}
const HAZARDS := {
	"confirmed_nomination_displayed_void_second_shares_nominee": "repaired interim",
	"expired_nomination_returns_unnominated_after_reload_none_rowed": "repaired interim",
	"nominated_unrowed_nominator_or_beneficiary": "repaired interim",
	"nominated_beyond_unrowed_scope_or_term": "repaired interim",
	"nomination_outcome_invented_contrary_to_rows": "repaired interim",
	"no_nomination_collapsed_unnominated": "repaired interim",
}
## One census row interim: surface x nomination form,
## full 70.95 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"nominated_subject":
				behaviour = "the nominated subject, an individual report, an announcement entry, a mandate figure, a status listing, a standing report list or no nominated subject at all exactly as rowed and never assumed, is printed interim citing registration (round 99) and attestation (round 98), unnominated distinct from proposed, proposed from nominated, nominated from conditional, conditional from confirmed, confirmed from refused, refused from expired, expired from withdrawn, withdrawn from void, void from no-nomination, nominated from unnominated, absence of a nominated subject, a nominator, a nominee, a nomination beneficiary, a nomination trigger, a nomination scope, a nomination term, a withdrawal rule or a nomination display rule stated in words never left blank, a surface with no nomination at all printing its no-nomination row explicitly, a report list never displaying confirmed nomination for a case whose rowed nomination was void while a second case silently shares that nominee"
			"nominator":
				behaviour = "the nominator, the report designation, the announcement list, the status category or no nominator as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), nomination made only by the rowed nominator, never by display accident, a case never nominated by an unrowed nominator, whether a nominator may nominate for another beneficiary stated"
			"nominee":
				behaviour = "the nominee, named separately from the nominated subject where rowed, or no nominee as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), a second case never silently sharing a nominee, nominee never collapsed into the nominated subject"
			"nomination_beneficiary":
				behaviour = "the nomination beneficiary, the original event, the report designation, the announcement state or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), nomination only for the rowed beneficiary, a case never nominated for an unrowed beneficiary"
			"nomination_trigger":
				behaviour = "the nomination trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or nominated, a case never nominated beyond unrowed scope or term"
			"nomination_scope":
				behaviour = "the nomination scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, nominated and conditional presentation only where rowed, whether a confirmed nomination binds later cases or only the rowed case stated, void never presented as merely conditional"
			"nomination_term":
				behaviour = "the nomination term exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), nomination outcomes never invented contrary to rows, nominated kept strictly apart from proposed, void strictly apart from no-nomination, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed stated"
			"withdrawal_rule":
				behaviour = "the withdrawal rule, what refusal, expiry, withdrawal and voiding require, and when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed are printed interim citing failure (round 47) and absence (round 43), what happens when nominator, nominee, beneficiary or nominated subject is removed or unavailable stated, withdrawn never shown as never-nominated"
			"nomination_display_rule":
				behaviour = "the nomination display rule is printed interim citing signalling (round 77), whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, stated, no-nomination never collapsed into unnominated, expired never shown as no-nomination"
			"nomination_recording":
				behaviour = "nomination recording is printed interim citing commitment (round 92), whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-nomination never carrying a nominated subject, nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term or withdrawal rule"
	return {"ok": true, "classic": false, "reachable": reachable, "nominated_subject": "nominated subject interim (individual report/announcement entry/mandate figure/status listing/standing report list/no nominated subject as rowed), no nominated subject stated in words where that is the ruling, unnominated distinct from proposed, nominated from conditional, void from no-nomination", "nominator": "nominator interim (report designation/announcement list/status category/no nominator as rowed), no nominator stated in words where that is the ruling, case never nominated by an unrowed nominator", "nominee": "nominee interim named separately from the nominated subject where rowed, no nominee stated in words where that is the ruling, second case never silently sharing a nominee", "nomination_beneficiary": "nomination beneficiary interim (original event/report designation/announcement state/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never nominated for an unrowed beneficiary", "nomination_trigger": "nomination trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never nominated beyond unrowed scope or term", "nomination_scope": "nomination scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "nomination_term": "nomination term interim exactly as rowed, no term stated in words where that is the ruling, nomination outcomes never invented contrary to rows", "withdrawal_rule": "withdrawal rule interim, no withdrawal rule stated in words where that is the ruling, expired/withdrawn/void/refused/confirmed/conditional/nominated/proposed stated before counting, withdrawn never shown as never-nominated", "nomination_display_rule": "nomination display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-nomination never collapsed into unnominated, expired never shown as no-nomination", "nomination_recording": "nomination recording interim, no record stated in words where that is the ruling, no-nomination never carrying a nominated subject, nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term or withdrawal rule", "persistence": "persistence across save, load and transfer interim, nominated subject, nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term, withdrawal rule and nomination display state preserved or recomputation point printed, a reload neither returning an expired nomination as merely unnominated where none was rowed nor displaying confirmed nomination for a void case, a contradicted row reopens its Check", "unknown_nomination": "unknown nomination interim, unknown represented unknown, never shown as unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void or no-nomination, unrowed nomination gets no invented nominator, nominee, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Nomination assessment interim: confirmed for void,
## expired returning unnominated, unrowed nominator
## or beneficiary, beyond unrowed scope or term,
## invented outcome, no-nomination collapsed flagged.
static func assess(confirmed_nomination_displayed_void_second_shares_nominee: bool, expired_nomination_returns_unnominated_after_reload_none_rowed: bool, nominated_unrowed_nominator_or_beneficiary: bool, nominated_beyond_unrowed_scope_or_term: bool, nomination_outcome_invented_contrary_to_rows: bool, no_nomination_collapsed_unnominated: bool) -> Dictionary:
	var flags: Array = []
	if confirmed_nomination_displayed_void_second_shares_nominee:
		flags.append("a report list displaying confirmed nomination for a case whose rowed nomination was void while a second case silently shares that nominee")
	if expired_nomination_returns_unnominated_after_reload_none_rowed:
		flags.append("an expired report nomination returning as merely unnominated after save and load where no unnominated state was rowed")
	if nominated_unrowed_nominator_or_beneficiary:
		flags.append("a case nominated by an unrowed nominator or for an unrowed beneficiary")
	if nominated_beyond_unrowed_scope_or_term:
		flags.append("a case nominated beyond unrowed scope or term")
	if nomination_outcome_invented_contrary_to_rows:
		flags.append("a nomination outcome invented contrary to rows")
	if no_nomination_collapsed_unnominated:
		flags.append("no-nomination collapsed into unnominated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
