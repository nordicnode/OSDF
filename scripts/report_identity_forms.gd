class_name ReportIdentityForms
extends RefCounted
## Prompt 13.41 sole owner: report identity forms.
## Host Prompt 13.40 cited, restated none; cites 13.22
## subject identity, 13.31 provenance, 13.32 equivalence,
## 13.35 authority, 13.36 obligation, 13.37 risk, 13.39
## capacity, 13.40 reversibility, 70.53 identity template,
## 70.29 by label, registers 140.38/444.35 by label; none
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
## identity/bearer/duplicate/recognised/stale/mistaken
## tokens in genuine announcements and init text (grep
## verified, 0 hits). No report bearer, identifying marks,
## continuity, duplicate/copy, mistaken-identity,
## recognition, identity loss/transfer or identity
## recording rule is evidenced for reports, and no classic
## report identity behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-58-01-F19-13-41-identity,
## VERIFY-138-01-F18-13-41-identity, template 70.53.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-138-01-F18-13-41-identity"
const SPEC_VERIFY := "VERIFY-58-01-F19-13-41-identity"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "identity_bearer_evidenced": false, "identifying_marks_evidenced": false, "continuity_through_change_evidenced": false, "duplicates_copies_evidenced": false, "mistaken_identity_evidenced": false, "recognition_evidenced": false, "identity_loss_transfer_evidenced": false, "identity_recording_evidenced": false}
const SURFACES := ["report_announcement_issuance", "report_dismissal_retention", "announcement_settings", "report_truncation_expiry"]
const FORMS := ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_announcement_issuance": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_recording"],
	"report_dismissal_retention": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
	"announcement_settings": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "recognition", "identity_recording"],
	"report_truncation_expiry": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
}
const HAZARDS := {
	"reissued_counted_new_event": "repaired interim",
	"same_named_subject_linked": "repaired interim",
	"dismissed_resurfaces_current": "repaired interim",
	"truncated_retains_full_identity": "repaired interim",
	"duplicate_copy_as_same_bearer": "repaired interim",
	"unmapped_freely_transferable": "repaired interim",
}
## One census row interim: surface x identity form, full
## 70.53 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"identity_bearer":
				behaviour = "what bears report identity across issuance, dismissal, retention, truncation and expiry is printed interim citing 13.22 subject identity and 13.40 reversibility, no-identity rows printing no bearer invented"
			"identifying_marks":
				behaviour = "the marks distinguishing two reports of one event from repeated reports of similar events are printed interim citing 13.31 provenance and 13.32 equivalence, same-name subjects never distinguished by name alone"
			"continuity_through_change":
				behaviour = "continuity through dismissal, retention, setting change, truncation and expiry is printed interim citing lifecycle and persistence by label, a retained or reissued report never counted as a new event"
			"duplicates_copies":
				behaviour = "whether a retained, recreated or reissued report is the same bearer, a duplicate or a copy is printed interim citing 13.31 provenance, 13.32 equivalence and 13.39 capacity, duplicate and copy distinct from same"
			"mistaken_identity":
				behaviour = "how a report can be mistaken as concerning a same-named subject or a new event is printed interim citing 13.37 risk and 13.35 authority, mistaken identity marked and never silently rebound, mistaken distinct from recognised"
			"recognition":
				behaviour = "what recognises a report as current, stale, dismissed or historical is printed interim citing 13.35 authority and 13.36 obligation, a dismissed report never resurfacing as current, recognised distinct from unrecognised"
			"identity_loss_transfer":
				behaviour = "when identity is lost on expiry or truncation or transferred to legends or records is printed interim citing persistence, 13.35 authority and 13.36 obligation, lost distinct from transferred, transferred never still bound to the prior bearer, lost never denoting a live bearer, a truncated remainder never retaining the full identity and marks of the untruncated original"
			"identity_recording":
				behaviour = "identity recording is printed interim citing 13.31 provenance and persistence, bearer, marks, continuity, duplicate ruling, mistaken marking, recognition and loss ruling recorded in rowed form or stated unrecorded in words, unmapped identity never presented as freely transferable"
	return {"ok": true, "classic": false, "reachable": reachable, "identity_bearer": "identity bearer interim, no bearer stated in words where that is the ruling", "identifying_marks": "identifying marks interim, no marks stated in words where that is the ruling", "continuity_through_change": "continuity through change interim, no continuity stated in words where that is the ruling", "duplicates_copies": "duplicates and copies interim, no duplicate ruling stated in words where that is the ruling, duplicate/copy distinct from same", "mistaken_identity": "mistaken identity interim, no mistaken marking stated in words where that is the ruling, mistaken distinct from recognised", "recognition": "recognition interim, no recognition stated in words where that is the ruling, recognised distinct from unrecognised, current distinct from stale, dismissed and historical", "identity_loss_transfer": "identity loss and transfer interim, no loss ruling stated in words where that is the ruling, lost distinct from transferred", "identity_recording": "identity recording interim, no record stated in words where that is the ruling, unmapped identity never presented as freely transferable", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, bearer, marks, continuity, duplicate ruling, mistaken marking, recognition, loss/transfer and record preserved or recomputation point printed, joint changes composing row-by-row, who decides identity, when relative to the report governed, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped identity representation interim, unknown represented unknown, never shown as freely transferable, unrowed identity gets no invented bearer, marks or recognition", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Identity assessment interim: reissued counted as new
## event, same-named subject linked, dismissed resurfacing
## as current, truncated retaining full identity,
## duplicate/copy as same bearer, unmapped freely
## transferable flagged.
static func assess(reissued_new: bool, same_named: bool, dismissed_current: bool, truncated_full: bool, duplicate_same: bool, unmapped_transferable: bool) -> Dictionary:
	var flags: Array = []
	if reissued_new:
		flags.append("reissued report counted as a new event")
	if same_named:
		flags.append("report linked to a same-named subject")
	if dismissed_current:
		flags.append("dismissed report resurfacing as current")
	if truncated_full:
		flags.append("truncated report retaining the full identity and marks of the untruncated original")
	if duplicate_same:
		flags.append("duplicate or copy presented as the same bearer")
	if unmapped_transferable:
		flags.append("unmapped identity presented as freely transferable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
