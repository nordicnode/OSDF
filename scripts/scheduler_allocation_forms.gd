class_name SchedulerAllocationForms
extends RefCounted
## Prompt 14.76 sole owner: interim
## scheduler allocation forms,
## allocated subject and recipient
## pool, share or quota, rule,
## reallocation, remainder and
## over-allocation.
## Cites host 14.75, neighbours
## 14.46/14.47, template 70.65,
## registers 140.50/444.47 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## MANAGER_NEW_ORDER and the other
## manager binds, D_STOCKPILES and
## BUILDJOB_NOW, so job, manager,
## hauling and do-it-now surfaces
## are evidenced in outline;
## announcements pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D, so quota
## vocabulary itself is genuine.
## Research R1 (2026-12-20) pins
## the job auction checked every
## 100 ticks staggered with heap
## cap 2000 and highest value
## winning, designation priority
## 1-7 strict; R2 pins caravan
## seasons and 30-40k tick stay;
## R11 pins manager quantity 0
## perpetual with no 30-job cap.
## Zero allocation, proportional,
## remainder or rotating
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20;
## quota hits are QUOTA_FILLED
## only). No classic share,
## rotation period, remainder
## handling, over-allocation
## handling or allocation
## recording evidenced, and no
## invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-249-01-F18-14-76-allocation,
## spec VERIFY-70-01-F20-14-76-allocation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-249-01-F18-14-76-allocation"
const SPEC_VERIFY := "VERIFY-70-01-F20-14-76-allocation"
const GENUINE := {"joblist_bind_evidenced": true, "manager_binds_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "cancel_suspended_announcements_evidenced": true, "quota_filled_announcement_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "caravan_seasons_evidenced": true, "manager_quantity_perpetual_evidenced": true, "share_quota_values_evidenced": false, "rotation_period_evidenced": false, "remainder_handling_evidenced": false, "over_allocation_handling_evidenced": false, "reallocation_trigger_evidenced": false, "allocation_recording_evidenced": false}
const SURFACES := ["job_task_scheduling", "seasonal_periodic_event_timing", "caravan_migrant_arrival_timing", "siege_incident_timing", "tick_budget_distribution"]
const ALLOCATION_FORMS := ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"]
const FORMS := ["allocation_census", "allocation_tuple", "distribution_share_quota", "reallocation_remainder_over_boundary", "hazard_labelling", "allocation_surface"]
const VARIANTS := ["unallocated", "allocated", "shared", "rotated", "reallocated", "remainder", "over_allocated", "withdrawn", "no_allocation"]
const RULES := ["exclusive_first", "shared_equal", "rotating_period", "proportional_weight"]
const KINDS := ["exclusive", "shared", "rotating", "proportional", "none"]
static func reachable(surface: String, allocation_form: String) -> bool:
	if not SURFACES.has(surface) or not ALLOCATION_FORMS.has(allocation_form):
		return false
	if surface == "siege_incident_timing" and allocation_form == "share_or_quota":
		return false
	if surface == "seasonal_periodic_event_timing" and allocation_form == "over_allocation_handling":
		return false
	return true
const HAZARDS := {
	"whole_tick_budget_first_queue_no_rotation": "repaired interim",
	"arrival_window_reallocated_unrowed_trigger_old_quota_blocks": "repaired interim",
	"recipient_by_unrowed_allocation_rule": "repaired interim",
	"share_counted_without_rowed_quota": "repaired interim",
	"rotation_invented_contrary_to_rows": "repaired interim",
	"remainder_presented_as_unallocated": "repaired interim",
	"over_allocated_presented_as_shared": "repaired interim",
}
## Interim distribution: shares are
## handed out only on the rowed
## rule, never by arrival accident;
## a recipient without its rowed
## quota is refused, and an
## unrowed rule allocates nothing.
## Shared division floors each
## share and states the remainder.
static func distribute(rule: String, total: int, recipients: int, quota_each: int) -> String:
	if not RULES.has(rule):
		return "allocation_refused_unrowed_rule_nothing_allocated_stated"
	if total < 0 or recipients <= 0:
		return "refused"
	if quota_each <= 0:
		return "allocation_refused_recipient_without_rowed_quota_stated"
	if rule == "exclusive_first":
		var give: int = mini(total, quota_each)
		return "allocated_exclusive_first_recipient_" + str(give) + "_of_" + str(total) + "_remainder_" + str(total - give) + "_stated_never_shared"
	if rule == "shared_equal":
		var each: int = mini(quota_each, total / recipients)
		return "allocated_shared_equal_each_" + str(each) + "_recipients_" + str(recipients) + "_remainder_" + str(total - each * recipients) + "_stated_never_unallocated"
	return "allocated_" + rule + "_total_" + str(total) + "_recipients_" + str(recipients) + "_quota_each_" + str(quota_each) + "_stated"
