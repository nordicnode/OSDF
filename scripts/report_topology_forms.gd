class_name ReportTopologyForms
extends RefCounted
## Prompt 13.34 sole owner: report topology forms.
## Host Prompt 13.33 cited, restated none; cites 13.16
## expiry cleanup, 13.22 subject identity, 13.26 absence
## forms, 70.46 topology template, registers
## 140.31/444.28 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only, exact count shown). Zero topology/
## component/adjacency/reachability/enclosure/barrier/
## portal/orphan/citation/graph/disconnected/connected
## tokens in genuine announcements, interface and d_init
## text (grep verified, 0 hits in all three). No report-
## entry graph, citation reachability, enclosure test,
## barrier/portal state, split/merge event or orphaned-
## entry handling is evidenced for reports. Interim rows
## candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-51.19-13-34-topology,
## VERIFY-131-01-F18-13-34-topology, template 70.46.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-131-01-F18-13-34-topology"
const SPEC_VERIFY := "VERIFY-51.19-13-34-topology"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "component_graph_evidenced": false, "adjacency_edges_evidenced": false, "citation_reachability_evidenced": false, "enclosure_test_evidenced": false, "barrier_portal_states_evidenced": false, "split_merge_events_evidenced": false, "orphaned_entry_handling_evidenced": false}
const SURFACES := ["announcements", "combat_reports", "job_cancellation_reports", "report_display_zoom"]
const FORMS := ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "barrier_portal_states", "split_merge_events", "disconnected_handling"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcements": ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "split_merge_events", "disconnected_handling"],
	"combat_reports": ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "barrier_portal_states", "split_merge_events", "disconnected_handling"],
	"job_cancellation_reports": ["component_definition", "adjacency_edges", "reachability_predicate", "split_merge_events", "disconnected_handling"],
	"report_display_zoom": ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "barrier_portal_states", "split_merge_events", "disconnected_handling"],
}
const HAZARDS := {
	"zoom_to_deleted_or_disconnected_as_connected": "repaired interim",
	"orphaned_entry_under_wrong_announcement": "repaired interim",
	"citation_reachability_assumed_transitive": "repaired interim",
	"rotated_away_parent_silently_reattached": "repaired interim",
	"unknown_cited_thing_silently_zoomable": "repaired interim",
	"disconnected_shown_as_connected": "repaired interim",
}
## One census row interim: surface x topology form,
## full 70.46 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"component_definition":
				behaviour = "the component definition and membership test linking announcement, entries and cited creatures and places is printed interim, connected distinct from disconnected and isolated-singleton distinct from connected, no entry counted in a component it was never rowed into"
			"adjacency_edges":
				behaviour = "which adjacency edges a citation creates, and whether they are directed, symmetric or transitive, is printed interim per surface, citation reachability never assumed transitive without a row"
			"reachability_predicate":
				behaviour = "the reachability predicate from a report to each combatant, worker, input and place it cites is printed interim per mover, medium and actor, a citation into a disconnected component displays as disconnected, never as connected"
			"enclosure_test":
				behaviour = "the enclosure, interior and exterior test display may show is printed interim, enclosed-no-portal distinct from portal-open, zoom-to follows a target into an enclosed component only as rowed"
			"barrier_portal_states":
				behaviour = "barrier, bridge and portal kinds and states the reachability predicate may cross are printed interim, barrier-closed distinct from portal-open, a closed barrier never silently crossed by citation or zoom"
			"split_merge_events":
				behaviour = "rotation, deletion, movement and transfer split or merge report components only as rowed interim, triggers, observers and invalidation named, split-event distinct from merge-event, a rotated-away parent never silently reattached"
			"disconnected_handling":
				behaviour = "an orphaned entry whose parent announcement rotated away, and an entry whose cited node was deleted or transferred, renders interim exactly as rowed, never under the wrong announcement, never zooming to a deleted or disconnected target as if connected, unknown cited thing represented unknown and never silently zoomable"
	return {"ok": true, "classic": false, "reachable": reachable, "component_definition": "component definition with membership test interim, node kinds announcement, report, entry, cited creature, cited place, parent announcement and zoom target, no component stated in words where that is the ruling, connected distinct from disconnected, isolated-singleton distinct from connected", "adjacency_edges": "adjacency edges directed, symmetric or transitive interim, no adjacency edge stated in words where that is the ruling, transitivity never assumed", "reachability_predicate": "reachability predicate per mover, medium and actor interim, no reachability predicate stated in words where that is the ruling, unknown never shown reachable", "enclosure_test": "enclosure, interior and exterior test interim, no enclosure test stated in words where that is the ruling, enclosed-no-portal distinct from portal-open", "barrier_portal_states": "barrier, bridge and portal kinds and states interim, no barrier or portal state stated in words where that is the ruling, barrier-closed distinct from portal-open", "split_merge_events": "split and merge events with triggers, observers and invalidation interim, no split or merge event stated in words where that is the ruling, split-event distinct from merge-event", "disconnected_handling": "disconnected-state and orphaned-entry handling interim, no disconnected-state handling stated in words where that is the ruling, disconnected never presented connected", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, report graph and citation reachability preserved or rebuild point printed, who computes the component and when, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped cited-thing representation interim, unknown represented unknown, never silently zoomable or shown reachable", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Topology assessment interim: zoom to deleted or
## disconnected as connected, orphan under wrong
## announcement, assumed transitivity, silent reattach,
## unknown zoomable, disconnected shown connected flagged.
static func assess(zoom_disconnected: bool, orphan_wrong_parent: bool, transitive_assumed: bool, parent_reattached: bool, unknown_zoomable: bool, disconnected_as_connected: bool) -> Dictionary:
	var flags: Array = []
	if zoom_disconnected:
		flags.append("report zooming to a deleted or disconnected target as if connected")
	if orphan_wrong_parent:
		flags.append("orphaned entry presented under the wrong announcement")
	if transitive_assumed:
		flags.append("citation reachability assumed transitive without a row")
	if parent_reattached:
		flags.append("rotated-away parent silently reattached")
	if unknown_zoomable:
		flags.append("unknown cited thing silently zoomable")
	if disconnected_as_connected:
		flags.append("disconnected entry presented as connected")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
