class_name ReportSanctionForms
extends RefCounted
## Prompt 13.71 sole owner: report sanction forms.
## Host Prompt 13.70 cited, restated none; cites
## exemption 87, appeal 86; authority 52,
## obligation 53; failure 47, absence 43;
## signalling 77, 70.83 sanction template,
## registers 140.68/444.65 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report sanction rule); interface.txt :1099
## D_REPORTS KEY:r, :1113 D_PETITIONS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17
## flat listed rows, duplicates uncollapsed, Enter:
## View report; capture 16 announcement repeat-collapse
## x395/x20 (announcements surface only, exact count
## shown). Zero sanction/penalt/remission/remitted/
## escalat tokens in genuine announcements, interface
## and d_init text (grep verified, 0 hits in all three;
## the only charge hit is interface :307
## A_COMBAT_CHARGEDEF, an adventure combat keybind,
## not a report sanction rule). No sanctioned subject,
## sanctioning authority, sanction trigger, sanction
## kind, severity or amount, sanction duration,
## remission rule, sanction display rule or sanction
## recording rule is evidenced for reports, and no
## classic report sanction behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-88-01-F19-13-71-sanction,
## VERIFY-168-01-F18-13-71-sanction, template 70.83.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-168-01-F18-13-71-sanction"
const SPEC_VERIFY := "VERIFY-88-01-F19-13-71-sanction"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "sanctioned_subject_evidenced": false, "sanctioning_authority_evidenced": false, "sanction_trigger_evidenced": false, "sanction_kind_evidenced": false, "severity_or_amount_evidenced": false, "sanction_duration_evidenced": false, "remission_rule_evidenced": false, "sanction_display_rule_evidenced": false, "sanction_recording_evidenced": false}
const SURFACES := ["announcement_reports", "combat_and_hunting_reports", "report_lists_and_filters", "report_detail_entries", "unread_report_markers"]
const FORMS := ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_reports": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"combat_and_hunting_reports": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "sanction_display_rule", "sanction_recording"],
	"report_lists_and_filters": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"report_detail_entries": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"unread_report_markers": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule"],
}
const HAZARDS := {
	"live_sanction_displayed_remitted_second_shares_sanction": "repaired interim",
	"dismissed_returns_no_sanction_after_reload_none_rowed": "repaired interim",
	"sanctioned_unrowed_authority": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"severity_outcome_invented_contrary_to_rows": "repaired interim",
	"no_sanction_collapsed_unsanctioned": "repaired interim",
}
## One census row interim: surface x sanction form,
## full 70.83 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"sanctioned_subject":
				behaviour = "the sanctioned subject, a report entry, an announcement line, a filter entry, a detail entry, an unread marker or no sanctioned subject at all exactly as rowed and never assumed, is printed interim citing exemption (round 87) and appeal (round 86), unsanctioned distinct from charged, charged from sanctioned, sanctioned from serving, serving from remitted, remitted from expired, expired from escalated, escalated from dismissed, dismissed from no-sanction, sanctioned from unsanctioned, absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule stated in words never left blank, a surface with no sanction at all printing its no-sanction row explicitly, a report list never displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction"
			"sanctioning_authority":
				behaviour = "the sanctioning authority, the sanctioning report designation, filter category, announcement state, marker state or no authority as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), sanction only from the rowed authority, never by display accident, a case never sanctioned by an unrowed authority"
			"sanction_trigger":
				behaviour = "the sanction trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing obligation (round 53) and failure (round 47), trigger stated before a case counts as charged or sanctioned, a case never accepted beyond unrowed trigger"
			"sanction_kind":
				behaviour = "the sanction kind exactly as rowed and never a blended or unnamed kind is printed interim citing exemption (round 87) and authority (round 52), charged, sanctioned and serving presentation only where rowed, remitted never presented as merely expired"
			"severity_or_amount":
				behaviour = "the severity or amount exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), severity outcomes never invented contrary to rows, sanctioned kept strictly apart from charged, dismissed strictly apart from no-sanction"
			"sanction_duration":
				behaviour = "the sanction duration, what happens on expiry, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned are printed interim citing obligation (round 53) and absence (round 43), whether the sanctioned case is restored, narrowed, released or left standing stated"
			"remission_rule":
				behaviour = "the remission rule exactly as rowed is printed interim citing failure (round 47) and absence (round 43), remission only on the rowed rule, whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned stated"
			"sanction_display_rule":
				behaviour = "the sanction display rule is printed interim citing signalling (round 77), whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, stated, no-sanction never collapsed into unsanctioned"
			"sanction_recording":
				behaviour = "sanction recording is printed interim citing appeal (round 86), whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and whether it survives save, load and transfer stated, no-sanction never carrying a sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration or remission rule"
	return {"ok": true, "classic": false, "reachable": reachable, "sanctioned_subject": "sanctioned subject interim (report entry/announcement line/filter entry/detail entry/unread marker/no sanctioned subject as rowed), no sanctioned subject stated in words where that is the ruling, unsanctioned distinct from charged, sanctioned from serving, remitted from expired, dismissed from no-sanction", "sanctioning_authority": "sanctioning authority interim (report designation/filter category/announcement state/marker state/no authority as rowed), no authority stated in words where that is the ruling, case never sanctioned by an unrowed authority", "sanction_trigger": "sanction trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never accepted beyond unrowed trigger", "sanction_kind": "sanction kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, remitted distinct from expired", "severity_or_amount": "severity or amount interim exactly as rowed, no severity stated in words where that is the ruling, severity outcomes never invented contrary to rows", "sanction_duration": "sanction duration interim, no duration stated in words where that is the ruling, remitted/expired/dismissed/escalated/serving stated before counting", "remission_rule": "remission rule interim exactly as rowed, no rule stated in words where that is the ruling, remission only on the rowed rule", "sanction_display_rule": "sanction display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-sanction never collapsed into unsanctioned", "sanction_recording": "sanction recording interim, no record stated in words where that is the ruling, no-sanction never carrying a sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration or remission rule", "persistence": "persistence across save, load and transfer interim, sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule and sanction display state preserved or recomputation point printed, unsanctioned/sanctioned/remission rowed transitions, a reload neither returning a dismissed sanction as merely no-sanction where none was rowed nor displaying a live sanction for a remitted case, a contradicted row reopens its Check", "unknown_sanction": "unknown sanction interim, unknown represented unknown, never shown as unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed or no-sanction, unrowed sanction gets no invented authority, trigger or severity ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Sanction assessment interim: live for remitted,
## dismissed returning no-sanction, unrowed authority,
## beyond unrowed trigger, invented severity outcome,
## no-sanction collapsed flagged.
static func assess(live_sanction_displayed_remitted_second_shares_sanction: bool, dismissed_returns_no_sanction_after_reload_none_rowed: bool, sanctioned_unrowed_authority: bool, accepted_beyond_unrowed_trigger: bool, severity_outcome_invented_contrary_to_rows: bool, no_sanction_collapsed_unsanctioned: bool) -> Dictionary:
	var flags: Array = []
	if live_sanction_displayed_remitted_second_shares_sanction:
		flags.append("a report list displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction")
	if dismissed_returns_no_sanction_after_reload_none_rowed:
		flags.append("a dismissed report sanction returning as merely no-sanction after save and load where no no-sanction state was rowed")
	if sanctioned_unrowed_authority:
		flags.append("a case sanctioned by an unrowed authority")
	if accepted_beyond_unrowed_trigger:
		flags.append("a case accepted beyond unrowed trigger")
	if severity_outcome_invented_contrary_to_rows:
		flags.append("a severity outcome invented contrary to rows")
	if no_sanction_collapsed_unsanctioned:
		flags.append("no-sanction collapsed into unsanctioned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
