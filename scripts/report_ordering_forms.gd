class_name ReportOrderingForms
extends RefCounted
## Prompt 13.56 sole owner: report ordering forms.
## Host Prompt 13.55 cited, restated none; cites
## partitioning 72 and selection 50 (segments,
## ranking), synchronisation 68 and dependency 60
## (coordination, prerequisites), granularity 63 and
## measurement 36 (key resolution, comparison basis),
## failure 47 and absence 43 (tie/reorder handling),
## provenance 48 (recording), 70.68 ordering
## template, registers 140.53/444.50 by label;
## none restated. No live consumers rewired, no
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
## Zero ordering/tie-break/tiebreak/insertion/reorder/
## ascending/descending tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three); the only sort binds
## are interface :1484 A_LOG_SORT KEY:o, an adventure
## log sort, and :2070 ASSIGNTRADE_SORT, neither a
## report ordering rule.
## No ordered subject, ordering key, order kind,
## comparison rule, tie-break rule, insertion position
## rule, reordering trigger or order recording rule is
## evidenced for reports, and no classic report
## ordering behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-73-01-F19-13-56-ordering,
## VERIFY-153-01-F18-13-56-ordering, template 70.68.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-153-01-F18-13-56-ordering"
const SPEC_VERIFY := "VERIFY-73-01-F19-13-56-ordering"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "ordered_subject_evidenced": false, "ordering_key_evidenced": false, "order_kind_evidenced": false, "comparison_rule_evidenced": false, "tie_break_rule_evidenced": false, "insertion_position_rule_evidenced": false, "reordering_trigger_evidenced": false, "order_recording_evidenced": false}
const SURFACES := ["announcement_and_combat_report_lines", "alert_and_cancellation_entries", "report_category_lists", "timestamped_event_rows", "exported_report_sequences"]
const FORMS := ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_combat_report_lines": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"alert_and_cancellation_entries": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "order_recording"],
	"report_category_lists": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"timestamped_event_rows": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "order_recording"],
	"exported_report_sequences": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
}
const HAZARDS := {
	"same_tick_tied_presented_unordered": "repaired interim",
	"alert_inserted_either_end_burying_promoting_neighbours": "repaired interim",
	"order_unrowed_key_or_tie_without_rule": "repaired interim",
	"descending_invented_contrary_to_rows": "repaired interim",
	"reordered_presented_stable": "repaired interim",
	"no_order_collapsed_unordered": "repaired interim",
}
## One census row interim: surface x ordering
## form, full 70.68 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"ordered_subject":
				behaviour = "the ordered subject, a report line, an alert entry, a category list, an event row, an exported sequence or no ordered subject at all exactly as rowed and never assumed, is printed interim citing partitioning (round 72) and selection (round 50), unordered distinct from ordered, ordered from ascending, ascending from descending, descending from tied, tied from reordered, reordered from stable, stable from unstable, unstable from no-order, tied from unordered, absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position stated in words never left blank, a surface with no order printing its no-order row explicitly, same-tick report lines tied on their ordering key never presented as unordered so their displayed sequence depends on arrival accident"
			"ordering_key":
				behaviour = "the ordering key, a timestamp, a report category, a sequence number, an event position, an insertion sequence or no ordering key at all as rowed, is printed interim citing granularity (round 63) and measurement (round 36), no order declared by an unrowed key"
			"order_kind":
				behaviour = "the order kind, total, partial, stable, unstable or none as rowed and never a blended or unnamed kind, is printed interim citing synchronisation (round 68) and dependency (round 60), ascending or descending order only where rowed and descending never invented contrary to rows"
			"comparison_rule":
				behaviour = "the comparison rule deciding an element's neighbours before it takes its place in the sequence is printed interim citing granularity (round 63) and measurement (round 36), and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden stated"
			"tie_break_rule":
				behaviour = "the tie-break rule and the point past which a further element counts as tied rather than merely unordered are printed interim citing failure (round 47) and absence (round 43), ordering only on the rowed rule, never by arrival accident or an unrowed tiebreak, tied kept strictly apart from unordered"
			"insertion_position_rule":
				behaviour = "the insertion position rule, what is kept, what is discarded and whether the element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, is printed interim citing failure (round 47) and absence (round 43), an alert entry never inserted at either end contrary to its rowed insertion position silently burying or promoting established neighbours"
			"reordering_trigger":
				behaviour = "the reordering trigger, what is kept and what is discarded, is printed interim with no invented classic trigger, reordered kept strictly apart from stable and never presented as stable"
			"order_recording":
				behaviour = "order recording is printed interim citing provenance (round 48), whether each order, insert, tie and reorder event is recorded, where, and whether it survives save, load and destruction stated, no-order never carrying an ordered subject, ordering key, comparison rule, tie-break rule or insertion position"
	return {"ok": true, "classic": false, "reachable": reachable, "ordered_subject": "ordered subject interim (report line/alert entry/category list/event row/exported sequence/no ordered subject as rowed), no ordered subject stated in words where that is the ruling, unordered distinct from ordered, tied from unordered, unstable from no-order", "ordering_key": "ordering key interim (timestamp/report category/sequence number/event position/insertion sequence/no ordering key as rowed), no ordering key stated in words where that is the ruling, order never declared by an unrowed key", "order_kind": "order kind interim (total/partial/stable/unstable/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, descending never invented contrary to rows", "comparison_rule": "comparison rule interim, no comparison rule stated in words where that is the ruling, shown or hidden stated", "tie_break_rule": "tie-break rule interim, no tie-break rule stated in words where that is the ruling, tie never broken without its rowed rule, tied distinct from unordered", "insertion_position_rule": "insertion position rule interim, element held/returned/moved before or after neighbours/restored/released/left unordered as rowed, alert never inserted at either end contrary to its rowed position", "reordering_trigger": "reordering trigger interim, no invented classic trigger, reordered distinct from stable", "order_recording": "order recording interim, no record stated in words where that is the ruling, no-order never carrying an ordered subject, ordering key, comparison rule, tie-break rule or insertion position", "persistence": "persistence across save, load, transform and transfer interim, ordered subject, ordering key, order kind, comparison rule, tie-break rule, insertion position and reordering state preserved or recomputation point printed, order/insert/tie/reorder rowed transitions, a reload neither presenting same-tick tied lines as unordered nor inserting an alert at either end contrary to its rowed position, a contradicted row reopens its Check", "unknown_ordering": "unknown ordering interim, unknown represented unknown, never shown as unordered, ordered, ascending, descending, tied, reordered, stable, unstable or no-order, unrowed ordering gets no invented ordering key, comparison rule or tie-break ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Ordering assessment interim: same-tick tied
## lines presented unordered, alert inserted at
## either end burying or promoting neighbours,
## order by unrowed key or tie without rule,
## descending invented, reordered as stable,
## no-order collapsed into unordered flagged.
static func assess(same_tick_tied_presented_unordered: bool, alert_inserted_either_end_burying_promoting_neighbours: bool, order_unrowed_key_or_tie_without_rule: bool, descending_invented_contrary_to_rows: bool, reordered_presented_stable: bool, no_order_collapsed_unordered: bool) -> Dictionary:
	var flags: Array = []
	if same_tick_tied_presented_unordered:
		flags.append("same-tick report lines tied on their ordering key presented as unordered, so their displayed sequence depends on arrival accident rather than a rowed tie-break")
	if alert_inserted_either_end_burying_promoting_neighbours:
		flags.append("an alert entry inserted at either end contrary to its rowed insertion position, silently burying or promoting established neighbours in the report list")
	if order_unrowed_key_or_tie_without_rule:
		flags.append("an order declared by an unrowed key, or a tie broken without its rowed rule")
	if descending_invented_contrary_to_rows:
		flags.append("descending invented contrary to rows")
	if reordered_presented_stable:
		flags.append("reordered presented as stable")
	if no_order_collapsed_unordered:
		flags.append("no-order collapsed into unordered")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
