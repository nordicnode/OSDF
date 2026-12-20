class_name ReportMetadataCeiling
extends RefCounted
## Prompt 13.23 sole owner: reports metadata ceiling.
## Only evidenced metadata (page count and Last Report Date)
## has rows; ceiling rows are not built for non-evidenced
## fields. Cites 13.11 unseen-combat/alias/zoom host premise
## (labelled unevidenced), 13.12, 13.13, 70.34 knowledge
## template, registers 140.20/444.17 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A appends to
## any active report and creates none; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat report rows with
## page count and Last Report Date, listing enemy/neutral
## units, so unseen combat is not asserted hidden. Zero
## unread/group-size/timestamp/metadata tokens in genuine
## announcements/interface text (grep verified, 0 hits); no
## unread count, group size, per-row timestamp, ordering,
## participant-naming or zoom-availability metadata surface
## is evidenced for reports.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-40.24-13-23-knowledge,
## VERIFY-120-01-F18-13-23-metadata-ceiling.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-120-01-F18-13-23-metadata-ceiling"
const SPEC_VERIFY := "VERIFY-40.24-13-23-knowledge"
const GENUINE := {"page_count_evidenced": true, "last_report_date_evidenced": true, "enemy_neutral_units_listed": true, "announce_zoom_log_only": true, "unread_count_evidenced": false, "group_size_evidenced": false, "per_row_timestamp_evidenced": false, "ordering_metadata_evidenced": false, "participant_naming_metadata_evidenced": false, "report_zoom_evidenced": false, "unseen_combat_hidden_evidenced": false}
## Only these two fields get ceiling rows. The refused list
## is printed so no builder invents the surface as classic.
const FIELDS := ["page_count", "last_report_date"]
const REFUSED_FIELDS := ["unread_count", "group_size", "per_row_timestamp", "ordering", "participant_naming", "zoom_availability"]
## Knowledge states are interim labels only; absent and
## undiscovered are never presented as distinguishable
## classic forms, and withheld text / belief correction are
## interim non-classic.
const STATES := ["absent", "undiscovered", "discovered"]
const INFERENCE_BOUND := {
	"page_count": "approximate report volume only interim",
	"last_report_date": "most recent report date only interim",
}
const HAZARDS := {
	"metadata_reveals_scale_timing_survival_beyond_row": "repaired interim",
	"alias_identity_resolves_through_field_combination": "repaired interim",
	"zoom_refusal_confirms_survival": "repaired interim",
	"fields_combine_to_triangulate_unseen_combat": "repaired interim",
}
## One census row interim: evidenced field x knowledge
## state, full 70.34 tuple fields cited. Non-evidenced
## fields return ok=false: no ceiling row is built for them.
static func row(field: String, state: String) -> Dictionary:
	if REFUSED_FIELDS.has(field):
		return {"ok": false, "classic": false, "refused_non_evidenced_field": field, "label": LABEL, "verify": VERIFY}
	if not FIELDS.has(field) or not STATES.has(state):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "classic": false, "subject_fact_and_host": "reports list metadata interim", "field": field, "knowledge_state": state, "knower_set": "player interim", "per_knower_state": state + " interim", "learning_channel": "report listing interim", "display_ceiling": "evidenced field only interim", "leakage_verdict": "faithful leak with inference bound interim", "inference_bound": INFERENCE_BOUND[field], "propagation_rule": "no propagation interim", "persistence": "as listed interim", "correction_channel": "discovery interim", "label": LABEL, "verify": VERIFY}
## Metadata assessment interim: a surface may show only the
## two evidenced fields; presenting any refused field, or
## asserting unseen combat hidden, is flagged. Marking read
## (non-classic, 13.15 cited) changes no disclosure.
static func assess(shown_fields: Array, asserts_unseen_hidden: bool) -> Dictionary:
	var flags: Array = []
	for f in shown_fields:
		if REFUSED_FIELDS.has(String(f)):
			flags.append("non-evidenced metadata presented: " + String(f))
		elif not FIELDS.has(String(f)):
			flags.append("unknown metadata field: " + String(f))
	if asserts_unseen_hidden:
		flags.append("unseen combat asserted hidden contrary to genuine capture")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"fields": FIELDS.size(), "states": STATES.size(), "rows": FIELDS.size() * STATES.size(), "refused_fields": REFUSED_FIELDS.size(), "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
