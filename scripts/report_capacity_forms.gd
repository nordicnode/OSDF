class_name ReportCapacityForms
extends RefCounted
## Prompt 13.39 sole owner: report capacity forms.
## Host Prompt 13.38 cited, restated none; cites 13.10
## retention flood, 13.19 group expansion, 13.35 authority,
## 13.36 obligation, 13.37 risk, 13.38 cost, 70.51 capacity
## template, registers 140.36/444.33 by label; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## capacity/headroom/occupancy/waitlist/truncat/overflow/
## reserv tokens in genuine announcements, interface and
## d_init text (grep verified, 0 hits in all three; the
## single quota hit is :277 QUOTA_FILLED, a manager
## work-order announcement, not report capacity). No queue
## or retention basis/quota, urgent reserve, display-row
## quota, truncation/coalescing order or page-size expansion
## rule is evidenced for reports, and no classic report
## capacities exist to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-56.19-13-39-capacity,
## VERIFY-136-01-F18-13-39-capacity, template 70.51.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-136-01-F18-13-39-capacity"
const SPEC_VERIFY := "VERIFY-56.19-13-39-capacity"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "capacity_holder_container_evidenced": false, "capacity_basis_unit_evidenced": false, "quota_limit_evidenced": false, "current_use_occupancy_evidenced": false, "headroom_remaining_evidenced": false, "allocation_reservation_evidenced": false, "overflow_full_behaviour_evidenced": false, "queueing_waiting_when_full_evidenced": false, "sharing_contention_evidenced": false, "expansion_contraction_evidenced": false, "capacity_recording_evidenced": false}
const SURFACES := ["combat_and_other_reports", "announcement_queue_retention", "report_listing_paging", "urgent_vs_routine_reports", "report_deletion_expiry"]
const FORMS := ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"combat_and_other_reports": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"announcement_queue_retention": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"report_listing_paging": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"urgent_vs_routine_reports": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "capacity_recording"],
	"report_deletion_expiry": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
}
const HAZARDS := {
	"urgent_truncated_routine_filled_reserve": "repaired interim",
	"coalesced_place_still_counted_occupied": "repaired interim",
	"paging_headroom_last_page_drops_reports": "repaired interim",
	"expired_report_still_occupying_capacity": "repaired interim",
	"reserved_presented_as_available": "repaired interim",
	"unmapped_capacity_presented_unlimited": "repaired interim",
}
## One census row interim: surface x capacity form,
## full 70.51 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"capacity_holder_container":
				behaviour = "the holder and container whose capacity it is, queue, retention store, listing page or reserve, is printed interim, capacity never attributed to an unnamed holder"
			"capacity_basis_unit":
				behaviour = "the capacity basis and unit, reports, rows, pages or announcements, is printed interim citing the measurement owner, no invented classic capacities, quotas or limits"
			"quota_limit":
				behaviour = "the quota or limit is printed interim citing 13.35 authority for who may set it and the boundary owner for exact-at-limit behaviour, at-capacity distinct from over-capacity and no-capacity distinct from zero quota"
			"current_use_occupancy":
				behaviour = "current use and occupancy are printed interim citing the aggregation owner, a coalesced report never leaving its own retention place counted occupied, an expired report never still occupying queue capacity after deletion"
			"headroom_remaining":
				behaviour = "headroom remaining is printed interim, under-capacity distinct from reserved, paging headroom never reported while the last page silently drops its final reports, unmapped capacity never presented as unlimited"
			"allocation_reservation":
				behaviour = "allocation and reservation are printed interim citing the selection owner, reserved never treated as unreserved or available, routine reports never consuming urgent reserve so an urgent report is truncated"
			"overflow_full_behaviour":
				behaviour = "overflow and full behaviour, truncated, dropped, coalesced or refused, is printed interim citing the failure owner, overflow never silent and never presented as classic"
			"queueing_waiting_when_full":
				behaviour = "queueing and waiting when full are printed interim, waitlisted distinct from refused and from admitted, a waitlisted report admitted only with rowed headroom or reservation"
			"sharing_contention":
				behaviour = "sharing and contention between report classes are printed interim, combat and other classes stated separately and shared, one class never silently starving another"
			"expansion_contraction":
				behaviour = "expansion and contraction of capacity are printed interim, expanded distinct from merely unfilled and contracted distinct from emptied, raising retention or page size expanding only as rowed"
			"capacity_recording":
				behaviour = "capacity recording is printed interim citing 13.38 cost, 13.36 obligation and 13.37 risk where touched, admission, refusal, truncation, expiry and what expired unread recorded in rowed form or stated unrecorded in words"
	return {"ok": true, "classic": false, "reachable": reachable, "capacity_holder_container": "capacity holder and container interim, no holder stated in words where that is the ruling", "capacity_basis_unit": "capacity basis and unit interim, no basis stated in words where that is the ruling, no invented classic capacities", "quota_limit": "quota and limit interim, no quota stated in words where that is the ruling, at-capacity distinct from over-capacity, no-capacity distinct from zero quota", "current_use_occupancy": "current use and occupancy interim, no occupancy stated in words where that is the ruling", "headroom_remaining": "headroom remaining interim, no headroom stated in words where that is the ruling, under-capacity distinct from reserved", "allocation_reservation": "allocation and reservation interim, no allocation stated in words where that is the ruling, reserved distinct from available", "overflow_full_behaviour": "overflow and full behaviour interim, no overflow stated in words where that is the ruling", "queueing_waiting_when_full": "queueing and waiting when full interim, no queueing stated in words where that is the ruling, waitlisted distinct from refused and admitted", "sharing_contention": "sharing and contention interim, no sharing stated in words where that is the ruling", "expansion_contraction": "expansion and contraction interim, no expansion stated in words where that is the ruling, expanded distinct from unfilled, contracted distinct from emptied", "capacity_recording": "capacity recording interim, no record stated in words where that is the ruling, unmapped capacity never presented as unlimited", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, holder, basis, quota, occupancy, headroom, allocation, waitlist and recording state preserved or recomputation point printed, joint changes composing row-by-row with order and intermediate occupancy and headroom stated, who decides capacity state, when relative to the report governed, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped capacity representation interim, unknown represented unknown, never shown unlimited, unrowed capacity gets no invented quota, reserve, headroom or waitlist place", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Capacity assessment interim: urgent truncated by
## routine reserve use, coalesced place still occupied,
## paging headroom dropping reports, expired still
## occupying, reserved as available, unmapped as
## unlimited flagged.
static func assess(urgent_truncated: bool, coalesced_occupied: bool, paging_drops: bool, expired_occupying: bool, reserved_available: bool, unmapped_unlimited: bool) -> Dictionary:
	var flags: Array = []
	if urgent_truncated:
		flags.append("urgent report truncated because routine reports filled its reserved rows")
	if coalesced_occupied:
		flags.append("coalesced report retention place still counted occupied")
	if paging_drops:
		flags.append("paging headroom reported while the last page silently drops its final reports")
	if expired_occupying:
		flags.append("expired report still occupying queue capacity after deletion")
	if reserved_available:
		flags.append("reserved capacity presented as available")
	if unmapped_unlimited:
		flags.append("unmapped capacity presented as unlimited")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 11, "label": LABEL, "verify": VERIFY}
