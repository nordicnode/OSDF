class_name ReportAllocationForms
extends RefCounted
## Prompt 13.53 sole owner: report allocation forms.
## Host Prompt 13.52 cited, restated none; cites
## contention 69 and dependency 60 (rival claims,
## blocking), selection 50 and capacity 56 (share,
## quota), custody 61 and obligation 53 (holding,
## duty), failure 47 and absence 43
## (remainder/over-allocation handling), provenance
## 48 (recording), 70.65 allocation template,
## registers 140.50/444.47 by label; none restated.
## No live consumers rewired, no screen changed.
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
## Zero allocat/recipient/reallocat/remainder/
## over-alloc/proportional/rotating tokens in genuine
## announcements, interface and d_init text (grep
## verified; the single quota hit is announcements
## :277 QUOTA_FILLED, a manager work-order
## announcement, not a report allocation rule). No
## allocated subject, recipient pool, allocation
## kind, share or quota, allocation rule,
## reallocation trigger, remainder handling,
## over-allocation handling or allocation recording
## rule is evidenced for reports, and no classic
## report allocation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-70-01-F19-13-53-allocation,
## VERIFY-150-01-F18-13-53-allocation, template 70.65.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-150-01-F18-13-53-allocation"
const SPEC_VERIFY := "VERIFY-70-01-F19-13-53-allocation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "allocated_subject_evidenced": false, "recipient_pool_evidenced": false, "allocation_kind_evidenced": false, "share_or_quota_evidenced": false, "allocation_rule_evidenced": false, "reallocation_trigger_evidenced": false, "unallocated_remainder_handling_evidenced": false, "over_allocation_handling_evidenced": false, "allocation_recording_evidenced": false}
const SURFACES := ["combat_and_announcement_report_creation", "report_list_paging_and_filtering", "report_retention_and_deletion", "event_to_report_routing", "report_display_and_dismissal"]
const FORMS := ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"combat_and_announcement_report_creation": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"report_list_paging_and_filtering": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"report_retention_and_deletion": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"event_to_report_routing": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "over_allocation_handling", "allocation_recording"],
	"report_display_and_dismissal": ["allocated_subject", "recipient_pool", "allocation_kind", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
}
const HAZARDS := {
	"all_display_pages_one_category_other_remainder_stranded_unseen": "repaired interim",
	"retained_reports_over_allocated_past_cap_presented_ordinary": "repaired interim",
	"recipient_unrowed_rule_or_share_without_quota": "repaired interim",
	"rotation_invented_contrary_to_rows": "repaired interim",
	"remainder_presented_unallocated_or_over_allocated_shared": "repaired interim",
	"no_allocation_collapsed_unallocated": "repaired interim",
}
## One census row interim: surface x allocation
## form, full 70.65 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"allocated_subject":
				behaviour = "the allocated subject, a report entry, a list slot, a retention budget, a routing channel, a display page or no allocated subject at all exactly as rowed and never assumed, is printed interim citing contention (round 69) and dependency (round 60), unallocated distinct from allocated, allocated from shared, shared from rotated, rotated from reallocated, reallocated from remainder, remainder from over-allocated, over-allocated from withdrawn, withdrawn from no-allocation, remainder from unallocated, absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger stated in words never left blank, a surface with no allocation printing its no-allocation row explicitly, all display pages never allocated to one report category while another category remainder is stranded unseen"
			"recipient_pool":
				behaviour = "the recipient pool, a report list, a category filter, a viewer, an event source, the retained-report pool or no recipient pool at all as rowed, is printed interim, no-allocation never collapsed into unallocated and a recipient never declared by an unrowed allocation rule"
			"allocation_kind":
				behaviour = "the allocation kind, exclusive, shared, rotating, proportional or none as rowed and never a blended or unnamed kind, is printed interim, rotation or proportional division only where rowed at its rowed period or proportion and rowed rounding, rotation never invented contrary to rows, over-allocated kept strictly apart from shared"
			"share_or_quota":
				behaviour = "the share or quota each recipient carries before it counts as a recipient is printed interim citing selection (round 50) and capacity (round 56), no share counted without its rowed quota, distribution only on the rowed allocation rule never by arrival accident or an unrowed tiebreak"
			"allocation_rule":
				behaviour = "the allocation rule deciding distribution is printed interim citing selection (round 50) and capacity (round 56), a recipient never declared by an unrowed allocation rule, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden stated"
			"reallocation_trigger":
				behaviour = "the reallocation trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, is printed interim citing custody (round 61) and obligation (round 53), reallocated kept strictly apart from rotated and from remainder"
			"unallocated_remainder_handling":
				behaviour = "unallocated remainder handling, whether the remainder is held, pooled, discarded, carried forward or left stranded, is printed interim citing failure (round 47) and absence (round 43), remainder kept strictly apart from unallocated and never presented as unallocated, withdrawn rows stating who withdraws, what is released and where the released share goes"
			"over_allocation_handling":
				behaviour = "over-allocation handling, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, is printed interim citing failure (round 47) and absence (round 43), retained reports over-allocated past the rowed cap never presented as ordinary allocated rows, over-allocated kept strictly apart from shared"
			"allocation_recording":
				behaviour = "allocation recording is printed interim citing provenance (round 48), whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save, load and destruction stated, no-allocation never carrying an allocated subject, recipient pool, share, rule or trigger"
	return {"ok": true, "classic": false, "reachable": reachable, "allocated_subject": "allocated subject interim (report entry/list slot/retention budget/routing channel/display page/no allocated subject as rowed), no allocated subject stated in words where that is the ruling, unallocated distinct from allocated, remainder from unallocated, withdrawn from no-allocation", "recipient_pool": "recipient pool interim (report list/category filter/viewer/event source/retained-report pool/no recipient pool as rowed), no recipient pool stated in words where that is the ruling", "allocation_kind": "allocation kind interim (exclusive/shared/rotating/proportional/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, over-allocated distinct from shared", "share_or_quota": "share or quota interim, no share stated in words where that is the ruling, share never counted without its rowed quota", "allocation_rule": "allocation rule interim, no allocation rule stated in words where that is the ruling, recipient never declared by an unrowed rule, shown or hidden stated", "reallocation_trigger": "reallocation trigger interim, no trigger stated in words where that is the ruling, share moved and old-quota release stated, reallocated distinct from rotated", "unallocated_remainder_handling": "unallocated remainder handling interim, held/pooled/discarded/carried forward/stranded as rowed, remainder distinct from unallocated", "over_allocation_handling": "over-allocation handling interim, excess refused/queued/scaled back/withdrawn/allowed as rowed, over-allocated distinct from shared and from ordinary allocated", "allocation_recording": "allocation recording interim, no record stated in words where that is the ruling, no-allocation never carrying an allocated subject, recipient pool, share, rule or trigger", "persistence": "persistence across save, load, transform and transfer interim, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, remainder and over-allocation state preserved or recomputation point printed, allocate/share/rotate/reallocate/withdraw rowed transitions, a reload neither stranding another category remainder unseen nor presenting over-allocated retained reports as ordinary, a contradicted row reopens its Check", "unknown_allocation": "unknown allocation interim, unknown represented unknown, never shown as unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation, unrowed allocation gets no invented share, rule, trigger or remainder ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Allocation assessment interim: all pages to one
## category stranding another remainder, over-cap
## retained reports presented ordinary, recipient by
## unrowed rule or share without quota, invented
## rotation, remainder as unallocated or
## over-allocated as shared, no-allocation collapsed
## into unallocated flagged.
static func assess(all_display_pages_one_category_other_remainder_stranded_unseen: bool, retained_reports_over_allocated_past_cap_presented_ordinary: bool, recipient_unrowed_rule_or_share_without_quota: bool, rotation_invented_contrary_to_rows: bool, remainder_presented_unallocated_or_over_allocated_shared: bool, no_allocation_collapsed_unallocated: bool) -> Dictionary:
	var flags: Array = []
	if all_display_pages_one_category_other_remainder_stranded_unseen:
		flags.append("all display pages allocated to one report category while another category remainder is stranded unseen")
	if retained_reports_over_allocated_past_cap_presented_ordinary:
		flags.append("retained reports over-allocated past the rowed cap presented as ordinary allocated rows")
	if recipient_unrowed_rule_or_share_without_quota:
		flags.append("a recipient declared by an unrowed allocation rule, or a share counted without its rowed quota")
	if rotation_invented_contrary_to_rows:
		flags.append("rotation invented contrary to rows")
	if remainder_presented_unallocated_or_over_allocated_shared:
		flags.append("remainder presented as unallocated, or over-allocated as shared")
	if no_allocation_collapsed_unallocated:
		flags.append("no-allocation collapsed into unallocated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
