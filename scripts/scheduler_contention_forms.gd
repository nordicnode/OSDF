class_name SchedulerContentionForms
extends RefCounted
## Prompt 14.75 sole owner: interim
## scheduler contention forms,
## contenders and contested claim,
## priority, arbitration,
## winner/loser, fairness and
## starvation.
## Cites host 14.74, neighbours
## 14.46/14.47, template 70.64,
## registers 140.49/444.46 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_MILITARY, MANAGER_NEW_ORDER
## and the other manager binds,
## D_STOCKPILES and BUILDJOB_NOW,
## so job, military, manager,
## hauling and do-it-now surfaces
## are evidenced in outline;
## announcements pin CANCEL_JOB and
## CONSTRUCTION_SUSPENDED A_D:D_D.
## Research R1 (2026-12-20) pins
## the job auction checked every
## 100 ticks staggered with heap
## cap 2000 and highest value
## winning, designation priority
## 1-7 strict, labour and burrow
## hard gates, and do-it-now
## preempting a non-carrying dwarf
## with the displaced job not
## cancelled. Zero contention,
## arbitration, starvation,
## deadlock or preemption
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic fairness ageing,
## starvation bound, deadlock
## detection, loser compensation
## or contention recording
## evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-248-01-F18-14-75-contention,
## spec VERIFY-69-01-F20-14-75-contention,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-248-01-F18-14-75-contention"
const SPEC_VERIFY := "VERIFY-69-01-F20-14-75-contention"
const GENUINE := {"joblist_bind_evidenced": true, "military_bind_evidenced": true, "manager_binds_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "cancel_suspended_announcements_evidenced": true, "auction_highest_value_evidenced": true, "designation_priority_strict_evidenced": true, "do_it_now_preemption_evidenced": true, "fairness_ageing_evidenced": false, "starvation_bound_evidenced": false, "deadlock_detection_evidenced": false, "loser_compensation_evidenced": false, "shared_contention_kind_evidenced": false, "contention_recording_evidenced": false}
const SURFACES := ["job_assignment_tick", "need_satisfaction_scheduling", "military_schedule", "workshop_order_scheduling", "hauling_assignment", "idle_dwarf_polling"]
const CONTENTION_FORMS := ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"]
const FORMS := ["contention_census", "contention_tuple", "arbitration_winner_loser", "fairness_starvation_deadlock_boundary", "hazard_labelling", "contention_surface"]
const VARIANTS := ["uncontested", "contested", "won", "lost", "queued", "preempted", "starved", "deadlocked", "no_contention"]
const RULES := ["highest_strength", "strict_priority", "earliest_arrival", "round_robin"]
const KINDS := ["exclusive", "shared", "queued", "preemptive", "none"]
static func reachable(surface: String, contention_form: String) -> bool:
	if not SURFACES.has(surface) or not CONTENTION_FORMS.has(contention_form):
		return false
	if surface == "idle_dwarf_polling" and contention_form == "contested_resource_or_claim":
		return false
	if surface == "military_schedule" and contention_form == "winner_loser_outcome":
		return false
	return true
const HAZARDS := {
	"high_priority_class_seizes_every_dwarf": "repaired interim",
	"two_tasks_deadlock_holding_each_other": "repaired interim",
	"winner_by_unrowed_arbitration_rule": "repaired interim",
	"contender_without_claim_strength": "repaired interim",
	"preemption_invented_contrary_to_rows": "repaired interim",
	"queued_presented_as_lost": "repaired interim",
}
## Interim arbitration: rival claims
## are decided only by the rowed
## rule, never by arrival alone
## unless that is the rowed rule;
## a contender without its rowed
## claim strength is refused, and
## an unrowed rule declares no
## winner at all.
static func arbitrate(rule: String, a_strength: int, b_strength: int) -> String:
	if not RULES.has(rule):
		return "arbitration_refused_unrowed_rule_no_winner_stated"
	if a_strength < 0 or b_strength < 0:
		return "arbitration_refused_contender_without_claim_strength_stated"
	if rule == "earliest_arrival":
		return "won_first_contender_by_rowed_earliest_arrival_loser_queued_stated_never_lost"
	if a_strength > b_strength:
		return "won_first_contender_strength_" + str(a_strength) + "_over_" + str(b_strength) + "_loser_queued_stated_never_lost"
	if b_strength > a_strength:
		return "won_second_contender_strength_" + str(b_strength) + "_over_" + str(a_strength) + "_loser_queued_stated_never_lost"
	return "won_earliest_contender_tie_strength_" + str(a_strength) + "_loser_queued_stated_never_lost"
## Interim loser outcome: the loser
## queues, retries, abandons or is
## compensated exactly as stated,
## keeping queued strictly apart
## from lost.
static func loser_outcome(policy: String) -> String:
	match policy:
		"queue":
			return "loser_queued_retains_claim_stated_never_lost"
		"retry":
			return "loser_retries_next_pass_stated_never_lost"
		"abandon":
			return "loser_abandons_claim_stated_lost"
		"compensate":
			return "loser_compensated_claim_released_stated"
	return "refused"
## Interim preemption: only a rowed
## preemptive claim may preempt, at
## a stated cost with stated
## restoration; unrowed preemption
## is refused, never invented.
static func preempt(rowed: bool, cost_ticks: int) -> String:
	if not rowed:
		return "preemption_refused_none_rowed_holder_keeps_claim_stated"
	if cost_ticks < 0:
		return "refused"
	return "preempted_cost_" + str(cost_ticks) + "_ticks_holder_restored_after_stated"
## Interim fairness ageing: waiting
## raises effective strength by a
## stated step per stated interval,
## capped at a stated ceiling, so a
## weaker contender is not starved
## forever by stronger arrivals.
static func effective_strength(strength: int, waited_ticks: int, interval_ticks: int, cap: int) -> String:
	if strength < 0 or waited_ticks < 0 or interval_ticks <= 0 or cap < strength:
		return "refused"
	var eff: int = mini(cap, strength + waited_ticks / interval_ticks)
	return "effective_strength_" + str(eff) + "_from_" + str(strength) + "_waited_" + str(waited_ticks) + "_cap_" + str(cap) + "_stated"
## Interim starvation bound: inside
## the stated bound a contender is
## queued, at or past it starved,
## never merely queued forever and
## never deadlocked.
static func queue_state(waited_ticks: int, starvation_bound: int) -> String:
	if waited_ticks < 0 or starvation_bound <= 0:
		return "refused"
	if waited_ticks >= starvation_bound:
		return "starved_waited_" + str(waited_ticks) + "_past_bound_" + str(starvation_bound) + "_stated_never_deadlocked"
	return "queued_waited_" + str(waited_ticks) + "_inside_bound_" + str(starvation_bound) + "_stated_never_lost"
## Interim deadlock: a detected
## cycle yields its weakest claim
## stated, keeping deadlocked
## strictly apart from starved;
## no cycle means no deadlock row
## is invented.
static func deadlock(cycle_length: int, weakest_yields: bool) -> String:
	if cycle_length < 0:
		return "refused"
	if cycle_length < 2:
		return "no_deadlock_no_cycle_stated_never_starved"
	if weakest_yields:
		return "deadlocked_cycle_" + str(cycle_length) + "_weakest_claim_yields_stated_never_starved"
	return "deadlocked_cycle_" + str(cycle_length) + "_unresolved_stated_never_starved"
## Interim boundary rows: absence
## of a contender, a contested
## claim, a priority or an
## arbitration rule is stated in
## words, never blank, and a
## surface with no contention
## prints its no-contention row.
static func boundary(event: String) -> String:
	match event:
		"no_contender":
			return "no_contender_absence_stated_never_blank"
		"no_contested_claim":
			return "no_contested_claim_absence_stated_never_blank"
		"no_priority":
			return "no_priority_absence_stated_never_blank"
		"no_arbitration_rule":
			return "no_arbitration_rule_absence_stated_no_winner_declared"
		"no_contention":
			return "no_contention_kind_none_stated_never_uncontested"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"uncontested":
			return "uncontested_stated_never_contested"
		"contested":
			return "contested_stated_never_won"
		"won":
			return "won_stated_never_lost"
		"lost":
			return "lost_stated_never_queued"
		"queued":
			return "queued_stated_never_preempted"
		"preempted":
			return "preempted_stated_never_starved"
		"starved":
			return "starved_stated_never_deadlocked"
		"deadlocked":
			return "deadlocked_stated_never_no_contention"
		"no_contention":
			return "no_contention_stated_never_uncontested"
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
		"contention_census":
			behaviour = "every surface job assignment tick need satisfaction scheduling military schedule workshop order scheduling hauling assignment and idle dwarf polling crossed with every contention form in the 70.64 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, idle dwarf polling discovers work and holds no contested resource of its own and military schedule rotation assigns duty with no winner or loser, uncontested contested won lost queued preempted starved deadlocked and no-contention variants kept distinct, no row inherits another fields and absence of a contender a contested claim a priority or an arbitration rule is stated never blank, a surface with no contention prints its no-contention row explicitly"
		"contention_tuple":
			behaviour = "the full 70.64 contention tuple prints per row interim citing the template and restating none, contending subjects contested resource or claim contention kind exclusive shared queued preemptive or none claim strength or priority arbitration rule winner and loser outcome queueing and fairness rule starvation or deadlock handling and contention recording, contending subjects a job a dwarf a workshop order a military duty a pressing need or a hauling task exactly as rowed, neighbours synchronisation dependency selection authority capacity obligation failure absence and provenance cited by label, absent fields stated in words, uncontested distinct from contested contested from won won from lost lost from queued queued from preempted preempted from starved starved from deadlocked deadlocked from no-contention queued from starved"
		"arbitration_winner_loser":
			behaviour = "arbitration rows state interim which subjects contend over what resource or claim and what claim strength or priority each carries before it counts as a contender, rival claims decided only by the rowed arbitration rule never by arrival order alone unless that is the rowed rule, winner and loser rows state what each gets what the loser retains and whether the loser queues retries abandons or is compensated keeping queued strictly apart from lost, preemption rows state who may preempt whom at what cost and with what restoration and no preemption occurs where none is rowed, genuine job-list military manager stockpiles and do-it-now binds and the highest-value auction with strict designation priority printed with these rows"
		"fairness_starvation_deadlock_boundary":
			behaviour = "queueing and fairness rows state interim ordering ageing or priority change while waiting capped at a stated ceiling and the starvation bound past which a contender counts as starved rather than merely queued, deadlock rows state how a cycle is detected or avoided and which claim yields keeping starved strictly apart from deadlocked, boundary rows state no contender no contested claim no priority no arbitration rule and no contention in words never blank, save load and transfer preserve subjects claim kind strength arbitration outcome fairness and handling or print the recomputation point so a reload neither declares an unrowed winner nor presents queued as lost"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, one high-priority job class seizing every dwarf so all other work starves with no rowed fairness bound and two scheduled tasks deadlocking each holding a dwarf or resource the other needs and a winner declared by an unrowed arbitration rule or a contender counted without its rowed claim strength and preemption invented contrary to rows and queued presented as lost are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel and suspended announcements printed with these rows and not ruled away, no contention form collapsed and no quirk silently preserved fixed or presented as classic"
		"contention_surface":
			behaviour = "each row states the subjects claim kind strength arbitration outcome fairness handling or recording flag the full 70.64 tuple and uncontested contested won lost queued preempted starved deadlocked or no-contention state interim where the row grants a surface, queued is distinguishable from lost starved from deadlocked and no-contention from uncontested, unrowed contention shows no invented arbitration, uncontested shows uncontested contested shows contested won shows won lost shows lost queued shows queued preempted shows preempted starved shows starved deadlocked shows deadlocked no-contention shows no-contention unknown shows unknown, no surface presents interim as classic queued as lost starved as deadlocked or no-contention as uncontested, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "contention_census": "contention census interim as rowed, six surfaces nine contention forms fifty-two reachable two impossible, none classic", "contention_tuple": "contention tuple interim as rowed, citing 70.64, none classic", "arbitration_winner_loser": "arbitration winner and loser interim as rowed, rowed rule only, none classic", "fairness_starvation_deadlock_boundary": "fairness starvation deadlock and boundary interim as rowed, queued never lost, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "contention_surface": "contention surface interim as rowed, unknown never won, none classic", "persistence": "persistence interim, subjects claim kind strength arbitration outcome fairness handling and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed winner, contender without strength, invented preemption, queued as lost, starved as deadlocked, or no-contention as uncontested", "unknown_surface": "unknown surface interim, unknown contention represented unknown, never shown as won uncontested or classic, unrowed contention gets no invented arbitration", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(seizes_all: bool, deadlock_holds: bool, unrowed_winner: bool, no_strength: bool, invented_preemption: bool, queued_as_lost: bool) -> Dictionary:
	var flags: Array = []
	if seizes_all:
		flags.append("high priority class seizes every dwarf")
	if deadlock_holds:
		flags.append("two tasks deadlock holding each other")
	if unrowed_winner:
		flags.append("winner by unrowed arbitration rule")
	if no_strength:
		flags.append("contender without claim strength")
	if invented_preemption:
		flags.append("preemption invented contrary to rows")
	if queued_as_lost:
		flags.append("queued presented as lost")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CONTENTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "contention_forms": CONTENTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CONTENTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CONTENTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
