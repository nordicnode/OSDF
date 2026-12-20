class_name ReportClassificationForms
extends RefCounted
## Prompt 13.58 sole owner: report classification forms.
## Host Prompt 13.57 cited, restated none; cites
## naming 74 and partitioning 72 (label, division),
## equivalence 49 and selection 50 (sameness,
## choice), granularity 63 and measurement 36
## (class resolution, threshold basis), failure 47
## and absence 43 (overlap/no-class handling),
## correspondence 62 (class mapping), 70.70
## classification template, registers
## 140.55/444.52 by label; none restated. No live
## consumers rewired, no screen changed.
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
## Zero classif/class_source/reclassif/
## overlapping_class/class_kind/single_class/
## multiple_class/excluded_class/ambiguous_class
## tokens and zero class/category tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three).
## No classified subject, class source, class kind,
## class assignment rule, reclassification trigger,
## overlapping-class handling, class display rule or
## class recording rule is evidenced for reports, and
## no classic report classification behaviour exists
## to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-75-01-F19-13-58-classification,
## VERIFY-155-01-F18-13-58-classification, template 70.70.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-155-01-F18-13-58-classification"
const SPEC_VERIFY := "VERIFY-75-01-F19-13-58-classification"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "classified_subject_evidenced": false, "class_source_evidenced": false, "class_kind_evidenced": false, "class_assignment_rule_evidenced": false, "reclassification_trigger_evidenced": false, "overlapping_class_handling_evidenced": false, "class_display_rule_evidenced": false, "class_recording_evidenced": false}
const SURFACES := ["announcement_report", "combat_report", "report_list", "report_detail", "filtered_report_entry", "saved_report_entry"]
const FORMS := ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_report": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"combat_report": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"report_list": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"report_detail": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"filtered_report_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"saved_report_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "class_display_rule", "class_recording"],
}
const HAZARDS := {
	"invented_single_class_multiple_subject_overlapping_shares": "repaired interim",
	"reclassified_reverts_former_after_reload": "repaired interim",
	"class_assigned_unrowed_source": "repaired interim",
	"reclassified_without_rowed_trigger": "repaired interim",
	"excluded_invented_contrary_to_rows": "repaired interim",
	"no_class_collapsed_unclassified": "repaired interim",
}
## One census row interim: surface x classification
## form, full 70.70 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"classified_subject":
				behaviour = "the classified subject, a report entry, an announcement, a combat report, a filtered entry, a report group or no classified subject at all exactly as rowed and never assumed, is printed interim citing naming (round 74) and partitioning (round 72), unclassified distinct from classified, classified from single, single from multiple, multiple from overlapping, overlapping from reclassified, reclassified from excluded, excluded from ambiguous, ambiguous from no-class, overlapping from unclassified, absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule stated in words never left blank, a surface with no class printing its no-class row explicitly, an invented single class never displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class"
			"class_source":
				behaviour = "the class source, event origin, report filter, participant state, a generated category, saved report state or no source as rowed, is printed interim citing correspondence (round 62), no class assigned from an unrowed source"
			"class_kind":
				behaviour = "the class kind, single, multiple, overlapping, excluded or none as rowed and never a blended or unnamed kind, is printed interim citing granularity (round 63) and measurement (round 36), single or multiple presentation only where rowed at its rowed class resolution, excluded never invented contrary to rows and an excluded class never displayed as assigned"
			"class_assignment_rule":
				behaviour = "the class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded is printed interim citing equivalence (round 49) and selection (round 50), classification only on the rowed assignment rule, never by display accident or an unrowed source, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden stated"
			"reclassification_trigger":
				behaviour = "the reclassification trigger, what is kept, what is discarded and the point past which a further class counts as overlapping rather than merely unclassified are printed interim citing failure (round 47) and absence (round 43), with no invented classic trigger, reclassified kept strictly apart from single and never reclassified without its rowed trigger, a reclassified subject never reverting to its former class after save and load where the rowed trigger had already fired"
			"overlapping_class_handling":
				behaviour = "the overlapping-class handling, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, is printed interim citing failure (round 47) and absence (round 43), overlapping kept strictly apart from unclassified and never presented as unclassified"
			"class_display_rule":
				behaviour = "the class display rule is printed interim citing naming (round 74), whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable stated, no-class never collapsed into unclassified"
			"class_recording":
				behaviour = "class recording is printed interim citing correspondence (round 62), whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save, load and destruction stated, no-class never carrying a classified subject, class source, class assignment rule, reclassification trigger or overlapping-class handling"
	return {"ok": true, "classic": false, "reachable": reachable, "classified_subject": "classified subject interim (report entry/announcement/combat report/filtered entry/report group/no classified subject as rowed), no classified subject stated in words where that is the ruling, unclassified distinct from classified, ambiguous from no-class, overlapping from unclassified", "class_source": "class source interim (event origin/report filter/participant state/generated category/saved report state/no source as rowed), no source stated in words where that is the ruling, class never assigned from an unrowed source", "class_kind": "class kind interim (single/multiple/overlapping/excluded/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, excluded never invented contrary to rows", "class_assignment_rule": "class assignment rule interim, no assignment rule stated in words where that is the ruling, shown or hidden stated, classification only on the rowed rule", "reclassification_trigger": "reclassification trigger interim, no invented classic trigger, reclassified distinct from single, never reclassified without its rowed trigger", "overlapping_class_handling": "overlapping-class handling interim, overlapping classes held/returned/merged/released/excluded/left unclassified as rowed, overlapping distinct from unclassified", "class_display_rule": "class display rule interim, all nine variants distinguishable as rowed, no-class never collapsed into unclassified", "class_recording": "class recording interim, no record stated in words where that is the ruling, no-class never carrying a classified subject, class source, class assignment rule, reclassification trigger or overlapping-class handling", "persistence": "persistence across save, load, transform and transfer interim, classified subject, class source, class kind, class assignment rule, reclassification trigger, overlapping-class handling and class display state preserved or recomputation point printed, classify/assign/reclassify/overlap rowed transitions, a reload neither reverting a reclassified subject to its former class nor displaying an invented single class for a multiple subject, a contradicted row reopens its Check", "unknown_classification": "unknown classification interim, unknown represented unknown, never shown as unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous or no-class, unrowed classification gets no invented class source, assignment rule or reclassification ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Classification assessment interim: invented single
## class for multiple subject, reclassified reverting
## after reload, class from unrowed source,
## reclassified without trigger, excluded invented,
## no-class collapsed into unclassified flagged.
static func assess(invented_single_class_multiple_subject_overlapping_shares: bool, reclassified_reverts_former_after_reload: bool, class_assigned_unrowed_source: bool, reclassified_without_rowed_trigger: bool, excluded_invented_contrary_to_rows: bool, no_class_collapsed_unclassified: bool) -> Dictionary:
	var flags: Array = []
	if invented_single_class_multiple_subject_overlapping_shares:
		flags.append("an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class")
	if reclassified_reverts_former_after_reload:
		flags.append("a reclassified subject reverting to its former class after save and load where the rowed trigger had already fired")
	if class_assigned_unrowed_source:
		flags.append("a class assigned from an unrowed source")
	if reclassified_without_rowed_trigger:
		flags.append("a report reclassified without its rowed trigger")
	if excluded_invented_contrary_to_rows:
		flags.append("excluded invented contrary to rows")
	if no_class_collapsed_unclassified:
		flags.append("no-class collapsed into unclassified")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
