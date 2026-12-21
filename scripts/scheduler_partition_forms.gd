class_name SchedulerPartitionForms
extends RefCounted
## Prompt 14.78 sole owner: interim
## scheduler partitioning forms,
## partitioned subject and partition
## set, boundary, segment assignment,
## remainder, merge and split.
## Cites host 14.77, neighbours
## 14.46/14.47, template 70.67,
## registers 140.52/444.49 by label;
## none restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## UNITVIEW_GEN_LABOR,
## MANAGER_NEW_ORDER, D_HAULING and
## its route/stop binds and
## D_MILITARY_SCHEDULE, so job,
## labour, order, hauling and
## schedule surfaces are evidenced
## in outline; announcements pin
## CANCEL_JOB and
## CONSTRUCTION_SUSPENDED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R4 pins the
## military schedule per squad, per
## alert, by month in 12 cells.
## Zero partition, segment, boundary,
## merge or split vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20; the one hit
## is EMERGENCY_TACTICAL_CONTROL).
## No classic boundary rule, segment
## assignment, remainder handling,
## merge rule or split trigger
## evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-251-01-F18-14-78-partitioning,
## spec VERIFY-72-01-F20-14-78-partitioning,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-251-01-F18-14-78-partitioning"
const SPEC_VERIFY := "VERIFY-72-01-F20-14-78-partitioning"
const GENUINE := {"joblist_bind_evidenced": true, "labour_bind_evidenced": true, "manager_binds_evidenced": true, "hauling_binds_evidenced": true, "military_schedule_bind_evidenced": true, "cancel_suspended_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "monthly_schedule_cells_evidenced": true, "boundary_rule_evidenced": false, "segment_assignment_evidenced": false, "remainder_handling_evidenced": false, "merge_rule_evidenced": false, "split_trigger_evidenced": false, "partition_recording_evidenced": false}
const SURFACES := ["job_queue_segments", "labour_assignment_lists", "workshop_order_queues", "hauling_segments", "seasonal_schedule_divisions"]
const PARTITION_FORMS := ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"]
const FORMS := ["partitioning_census", "partitioning_tuple", "boundary_assignment", "remainder_merge_split_boundary", "hazard_labelling", "partitioning_surface"]
const VARIANTS := ["unpartitioned", "partitioned", "disjoint", "overlapping", "nested", "remainder", "merged", "split", "no_partition"]
const KINDS := ["disjoint", "overlapping", "nested", "flat", "none"]
static func reachable(surface: String, partition_form: String) -> bool:
	if not SURFACES.has(surface) or not PARTITION_FORMS.has(partition_form):
		return false
	if surface == "seasonal_schedule_divisions" and partition_form == "remainder_segment_handling":
		return false
	if surface == "workshop_order_queues" and partition_form == "merge_rule":
		return false
	return true
const HAZARDS := {
	"dwarf_in_two_labour_segments_disjoint_double_booked": "repaired interim",
	"orders_past_last_segment_dropped_as_remainder": "repaired interim",
	"partition_by_unrowed_boundary_rule": "repaired interim",
	"segment_assigned_without_rowed_partition_set": "repaired interim",
	"overlapping_invented_contrary_to_rows": "repaired interim",
	"remainder_presented_as_unpartitioned": "repaired interim",
	"merged_presented_as_split": "repaired interim",
}
## Interim partition: elements are
## cut into full segments of the
## stated size only on the rowed
## rule; what is left over prints
## as its own remainder segment,
## never dropped and never shown
## as unpartitioned.
static func partition(elements: int, segment_size: int, kind: String, rule_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "partition_refused_unrowed_kind_nothing_partitioned_stated"
	if not rule_rowed:
		return "partition_refused_no_rowed_boundary_rule_nothing_partitioned_stated"
	if elements < 0 or segment_size <= 0:
		return "refused"
	if kind == "none":
		return "no_partition_kind_none_elements_" + str(elements) + "_stated_never_unpartitioned"
	if elements == 0:
		return "partitioned_empty_subject_stated_never_unpartitioned"
	var full: int = elements / segment_size
	var rem: int = elements % segment_size
	return "partitioned_kind_" + kind + "_elements_" + str(elements) + "_full_segments_" + str(full) + "_segment_size_" + str(segment_size) + "_remainder_" + str(rem) + "_stated_never_dropped"
## Interim assignment: under a
## disjoint row an element in two
## segments is refused, so one
## dwarf is never double-booked;
## overlapping counts only where
## rowed.
static func assign(segments_claimed: int, kind: String) -> String:
	if not KINDS.has(kind) or segments_claimed < 0:
		return "refused"
	if kind == "none":
		return "no_partition_assignment_refused_stated_never_unpartitioned"
	if segments_claimed == 0:
		return "unpartitioned_element_no_segment_stated_never_remainder"
	if kind == "disjoint" and segments_claimed > 1:
		return "assignment_refused_disjoint_element_in_" + str(segments_claimed) + "_segments_double_booking_stated"
	if kind == "overlapping" and segments_claimed > 1:
		return "overlapping_element_in_" + str(segments_claimed) + "_segments_stated_never_disjoint"
	if kind == "nested" and segments_claimed > 1:
		return "nested_element_in_" + str(segments_claimed) + "_segments_stated_never_overlapping"
	return "assigned_element_one_segment_kind_" + kind + "_stated"
## Interim remainder: the leftover
## segment is held, returned,
## merged back, released or left
## unpartitioned exactly as
## stated, keeping remainder
## strictly apart from
## unpartitioned.
static func remainder(remainder_elements: int, policy: String) -> String:
	if remainder_elements < 0:
		return "refused"
	if remainder_elements == 0:
		return "no_remainder_segment_stated_never_unpartitioned"
	match policy:
		"held":
			return "remainder_segment_" + str(remainder_elements) + "_held_stated_never_unpartitioned"
		"returned":
			return "remainder_segment_" + str(remainder_elements) + "_returned_stated_never_unpartitioned"
		"merged_back":
			return "remainder_segment_" + str(remainder_elements) + "_merged_back_stated_never_unpartitioned"
		"released":
			return "remainder_segment_" + str(remainder_elements) + "_released_stated_never_unpartitioned"
		"left_unpartitioned":
			return "remainder_segment_" + str(remainder_elements) + "_left_unpartitioned_stated_never_dropped"
	return "refused"
## Interim merge: segments merge
## only on the rowed trigger, and
## merged is never shown as split
## or as never partitioned.
static func merge(segments: int, trigger_rowed: bool) -> String:
	if segments < 0:
		return "refused"
	if not trigger_rowed:
		return "merge_refused_no_rowed_trigger_segments_" + str(segments) + "_stated_never_merged_silently"
	if segments < 2:
		return "merge_refused_fewer_than_two_segments_stated_never_merged"
	return "merged_segments_" + str(segments) + "_into_one_stated_never_split"
## Interim split: a segment splits
## only past its stated trigger
## size; at or under it stays one
## segment, and split is never
## shown as merged.
static func split(segment_elements: int, trigger_size: int) -> String:
	if segment_elements < 0 or trigger_size <= 0:
		return "refused"
	if segment_elements <= trigger_size:
		return "segment_" + str(segment_elements) + "_at_or_under_trigger_" + str(trigger_size) + "_stated_never_split"
	return "split_segment_" + str(segment_elements) + "_past_trigger_" + str(trigger_size) + "_into_" + str((segment_elements + trigger_size - 1) / trigger_size) + "_stated_never_merged"
## Interim boundary rows: absence
## of a subject, a partition set,
## a boundary rule, an assignment
## rule or a remainder segment is
## stated in words, never blank,
## and a surface with no partition
## prints its no-partition row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_partitioned_subject_absence_stated_never_blank"
		"no_partition_set":
			return "no_partition_set_absence_stated_never_blank"
		"no_boundary_rule":
			return "no_boundary_rule_absence_stated_nothing_partitioned"
		"no_assignment_rule":
			return "no_segment_assignment_rule_absence_stated_nothing_assigned"
		"no_remainder":
			return "no_remainder_segment_absence_stated_never_blank"
		"no_partition":
			return "no_partition_kind_none_stated_never_unpartitioned"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unpartitioned":
			return "unpartitioned_stated_never_partitioned"
		"partitioned":
			return "partitioned_stated_never_disjoint"
		"disjoint":
			return "disjoint_stated_never_overlapping"
		"overlapping":
			return "overlapping_stated_never_nested"
		"nested":
			return "nested_stated_never_remainder"
		"remainder":
			return "remainder_stated_never_merged"
		"merged":
			return "merged_stated_never_split"
		"split":
			return "split_stated_never_no_partition"
		"no_partition":
			return "no_partition_stated_never_unpartitioned"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"partitioning_census":
			behaviour = "every surface job-queue segments labour-assignment lists workshop-order queues hauling segments and seasonal schedule divisions crossed with every partitioning form in the 70.67 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, seasonal schedule divisions carry no remainder segment of their own and workshop-order queues print no merge back into one queue, unpartitioned partitioned disjoint overlapping nested remainder merged split and no-partition variants kept distinct, no row inherits another fields and absence of a partitioned subject a partition set a boundary rule a segment assignment rule or a remainder segment is stated never blank, a surface with no partition prints its no-partition row explicitly"
		"partitioning_tuple":
			behaviour = "the full 70.67 partitioning tuple prints per row interim citing the template and restating none, partitioned subject partition set partition kind disjoint overlapping nested flat or none boundary rule segment assignment rule remainder segment handling merge rule split trigger and partition recording, partitioned subjects a job queue a labour list an order queue a hauling segment or a schedule division and partition sets jobs labours orders hauling tasks or dwarves exactly as rowed, neighbours aggregation allocation boundary topology granularity capacity failure absence and provenance cited by label, absent fields stated in words, unpartitioned distinct from partitioned partitioned from disjoint disjoint from overlapping overlapping from nested nested from remainder remainder from merged merged from split split from no-partition remainder from unpartitioned"
		"boundary_assignment":
			behaviour = "boundary rows state interim what subject is partitioned into which partition set and what boundary rule and segment assignment rule place each element before it counts toward a segment, partitioning only on the rowed rule never by arrival accident or an unrowed tiebreak, overlapping or nesting only where rowed at its rowed boundary, one dwarf in two labour segments under a disjoint row is refused so the scheduler never double-books the same worker, genuine job-list labour manager hauling and military-schedule binds and the heap-capped auction with strict designation priority printed with these rows"
		"remainder_merge_split_boundary":
			behaviour = "remainder merge and split rows state interim the trigger what is kept what is discarded and the point past which a further element counts as remainder rather than merely merged with no invented classic trigger, the remainder segment is held returned merged back released or left unpartitioned exactly as stated keeping remainder strictly apart from unpartitioned and merged strictly apart from split, orders past the last full queue segment print their remainder segment and never vanish, boundary rows state no subject no partition set no boundary rule no assignment rule no remainder and no partition in words never blank, save load and transfer preserve subject partition set kind boundary assignment remainder merge and split handling or print the recomputation point so a reload neither drops the remainder nor presents merged as split"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, one dwarf assigned to two labour segments where the rowed kind was disjoint so the scheduler double-books the same worker and orders past the last full queue segment dropped as a remainder so valid orders vanish instead of printing their remainder segment and a partition declared by an unrowed boundary rule or a segment assigned without its rowed partition set and overlapping invented contrary to rows and remainder presented as unpartitioned and merged presented as split are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel and construction-suspended announcements printed with these rows and not ruled away, no partitioning form collapsed and no quirk silently preserved fixed or presented as classic"
		"partitioning_surface":
			behaviour = "each row states the subject partition set kind boundary rule assignment rule remainder handling merge rule split trigger or recording flag the full 70.67 tuple and unpartitioned partitioned disjoint overlapping nested remainder merged split or no-partition state interim where the row grants a surface, remainder is distinguishable from unpartitioned merged from split and no-partition from unpartitioned, unrowed partitioning shows no invented segments, unpartitioned shows unpartitioned partitioned shows partitioned disjoint shows disjoint overlapping shows overlapping nested shows nested remainder shows remainder merged shows merged split shows split no-partition shows no-partition unknown shows unknown, no surface presents interim as classic remainder as unpartitioned merged as split or no-partition as unpartitioned, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "partitioning_census": "partitioning census interim as rowed, five surfaces nine partitioning forms forty-three reachable two impossible, none classic", "partitioning_tuple": "partitioning tuple interim as rowed, citing 70.67, none classic", "boundary_assignment": "boundary and assignment interim as rowed, rowed rule only, none classic", "remainder_merge_split_boundary": "remainder merge split and boundary interim as rowed, remainder never unpartitioned, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "partitioning_surface": "partitioning surface interim as rowed, unknown never partitioned, none classic", "persistence": "persistence interim, subject partition set kind boundary assignment remainder merge split handling and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed rule, segment without partition set, invented overlapping, remainder as unpartitioned, merged as split, or no-partition as unpartitioned", "unknown_surface": "unknown surface interim, unknown partitioning represented unknown, never shown as partitioned unpartitioned or classic, unrowed partitioning gets no invented segments", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(double_booked: bool, remainder_dropped: bool, unrowed_boundary: bool, no_partition_set: bool, invented_overlapping: bool, remainder_as_unpartitioned: bool, merged_as_split: bool) -> Dictionary:
	var flags: Array = []
	if double_booked:
		flags.append("dwarf in two labour segments disjoint double-booked")
	if remainder_dropped:
		flags.append("orders past last segment dropped as remainder")
	if unrowed_boundary:
		flags.append("partition by unrowed boundary rule")
	if no_partition_set:
		flags.append("segment assigned without rowed partition set")
	if invented_overlapping:
		flags.append("overlapping invented contrary to rows")
	if remainder_as_unpartitioned:
		flags.append("remainder presented as unpartitioned")
	if merged_as_split:
		flags.append("merged presented as split")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in PARTITION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "partition_forms": PARTITION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * PARTITION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * PARTITION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
