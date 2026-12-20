class_name ReportAdjournmentForms
extends RefCounted
## Prompt 13.85 sole owner: report adjournment and
## recess forms (70.97 tuple).
## Host Prompt 13.84 cited, restated none; cites
## summons 101, nomination 100; registration 99,
## attestation 98; custody 97, waiver 96;
## ratification 95, delegation 94; guarantee 93,
## commitment 92; consent 91, reciprocity 90;
## reward 89, sanction 88; exemption 87,
## appeal 86; authority 52, obligation 53;
## identity 58, failure 47; absence 43,
## signalling 77, 70.97 adjournment template,
## registers 140.82/444.79 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :273 ELECTION_RESULTS
## A_D:D_D, :325 PETITION_IGNORED A_D:D_D (visitor
## petition announcement, not a report adjournment
## rule); interface.txt :1099 D_REPORTS KEY:r, :1113
## D_PETITIONS, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero adjourn/recess/resum tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three). No adjourned
## subject, adjourner, adjournment beneficiary,
## adjournment trigger, adjournment scope, resumption
## condition, adjournment duration, adjournment
## display rule or adjournment recording rule is
## evidenced for reports, and no classic report
## adjournment behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-102-01-F19-13-85-adjournment,
## VERIFY-182-01-F18-13-85-adjournment, template 70.97.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-182-01-F18-13-85-adjournment"
const SPEC_VERIFY := "VERIFY-102-01-F19-13-85-adjournment"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "election_results_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "adjourned_subject_evidenced": false, "adjourner_evidenced": false, "adjournment_beneficiary_evidenced": false, "adjournment_trigger_evidenced": false, "adjournment_scope_evidenced": false, "resumption_condition_evidenced": false, "adjournment_duration_evidenced": false, "adjournment_display_rule_evidenced": false, "adjournment_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_sparring_and_hunting_reports", "report_filters_and_pauses", "unit_and_place_report_links", "report_totals_by_category"]
const FORMS := ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"combat_sparring_and_hunting_reports": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"report_filters_and_pauses": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule"],
	"unit_and_place_report_links": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule"],
	"report_totals_by_category": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_display_rule", "adjournment_recording"],
}
const HAZARDS := {
	"resumed_adjournment_displayed_void_second_shares_adjourner": "repaired interim",
	"expired_adjournment_returns_unadjourned_after_reload_none_rowed": "repaired interim",
	"adjourned_unrowed_adjourner_or_beneficiary": "repaired interim",
	"adjourned_beyond_unrowed_scope_or_duration": "repaired interim",
	"adjournment_outcome_invented_contrary_to_rows": "repaired interim",
	"no_adjournment_collapsed_unadjourned": "repaired interim",
}
## One census row interim: surface x adjournment form,
## full 70.97 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"adjourned_subject":
				behaviour = "the adjourned subject, a report entry, an announcement entry, a filter figure, a link figure, a standing report list or no adjourned subject at all exactly as rowed and never assumed, is printed interim citing summons (round 101) and nomination (round 100), unadjourned distinct from proposed, proposed from adjourned, adjourned from conditional, conditional from suspended, suspended from resumed, resumed from expired, expired from void, void from recessed, recessed from no-adjournment, adjourned from unadjourned, absence of an adjourned subject, an adjourner, an adjournment beneficiary, an adjournment trigger, an adjournment scope, a resumption condition, an adjournment duration or an adjournment display rule stated in words never left blank, a surface with no adjournment at all printing its no-adjournment row explicitly, a report list never displaying resumed adjournment for a case whose rowed adjournment was void while a second case silently shares that adjourner"
			"adjourner":
				behaviour = "the adjourner, the report list, the announcement filter, the report category or no adjourner as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), adjournment declared only by the rowed adjourner, never by display accident, a case never adjourned by an unrowed adjourner, whether extension, renewal or transfer to another adjourner is rowed stated"
			"adjournment_beneficiary":
				behaviour = "the adjournment beneficiary, the reported unit or place, the report designation, the announcement state or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), adjournment only for the rowed beneficiary, a case never adjourned for an unrowed beneficiary, transfer to another beneficiary only where rowed"
			"adjournment_trigger":
				behaviour = "the adjournment trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as proposed or adjourned, a case never adjourned beyond unrowed scope or duration"
			"adjournment_scope":
				behaviour = "the adjournment scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), proposed, adjourned and conditional presentation only where rowed, whether a resumed adjournment binds later cases or only the rowed case stated, void never presented as merely conditional"
			"resumption_condition":
				behaviour = "the resumption condition exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), adjournment outcomes never invented contrary to rows, adjourned kept strictly apart from proposed, void strictly apart from no-adjournment, whether early resumption before the condition is met is rowed stated, resumed never shown as never-adjourned"
			"adjournment_duration":
				behaviour = "the adjournment duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), what happens when adjourner, beneficiary or adjourned subject is removed or unavailable stated, whether extension or renewal past the duration is rowed stated, expired never shown as no-adjournment"
			"adjournment_display_rule":
				behaviour = "the adjournment display rule is printed interim citing signalling (round 77), whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, stated, no-adjournment never collapsed into unadjourned, expired never shown as no-adjournment"
			"adjournment_recording":
				behaviour = "adjournment recording is printed interim citing commitment (round 92), whether each proposal, adjournment, condition, suspension, resumption, expiry, voiding and recess event is recorded, where, and whether it survives save, load and transfer stated, no-adjournment never carrying an adjourned subject, adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition or adjournment duration"
	return {"ok": true, "classic": false, "reachable": reachable, "adjourned_subject": "adjourned subject interim (report entry/announcement entry/filter figure/link figure/standing report list/no adjourned subject as rowed), no adjourned subject stated in words where that is the ruling, unadjourned distinct from proposed, adjourned from conditional, void from no-adjournment", "adjourner": "adjourner interim (report list/announcement filter/report category/no adjourner as rowed), no adjourner stated in words where that is the ruling, case never adjourned by an unrowed adjourner", "adjournment_beneficiary": "adjournment beneficiary interim (reported unit or place/report designation/announcement state/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never adjourned for an unrowed beneficiary", "adjournment_trigger": "adjournment trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never adjourned beyond unrowed scope or duration", "adjournment_scope": "adjournment scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "resumption_condition": "resumption condition interim exactly as rowed, no resumption condition stated in words where that is the ruling, adjournment outcomes never invented contrary to rows, resumed never shown as never-adjourned", "adjournment_duration": "adjournment duration interim exactly as rowed, no duration stated in words where that is the ruling, expired never shown as no-adjournment", "adjournment_display_rule": "adjournment display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-adjournment never collapsed into unadjourned, expired never shown as no-adjournment", "adjournment_recording": "adjournment recording interim, no record stated in words where that is the ruling, no-adjournment never carrying an adjourned subject, adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition or adjournment duration", "persistence": "persistence across save, load and transfer interim, adjourned subject, adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition, adjournment duration and adjournment display state preserved or recomputation point printed, a reload neither returning an expired adjournment as merely unadjourned where none was rowed nor displaying resumed adjournment for a void case, a contradicted row reopens its Check", "unknown_adjournment": "unknown adjournment interim, unknown represented unknown, never shown as unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed or no-adjournment, unrowed adjournment gets no invented adjourner, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Adjournment assessment interim: resumed for void,
## expired returning unadjourned, unrowed adjourner
## or beneficiary, beyond unrowed scope or duration,
## invented outcome, no-adjournment collapsed flagged.
static func assess(resumed_adjournment_displayed_void_second_shares_adjourner: bool, expired_adjournment_returns_unadjourned_after_reload_none_rowed: bool, adjourned_unrowed_adjourner_or_beneficiary: bool, adjourned_beyond_unrowed_scope_or_duration: bool, adjournment_outcome_invented_contrary_to_rows: bool, no_adjournment_collapsed_unadjourned: bool) -> Dictionary:
	var flags: Array = []
	if resumed_adjournment_displayed_void_second_shares_adjourner:
		flags.append("a report list displaying resumed adjournment for a case whose rowed adjournment was void while a second case silently shares that adjourner")
	if expired_adjournment_returns_unadjourned_after_reload_none_rowed:
		flags.append("an expired report adjournment returning as merely unadjourned after save and load where no unadjourned state was rowed")
	if adjourned_unrowed_adjourner_or_beneficiary:
		flags.append("a case adjourned by an unrowed adjourner or for an unrowed beneficiary")
	if adjourned_beyond_unrowed_scope_or_duration:
		flags.append("a case adjourned beyond unrowed scope or duration")
	if adjournment_outcome_invented_contrary_to_rows:
		flags.append("an adjournment outcome invented contrary to rows")
	if no_adjournment_collapsed_unadjourned:
		flags.append("no-adjournment collapsed into unadjourned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