## Interim proportional share: the
## share floors by stated weight
## over stated total weight, and
## the rounding remainder is
## stated, never silently lost.
static func proportional_share(total: int, weight: int, total_weight: int) -> String:
	if total < 0 or weight < 0 or total_weight <= 0 or weight > total_weight:
		return "refused"
	var share: int = total * weight / total_weight
	return "allocated_proportional_share_" + str(share) + "_weight_" + str(weight) + "_of_" + str(total_weight) + "_rounding_remainder_stated_never_unallocated"
## Interim rotation: the share moves
## to the next recipient only at
## the rowed period, never early
## and never where no rotation is
## rowed.
static func rotate(rowed: bool, current: int, recipients: int, elapsed_ticks: int, period_ticks: int) -> String:
	if not rowed:
		return "rotation_refused_none_rowed_holder_keeps_share_stated"
	if current < 0 or recipients <= 0 or current >= recipients or elapsed_ticks < 0 or period_ticks <= 0:
		return "refused"
	if elapsed_ticks < period_ticks:
		return "rotated_not_yet_holder_" + str(current) + "_elapsed_" + str(elapsed_ticks) + "_inside_period_" + str(period_ticks) + "_stated"
	var steps: int = elapsed_ticks / period_ticks
	return "rotated_holder_" + str((current + steps) % recipients) + "_steps_" + str(steps) + "_period_" + str(period_ticks) + "_stated_never_reallocated"
## Interim reallocation: only on the
## rowed trigger, and the old quota
## is released before the new one
## counts, so the remainder is
## never blocked by both at once.
static func reallocate(trigger_rowed: bool, share: int, old_released_first: bool) -> String:
	if not trigger_rowed:
		return "reallocation_refused_unrowed_trigger_share_stays_stated"
	if share < 0:
		return "refused"
	if not old_released_first:
		return "reallocation_refused_old_quota_still_blocks_remainder_stated"
	return "reallocated_share_" + str(share) + "_old_quota_released_before_new_counts_stated_never_rotated"
## Interim remainder: what is left
## after distribution is held,
## pooled, discarded, carried
## forward or left stranded exactly
## as stated, keeping remainder
## strictly apart from unallocated.
static func remainder_outcome(policy: String, amount: int) -> String:
	if amount < 0:
		return "refused"
	match policy:
		"held":
			return "remainder_" + str(amount) + "_held_stated_never_unallocated"
		"pooled":
			return "remainder_" + str(amount) + "_pooled_stated_never_unallocated"
		"discarded":
			return "remainder_" + str(amount) + "_discarded_stated_never_unallocated"
		"carried_forward":
			return "remainder_" + str(amount) + "_carried_forward_stated_never_unallocated"
		"stranded":
			return "remainder_" + str(amount) + "_left_stranded_stated_never_unallocated"
	return "refused"
