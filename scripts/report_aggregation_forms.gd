class_name ReportAggregationForms
extends RefCounted
## Prompt 13.29 sole owner: report aggregation forms.
## Host Prompt 13.28 cited, restated none; cites 13.10
## retention, 13.14 unique protection, 13.15 speaker
## counts, 13.19 group counts, 70.41 aggregation template,
## registers 140.26/444.23 by label; none restated. No
## live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only, multiplicity shown as exact count). Zero
## aggregat/rollup/categor/coalesc/multiplicit tokens in
## genuine announcements/interface/d_init text (grep
## verified). No report category total, category rollup,
## per-actor/per-event total, average, weighted rollup,
## emergent total or shared-member attribution rule is
## evidenced for reports.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-46.19-13-29-aggregation,
## VERIFY-126-01-F18-13-29-aggregation, template 70.41.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-126-01-F18-13-29-aggregation"
const SPEC_VERIFY := "VERIFY-46.19-13-29-aggregation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "report_category_total_evidenced": false, "category_rollup_evidenced": false, "per_actor_total_evidenced": false, "average_or_weighted_evidenced": false, "emergent_total_evidenced": false, "shared_member_rule_evidenced": false}
const SURFACES := ["coalesced_report_counts", "category_totals", "announcement_rollups", "per_actor_vs_per_event_counts"]
const FORMS := ["whole_part_relation", "sum", "average", "weighted_rollup", "maximum_minimum", "count", "emergent_total", "shared_member_attribution"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"coalesced_report_counts": ["whole_part_relation", "sum", "count", "shared_member_attribution"],
	"category_totals": ["whole_part_relation", "sum", "count", "shared_member_attribution"],
	"announcement_rollups": ["whole_part_relation", "sum", "count", "shared_member_attribution"],
	"per_actor_vs_per_event_counts": ["whole_part_relation", "sum", "average", "count", "shared_member_attribution"],
}
## Member in one whole, shared across two, in no whole:
## three distinct rows interim, never merged.
const MEMBERSHIP := {
	"in_one_whole": "counted once in that whole interim, attribution to the owning whole stated",
	"shared_across_two_wholes": "counted in each whole interim with stated overlap, deduplicated in any grand total, never silently double-counted while claiming to sum to the whole",
	"in_no_whole": "counted in no category total interim, still a listed report, never dropped from the whole list",
}
const HAZARDS := {
	"coalesced_reports_lose_multiplicity": "repaired interim",
	"category_totals_double_count_claiming_whole": "repaired interim",
	"per_actor_counts_presented_as_per_event": "repaired interim",
	"displayed_totals_drift_from_retained_members": "repaired interim",
	"emergent_total_collapses_with_sum": "repaired interim",
	"decomposition_loss_unrowed": "repaired interim",
}
## One census row interim: surface x aggregation form, full
## 70.41 tuple fields cited. Impossible print impossible.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"whole_part_relation":
				behaviour = "whole is its member reports interim, member set and exclusions stated, retained total distinguished from historical total once members expire or are dismissed"
			"sum":
				behaviour = "total is the exact sum of member multiplicities interim, category totals sum to the whole only after shared events are deduplicated, overlap stated where not"
			"average":
				behaviour = "per-actor average is events divided by actors interim, distinct from sum and from per-event count, denominator printed, never substituted for either"
			"count":
				behaviour = "displayed count equals member reports interim, coalesced row contributes one displayed entry and its full multiplicity, both stated, never one silently for the other"
			"shared_member_attribution":
				behaviour = "multi-category event attributed to each category interim with stated overlap, one owning category named for the grand total, split-by-rule refused unrowed"
	return {"ok": true, "classic": false, "reachable": reachable, "whole_member_classes": surface + " whole, member reports/events/actors/categories interim", "aggregation_form": form + " interim, sum/average/weighted/count/emergent distinct", "behaviour": behaviour, "member_set_exclusions": "retained entitled members interim, expired/dismissed excluded from retained total, kept in historical total stated", "shared_member_double_counting": "shared member counted per whole with stated overlap interim, deduplicated in grand total, attribution distinct from double-counting or dropping", "part_whole_attribution": "entry adds multiplicity interim, exit removes it, transfer moves attribution whole, never both wholes at once in grand total", "emergent_vs_summed": "no emergent divergence interim stated in words, emergent total never collapsed with sum of parts", "decomposition_recomposition": "decomposition preserves count, actor and ordering interim or names each loss, recomposition restores displayed figures or reports fidelity lost", "display_vs_member_truth": "aggregate display equals member truth interim, no display rounding stated in words, unrowed totals show no invented figure", "persistence": "coalescing groups, category attribution and rollups survive save/load/retire/mode-transfer interim as-of saved moment, dismissed or expired never recounted", "label": LABEL, "verify": VERIFY}
## Aggregation assessment interim: multiplicity loss, double
## counting claiming whole, per-actor as per-event, display
## drift, emergent/sum collapse, unrowed loss flagged.
static func assess(loses_multiplicity: bool, double_counts: bool, actor_as_event: bool, display_drifts: bool, emergent_collapse: bool, loss_unrowed: bool) -> Dictionary:
	var flags: Array = []
	if loses_multiplicity:
		flags.append("coalesced reports losing multiplicity")
	if double_counts:
		flags.append("category totals double-counting while claiming to sum to the whole")
	if actor_as_event:
		flags.append("per-actor counts presented as per-event counts")
	if display_drifts:
		flags.append("displayed totals drifting from retained members")
	if emergent_collapse:
		flags.append("emergent total collapsing with sum of parts")
	if loss_unrowed:
		flags.append("decomposition loss unrowed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "membership_rows": MEMBERSHIP.size(), "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
