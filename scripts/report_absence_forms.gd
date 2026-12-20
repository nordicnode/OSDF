class_name ReportAbsenceForms
extends RefCounted
## Prompt 13.26 sole owner: report absence forms.
## Only the evidenced empty-list text is classic; zero-ever,
## expired-to-zero, filtered-empty, witnessless non-report
## and missing-subject forms are interim rows, never classic.
## Host Prompt 13.25 cited, restated none; cites 13.9 empty
## text, 13.23 metadata ceiling, 13.24 lifecycle, 70.38
## absence template, registers 140.23/444.20 by label; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; genuine empty reports form "No
## recent reports." (audit-pinned, no footer); capture 17
## flat listed rows, Enter: View report. No report filter or
## search surface, no expired/deleted-to-zero form, no
## witnessless-combat form and no missing-subject form is
## evidenced; counts zero-versus-blank unevidenced.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-43.19-13-26-absence,
## VERIFY-123-01-F18-13-26-absence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-123-01-F18-13-26-absence"
const SPEC_VERIFY := "VERIFY-43.19-13-26-absence"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "empty_reports_text_evidenced": true, "report_filter_search_evidenced": false, "expired_to_zero_form_evidenced": false, "witnessless_form_evidenced": false, "missing_subject_form_evidenced": false, "zero_count_form_evidenced": false}
const SURFACES := ["report_list", "filter_search", "combat_event", "report_subject"]
const FORMS := ["never_any", "expired_deleted_to_zero", "filtered_empty", "no_witness_no_report", "missing_subject"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_list": ["never_any", "expired_deleted_to_zero", "filtered_empty"],
	"filter_search": ["never_any", "expired_deleted_to_zero", "filtered_empty"],
	"combat_event": ["no_witness_no_report", "missing_subject"],
	"report_subject": ["missing_subject"],
}
const HAZARDS := {
	"filtered_empty_identical_to_never_any": "repaired interim",
	"witnessless_combat_blank_report": "repaired interim",
	"zero_count_rendered_blank": "repaired interim",
	"missing_subject_deletes_or_rewrites_report": "repaired interim",
	"known_empty_collapsed_with_unknown": "repaired interim",
	"default_presented_as_present_value": "repaired interim",
}
## One census row interim: surface x absence form, full
## 70.38 tuple fields cited. Impossible combinations print
## as impossible; unknown surface/form is refused.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var text := "impossible combination interim"
	var count := "impossible interim"
	var behaviour := "impossible interim"
	if reachable:
		match form:
			"never_any":
				text = "\"No recent reports.\" evidenced empty text, interim for this form"
				count = "zero printed interim, never blank"
				behaviour = "empty list, no row actions interim"
			"expired_deleted_to_zero":
				text = "distinct expired-to-zero form interim, never never-any text by accident"
				count = "zero printed interim, never blank"
				behaviour = "empty list, expiry trace interim, no resurrection"
			"filtered_empty":
				text = "not-matching negation interim, filter surface unevidenced"
				count = "zero matching printed interim, total never hidden interim"
				behaviour = "clear-filter action interim, reports themselves untouched"
			"no_witness_no_report":
				text = "no report and no blank placeholder interim, not-witnessed negation"
				count = "no count row interim, distinguishable from no event in record interim"
				behaviour = "no-op interim, nothing listed"
			"missing_subject":
				text = "subject-not-found form interim, report kept, no invented subject"
				count = "row still counted interim"
				behaviour = "row kept interim, zoom refused interim"
	return {"ok": true, "classic": false, "reachable": reachable, "subject_surface_class": surface + " interim", "absence_form": form + " interim", "empty_container_behaviour": behaviour, "no_target_owner_witness_form": "stated in words interim, never silent", "missing_entity_reference": "missing-subject form interim" if form == "missing_subject" else "none interim", "behaviour": behaviour, "empty_state_text": text, "count_form": count, "negation_wording": "not witnessed / not matching / no reports recorded / subject not found kept distinct interim", "default_source": "no default substituted interim, none presented as present", "persistence": "survives save/load/retire/mode-transfer interim, filtered-empty never becomes never-any, expired never resurrects", "label": LABEL, "verify": VERIFY}
## Absence assessment interim: identical filtered/never-any,
## blank witnessless report, blank zero, missing subject
## deleting its report, known-empty collapsed with unknown,
## or a default presented as present is flagged.
static func assess(filtered_identical_never_any: bool, witnessless_blank_report: bool, zero_blank: bool, missing_deletes: bool, empty_collapsed_unknown: bool, default_as_present: bool) -> Dictionary:
	var flags: Array = []
	if filtered_identical_never_any:
		flags.append("filtered-empty behaving identically to never-any")
	if witnessless_blank_report:
		flags.append("witnessless combat generating a blank report")
	if zero_blank:
		flags.append("zero count rendering blank")
	if missing_deletes:
		flags.append("missing subject deleting or rewriting its report")
	if empty_collapsed_unknown:
		flags.append("known-empty collapsed with unknown")
	if default_as_present:
		flags.append("default presented as a present value")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