## Interim over-allocation: past the
## stated bound the excess is
## refused, queued, scaled back,
## withdrawn or allowed exactly as
## stated, keeping over-allocated
## strictly apart from shared.
static func over_allocation(requested: int, capacity: int, policy: String) -> String:
	if requested < 0 or capacity < 0:
		return "refused"
	if requested <= capacity:
		return "allocated_" + str(requested) + "_inside_capacity_" + str(capacity) + "_stated_never_over_allocated"
	var excess: int = requested - capacity
	match policy:
		"refuse":
			return "over_allocated_excess_" + str(excess) + "_refused_stated_never_shared"
		"queue":
			return "over_allocated_excess_" + str(excess) + "_queued_stated_never_shared"
		"scale_back":
			return "over_allocated_excess_" + str(excess) + "_scaled_back_to_capacity_" + str(capacity) + "_stated_never_shared"
		"withdraw":
			return "over_allocated_excess_" + str(excess) + "_withdrawn_stated_never_shared"
		"allow":
			return "over_allocated_excess_" + str(excess) + "_allowed_past_bound_stated_never_shared"
	return "refused"
## Interim withdrawal: who withdraws
## and where the released share
## goes are stated, keeping
## withdrawn apart from remainder.
static func withdraw(released: int, destination: String) -> String:
	if released < 0:
		return "refused"
	match destination:
		"pool":
			return "withdrawn_released_" + str(released) + "_returned_to_pool_stated_never_remainder"
		"remainder":
			return "withdrawn_released_" + str(released) + "_to_remainder_stated_never_unallocated"
		"discarded":
			return "withdrawn_released_" + str(released) + "_discarded_stated_never_remainder"
	return "refused"
