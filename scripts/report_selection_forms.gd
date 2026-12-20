class_name ReportSelectionForms
extends RefCounted
## Prompt 13.33 sole owner: report selection forms.
## Host Prompt 13.32 cited, restated none; cites 13.10
## retention flood, 13.19 group counts, 13.23 metadata
## ceiling, 70.45 selection template, registers
## 140.30/444.27 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only, exact count shown). Zero pool/eligib/
## rank/tie-break/exclusion/deferred/reserved/sticky/churn
## tokens in genuine announcements, interface and d_init
## text (grep verified, 0 hits in all three); select hits
## are keybinds only, candidate is NOBLELIST_VIEW_CANDIDATE,
## claimed is MOOD_BUILDING_CLAIMED. No candidate pool,
## eligibility filter, ranking, tie-breaking, exclusion
## kind or selection persistence rule is evidenced for
## reports. Interim rows candidate/project-chosen/
## non-classic, PARTIAL naming
## VERIFY-50.19-13-33-selection,
## VERIFY-130-01-F18-13-33-selection, template 70.45.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-130-01-F18-13-33-selection"
const SPEC_VERIFY := "VERIFY-50.19-13-33-selection"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "candidate_pool_evidenced": false, "eligibility_filters_evidenced": false, "ranking_criteria_evidenced": false, "tie_breaking_evidenced": false, "exclusion_kinds_evidenced": false, "selection_persistence_evidenced": false, "empty_pool_outcome_evidenced": false}
const SURFACES := ["combat_reports", "announcements", "report_coalescing", "report_browsing"]
const FORMS := ["pool_definition", "eligibility_filters", "ranking_criteria", "tie_breaking", "exclusion_kind", "persistence_reselection"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"combat_reports": ["pool_definition", "eligibility_filters", "ranking_criteria", "tie_breaking", "persistence_reselection"],
	"announcements": ["pool_definition", "eligibility_filters", "ranking_criteria", "tie_breaking", "persistence_reselection"],
	"report_coalescing": ["pool_definition", "eligibility_filters", "ranking_criteria", "tie_breaking", "exclusion_kind", "persistence_reselection"],
	"report_browsing": ["pool_definition", "eligibility_filters", "ranking_criteria", "tie_breaking", "exclusion_kind", "persistence_reselection"],
}
const HAZARDS := {
	"filtered_coalesced_event_displayed_or_lost": "repaired interim",
	"capped_display_ranking_insertion_accident": "repaired interim",
	"same_tick_ties_order_arbitrary": "repaired interim",
	"selected_report_persists_after_removal": "repaired interim",
	"ineligible_excluded_candidate_selected": "repaired interim",
	"empty_pool_invented_summary": "repaired interim",
}
## One census row interim: surface x selection form,
## full 70.45 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"pool_definition":
				behaviour = "the candidate pool is printed interim with snapshot-versus-live timing and pool entry and exit, which events enter the report or announcement pool stated per surface, no candidate selected from outside the rowed pool"
			"eligibility_filters":
				behaviour = "hard and soft eligibility filters apply interim in printed order, category, severity, repetition and distance facts each may consult named, hard exclusion distinct from soft deprioritisation, ineligible-top-ranked never presented eligible"
			"ranking_criteria":
				behaviour = "display under a cap ranks interim by printed criteria, direction, combination and weights with total-order status stated, never by insertion accident, tied distinct from clear-winner"
			"tie_breaking":
				behaviour = "same-tick exact ties order interim by a printed deterministic tie-break, any random draw named with its stream, never arbitrary or insertion-order accident"
			"exclusion_kind":
				behaviour = "repeated entries claimed by a coalesced entry, deferred, reserved for expansion or permanently excluded interim each with printed release conditions when the coalesced entry is opened, excluded or reserved never presented available, no event silently vanishes or duplicates"
			"persistence_reselection":
				behaviour = "a selected report or filter is sticky or re-selected interim exactly as rowed across browsing, new arrivals, save, load and mode transfer, invalidation triggers and churn bounds printed, selection never persists past its entry being removed"
	return {"ok": true, "classic": false, "reachable": reachable, "selection_site_chooser": surface + " selection site and chooser interim, event, report entry, announcement, category, severity, tick, coalesced set, display cap, filter and browsing markers", "candidate_pool": "candidate-pool definition with snapshot-versus-live timing and pool-entry/exit interim, no pool stated in words where that is the ruling, empty-pool distinct from single", "eligibility_filters": "eligibility filters hard/soft in application order with facts each may consult interim, no filter stated in words where that is the ruling, ineligible-top-ranked distinct from eligible", "ranking_criteria": "ranking criteria, direction, combination, weights and total-order status interim, no ranking stated in words where that is the ruling, tied distinct from clear-winner", "tie_breaking": "tie-breaking including any random draw interim, no tie-break stated in words where that is the ruling, deterministic order never insertion accident", "exclusion_kinds": "exclusion kinds deferred/reserved/claimed/permanent with release interim, no exclusion kind stated in words where that is the ruling, excluded/reserved distinct from available", "empty_pool_outcome": "empty-pool and no-eligible outcome interim stated in words, every event filtered or coalesced away never an invented summary, empty-pool distinct from single", "persistence_invalidation": "persistence, invalidation triggers and re-selection/churn bounds across save/load/retire/transform/transfer/mode-transfer interim, sticky distinct from re-selection, no persistence rule stated in words where that is the ruling", "unknown_representation": "unknown and unrankable representation interim, unknown-category entries stay unrankable rather than silently dropped or promoted, unknown never shown ranked", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Selection assessment interim: filtered event shown or
## lost, insertion-accident ranking, arbitrary ties,
## stale selection, ineligible selected, invented
## empty-pool summary flagged.
static func assess(filtered_displayed_or_lost: bool, insertion_accident: bool, ties_arbitrary: bool, stale_selection: bool, ineligible_selected: bool, empty_pool_invented: bool) -> Dictionary:
	var flags: Array = []
	if filtered_displayed_or_lost:
		flags.append("filtered-out or coalesced-away event silently displayed or lost")
	if insertion_accident:
		flags.append("capped display ranking by insertion accident")
	if ties_arbitrary:
		flags.append("same-tick ties ordering arbitrarily")
	if stale_selection:
		flags.append("selected report persisting after its entry was removed")
	if ineligible_selected:
		flags.append("ineligible or excluded candidate selected")
	if empty_pool_invented:
		flags.append("empty-pool outcome invented as a summary")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
