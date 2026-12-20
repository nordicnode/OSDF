class_name ReportRetentionForms
extends RefCounted
## Prompt 13.61 sole owner: report retention forms.
## Host Prompt 13.60 cited, restated none; cites
## signalling 77, information 40 (transmission,
## knowledge), provenance 48, absence 43 (lineage,
## absence), reversibility 57, synchronisation 68
## (restoration, timing), failure 47, scope 76
## (loss handling, applicability), classification
## 75 (retention typing), 70.73 retention template,
## registers 140.58/444.55 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero retention/retained/forget/stale/decay/expir/
## archive/scrollback/refresh tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three).
## No retained subject, retention source, retention
## kind, retention duration rule, refresh trigger,
## forgetting trigger, stale handling, retention
## display rule or retention recording rule is
## evidenced for reports, and no classic report
## retention behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-78-01-F19-13-61-retention,
## VERIFY-158-01-F18-13-61-retention, template 70.73.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-158-01-F18-13-61-retention"
const SPEC_VERIFY := "VERIFY-78-01-F19-13-61-retention"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "retained_subject_evidenced": false, "retention_source_evidenced": false, "retention_kind_evidenced": false, "retention_duration_rule_evidenced": false, "refresh_trigger_evidenced": false, "forgetting_trigger_evidenced": false, "stale_handling_evidenced": false, "retention_display_rule_evidenced": false, "retention_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_reports", "report_filter_settings", "unread_and_read_markers", "report_archive_and_scrollback_displays"]
const FORMS := ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"combat_and_hunting_reports": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"report_filter_settings": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "retention_display_rule", "retention_recording"],
	"unread_and_read_markers": ["retained_subject", "retention_source", "retention_kind", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"report_archive_and_scrollback_displays": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
}
const HAZARDS := {
	"current_report_displayed_record_forgotten_second_shares_archive": "repaired interim",
	"stale_record_arrives_archived_after_reload_no_archive_rowed": "repaired interim",
	"record_retained_unrowed_source": "repaired interim",
	"record_refreshed_unrowed_trigger": "repaired interim",
	"expiry_invented_contrary_to_rows": "repaired interim",
	"no_retention_collapsed_unretained": "repaired interim",
}
## One census row interim: surface x retention form,
## full 70.73 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"retained_subject":
				behaviour = "the retained subject, an individual report, a report category, an unread figure, a filter entry, a standing report list or no retained subject at all exactly as rowed and never assumed, is printed interim citing signalling (round 77) and information (round 40), unretained distinct from retained, retained from refreshed, refreshed from stale, stale from decaying, decaying from forgotten, forgotten from expired, expired from archived, archived from no-retention, stale from unretained, absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule stated in words never left blank, a surface with no retention at all printing its no-retention row explicitly, a report list never displaying a current report for an event whose rowed record was forgotten while a second event silently shares that archived record"
			"retention_source":
				behaviour = "the retention source, report generation, filter setting, read state, an archive designation or no retention source as rowed and never assumed, is printed interim citing provenance (round 48) and scope (round 76), retaining only on the rowed retention rule, never by display accident or an unrowed source, a record never retained from an unrowed source"
			"retention_kind":
				behaviour = "the retention kind exactly as rowed and never a blended or unnamed kind is printed interim citing classification (round 75), refreshed or archived presentation only where rowed, at its rowed kind and with its rowed duration outcome, forgotten never presented as archived"
			"retention_duration_rule":
				behaviour = "the retention duration rule exactly as rowed and never a blended or unnamed duration is printed interim citing synchronisation (round 68), with no invented classic duration, expiry never invented contrary to rows, expired kept strictly apart from refreshed"
			"refresh_trigger":
				behaviour = "the refresh trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing reversibility (round 57) and synchronisation (round 68), refresh only where rowed, a record never refreshed by an unrowed trigger, refreshed kept strictly apart from stale"
			"forgetting_trigger":
				behaviour = "the forgetting trigger deciding each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived is printed interim citing failure (round 47) and absence (round 43), whether stale records are held, returned, prioritised, merged, released or left unretained stated, forgotten kept strictly apart from archived"
			"stale_handling":
				behaviour = "the stale handling, what is kept, what is discarded and the point past which a further record counts as stale rather than merely unretained are printed interim citing failure (round 47) and absence (round 43), stale never presented as current, a stale report record never arriving as archived after save and load where no archive was rowed"
			"retention_display_rule":
				behaviour = "the retention display rule is printed interim citing classification (round 75), whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, stated, no-retention never collapsed into unretained"
			"retention_recording":
				behaviour = "retention recording is printed interim citing provenance (round 48), whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save, load and destruction stated, no-retention never carrying a retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger or stale handling rule"
	return {"ok": true, "classic": false, "reachable": reachable, "retained_subject": "retained subject interim (individual report/report category/unread figure/filter entry/standing report list/no retained subject as rowed), no retained subject stated in words where that is the ruling, unretained distinct from retained, archived from no-retention, stale from unretained", "retention_source": "retention source interim (report generation/filter setting/read state/archive designation/no retention source as rowed), no retention source stated in words where that is the ruling, record never retained from an unrowed source", "retention_kind": "retention kind interim exactly as rowed, no retention kind stated in words where that is the ruling, never a blended or unnamed kind, forgotten distinct from archived", "retention_duration_rule": "retention duration rule interim exactly as rowed, no duration rule stated in words where that is the ruling, no invented classic duration, expiry never invented contrary to rows", "refresh_trigger": "refresh trigger interim exactly as rowed, no refresh trigger stated in words where that is the ruling, record never refreshed by an unrowed trigger", "forgetting_trigger": "forgetting trigger interim, no forgetting trigger stated in words where that is the ruling, stale records held/returned/prioritised/merged/released/left unretained as rowed", "stale_handling": "stale handling interim, what is kept and discarded and the stale point stated, stale distinct from current and from unretained", "retention_display_rule": "retention display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-retention never collapsed into unretained", "retention_recording": "retention recording interim, no record stated in words where that is the ruling, no-retention never carrying a retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger or stale handling rule", "persistence": "persistence across save, load, transform and transfer interim, retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling and retention display state preserved or recomputation point printed, retain/refresh/forget/expire rowed transitions, a reload neither arriving a stale record as archived where no archive was rowed nor displaying a current report for a forgotten record, a contradicted row reopens its Check", "unknown_retention": "unknown retention interim, unknown represented unknown, never shown as unretained, retained, refreshed, stale, decaying, forgotten, expired, archived or no-retention, unrowed retention gets no invented source, duration or expiry ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Retention assessment interim: current report for
## forgotten record, stale arriving archived, unrowed
## source, unrowed refresh, invented expiry,
## no-retention collapsed flagged.
static func assess(current_report_displayed_record_forgotten_second_shares_archive: bool, stale_record_arrives_archived_after_reload_no_archive_rowed: bool, record_retained_unrowed_source: bool, record_refreshed_unrowed_trigger: bool, expiry_invented_contrary_to_rows: bool, no_retention_collapsed_unretained: bool) -> Dictionary:
	var flags: Array = []
	if current_report_displayed_record_forgotten_second_shares_archive:
		flags.append("a report list displaying a current report for an event whose rowed record was forgotten while a second event silently shares that archived record")
	if stale_record_arrives_archived_after_reload_no_archive_rowed:
		flags.append("a stale report record arriving as archived after save and load where no archive was rowed")
	if record_retained_unrowed_source:
		flags.append("a record retained from an unrowed source")
	if record_refreshed_unrowed_trigger:
		flags.append("a record refreshed by an unrowed trigger")
	if expiry_invented_contrary_to_rows:
		flags.append("expiry invented contrary to rows")
	if no_retention_collapsed_unretained:
		flags.append("no-retention collapsed into unretained")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
