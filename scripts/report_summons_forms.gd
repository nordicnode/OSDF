class_name ReportSummonsForms
extends RefCounted
## Prompt 13.84 sole owner: report summons and
## convocation forms (70.96 tuple).
## Host Prompt 13.83 cited, restated none; cites
## nomination 100, registration 99; attestation 98,
## custody 97; waiver 96, ratification 95;
## delegation 94, guarantee 93; commitment 92,
## consent 91; reciprocity 90, reward 89;
## sanction 88, exemption 87; appeal 86,
## authority 52; obligation 53, identity 58;
## failure 47, absence 43; signalling 77,
## 70.96 summons template, registers
## 140.81/444.78 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report summons rule);
## interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero summon/convoc/subpoena tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three). No summoned
## subject, summoner, summoned party, summons
## beneficiary, summons trigger, summons scope,
## summons deadline, excuse rule, summons display
## rule or summons recording rule is evidenced for
## reports, and no classic report summons behaviour
## exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-101-01-F19-13-84-summons,
## VERIFY-181-01-F18-13-84-summons, template 70.96.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-181-01-F18-13-84-summons"
const SPEC_VERIFY := "VERIFY-101-01-F19-13-84-summons"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "summoned_subject_evidenced": false, "summoner_evidenced": false, "summoned_party_evidenced": false, "summons_beneficiary_evidenced": false, "summons_trigger_evidenced": false, "summons_scope_evidenced": false, "summons_deadline_evidenced": false, "excuse_rule_evidenced": false, "summons_display_rule_evidenced": false, "summons_recording_evidenced": false}
const SURFACES := ["announcement_and_combat_reports", "job_cancellation_lists", "unit_and_item_reports", "historical_and_legends_entries", "message_and_alert_displays"]
const FORMS := ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_combat_reports": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"job_cancellation_lists": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule"],
	"unit_and_item_reports": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule"],
	"historical_and_legends_entries": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"message_and_alert_displays": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "excuse_rule", "summons_display_rule", "summons_recording"],
}
const HAZARDS := {
	"acknowledged_summons_displayed_void_second_shares_summoned_party": "repaired interim",
	"expired_summons_returns_unsummoned_after_reload_none_rowed": "repaired interim",
	"summoned_unrowed_summoner_or_beneficiary": "repaired interim",
	"summoned_beyond_unrowed_scope_or_deadline": "repaired interim",
	"summons_outcome_invented_contrary_to_rows": "repaired interim",
	"no_summons_collapsed_unsummoned": "repaired interim",
}
## One census row interim: surface x summons form,
## full 70.96 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"summoned_subject":
				behaviour = "the summoned subject, an individual report, an announcement entry, a message figure, a cancellation record, a standing report list or no summoned subject at all exactly as rowed and never assumed, is printed interim citing nomination (round 100) and registration (round 99), unsummoned distinct from issued, issued from summoned, summoned from conditional, conditional from acknowledged, acknowledged from refused, refused from expired, expired from excused, excused from void, void from no-summons, summoned from unsummoned, absence of a summoned subject, a summoner, a summoned party, a summons beneficiary, a summons trigger, a summons scope, a summons deadline, an excuse rule or a summons display rule stated in words never left blank, a surface with no summons at all printing its no-summons row explicitly, a report list never displaying acknowledged summons for a case whose rowed summons was void while a second case silently shares that summoned party"
			"summoner":
				behaviour = "the summoner, the announcement designation, the report or message list, the alert category or no summoner as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), summons issued only by the rowed summoner, never by display accident, a case never summoned by an unrowed summoner, whether re-summons, renewal or transfer to another summoner is rowed stated"
			"summoned_party":
				behaviour = "the summoned party, named separately from the summoned subject where rowed, or no summoned party as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), a second case never silently sharing a summoned party, summoned party never collapsed into the summoned subject, transfer to another summoned party only where rowed"
			"summons_beneficiary":
				behaviour = "the summons beneficiary, the original reporter, the report designation, the alert state or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), summons only for the rowed beneficiary, a case never summoned for an unrowed beneficiary"
			"summons_trigger":
				behaviour = "the summons trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as issued or summoned, a case never summoned beyond unrowed scope or deadline"
			"summons_scope":
				behaviour = "the summons scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), issued, summoned and conditional presentation only where rowed, whether an acknowledged summons binds later cases or only the rowed case stated, void never presented as merely conditional"
			"summons_deadline":
				behaviour = "the summons deadline exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), summons outcomes never invented contrary to rows, summoned kept strictly apart from issued, void strictly apart from no-summons, whether re-summons or renewal past the deadline is rowed stated"
			"excuse_rule":
				behaviour = "the excuse rule, what refusal, expiry, excuse and voiding require, and when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued are printed interim citing failure (round 47) and absence (round 43), what happens when summoner, summoned party, beneficiary or summoned subject is removed or unavailable stated, excused never shown as never-summoned"
			"summons_display_rule":
				behaviour = "the summons display rule is printed interim citing signalling (round 77), whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, stated, no-summons never collapsed into unsummoned, expired never shown as no-summons"
			"summons_recording":
				behaviour = "summons recording is printed interim citing commitment (round 92), whether each issue, summons, condition, acknowledgement, refusal, expiry, excuse and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-summons never carrying a summoned subject, summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline or excuse rule"
	return {"ok": true, "classic": false, "reachable": reachable, "summoned_subject": "summoned subject interim (individual report/announcement entry/message figure/cancellation record/standing report list/no summoned subject as rowed), no summoned subject stated in words where that is the ruling, unsummoned distinct from issued, summoned from conditional, void from no-summons", "summoner": "summoner interim (announcement designation/report or message list/alert category/no summoner as rowed), no summoner stated in words where that is the ruling, case never summoned by an unrowed summoner", "summoned_party": "summoned party interim named separately from the summoned subject where rowed, no summoned party stated in words where that is the ruling, second case never silently sharing a summoned party", "summons_beneficiary": "summons beneficiary interim (original reporter/report designation/alert state/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never summoned for an unrowed beneficiary", "summons_trigger": "summons trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never summoned beyond unrowed scope or deadline", "summons_scope": "summons scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "summons_deadline": "summons deadline interim exactly as rowed, no deadline stated in words where that is the ruling, summons outcomes never invented contrary to rows", "excuse_rule": "excuse rule interim, no excuse rule stated in words where that is the ruling, expired/excused/void/refused/acknowledged/conditional/summoned/issued stated before counting, excused never shown as never-summoned", "summons_display_rule": "summons display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-summons never collapsed into unsummoned, expired never shown as no-summons", "summons_recording": "summons recording interim, no record stated in words where that is the ruling, no-summons never carrying a summoned subject, summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline or excuse rule", "persistence": "persistence across save, load and transfer interim, summoned subject, summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline, excuse rule and summons display state preserved or recomputation point printed, a reload neither returning an expired summons as merely unsummoned where none was rowed nor displaying acknowledged summons for a void case, a contradicted row reopens its Check", "unknown_summons": "unknown summons interim, unknown represented unknown, never shown as unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void or no-summons, unrowed summons gets no invented summoner, summoned party, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Summons assessment interim: acknowledged for void,
## expired returning unsummoned, unrowed summoner
## or beneficiary, beyond unrowed scope or deadline,
## invented outcome, no-summons collapsed flagged.
static func assess(acknowledged_summons_displayed_void_second_shares_summoned_party: bool, expired_summons_returns_unsummoned_after_reload_none_rowed: bool, summoned_unrowed_summoner_or_beneficiary: bool, summoned_beyond_unrowed_scope_or_deadline: bool, summons_outcome_invented_contrary_to_rows: bool, no_summons_collapsed_unsummoned: bool) -> Dictionary:
	var flags: Array = []
	if acknowledged_summons_displayed_void_second_shares_summoned_party:
		flags.append("a report list displaying acknowledged summons for a case whose rowed summons was void while a second case silently shares that summoned party")
	if expired_summons_returns_unsummoned_after_reload_none_rowed:
		flags.append("an expired report summons returning as merely unsummoned after save and load where no unsummoned state was rowed")
	if summoned_unrowed_summoner_or_beneficiary:
		flags.append("a case summoned by an unrowed summoner or for an unrowed beneficiary")
	if summoned_beyond_unrowed_scope_or_deadline:
		flags.append("a case summoned beyond unrowed scope or deadline")
	if summons_outcome_invented_contrary_to_rows:
		flags.append("a summons outcome invented contrary to rows")
	if no_summons_collapsed_unsummoned:
		flags.append("no-summons collapsed into unsummoned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
