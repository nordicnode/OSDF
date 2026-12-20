class_name ReportReversibilityForms
extends RefCounted
## Prompt 13.40 sole owner: report reversibility forms.
## Host Prompt 13.39 cited, restated none; cites 13.10
## retention flood, 13.16 expiry cleanup, 13.19 group
## expansion, 13.35 authority, 13.36 obligation, 13.37
## risk, 13.38 cost, 13.39 capacity, 70.52 reversibility
## template, registers 140.37/444.34 by label; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## report undo/restore/rollback/redo/compensate/recreate/
## dismiss tokens in genuine announcements, interface and
## d_init text (grep verified; the single undo hit is
## interface :2365 DESIGNATE_UNDO, a designation keybind,
## and the single reversion hit is announcements :167
## TRAINING_FULL_REVERSION, a training announcement,
## neither a report reversal rule). No dismissal undo,
## retention point of no return, reversal window, reverser,
## exact-versus-recreated restore, partial restore or redo
## rule is evidenced for reports, and no classic report
## undo behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-57-01-F19-13-40-reversibility,
## VERIFY-137-01-F18-13-40-reversibility, template 70.52.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-137-01-F18-13-40-reversibility"
const SPEC_VERIFY := "VERIFY-57-01-F19-13-40-reversibility"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "reversible_subject_action_evidenced": false, "reversal_mode_evidenced": false, "point_of_no_return_evidenced": false, "reversal_window_deadline_evidenced": false, "who_may_reverse_evidenced": false, "exact_vs_approximate_restoration_evidenced": false, "side_effects_retained_undone_evidenced": false, "partial_reversal_evidenced": false, "reversal_of_reversal_evidenced": false, "reversal_recording_evidenced": false}
const SURFACES := ["report_announcement_issuance", "report_dismissal_retention", "announcement_settings", "report_truncation_expiry"]
const FORMS := ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_announcement_issuance": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "reversal_of_reversal", "reversal_recording"],
	"report_dismissal_retention": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
	"announcement_settings": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "reversal_of_reversal", "reversal_recording"],
	"report_truncation_expiry": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
}
const HAZARDS := {
	"expired_recreated_presented_exact": "repaired interim",
	"restoration_repauses_unrowed": "repaired interim",
	"setting_change_unissues_earlier": "repaired interim",
	"truncation_gaps_closed_silently": "repaired interim",
	"compensated_as_exactly_restored": "repaired interim",
	"unmapped_as_general_undo": "repaired interim",
}
## One census row interim: surface x reversibility form,
## full 70.52 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"reversible_subject_action":
				behaviour = "the reversible subject and action, issuance, dismissal, setting change, truncation or expiry, is printed interim citing the identity and ownership owners, no-reversal rows printing no mode, window or reverser invented"
			"reversal_mode":
				behaviour = "the reversal mode, undo, rollback, restore, compensate, repair, recreate or redo, is printed interim citing the failure and causality owners, compensated distinct from exactly restored and dismissal never presented as un-issuance"
			"point_of_no_return":
				behaviour = "the point of no return, retention expiry or truncation loss, is printed interim citing the boundary and lifecycle owners, irreversible and expired-window variants never reversed past it"
			"reversal_window_deadline":
				behaviour = "the reversal window and deadline after dismissal are printed interim citing the time owner, expired-window distinct from reversible and no window invented where none is rowed"
			"who_may_reverse":
				behaviour = "who or what may reverse is printed interim citing 13.35 authority and 13.36 obligation, restoration never re-pausing play with no row granting it"
			"exact_vs_approximate_restoration":
				behaviour = "exact-versus-approximate restoration is printed interim citing persistence, determinism and provenance, an expired report recreated from records never presented as exact, wording, timing and subject links preserved only as rowed"
			"side_effects_retained_undone":
				behaviour = "side effects retained versus undone are printed interim citing causality, 13.38 cost and 13.37 risk, player knowledge, citing records and paused play retained or undone only as rowed, a setting change never silently un-issuing earlier reports"
			"partial_reversal":
				behaviour = "partial reversal is printed interim citing 13.39 capacity and the failure owner, a set restoring report by report with gaps named, truncation gaps never closed silently in a restored set"
			"reversal_of_reversal":
				behaviour = "reversal-of-reversal is printed interim citing causality and time, re-dismissal ruled explicitly as redo or not, double reversal ruled explicitly and never assumed"
			"reversal_recording":
				behaviour = "reversal recording is printed interim citing provenance and persistence, issuance, dismissal, expiry, restore source, exactness, gaps and retained knowledge recorded in rowed form or stated unrecorded in words, unmapped reversibility never presented as a general undo"
	return {"ok": true, "classic": false, "reachable": reachable, "reversible_subject_action": "reversible subject and action interim, no reversible subject stated in words where that is the ruling", "reversal_mode": "reversal mode interim, no mode stated in words where that is the ruling, compensated distinct from exactly restored", "point_of_no_return": "point of no return interim, no point of no return stated in words where that is the ruling, irreversible distinct from expired-window", "reversal_window_deadline": "reversal window and deadline interim, no window stated in words where that is the ruling, expired-window distinct from reversible", "who_may_reverse": "who or what may reverse interim, no reverser stated in words where that is the ruling", "exact_vs_approximate_restoration": "exact-versus-approximate restoration interim, no exactness stated in words where that is the ruling, recreated distinct from exactly restored", "side_effects_retained_undone": "side effects retained versus undone interim, no retained effects stated in words where that is the ruling", "partial_reversal": "partial reversal interim, no partial reversal stated in words where that is the ruling, partially-reversible distinct from restored", "reversal_of_reversal": "reversal-of-reversal interim, no redo stated in words where that is the ruling, redo distinct from restored", "reversal_recording": "reversal recording interim, no record stated in words where that is the ruling, unmapped reversibility never presented as a general undo", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, subject, mode, point of no return, window, reverser, exactness, retained effects, partial and redo state preserved or recomputation point printed, joint changes composing row-by-row with order and intermediate state stated, who decides reversal state, when relative to the report governed, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped reversibility representation interim, unknown represented unknown, never shown as a general undo, unrowed reversibility gets no invented mode, window or reverser", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Reversibility assessment interim: expired recreated as
## exact, restoration re-pausing unrowed, setting change
## un-issuing earlier, truncation gaps closed silently,
## compensated as exactly restored, unmapped as general
## undo flagged.
static func assess(expired_exact: bool, repauses_unrowed: bool, setting_unissues: bool, gaps_closed: bool, compensated_exact: bool, unmapped_undo: bool) -> Dictionary:
	var flags: Array = []
	if expired_exact:
		flags.append("expired report recreated and presented as exact")
	if repauses_unrowed:
		flags.append("restoration re-pausing play with no row granting it")
	if setting_unissues:
		flags.append("setting change silently un-issuing earlier reports")
	if gaps_closed:
		flags.append("truncation gaps closed silently in a restored set")
	if compensated_exact:
		flags.append("compensated variant treated as exactly restored")
	if unmapped_undo:
		flags.append("unmapped reversibility presented as a general undo")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
