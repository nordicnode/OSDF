class_name ReportCorrespondenceForms
extends RefCounted
## Prompt 13.45 sole owner: report correspondence forms.
## Host Prompt 13.44 cited, restated none; cites identity
## 37/58, precedence 35, aggregation 46, absence 43,
## provenance 48, selection 50, authority 52, capacity 56,
## reversibility 57, representation 59, dependency 60,
## custody 61, 70.57 correspondence template, registers
## 140.42/444.39 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## correspondence/mapping/mapped/inverse/drift/reconcile/
## orphan tokens in genuine announcements, interface and
## d_init text (grep verified; the single collision hit is
## announcements :27 COMBAT_CHARGE_COLLISION A_D:UCR, a
## combat announcement, not a mapping-collision rule). No
## mapped pair, mapping kind, key, totality, collision,
## inverse lookup, drift, reconciliation or recording rule
## is evidenced for reports, and no classic report
## correspondence behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-62-01-F19-13-45-correspondence,
## VERIFY-142-01-F18-13-45-correspondence, template 70.57.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-142-01-F18-13-45-correspondence"
const SPEC_VERIFY := "VERIFY-62-01-F19-13-45-correspondence"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "mapped_subject_pair_evidenced": false, "mapping_kind_evidenced": false, "mapping_key_evidenced": false, "totality_coverage_evidenced": false, "collision_ambiguity_evidenced": false, "inverse_lookup_evidenced": false, "drift_desync_evidenced": false, "reconciliation_repair_evidenced": false, "mapping_recording_evidenced": false}
const SURFACES := ["announcement_generation", "report_list_display", "category_filtering", "zoom_to_subject_or_location", "report_ageing_or_dismissal", "reopening_reports_after_load"]
const FORMS := ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "mapping_recording"],
	"report_list_display": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"category_filtering": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"zoom_to_subject_or_location": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"report_ageing_or_dismissal": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"reopening_reports_after_load": ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
}
const HAZARDS := {
	"zoom_lands_wrong_subject_or_tile_stale_unmarked": "repaired interim",
	"one_event_two_categories_disagree_subject": "repaired interim",
	"orphaned_entry_presented_current": "repaired interim",
	"source_two_targets_or_none_contrary_rows": "repaired interim",
	"inverse_lookup_disagrees_forward": "repaired interim",
	"drift_undetected": "repaired interim",
	"repair_beyond_rowed_sides_or_ungranted_actor": "repaired interim",
}
## One census row interim: surface x correspondence form,
## full 70.57 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"mapped_subject_pair":
				behaviour = "which source-side subject maps to which target-side subject and in which direction, report or announcement entry to the event, subject and location it describes, and category or filter back to the entries it contains, is printed interim citing identity (rounds 37/58) and custody (round 61), unmapped, orphaned and no-mapping rows still printing distinct from mapped or partially-mapped, boundary rows for a dead subject, a location on another z-level, duplicate entries for one event and an empty category beside a populated one each their own outcome"
			"mapping_kind":
				behaviour = "one-to-one, one-to-many, many-to-one, many-to-many or partial kind is printed interim citing aggregation (round 46) and capacity (round 56), mapped distinct from partially-mapped, unmapped from no-mapping, colliding from ambiguous, drifted from desynced, reconciled from orphaned, a source never mapped to two targets at once or to none contrary to rows"
			"mapping_key":
				behaviour = "the key joining the sides, id, name, position, index or designation, is printed interim citing representation (round 59) and provenance (round 48), reports being snapshots so which fields freeze at generation and which track the live subject is stated, a frozen name never silently masquerading as a live inverse lookup"
			"totality_coverage":
				behaviour = "whether coverage is total or some sources or targets legitimately stay unmapped is printed interim citing absence (round 43), partial never presented as total, orphaned, unmapped or no-mapping never presented as still mapped"
			"collision_ambiguity":
				behaviour = "collision and ambiguity detection, ordering and resolution are printed interim citing precedence (round 35) and selection (round 50), colliding or ambiguous never presented as resolved, one event generating entries in two categories never disagreeing about its subject contrary to rows"
			"inverse_lookup":
				behaviour = "whether inverse lookup is defined and agrees with the forward mapping is printed interim citing reversibility (round 57), inverse lookup never disagreeing with the forward mapping contrary to rows"
			"drift_desync":
				behaviour = "how drift arises when the subject moves, dies or is renamed after the entry is written, the location is dug out or built over, or categories are recomputed under a new rule, and every rename, move, split, merge, destroy or regenerate trigger, are printed interim citing lifecycle and dependency (round 60), drift never undetected contrary to rows, zooming from a report never landing on a different subject or tile than the event it describes with no sign the mapping went stale"
			"reconciliation_repair":
				behaviour = "detection, reconciliation and repair, the repairer and the scope are printed interim citing authority (round 52) and obligation, repair never beyond the rowed sides or by an ungranted actor, drifted or desynced never presented as reconciled, an entry orphaned from any event never still presented as current"
			"mapping_recording":
				behaviour = "mapping recording is printed interim citing provenance, whether each map, remap, collision, drift or repair event is recorded, where, and whether it survives save, load and side destruction stated, no-mapping never carrying a pair, kind, key, coverage, collision, inverse, drift or repair ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "mapped_subject_pair": "mapped subject pair interim (source side and target side), no pair stated in words where that is the ruling, unmapped/orphaned/no-mapping distinct from mapped or partially-mapped", "mapping_kind": "mapping kind interim (one-to-one/one-to-many/many-to-one/many-to-many/partial), no kind stated in words where that is the ruling, mapped distinct from partially-mapped, colliding from ambiguous, drifted from desynced, reconciled from orphaned", "mapping_key": "mapping key interim (id/name/position/index/designation), no key stated in words where that is the ruling, frozen fields distinct from live-tracking fields", "totality_coverage": "totality/coverage interim, no coverage stated in words where that is the ruling, partial never presented as total", "collision_ambiguity": "collision/ambiguity interim, no collision stated in words where that is the ruling, colliding or ambiguous never presented as resolved", "inverse_lookup": "inverse lookup interim, no inverse stated in words where that is the ruling, inverse never disagreeing with forward contrary to rows", "drift_desync": "drift/desync interim, no drift stated in words where that is the ruling, drifted or desynced never presented as reconciled", "reconciliation_repair": "reconciliation/repair interim, no repair stated in words where that is the ruling, repair never beyond rowed sides or by an ungranted actor", "mapping_recording": "mapping recording interim, no record stated in words where that is the ruling, no-mapping never carrying a pair, kind, key, coverage, collision, inverse, drift or repair ruling", "persistence": "persistence across save, load, transform and transfer interim, pair, kind, key, coverage, collision, inverse, drift, repair and record preserved or recomputation point printed, map, remap, unmap and reconcile rowed change events with named actors and triggers, rename, move, split, merge or destroy of either side rowed", "unknown_correspondence": "unknown and unmapped correspondence interim, unknown represented unknown, never shown as mapped, total or resolved, unrowed correspondence gets no invented pair, key or repair ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Correspondence assessment interim: zoom landing on the
