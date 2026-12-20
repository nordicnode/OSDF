class_name ReportPartitioningForms
extends RefCounted
## Prompt 13.55 sole owner: report partitioning forms.
## Host Prompt 13.54 cited, restated none; cites
## aggregation 71 and allocation 70 (combination,
## shares), boundary 45 and topology 51 (edges,
## adjacency), granularity 63 and capacity 56
## (segment resolution, bounds), failure 47 and
## absence 43 (remainder/merge handling),
## provenance 48 (recording), 70.67 partitioning
## template, registers 140.52/444.49 by label;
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
## Zero partition/segment/remainder/disjoint/
## overlapping/nested tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three).
## No partitioned subject, partition set, partition
## kind, boundary rule, segment assignment rule,
## remainder segment handling, merge rule, split
## trigger or partition recording rule is evidenced
## for reports, and no classic report partitioning
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-72-01-F19-13-55-partitioning,
## VERIFY-152-01-F18-13-55-partitioning, template 70.67.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-152-01-F18-13-55-partitioning"
const SPEC_VERIFY := "VERIFY-72-01-F19-13-55-partitioning"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "partitioned_subject_evidenced": false, "partition_set_evidenced": false, "partition_kind_evidenced": false, "boundary_rule_evidenced": false, "segment_assignment_rule_evidenced": false, "remainder_segment_handling_evidenced": false, "merge_rule_evidenced": false, "split_trigger_evidenced": false, "partition_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_categories", "combat_sparring_hunting_report_segments", "unread_and_read_segments", "report_pages"]
const FORMS := ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"announcement_categories": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "split_trigger", "partition_recording"],
	"combat_sparring_hunting_report_segments": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"unread_and_read_segments": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "partition_recording"],
	"report_pages": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
}
const HAZARDS := {
	"report_filed_two_categories_disjoint_phantom_unread": "repaired interim",
	"reports_past_last_full_page_discarded_remainder": "repaired interim",
	"partition_unrowed_boundary_or_assignment_without_set": "repaired interim",
	"overlapping_invented_contrary_to_rows": "repaired interim",
	"remainder_presented_unpartitioned_or_merged_split": "repaired interim",
	"no_partition_collapsed_unpartitioned": "repaired interim",
}
## One census row interim: surface x partitioning
## form, full 70.67 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"partitioned_subject":
				behaviour = "the partitioned subject, a report, a category, a report page, an unread segment, a category list or no partitioned subject at all exactly as rowed and never assumed, is printed interim citing aggregation (round 71) and allocation (round 70), unpartitioned distinct from partitioned, partitioned from disjoint, disjoint from overlapping, overlapping from nested, nested from remainder, remainder from merged, merged from split, split from no-partition, remainder from unpartitioned, absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment stated in words never left blank, a surface with no partition printing its no-partition row explicitly, one report never filed under two categories where the rowed kind was disjoint"
			"partition_set":
				behaviour = "the partition set, reports, categories, pages, report entries or no partition set at all as rowed, is printed interim, no segment assigned without its rowed partition set and no partition declared by an unrowed boundary rule"
			"partition_kind":
				behaviour = "the partition kind, disjoint, overlapping, nested, flat or none as rowed and never a blended or unnamed kind, is printed interim citing boundary (round 45) and topology (round 51), overlapping or nesting only where rowed and overlapping never invented contrary to rows"
			"boundary_rule":
				behaviour = "the boundary rule deciding where one segment ends and the next begins is printed interim citing boundary (round 45) and topology (round 51), and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden stated"
			"segment_assignment_rule":
				behaviour = "the segment assignment rule placing each element before it counts toward a segment is printed interim citing granularity (round 63) and capacity (round 56), partitioning only on the rowed rule, never by arrival accident or an unrowed tiebreak"
			"remainder_segment_handling":
				behaviour = "remainder segment handling, whether the remainder is held, returned, merged back, released or left unpartitioned, is printed interim citing failure (round 47) and absence (round 43), remainder kept strictly apart from unpartitioned, reports past the last full page never discarded as a remainder so the newest partial page reads as unpartitioned"
			"merge_rule":
				behaviour = "the merge rule, its trigger, what is kept, what is discarded and the point past which a further element counts as remainder rather than merely merged, is printed interim citing failure (round 47) and absence (round 43), merged kept strictly apart from split and never presented as split"
			"split_trigger":
				behaviour = "the split trigger, what is kept, what is discarded and whether the split segment is held, returned, merged back, released or left unpartitioned, is printed interim with no invented classic trigger, split kept strictly apart from merged and from no-partition"
			"partition_recording":
				behaviour = "partition recording is printed interim citing provenance (round 48), whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save, load and destruction stated, no-partition never carrying a partitioned subject, partition set, boundary rule, segment assignment rule or remainder segment"
	return {"ok": true, "classic": false, "reachable": reachable, "partitioned_subject": "partitioned subject interim (report/category/report page/unread segment/category list/no partitioned subject as rowed), no partitioned subject stated in words where that is the ruling, unpartitioned distinct from partitioned, remainder from unpartitioned, split from no-partition", "partition_set": "partition set interim (reports/categories/pages/report entries/no partition set as rowed), no partition set stated in words where that is the ruling, segment never assigned without its rowed partition set", "partition_kind": "partition kind interim (disjoint/overlapping/nested/flat/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, overlapping never invented contrary to rows", "boundary_rule": "boundary rule interim, no boundary rule stated in words where that is the ruling, shown or hidden stated, partition never declared by an unrowed boundary rule", "segment_assignment_rule": "segment assignment rule interim, no segment assignment rule stated in words where that is the ruling, element never placed by arrival accident or an unrowed tiebreak", "remainder_segment_handling": "remainder segment handling interim, remainder held/returned/merged back/released/left unpartitioned as rowed, remainder distinct from unpartitioned", "merge_rule": "merge rule interim, trigger, kept and discarded stated, merged distinct from split", "split_trigger": "split trigger interim, no invented classic trigger, split distinct from merged and from no-partition", "partition_recording": "partition recording interim, no record stated in words where that is the ruling, no-partition never carrying a partitioned subject, partition set, boundary rule, segment assignment rule or remainder segment", "persistence": "persistence across save, load, transform and transfer interim, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder, merge and split state preserved or recomputation point printed, partition/assign/remainder/merge/split rowed transitions, a reload neither filing one report under two disjoint categories leaving a phantom unread copy nor discarding reports past the last full page as a remainder, a contradicted row reopens its Check", "unknown_partitioning": "unknown partitioning interim, unknown represented unknown, never shown as unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition, unrowed partitioning gets no invented boundary rule, segment assignment rule or remainder ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Partitioning assessment interim: report filed
## under two disjoint categories, remainder past
## last full page discarded, partition by unrowed
## boundary or assignment without set, invented
## overlapping, remainder as unpartitioned or
## merged as split, no-partition collapsed into
## unpartitioned flagged.
static func assess(report_filed_two_categories_disjoint_phantom_unread: bool, reports_past_last_full_page_discarded_remainder: bool, partition_unrowed_boundary_or_assignment_without_set: bool, overlapping_invented_contrary_to_rows: bool, remainder_presented_unpartitioned_or_merged_split: bool, no_partition_collapsed_unpartitioned: bool) -> Dictionary:
	var flags: Array = []
	if report_filed_two_categories_disjoint_phantom_unread:
		flags.append("one report filed under two categories where the rowed kind was disjoint, so clearing one segment leaves a phantom unread copy")
	if reports_past_last_full_page_discarded_remainder:
		flags.append("reports past the last full page discarded as a remainder, so the newest partial page reads as unpartitioned rather than a remainder segment")
	if partition_unrowed_boundary_or_assignment_without_set:
		flags.append("a partition declared by an unrowed boundary rule, or a segment assigned without its rowed partition set")
	if overlapping_invented_contrary_to_rows:
		flags.append("overlapping invented contrary to rows")
	if remainder_presented_unpartitioned_or_merged_split:
		flags.append("remainder presented as unpartitioned, or merged as split")
	if no_partition_collapsed_unpartitioned:
		flags.append("no-partition collapsed into unpartitioned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
