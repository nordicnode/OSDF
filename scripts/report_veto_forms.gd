class_name ReportVetoForms
extends RefCounted
## Prompt 13.87 sole owner: report veto and
## blocking forms (70.99 tuple).
## Host Prompt 13.86 cited, restated none; cites
## quorum 103, adjournment 102; summons 101,
## nomination 100; registration 99, attestation 98;
## custody 97, waiver 96; ratification 95;
## delegation 94, guarantee 93; commitment 92,
## consent 91; reciprocity 90, reward 89; sanction 88,
## exemption 87; appeal 86, authority 52;
## obligation 53, identity 58; failure 47,
## absence 43; signalling 77, 70.99 veto template,
## registers 140.84/444.81 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report veto rule);
## interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero veto tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three); the only block hits are COMBAT_BLOCK
## and BLOCK_FIRE announcements and glass/carpenter/
## mason block hotkeys, and the only override hit is
## d_init world-parameter wording, none a report veto
## rule. No veto subject, vetoer, veto beneficiary,
## veto trigger, veto scope, override rule, veto
## duration, veto display rule or veto recording rule
## is evidenced for reports, and no classic report
## veto behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-104-01-F19-13-87-veto,
## VERIFY-184-01-F18-13-87-veto, template 70.99.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-184-01-F18-13-87-veto"
const SPEC_VERIFY := "VERIFY-104-01-F19-13-87-veto"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "veto_subject_evidenced": false, "vetoer_evidenced": false, "veto_beneficiary_evidenced": false, "veto_trigger_evidenced": false, "veto_scope_evidenced": false, "override_rule_evidenced": false, "veto_duration_evidenced": false, "veto_display_rule_evidenced": false, "veto_recording_evidenced": false}
const SURFACES := ["announcement_report", "combat_report", "report_list", "report_filter", "scroll_position", "report_totals"]
const FORMS := ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_report": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"combat_report": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"report_list": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"report_filter": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule"],
	"scroll_position": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule"],
	"report_totals": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_display_rule", "veto_recording"],
}
const HAZARDS := {
	"unvetoed_displayed_void_second_shares_vetoer": "repaired interim",
	"expired_veto_returns_unvetoed_after_reload_none_rowed": "repaired interim",
	"vetoed_unrowed_vetoer_or_beneficiary": "repaired interim",
	"vetoed_beyond_unrowed_scope_override_rule_or_duration": "repaired interim",
	"veto_outcome_invented_contrary_to_rows": "repaired interim",
	"no_veto_collapsed_unvetoed": "repaired interim",
}
## One census row interim: surface x veto form,
## full 70.99 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"veto_subject":
				behaviour = "the veto subject, an individual report entry, a report category figure, a standing report list, a report total or no veto subject at all exactly as rowed and never assumed, is printed interim citing quorum (round 103) and adjournment (round 102), unvetoed distinct from proposed, proposed from vetoed, vetoed from conditional, conditional from suspended, suspended from overridden, overridden from expired, expired from void, void from withdrawn, withdrawn from no-veto, vetoed from unvetoed, absence of a veto subject, a vetoer, a veto beneficiary, a veto trigger, a veto scope, an override rule, a veto duration or a veto display rule stated in words never left blank, a surface with no veto at all printing its no-veto row explicitly, a report list never displaying an unvetoed case whose rowed veto was void while a second case silently shares that vetoer"
			"vetoer":
				behaviour = "the vetoer, the report designation, the report list, the report category or no vetoer as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), a case blocked only by the rowed vetoer, never by display accident, a case never blocked by an unrowed vetoer, whether transfer to another vetoer or a withdrawn veto differing from an expired veto is rowed stated"
			"veto_beneficiary":
				behaviour = "the veto beneficiary, the report designation, the report state, the original report category or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), veto only for the rowed beneficiary, a case never blocked for an unrowed beneficiary, transfer to another beneficiary only where rowed"
			"veto_trigger":
				behaviour = "the veto trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or vetoed, a case never vetoed beyond unrowed scope, override rule or duration"
			"veto_scope":
				behaviour = "the veto scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, vetoed and conditional presentation only where rowed, whether a veto binds later cases or only the rowed case stated, void never presented as merely conditional, overridden never shown as never-vetoed"
			"override_rule":
				behaviour = "the override rule exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), veto outcomes never invented contrary to rows, vetoed kept strictly apart from proposed, void strictly apart from no-veto, whether a withdrawn veto differs from an expired veto in override rule stated, override never assumed from a displayed total"
			"veto_duration":
				behaviour = "the veto duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), what happens when vetoer, beneficiary or veto subject is removed or unavailable stated, whether extension or renewal past the duration is rowed stated, expired never shown as no-veto"
			"veto_display_rule":
				behaviour = "the veto display rule is printed interim citing signalling (round 77), whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, stated, no-veto never collapsed into unvetoed, expired never shown as no-veto"
			"veto_recording":
				behaviour = "veto recording is printed interim citing commitment (round 92), whether each proposal, veto, condition, suspension, override, expiry, voiding and withdrawal event is recorded, where, and whether it survives save, load and transfer stated, no-veto never carrying a veto subject, vetoer, veto beneficiary, veto trigger, veto scope, override rule or veto duration"
	return {"ok": true, "classic": false, "reachable": reachable, "veto_subject": "veto subject interim (individual report entry/report category figure/standing report list/report total/no veto subject as rowed), no veto subject stated in words where that is the ruling, unvetoed distinct from proposed, vetoed from conditional, void from no-veto", "vetoer": "vetoer interim (report designation/report list/report category/no vetoer as rowed), no vetoer stated in words where that is the ruling, case never blocked by an unrowed vetoer", "veto_beneficiary": "veto beneficiary interim (report designation/report state/original report category/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never blocked for an unrowed beneficiary", "veto_trigger": "veto trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never vetoed beyond unrowed scope, override rule or duration", "veto_scope": "veto scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional, overridden never shown as never-vetoed", "override_rule": "override rule interim exactly as rowed, no override rule stated in words where that is the ruling, veto outcomes never invented contrary to rows, override never assumed from a displayed total", "veto_duration": "veto duration interim exactly as rowed, no duration stated in words where that is the ruling, expired never shown as no-veto", "veto_display_rule": "veto display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-veto never collapsed into unvetoed, expired never shown as no-veto", "veto_recording": "veto recording interim, no record stated in words where that is the ruling, no-veto never carrying a veto subject, vetoer, veto beneficiary, veto trigger, veto scope, override rule or veto duration", "persistence": "persistence across save, load and transfer interim, veto subject, vetoer, veto beneficiary, veto trigger, veto scope, override rule, veto duration and veto display state preserved or recomputation point printed, a reload neither returning an expired veto as merely unvetoed where none was rowed nor displaying an unvetoed case whose rowed veto was void, a contradicted row reopens its Check", "unknown_veto": "unknown veto interim, unknown represented unknown, never shown as unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn or no-veto, unrowed veto gets no invented vetoer, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Veto assessment interim: unvetoed for void,
## expired returning unvetoed, unrowed vetoer
## or beneficiary, beyond unrowed scope/override
## rule/duration, invented outcome, no-veto collapsed.
static func assess(unvetoed_displayed_void_second_shares_vetoer: bool, expired_veto_returns_unvetoed_after_reload_none_rowed: bool, vetoed_unrowed_vetoer_or_beneficiary: bool, vetoed_beyond_unrowed_scope_override_rule_or_duration: bool, veto_outcome_invented_contrary_to_rows: bool, no_veto_collapsed_unvetoed: bool) -> Dictionary:
	var flags: Array = []
	if unvetoed_displayed_void_second_shares_vetoer:
		flags.append("a report list displaying an unvetoed case whose rowed veto was void while a second case silently shares that vetoer")
	if expired_veto_returns_unvetoed_after_reload_none_rowed:
		flags.append("an expired report veto returning as merely unvetoed after save and load where no unvetoed state was rowed")
	if vetoed_unrowed_vetoer_or_beneficiary:
		flags.append("a case blocked by an unrowed vetoer or for an unrowed beneficiary")
	if vetoed_beyond_unrowed_scope_override_rule_or_duration:
		flags.append("a case vetoed beyond unrowed scope, override rule or duration")
	if veto_outcome_invented_contrary_to_rows:
		flags.append("a veto outcome invented contrary to rows")
	if no_veto_collapsed_unvetoed:
		flags.append("no-veto collapsed into unvetoed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
