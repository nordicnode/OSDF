class_name ReportCustodyEscrowForms
extends RefCounted
## Prompt 13.80 sole owner: report custody and
## escrow forms (70.92 tuple).
## Host Prompt 13.79 cited, restated none; cites
## waiver 96, ratification 95; delegation 94,
## guarantee 93; commitment 92, consent 91;
## reciprocity 90, reward 89; sanction 88,
## exemption 87; appeal 86, authority 52;
## obligation 53, identity 58; failure 47,
## absence 43; signalling 77, 70.92 custody
## template, registers 140.77/444.74 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report custody rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero custod/escrow/
## depositor tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No held subject, custodian,
## depositor, custody trigger, custody scope,
## release condition, custody duration, custody
## display rule or custody recording rule is
## evidenced for reports, and no classic report
## custody behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-97-02-F19-13-80-custody,
## VERIFY-177-01-F18-13-80-custody, template 70.92.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-177-01-F18-13-80-custody"
const SPEC_VERIFY := "VERIFY-97-02-F19-13-80-custody"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "held_subject_evidenced": false, "custodian_evidenced": false, "depositor_evidenced": false, "custody_trigger_evidenced": false, "custody_scope_evidenced": false, "release_condition_evidenced": false, "custody_duration_evidenced": false, "custody_display_rule_evidenced": false, "custody_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_report_pages", "report_filter_and_search_entries", "historical_report_records", "report_display_and_pause_settings"]
const FORMS := ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"combat_and_hunting_report_pages": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_display_rule", "custody_recording"],
	"report_filter_and_search_entries": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule"],
	"historical_report_records": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"report_display_and_pause_settings": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule"],
}
const HAZARDS := {
	"active_custody_displayed_void_second_shares_custody": "repaired interim",
	"released_custody_returns_unheld_after_reload_none_rowed": "repaired interim",
	"held_unrowed_custodian_or_depositor": "repaired interim",
	"held_beyond_unrowed_scope_or_duration": "repaired interim",
	"custody_outcome_invented_contrary_to_rows": "repaired interim",
	"no_custody_collapsed_unheld": "repaired interim",
}
## One census row interim: surface x custody form,
## full 70.92 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"held_subject":
				behaviour = "the held subject, a report entry, an announcement figure, a filter or search entry, a historical record, a standing report list or no held subject at all exactly as rowed and never assumed, is printed interim citing waiver (round 96) and ratification (round 95), unheld distinct from offered, offered from held, held from conditional, conditional from active, active from refused, refused from released, released from reclaimed, reclaimed from void, void from no-custody, held from unheld, absence of a held subject, a custodian, a depositor, a custody trigger, a custody scope, a release condition, a custody duration or a custody display rule stated in words never left blank, a surface with no custody at all printing its no-custody row explicitly, a report list never displaying active custody for a case whose rowed custody was void while a second case silently shares that custody"
			"custodian":
				behaviour = "the custodian, the report designation, filter state, display category, pause category or no custodian as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), custody held only by the rowed custodian, never by display accident, a case never held by an unrowed custodian, whether a custodian may hold for another depositor stated"
			"depositor":
				behaviour = "the depositor, the original report owner, announcement designation, filter state, record category or no depositor as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), deposit only by the rowed depositor, a case never held for an unrowed depositor"
			"custody_trigger":
				behaviour = "the custody trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or held, a case never held beyond unrowed scope or duration"
			"custody_scope":
				behaviour = "the custody scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, held and conditional presentation only where rowed, whether an active custody binds later cases or only the rowed case stated, void never presented as merely conditional"
			"release_condition":
				behaviour = "the release condition, what release, reclaim, refusal and voiding require, and when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered are printed interim citing failure (round 47) and absence (round 43), what happens when custodian, depositor or held subject is removed, replaced or unavailable stated"
			"custody_duration":
				behaviour = "the custody duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), custody outcomes never invented contrary to rows, held kept strictly apart from offered, void strictly apart from no-custody, whether re-deposit or transfer to another custodian is rowed stated"
			"custody_display_rule":
				behaviour = "the custody display rule is printed interim citing signalling (round 77), whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, stated, no-custody never collapsed into unheld, released never shown as no-custody"
			"custody_recording":
				behaviour = "custody recording is printed interim citing commitment (round 92), whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-custody never carrying a held subject, custodian, depositor, custody trigger, custody scope, release condition or custody duration"
	return {"ok": true, "classic": false, "reachable": reachable, "held_subject": "held subject interim (report entry/announcement figure/filter or search entry/historical record/standing report list/no held subject as rowed), no held subject stated in words where that is the ruling, unheld distinct from offered, held from conditional, void from no-custody", "custodian": "custodian interim (report designation/filter state/display category/pause category/no custodian as rowed), no custodian stated in words where that is the ruling, case never held by an unrowed custodian", "depositor": "depositor interim (original report owner/announcement designation/filter state/record category/no depositor as rowed), no depositor stated in words where that is the ruling, case never held for an unrowed depositor", "custody_trigger": "custody trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never held beyond unrowed scope or duration", "custody_scope": "custody scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "release_condition": "release condition interim, no release condition stated in words where that is the ruling, released/reclaimed/void/refused/active/conditional/held/offered stated before counting", "custody_duration": "custody duration interim exactly as rowed, no duration stated in words where that is the ruling, custody outcomes never invented contrary to rows", "custody_display_rule": "custody display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-custody never collapsed into unheld, released never shown as no-custody", "custody_recording": "custody recording interim, no record stated in words where that is the ruling, no-custody never carrying a held subject, custodian, depositor, custody trigger, custody scope, release condition or custody duration", "persistence": "persistence across save, load and transfer interim, held subject, custodian, depositor, custody trigger, custody scope, release condition, custody duration and custody display state preserved or recomputation point printed, unwaived/waived/refused rowed transitions, a reload neither returning a released custody as merely unheld where none was rowed nor displaying active custody for a void case, a contradicted row reopens its Check", "unknown_custody": "unknown custody interim, unknown represented unknown, never shown as unheld, offered, held, conditional, active, refused, released, reclaimed, void or no-custody, unrowed custody gets no invented custodian, depositor, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Custody assessment interim: active for void,
## released returning unheld, unrowed custodian or
## depositor, beyond unrowed scope or duration,
## invented outcome, no-custody collapsed flagged.
static func assess(active_custody_displayed_void_second_shares_custody: bool, released_custody_returns_unheld_after_reload_none_rowed: bool, held_unrowed_custodian_or_depositor: bool, held_beyond_unrowed_scope_or_duration: bool, custody_outcome_invented_contrary_to_rows: bool, no_custody_collapsed_unheld: bool) -> Dictionary:
	var flags: Array = []
	if active_custody_displayed_void_second_shares_custody:
		flags.append("a report list displaying active custody for a case whose rowed custody was void while a second case silently shares that custody")
	if released_custody_returns_unheld_after_reload_none_rowed:
		flags.append("a released report custody returning as merely unheld after save and load where no unheld state was rowed")
	if held_unrowed_custodian_or_depositor:
		flags.append("a case held by an unrowed custodian or for an unrowed depositor")
	if held_beyond_unrowed_scope_or_duration:
		flags.append("a case held beyond unrowed scope or duration")
	if custody_outcome_invented_contrary_to_rows:
		flags.append("a custody outcome invented contrary to rows")
	if no_custody_collapsed_unheld:
		flags.append("no-custody collapsed into unheld")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
