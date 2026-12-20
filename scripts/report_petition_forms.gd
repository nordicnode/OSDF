class_name ReportPetitionForms
extends RefCounted
## Prompt 13.88 sole owner: report petition and
## request forms (70.100 tuple).
## Host Prompt 13.87 cited, restated none; cites
## veto 104, quorum 103; adjournment 102,
## summons 101; nomination 100, registration 99;
## attestation 98, custody 97; waiver 96,
## ratification 95; delegation 94, guarantee 93;
## commitment 92, consent 91; reciprocity 90,
## reward 89; sanction 88, exemption 87;
## appeal 86, authority 52; obligation 53,
## identity 58; failure 47, absence 43;
## signalling 77, 70.100 petition template,
## registers 140.85/444.82 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report petition rule);
## interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS (visitor petitions screen bind, not a
## report petition rule), :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; d_init.txt :251 visitor
## petition to stay at the fort (visitor cap wording,
## not a report petition rule); capture 17 flat listed
## rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Petition tokens in genuine text are only
## PETITION_IGNORED, D_PETITIONS and the d_init visitor
## wording (grep verified); no petition subject,
## petitioner, petition beneficiary, petition trigger,
## petition scope, grant rule, petition duration,
## petition display rule or petition recording rule is
## evidenced for reports, and no classic report
## petition behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-105-01-F19-13-88-petition,
## VERIFY-185-01-F18-13-88-petition, template 70.100.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-185-01-F18-13-88-petition"
const SPEC_VERIFY := "VERIFY-105-01-F19-13-88-petition"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "petition_subject_evidenced": false, "petitioner_evidenced": false, "petition_beneficiary_evidenced": false, "petition_trigger_evidenced": false, "petition_scope_evidenced": false, "grant_rule_evidenced": false, "petition_duration_evidenced": false, "petition_display_rule_evidenced": false, "petition_recording_evidenced": false}
const SURFACES := ["announcement_report_rows", "combat_report_rows", "dwarf_thought_and_status_rows", "justice_and_mandate_report_rows"]
const FORMS := ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_report_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"combat_report_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"dwarf_thought_and_status_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule"],
	"justice_and_mandate_report_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_display_rule", "petition_recording"],
}
const HAZARDS := {
	"granted_displayed_void_second_shares_petitioner": "repaired interim",
	"expired_petition_returns_unpetitioned_after_reload_none_rowed": "repaired interim",
	"petitioned_unrowed_petitioner_or_beneficiary": "repaired interim",
	"petitioned_beyond_unrowed_scope_grant_rule_or_duration": "repaired interim",
	"petition_outcome_invented_contrary_to_rows": "repaired interim",
	"no_petition_collapsed_unpetitioned": "repaired interim",
}
## One census row interim: surface x petition form,
## full 70.100 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"petition_subject":
				behaviour = "the petition subject, an individual report entry, a report category figure, a standing report list, a report total or no petition subject at all exactly as rowed and never assumed, is printed interim citing veto (round 104) and quorum (round 103), unpetitioned distinct from proposed, proposed from petitioned, petitioned from conditional, conditional from suspended, suspended from granted, granted from expired, expired from void, void from withdrawn, withdrawn from no-petition, petitioned from unpetitioned, absence of a petition subject, a petitioner, a petition beneficiary, a petition trigger, a petition scope, a grant rule, a petition duration or a petition display rule stated in words never left blank, a surface with no petition at all printing its no-petition row explicitly, a report list never displaying a granted case whose rowed petition was void while a second case silently shares that petitioner"
			"petitioner":
				behaviour = "the petitioner, the report designation, the report list, the report category or no petitioner as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), a case requested only by the rowed petitioner, never by display accident, a case never requested by an unrowed petitioner, whether transfer to another petitioner or a withdrawn petition differing from a granted petition is rowed stated"
			"petition_beneficiary":
				behaviour = "the petition beneficiary, the report designation, the report state, the original report category or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), petition only for the rowed beneficiary, a case never requested for an unrowed beneficiary, transfer to another beneficiary only where rowed"
			"petition_trigger":
				behaviour = "the petition trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or petitioned, a case never petitioned beyond unrowed scope, grant rule or duration"
			"petition_scope":
				behaviour = "the petition scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, petitioned and conditional presentation only where rowed, whether a petition binds later cases or only the rowed case stated, void never presented as merely conditional, granted never shown as never-petitioned"
			"grant_rule":
				behaviour = "the grant rule exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), petition outcomes never invented contrary to rows, petitioned kept strictly apart from proposed, void strictly apart from no-petition, whether a withdrawn petition differs from a granted petition in grant rule stated, grant never assumed from a displayed total"
			"petition_duration":
				behaviour = "the petition duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), what happens when petitioner, beneficiary or petition subject is removed or unavailable stated, whether extension or renewal past the duration is rowed stated, expired never shown as no-petition"
			"petition_display_rule":
				behaviour = "the petition display rule is printed interim citing signalling (round 77), whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, stated, no-petition never collapsed into unpetitioned, expired never shown as no-petition"
			"petition_recording":
				behaviour = "petition recording is printed interim citing commitment (round 92), whether each proposal, petition, condition, suspension, grant, expiry, voiding and withdrawal event is recorded, where, and whether it survives save, load and transfer stated, no-petition never carrying a petition subject, petitioner, petition beneficiary, petition trigger, petition scope, grant rule or petition duration"
	return {"ok": true, "classic": false, "reachable": reachable, "petition_subject": "petition subject interim (individual report entry/report category figure/standing report list/report total/no petition subject as rowed), no petition subject stated in words where that is the ruling, unpetitioned distinct from proposed, petitioned from conditional, void from no-petition", "petitioner": "petitioner interim (report designation/report list/report category/no petitioner as rowed), no petitioner stated in words where that is the ruling, case never requested by an unrowed petitioner", "petition_beneficiary": "petition beneficiary interim (report designation/report state/original report category/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never requested for an unrowed beneficiary", "petition_trigger": "petition trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never petitioned beyond unrowed scope, grant rule or duration", "petition_scope": "petition scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional, granted never shown as never-petitioned", "grant_rule": "grant rule interim exactly as rowed, no grant rule stated in words where that is the ruling, petition outcomes never invented contrary to rows, grant never assumed from a displayed total", "petition_duration": "petition duration interim exactly as rowed, no duration stated in words where that is the ruling, expired never shown as no-petition", "petition_display_rule": "petition display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-petition never collapsed into unpetitioned, expired never shown as no-petition", "petition_recording": "petition recording interim, no record stated in words where that is the ruling, no-petition never carrying a petition subject, petitioner, petition beneficiary, petition trigger, petition scope, grant rule or petition duration", "persistence": "persistence across save, load and transfer interim, petition subject, petitioner, petition beneficiary, petition trigger, petition scope, grant rule, petition duration and petition display state preserved or recomputation point printed, a reload neither returning an expired petition as merely unpetitioned where none was rowed nor displaying a granted case whose rowed petition was void, a contradicted row reopens its Check", "unknown_petition": "unknown petition interim, unknown represented unknown, never shown as unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn or no-petition, unrowed petition gets no invented petitioner, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Petition assessment interim: granted for void,
## expired returning unpetitioned, unrowed petitioner
## or beneficiary, beyond unrowed scope/grant
## rule/duration, invented outcome, no-petition collapsed.
static func assess(granted_displayed_void_second_shares_petitioner: bool, expired_petition_returns_unpetitioned_after_reload_none_rowed: bool, petitioned_unrowed_petitioner_or_beneficiary: bool, petitioned_beyond_unrowed_scope_grant_rule_or_duration: bool, petition_outcome_invented_contrary_to_rows: bool, no_petition_collapsed_unpetitioned: bool) -> Dictionary:
	var flags: Array = []
	if granted_displayed_void_second_shares_petitioner:
		flags.append("a report list displaying a granted case whose rowed petition was void while a second case silently shares that petitioner")
	if expired_petition_returns_unpetitioned_after_reload_none_rowed:
		flags.append("an expired report petition returning as merely unpetitioned after save and load where no unpetitioned state was rowed")
	if petitioned_unrowed_petitioner_or_beneficiary:
		flags.append("a case requested by an unrowed petitioner or for an unrowed beneficiary")
	if petitioned_beyond_unrowed_scope_grant_rule_or_duration:
		flags.append("a case petitioned beyond unrowed scope, grant rule or duration")
	if petition_outcome_invented_contrary_to_rows:
		flags.append("a petition outcome invented contrary to rows")
	if no_petition_collapsed_unpetitioned:
		flags.append("no-petition collapsed into unpetitioned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