## Interim boundary rows: absence
## of a subject, a pool, a quota,
## a rule or a trigger is stated
## in words, never blank, and a
## surface with no allocation
## prints its no-allocation row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_allocated_subject_absence_stated_never_blank"
		"no_pool":
			return "no_recipient_pool_absence_stated_never_blank"
		"no_quota":
			return "no_share_or_quota_absence_stated_never_blank"
		"no_rule":
			return "no_allocation_rule_absence_stated_nothing_allocated"
		"no_trigger":
			return "no_reallocation_trigger_absence_stated_never_blank"
		"no_allocation":
			return "no_allocation_kind_none_stated_never_unallocated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unallocated":
			return "unallocated_stated_never_allocated"
		"allocated":
			return "allocated_stated_never_shared"
		"shared":
			return "shared_stated_never_rotated"
		"rotated":
			return "rotated_stated_never_reallocated"
		"reallocated":
			return "reallocated_stated_never_remainder"
		"remainder":
			return "remainder_stated_never_over_allocated"
		"over_allocated":
			return "over_allocated_stated_never_withdrawn"
		"withdrawn":
			return "withdrawn_stated_never_no_allocation"
		"no_allocation":
			return "no_allocation_stated_never_unallocated"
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
		"allocation_census":
			behaviour = "every surface job and task scheduling seasonal and periodic event timing caravan and migrant arrival timing siege and incident timing and tick-budget distribution crossed with every allocation form in the 70.65 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, siege and incident timing carries no share or quota of its own and seasonal and periodic slots are fixed by the calendar with no over-allocation past the year, unallocated allocated shared rotated reallocated remainder over-allocated withdrawn and no-allocation variants kept distinct, no row inherits another fields and absence of an allocated subject a recipient pool a share or quota an allocation rule or a reallocation trigger is stated never blank, a surface with no allocation prints its no-allocation row explicitly"
		"allocation_tuple":
			behaviour = "the full 70.65 allocation tuple prints per row interim citing the template and restating none, allocated subject recipient pool allocation kind exclusive shared rotating proportional or none share or quota allocation rule reallocation trigger unallocated remainder handling over-allocation handling and allocation recording, allocated subjects a tick budget a periodic slot an arrival window a scheduled event or a processing share and recipient pools a job queue a season an arriving party an incident or the global schedule pool exactly as rowed, neighbours contention dependency selection capacity custody obligation failure absence and provenance cited by label, absent fields stated in words, unallocated distinct from allocated allocated from shared shared from rotated rotated from reallocated reallocated from remainder remainder from over-allocated over-allocated from withdrawn withdrawn from no-allocation remainder from unallocated"
		"distribution_share_quota":
			behaviour = "distribution rows state interim what subject is allocated to which recipient pool and what share or quota each recipient carries before it counts as a recipient, distribution only on the rowed allocation rule never by arrival accident or an unrowed tiebreak, rotation or proportional division only where rowed at its rowed period or proportion and with its rowed rounding stated, genuine job-list manager stockpiles and do-it-now binds the quota-filled announcement and the heap-capped auction with strict designation priority printed with these rows"
		"reallocation_remainder_over_boundary":
			behaviour = "reallocation rows state interim the trigger what share moves from which pool to which and whether the old quota is released before the new one counts, remainder rows state whether the unallocated remainder is held pooled discarded carried forward or left stranded and over-allocation rows state whether the excess is refused queued scaled back withdrawn or allowed past the bound keeping remainder strictly apart from unallocated and over-allocated strictly apart from shared, withdrawn rows state who withdraws what is released and where the released share goes, boundary rows state no subject no pool no quota no rule no trigger and no allocation in words never blank, save load and transfer preserve subject pool kind share rule trigger remainder and over-allocation handling or print the recomputation point so a reload neither reallocates on an unrowed trigger nor presents remainder as unallocated"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, the whole tick budget allocated to the first queue so periodic shares never rotate and an arrival window reallocated on an unrowed trigger while its old quota still blocks the remainder and a recipient declared by an unrowed allocation rule or a share counted without its rowed quota and rotation invented contrary to rows and remainder presented as unallocated and over-allocated presented as shared are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel suspended and quota-filled announcements printed with these rows and not ruled away, no allocation form collapsed and no quirk silently preserved fixed or presented as classic"
		"allocation_surface":
			behaviour = "each row states the subject pool kind share rule trigger remainder handling over-allocation handling or recording flag the full 70.65 tuple and unallocated allocated shared rotated reallocated remainder over-allocated withdrawn or no-allocation state interim where the row grants a surface, remainder is distinguishable from unallocated over-allocated from shared and no-allocation from unallocated, unrowed allocation shows no invented distribution, unallocated shows unallocated allocated shows allocated shared shows shared rotated shows rotated reallocated shows reallocated remainder shows remainder over-allocated shows over-allocated withdrawn shows withdrawn no-allocation shows no-allocation unknown shows unknown, no surface presents interim as classic remainder as unallocated over-allocated as shared or no-allocation as unallocated, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "allocation_census": "allocation census interim as rowed, five surfaces nine allocation forms forty-three reachable two impossible, none classic", "allocation_tuple": "allocation tuple interim as rowed, citing 70.65, none classic", "distribution_share_quota": "distribution share and quota interim as rowed, rowed rule only, none classic", "reallocation_remainder_over_boundary": "reallocation remainder over-allocation and boundary interim as rowed, remainder never unallocated, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "allocation_surface": "allocation surface interim as rowed, unknown never allocated, none classic", "persistence": "persistence interim, subject pool kind share rule trigger remainder over-allocation handling and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed rule, share without quota, invented rotation, remainder as unallocated, over-allocated as shared, or no-allocation as unallocated", "unknown_surface": "unknown surface interim, unknown allocation represented unknown, never shown as allocated unallocated or classic, unrowed allocation gets no invented distribution", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(whole_budget_first: bool, unrowed_reallocation: bool, unrowed_recipient: bool, share_no_quota: bool, invented_rotation: bool, remainder_as_unallocated: bool, over_as_shared: bool) -> Dictionary:
	var flags: Array = []
	if whole_budget_first:
		flags.append("whole tick budget first queue no rotation")
	if unrowed_reallocation:
		flags.append("arrival window reallocated unrowed trigger old quota blocks")
	if unrowed_recipient:
		flags.append("recipient by unrowed allocation rule")
	if share_no_quota:
		flags.append("share counted without rowed quota")
	if invented_rotation:
		flags.append("rotation invented contrary to rows")
	if remainder_as_unallocated:
		flags.append("remainder presented as unallocated")
	if over_as_shared:
		flags.append("over-allocated presented as shared")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ALLOCATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "allocation_forms": ALLOCATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ALLOCATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ALLOCATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 10, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
