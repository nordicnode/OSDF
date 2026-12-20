class_name ReportNamingForms
extends RefCounted
## Prompt 13.57 sole owner: report naming forms.
## Host Prompt 13.56 cited, restated none; cites
## ordering 73 and identity 37/58 (sequence,
## identity), representation 59 and provenance 48
## (display, origin), granularity 63 and
## measurement 36 (label resolution, numeric
## basis), failure 47 and absence 43
## (collision/no-label handling), correspondence
## 62 (label mapping), 70.69 naming template,
## registers 140.54/444.51 by label; none
## restated. No live consumers rewired, no
## screen changed.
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
## Zero naming/labelled/labeled/renaming/
## label_collision/proper_name/generic_label/
## descriptive_label/numeric_label/unlabelled/
## unlabeled tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three); the only rename bind is interface
## :2519 LOCATION_RENAME, a location rename keybind,
## not a report naming rule.
## No labelled subject, label source, label kind,
## label assignment rule, renaming trigger, label
## collision handling, label display rule or label
## recording rule is evidenced for reports, and no
## classic report naming behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-74-01-F19-13-57-naming,
## VERIFY-154-01-F18-13-57-naming, template 70.69.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-154-01-F18-13-57-naming"
const SPEC_VERIFY := "VERIFY-74-01-F19-13-57-naming"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "labelled_subject_evidenced": false, "label_source_evidenced": false, "label_kind_evidenced": false, "label_assignment_rule_evidenced": false, "renaming_trigger_evidenced": false, "label_collision_handling_evidenced": false, "label_display_rule_evidenced": false, "label_recording_evidenced": false}
const SURFACES := ["announcement_headings", "report_categories", "alert_labels", "historical_report_titles", "filter_labels", "unread_markers"]
const FORMS := ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_headings": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"report_categories": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"alert_labels": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "label_collision_handling", "label_display_rule", "label_recording"],
	"historical_report_titles": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "label_collision_handling", "label_display_rule", "label_recording"],
	"filter_labels": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"unread_markers": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_display_rule", "label_recording"],
}
const HAZARDS := {
	"two_reports_shared_heading_subjects_differ": "repaired interim",
	"renamed_reverts_generic_after_reload": "repaired interim",
	"label_assigned_unrowed_source": "repaired interim",
	"renamed_without_rowed_trigger": "repaired interim",
	"descriptive_invented_contrary_to_rows": "repaired interim",
	"no_label_collapsed_unlabelled": "repaired interim",
}
## One census row interim: surface x naming
## form, full 70.69 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"labelled_subject":
				behaviour = "the labelled subject, a report entry, a category entry, an alert entry, a filter entry, a report heading or no labelled subject at all exactly as rowed and never assumed, is printed interim citing ordering (round 73) and identity (rounds 37/58), unlabelled distinct from labelled, labelled from proper, proper from generic, generic from descriptive, descriptive from numeric, numeric from renamed, renamed from colliding, colliding from no-label, colliding from unlabelled, absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule stated in words never left blank, a surface with no label printing its no-label row explicitly, two reports sharing one displayed heading while their subjects differ never left with a list naming only the shared heading"
			"label_source":
				behaviour = "the label source, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source as rowed, is printed interim citing representation (round 59) and provenance (round 48), no label assigned from an unrowed source"
			"label_kind":
				behaviour = "the label kind, proper, generic, descriptive, numeric or none as rowed and never a blended or unnamed kind, is printed interim citing granularity (round 63) and measurement (round 36), proper, generic, descriptive or numeric kind only where rowed at its rowed label resolution, descriptive never invented contrary to rows and a generic label never displayed as proper"
			"label_assignment_rule":
				behaviour = "the label assignment rule deciding each label before it counts as attached to that subject is printed interim citing correspondence (round 62), naming only on the rowed assignment rule, never by display accident or an unrowed source, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden stated"
			"renaming_trigger":
				behaviour = "the renaming trigger, what is kept, what is discarded and the point past which a further label counts as colliding rather than merely unlabelled are printed interim citing failure (round 47) and absence (round 43), with no invented classic trigger, renamed kept strictly apart from proper and never renamed without its rowed trigger, a renamed report never reverting to a generic label after reload where the rowed kind was proper"
			"label_collision_handling":
				behaviour = "the label collision handling, whether equal labels are held, returned, distinguished, merged, released or left unlabelled, is printed interim citing failure (round 47) and absence (round 43), colliding kept strictly apart from unlabelled and never presented as unlabelled"
			"label_display_rule":
				behaviour = "the label display rule is printed interim citing representation (round 59), whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable stated, no-label never collapsed into unlabelled"
			"label_recording":
				behaviour = "label recording is printed interim citing provenance (round 48), whether each label, assign, rename and collide event is recorded, where, and whether it survives save, load and destruction stated, no-label never carrying a labelled subject, label source, label assignment rule, renaming trigger or label collision handling"
	return {"ok": true, "classic": false, "reachable": reachable, "labelled_subject": "labelled subject interim (report entry/category entry/alert entry/filter entry/report heading/no labelled subject as rowed), no labelled subject stated in words where that is the ruling, unlabelled distinct from labelled, colliding from no-label, colliding from unlabelled", "label_source": "label source interim (fixed interface string/player-entered name/generated descriptor/numeric identifier/no source as rowed), no source stated in words where that is the ruling, label never assigned from an unrowed source", "label_kind": "label kind interim (proper/generic/descriptive/numeric/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, descriptive never invented contrary to rows", "label_assignment_rule": "label assignment rule interim, no assignment rule stated in words where that is the ruling, shown or hidden stated, naming only on the rowed rule", "renaming_trigger": "renaming trigger interim, no invented classic trigger, renamed distinct from proper, never renamed without its rowed trigger", "label_collision_handling": "label collision handling interim, equal labels held/returned/distinguished/merged/released/left unlabelled as rowed, colliding distinct from unlabelled", "label_display_rule": "label display rule interim, all nine variants distinguishable as rowed, no-label never collapsed into unlabelled", "label_recording": "label recording interim, no record stated in words where that is the ruling, no-label never carrying a labelled subject, label source, label assignment rule, renaming trigger or label collision handling", "persistence": "persistence across save, load, transform and transfer interim, labelled subject, label source, label kind, label assignment rule, renaming trigger, label collision handling and label display state preserved or recomputation point printed, label/assign/rename/collide rowed transitions, a reload neither reverting a renamed proper label to generic nor leaving two reports sharing one heading while their subjects differ, a contradicted row reopens its Check", "unknown_naming": "unknown naming interim, unknown represented unknown, never shown as unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding or no-label, unrowed naming gets no invented label source, assignment rule or renaming ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Naming assessment interim: shared heading with
## differing subjects, renamed reverting generic
## after reload, label from unrowed source, renamed
## without trigger, descriptive invented, no-label
## collapsed into unlabelled flagged.
static func assess(two_reports_shared_heading_subjects_differ: bool, renamed_reverts_generic_after_reload: bool, label_assigned_unrowed_source: bool, renamed_without_rowed_trigger: bool, descriptive_invented_contrary_to_rows: bool, no_label_collapsed_unlabelled: bool) -> Dictionary:
	var flags: Array = []
	if two_reports_shared_heading_subjects_differ:
		flags.append("two reports sharing one displayed heading while their subjects differ, with a list naming only the shared heading")
	if renamed_reverts_generic_after_reload:
		flags.append("a renamed report reverting to a generic label after reload where the rowed kind was proper")
	if label_assigned_unrowed_source:
		flags.append("a label assigned from an unrowed source")
	if renamed_without_rowed_trigger:
		flags.append("a report renamed without its rowed trigger")
	if descriptive_invented_contrary_to_rows:
		flags.append("descriptive invented contrary to rows")
	if no_label_collapsed_unlabelled:
		flags.append("no-label collapsed into unlabelled")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
