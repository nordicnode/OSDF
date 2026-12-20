class_name ReportSynchronisationForms
extends RefCounted
## Prompt 13.51 sole owner: report synchronisation forms.
## Host Prompt 13.50 cited, restated none; cites
## redundancy 67 and dependency 60 (participants,
## readiness), interruption 64 and feedback 65 (wait,
## release), granularity 63 and measurement 36 (skew,
## tolerance), failure 47 and absence 43 (late/missing
## handling), provenance 48 (recording), 70.63
## synchronisation template, registers 140.48/444.45
## by label; none restated. No live consumers rewired,
## no screen changed.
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
## Zero synchron/rendezvous/barrier/phase-lock/
## readiness/skew/tolerance tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three; release hits are
## COMBAT_WRESTLE_RELEASE_* announcements and wait
## hits adventure A_WAIT keybinds, neither a report
## synchronisation rule). No coordinating subjects,
## synchronisation kind, rendezvous or phase point,
## readiness condition, wait/hold rule, release
## trigger, skew/tolerance window, late/early/missing
## participant handling or synchronisation recording
## rule is evidenced for reports, and no classic
## report synchronisation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-68-01-F19-13-51-synchronisation,
## VERIFY-148-01-F18-13-51-synchronisation, template 70.63.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-148-01-F18-13-51-synchronisation"
const SPEC_VERIFY := "VERIFY-68-01-F19-13-51-synchronisation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "coordinating_subjects_evidenced": false, "synchronisation_kind_evidenced": false, "rendezvous_phase_point_evidenced": false, "readiness_condition_evidenced": false, "wait_hold_rule_evidenced": false, "release_trigger_evidenced": false, "skew_tolerance_window_evidenced": false, "late_early_missing_handling_evidenced": false, "synchronisation_recording_evidenced": false}
const SURFACES := ["combat_and_announcement_reports", "report_list_paging", "report_filtering", "dwarf_thought_and_memory_entries", "historical_event_recording", "report_dismissal"]
const FORMS := ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"combat_and_announcement_reports": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"report_list_paging": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"report_filtering": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "late_early_missing_handling", "synchronisation_recording"],
	"dwarf_thought_and_memory_entries": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"historical_event_recording": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"report_dismissal": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
}
const HAZARDS := {
	"entries_ordered_ahead_of_events_they_describe": "repaired interim",
	"dismissal_releases_page_before_entries_settle": "repaired interim",
	"missing_report_treated_as_late": "repaired interim",
	"release_unrowed_trigger_or_ready_without_readiness": "repaired interim",
	"wait_hold_invented_contrary_to_rows": "repaired interim",
	"skewed_presented_synchronised_or_desync_collapsed": "repaired interim",
}
## One census row interim: surface x synchronisation
## form, full 70.63 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"coordinating_subjects":
				behaviour = "the coordinating subjects, a report entry, an announcement batch, a historical event, a report page, a dismissal action or no coordinating subject at all exactly as rowed and never assumed, are printed interim citing redundancy (round 67) and dependency (round 60), synchronised distinct from waiting-at-barrier, waiting-at-barrier from released, released from skewed, skewed from late, late from early, early from missing-participant, missing-participant from desynchronised, desynchronised from no-synchronisation, waiting-at-barrier from desynchronised, absence of a barrier, a rendezvous or any coordination at all stated in words never left blank, a surface with no synchronisation printing its no-synchronisation row explicitly, report entries never ordered ahead of the events they describe"
			"synchronisation_kind":
				behaviour = "the synchronisation kind, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none as rowed, is printed interim, skewed never presented as synchronised, desynchronised never collapsed into no-synchronisation"
			"rendezvous_phase_point":
				behaviour = "the rendezvous or phase point at which subjects coordinate is printed interim, a participant arriving during release joining the current cycle, waiting for the next rendezvous or refused outright exactly as rowed, and whether that choice is visible to the player or only recorded internally stated"
			"readiness_condition":
				behaviour = "the readiness condition each participant must meet before it counts as ready is printed interim citing dependency (round 60) and interruption (round 64), no participant counted ready without its rowed readiness condition"
			"wait_hold_rule":
				behaviour = "the wait/hold rule, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, is printed interim citing interruption (round 64), wait/hold never invented contrary to rows, no group waiting forever for a missing participant beyond its rowed rule"
			"release_trigger":
				behaviour = "the release trigger, the exact trigger and whether release is all-at-once or staggered, is printed interim citing feedback (round 65), release refusing any unrowed trigger, dismissal never releasing a page before its entries settle contrary to rows"
			"skew_tolerance_window":
				behaviour = "the skew/tolerance window, what happens inside it and what happens outside it, is printed interim citing granularity (round 63) and measurement (round 36), skewed never presented as synchronised"
			"late_early_missing_handling":
				behaviour = "late, early and missing participant handling, whether the group proceeds, waits, substitutes a participant citing redundancy (round 67) or desynchronises, is printed interim citing failure (round 47) and absence (round 43), missing kept strictly apart from late and a missing report never treated as late"
			"synchronisation_recording":
				behaviour = "synchronisation recording is printed interim citing provenance (round 48), whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save, load and destruction stated, no-synchronisation never carrying a barrier, rendezvous, readiness, wait, release or skew ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "coordinating_subjects": "coordinating subjects interim (report entry/announcement batch/historical event/report page/dismissal action/no coordinating subject as rowed), no coordinating subject stated in words where that is the ruling, synchronised distinct from waiting-at-barrier, desynchronised from no-synchronisation", "synchronisation_kind": "synchronisation kind interim (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none as rowed), none stated in words where that is the ruling", "rendezvous_phase_point": "rendezvous/phase point interim, no rendezvous stated in words where that is the ruling", "readiness_condition": "readiness condition interim, no readiness condition stated in words where that is the ruling, ready never counted without it", "wait_hold_rule": "wait/hold rule interim, no wait stated in words where that is the ruling, timeout/interruption/abandonment as rowed", "release_trigger": "release trigger interim, no release stated in words where that is the ruling, unrowed triggers refused, all-at-once or staggered as rowed", "skew_tolerance_window": "skew/tolerance window interim, inside and outside behaviour stated, skewed distinct from synchronised and from late", "late_early_missing_handling": "late/early/missing participant handling interim, missing distinct from late, early distinct from missing-participant, proceed/wait/substitute/desynchronise as rowed", "synchronisation_recording": "synchronisation recording interim, no record stated in words where that is the ruling, no-synchronisation never carrying a barrier, rendezvous, readiness, wait, release or skew ruling", "persistence": "persistence across save, load, transform and transfer interim, coordinating subjects, synchronisation kind, rendezvous point, readiness state, wait/release state, skew and missing-participant state preserved or recomputation point printed, wait/release/skew/desynchronise rowed transitions, a reload neither releasing from an unrowed trigger nor treating a missing participant as late, a contradicted row reopens its Check", "unknown_synchronisation": "unknown synchronisation interim, unknown represented unknown, never shown as synchronised, waiting-at-barrier, released, skewed, late, missing-participant, desynchronised or no-synchronisation, unrowed synchronisation gets no invented barrier, wait, release or tolerance ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Synchronisation assessment interim: report entries