## wrong subject or tile stale unmarked, one event in two
## categories disagreeing on subject, orphaned entry
## presented current, source mapped to two targets or none
## contrary to rows, inverse lookup disagreeing with
## forward, drift undetected, repair beyond rowed sides or
## by an ungranted actor flagged.
static func assess(zoom_lands_wrong_subject_or_tile_stale_unmarked: bool, one_event_two_categories_disagree_subject: bool, orphaned_entry_presented_current: bool, source_two_targets_or_none_contrary_rows: bool, inverse_lookup_disagrees_forward: bool, drift_undetected: bool, repair_beyond_rowed_sides_or_ungranted_actor: bool) -> Dictionary:
	var flags: Array = []
	if zoom_lands_wrong_subject_or_tile_stale_unmarked:
		flags.append("zooming from a report landing on a different subject or tile than the event it describes, mapping stale unmarked")
	if one_event_two_categories_disagree_subject:
		flags.append("one event generating entries in two categories that disagree about its subject")
	if orphaned_entry_presented_current:
		flags.append("entry orphaned from any event still presented as current")
	if source_two_targets_or_none_contrary_rows:
		flags.append("source mapped to two targets at once, or to none where a mapping is rowed, contrary to rows")
	if inverse_lookup_disagrees_forward:
		flags.append("inverse lookup disagreeing with the forward mapping")
	if drift_undetected:
		flags.append("drift undetected contrary to rows")
	if repair_beyond_rowed_sides_or_ungranted_actor:
		flags.append("repair beyond the rowed sides or by an ungranted actor")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
