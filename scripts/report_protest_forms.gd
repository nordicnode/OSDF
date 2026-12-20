class_name ReportProtestForms
extends RefCounted
## Prompt 13.89 sole owner: report protest and
## objection forms (70.101 tuple).
## Host Prompt 13.88 cited, restated none; cites
## petition 105, veto 104; quorum 103, adjournment 102,
## summons 101; nomination 100, registration 99;
## attestation 98, custody 97; waiver 96,
## ratification 95; delegation 94, guarantee 93;
## commitment 92, consent 91; reciprocity 90,
## reward 89; sanction 88, exemption 87;
## appeal 86, authority 52; obligation 53,
## identity 58; failure 47, absence 43;
## signalling 77, 70.101 protest template,
## registers 140.86/444.83 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report protest rule);
## interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS (visitor petitions screen bind, not a
## report protest rule), :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; d_init.txt :251 visitor
## petition to stay at the fort (visitor cap wording,
## not a report protest rule); capture 17 flat listed
## rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero protest tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in
## all three; the only object hits are
## CREATURE_STEALS_OBJECT/DODGE_FLYING_OBJECT
## announcements, HOTKEY_MELT_OBJECT and d_init
## container wording, none a protest rule); no protest subject,
## protester, protest beneficiary, protest trigger,
## protest scope, sustaining rule, protest duration,
## protest display rule or protest recording rule is
## evidenced for reports, and no classic report
## protest behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-106-01-F19-13-89-protest,
## VERIFY-186-01-F18-13-89-protest, template 70.101.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-186-01-F18-13-89-protest"
const SPEC_VERIFY := "VERIFY-106-01-F19-13-89-protest"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "protest_subject_evidenced": false, "protester_evidenced": false, "protest_beneficiary_evidenced": false, "protest_trigger_evidenced": false, "protest_scope_evidenced": false, "sustaining_rule_evidenced": false, "protest_duration_evidenced": false, "protest_display_rule_evidenced": false, "protest_recording_evidenced": false}
const SURFACES := ["announcement_report_rows", "combat_report_rows", "dwarf_thought_and_status_rows", "justice_and_mandate_report_rows"]
const FORMS := ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_report_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"combat_report_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"dwarf_thought_and_status_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule"],
	"justice_and_mandate_report_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_display_rule", "protest_recording"],
}
const HAZARDS := {
	"sustained_displayed_void_second_shares_protester": "repaired interim",
	"expired_protest_returns_unprotested_after_reload_none_rowed": "repaired interim",
	"protested_unrowed_protester_or_beneficiary": "repaired interim",
	"protested_beyond_unrowed_scope_sustaining_rule_or_duration": "repaired interim",
	"protest_outcome_invented_contrary_to_rows": "repaired interim",
	"no_protest_collapsed_unprotested": "repaired interim",
}
## One census row interim: surface x protest form,
## full 70.101 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"protest_subject":
				behaviour = "the protest subject, an individual report entry, a report category figure, a standing report list, a report total or no protest subject at all exactly as rowed and never assumed, is printed interim citing veto (round 104) and quorum (round 103), unprotested distinct from proposed, proposed from protested, protested from conditional, conditional from suspended, suspended from sustained, sustained from expired, expired from void, void from withdrawn, withdrawn from no-protest, protested from unprotested, absence of a protest subject, a protester, a protest beneficiary, a protest trigger, a protest scope, a sustaining rule, a protest duration or a protest display rule stated in words never left blank, a surface with no protest at all printing its no-protest row explicitly, a report list never displaying a sustained case whose rowed protest was void while a second case silently shares that protester"
			"protester":
				behaviour = "the protester, the report designation, the report list, the report category or no protester as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), a case requested only by the rowed protester, never by display accident, a case never requested by an unrowed protester, whether transfer to another protester or a withdrawn protest differing from a sustained protest is rowed stated"
			"protest_beneficiary":
				behaviour = "the protest beneficiary, the report designation, the report state, the original report category or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), protest only for the rowed beneficiary, a case never requested for an unrowed beneficiary, transfer to another beneficiary only where rowed"
			"protest_trigger":
				behaviour = "the protest trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or protested, a case never protested beyond unrowed scope, sustaining rule or duration"
			"protest_scope":
				behaviour = "the protest scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, protested and conditional presentation only where rowed, whether a protest binds later cases or only the rowed case stated, void never presented as merely conditional, sustained never shown as never-protested"
			"sustaining_rule":
				behaviour = "the sustaining rule exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), protest outcomes never invented contrary to rows, protested kept strictly apart from proposed, void strictly apart from no-protest, whether a withdrawn protest differs from a sustained protest in sustaining rule stated, sustain never assumed from a displayed total"
			"protest_duration":
				behaviour = "the protest duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), what happens when protester, beneficiary or protest subject is removed or unavailable stated, whether extension or renewal past the duration is rowed stated, expired never shown as no-protest"
			"protest_display_rule":
				behaviour = "the protest display rule is printed interim citing signalling (round 77), whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, stated, no-protest never collapsed into unprotested, expired never shown as no-protest"
			"protest_recording":
				behaviour = "protest recording is printed interim citing commitment (round 92), whether each proposal, protest, condition, suspension, sustain, expiry, voiding and withdrawal event is recorded, where, and whether it survives save, load and transfer stated, no-protest never carrying a protest subject, protester, protest beneficiary, protest trigger, protest scope, sustaining rule or protest duration"
	return {"ok": true, "classic": false, "reachable": reachable, "protest_subject": "protest subject interim (individual report entry/report category figure/standing report list/report total/no protest subject as rowed), no protest subject stated in words where that is the ruling, unprotested distinct from proposed, protested from conditional, void from no-protest", "protester": "protester interim (report designation/report list/report category/no protester as rowed), no protester stated in words where that is the ruling, case never requested by an unrowed protester", "protest_beneficiary": "protest beneficiary interim (report designation/report state/original report category/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never requested for an unrowed beneficiary", "protest_trigger": "protest trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never protested beyond unrowed scope, sustaining rule or duration", "protest_scope": "protest scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional, sustained never shown as never-protested", "sustaining_rule": "sustaining rule interim exactly as rowed, no sustaining rule stated in words where that is the ruling, protest outcomes never invented contrary to rows, sustain never assumed from a displayed total", "protest_duration": "protest duration interim exactly as rowed, no duration stated in words where that is the ruling, expired never shown as no-protest", "protest_display_rule": "protest display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-protest never collapsed into unprotested, expired never shown as no-protest", "protest_recording": "protest recording interim, no record stated in words where that is the ruling, no-protest never carrying a protest subject, protester, protest beneficiary, protest trigger, protest scope, sustaining rule or protest duration", "persistence": "persistence across save, load and transfer interim, protest subject, protester, protest beneficiary, protest trigger, protest scope, sustaining rule, protest duration and protest display state preserved or recomputation point printed, a reload neither returning an expired protest as merely unprotested where none was rowed nor displaying a sustained case whose rowed protest was void, a contradicted row reopens its Check", "unknown_protest": "unknown protest interim, unknown represented unknown, never shown as unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn or no-protest, unrowed protest gets no invented protester, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Protest assessment interim: sustained for void,
## expired returning unprotested, unrowed protester
## or beneficiary, beyond unrowed scope/sustain
## rule/duration, invented outcome, no-protest collapsed.
static func assess(sustained_displayed_void_second_shares_protester: bool, expired_protest_returns_unprotested_after_reload_none_rowed: bool, protested_unrowed_protester_or_beneficiary: bool, protested_beyond_unrowed_scope_sustaining_rule_or_duration: bool, protest_outcome_invented_contrary_to_rows: bool, no_protest_collapsed_unprotested: bool) -> Dictionary:
	var flags: Array = []
	if sustained_displayed_void_second_shares_protester:
		flags.append("a report list displaying a sustained case whose rowed protest was void while a second case silently shares that protester")
	if expired_protest_returns_unprotested_after_reload_none_rowed:
		flags.append("an expired report protest returning as merely unprotested after save and load where no unprotested state was rowed")
	if protested_unrowed_protester_or_beneficiary:
		flags.append("a case requested by an unrowed protester or for an unrowed beneficiary")
	if protested_beyond_unrowed_scope_sustaining_rule_or_duration:
		flags.append("a case protested beyond unrowed scope, sustaining rule or duration")
	if protest_outcome_invented_contrary_to_rows:
		flags.append("a protest outcome invented contrary to rows")
	if no_protest_collapsed_unprotested:
		flags.append("no-protest collapsed into unprotested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