## ordered ahead of the events they describe,
## dismissal releasing a page before its entries
## settle, a missing report treated as late, release
## from an unrowed trigger or a participant counted
## ready without its rowed readiness condition,
## wait/hold invented contrary to rows, skewed
## presented as synchronised or desynchronisation
## collapsed into no-synchronisation flagged.
static func assess(entries_ordered_ahead_of_events_they_describe: bool, dismissal_releases_page_before_entries_settle: bool, missing_report_treated_as_late: bool, release_unrowed_trigger_or_ready_without_readiness: bool, wait_hold_invented_contrary_to_rows: bool, skewed_presented_synchronised_or_desync_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if entries_ordered_ahead_of_events_they_describe:
		flags.append("report entries ordered ahead of the events they describe")
	if dismissal_releases_page_before_entries_settle:
		flags.append("dismissal releasing a page before its entries settle")
	if missing_report_treated_as_late:
		flags.append("a missing report treated as late")
	if release_unrowed_trigger_or_ready_without_readiness:
		flags.append("release from an unrowed trigger, or a participant counted ready without its rowed readiness condition")
	if wait_hold_invented_contrary_to_rows:
		flags.append("wait/hold invented contrary to rows")
	if skewed_presented_synchronised_or_desync_collapsed:
		flags.append("skewed presented as synchronised, or desynchronisation collapsed into no-synchronisation")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
