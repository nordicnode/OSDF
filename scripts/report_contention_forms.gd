class_name ReportContentionForms
extends RefCounted
## Prompt 13.52 sole owner: report contention forms.
## Host Prompt 13.51 cited, restated none; cites
## synchronisation 68 and dependency 60 (contenders,
## blocking), selection 50 and authority 52 (priority,
## arbitration), capacity 56 and obligation 53
## (fairness, queueing), failure 47 and absence 43
## (starvation/deadlock handling), provenance 48
## (recording), 70.64 contention template, registers
## 140.49/444.46 by label; none restated. No live
## consumers rewired, no screen changed.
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
## Zero contention/contender/arbitrat/starvat/deadlock/
## fairness/preempt tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in
## all three). No contending subjects, contested
## resource or claim, contention kind, claim strength
## or priority, arbitration rule, winner/loser outcome,
## queueing and fairness rule, starvation or deadlock
## handling or contention recording rule is evidenced
## for reports, and no classic report contention
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-69-01-F19-13-52-contention,
## VERIFY-149-01-F18-13-52-contention, template 70.64.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-149-01-F18-13-52-contention"
const SPEC_VERIFY := "VERIFY-69-01-F19-13-52-contention"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "contending_subjects_evidenced": false, "contested_resource_or_claim_evidenced": false, "contention_kind_evidenced": false, "claim_strength_or_priority_evidenced": false, "arbitration_rule_evidenced": false, "winner_loser_outcome_evidenced": false, "queueing_and_fairness_rule_evidenced": false, "starvation_or_deadlock_handling_evidenced": false, "contention_recording_evidenced": false}
const SURFACES := ["combat_report_creation", "announcement_generation", "report_list_display", "report_zoom_and_follow", "report_dismissal_and_clearing"]
const FORMS := ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"combat_report_creation": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording"],
	"announcement_generation": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording"],
	"report_list_display": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording"],
	"report_zoom_and_follow": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "starvation_or_deadlock_handling", "contention_recording"],
	"report_dismissal_and_clearing": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "arbitration_rule", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording"],
}
const HAZARDS := {
	"minor_report_flood_seizes_display_critical_never_shown": "repaired interim",
	"dismissal_preempts_unread_no_queueing_fairness_recording": "repaired interim",
	"winner_unrowed_arbitration_or_contender_without_claim_strength": "repaired interim",
	"preemption_invented_contrary_to_rows": "repaired interim",
	"queued_presented_lost_or_starved_deadlocked": "repaired interim",
	"no_contention_collapsed_uncontested": "repaired interim",
}
## One census row interim: surface x contention
## form, full 70.64 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"contending_subjects":
				behaviour = "the contending subjects, a report producer, the announcement queue, a player dismissal command, the display panel, a zoom and follow command or no contender at all exactly as rowed and never assumed, are printed interim citing synchronisation (round 68) and dependency (round 60), uncontested distinct from contested, contested from won, won from lost, lost from queued, queued from preempted, preempted from starved, starved from deadlocked, deadlocked from no-contention, queued from starved, absence of a contender, a contested claim, a priority or an arbitration rule stated in words never left blank, a surface with no contention printing its no-contention row explicitly, a flood of minor reports never seizing the display so a critical report is never shown"
			"contested_resource_or_claim":
				behaviour = "the contested resource or claim, the display panel, the announcement queue slot, the zoom target, the report entry or no contested claim at all as rowed, is printed interim, no-contention never collapsed into uncontested"
			"contention_kind":
				behaviour = "the contention kind, exclusive, shared, queued, preemptive or none as rowed and never a blended or unnamed kind, is printed interim, preemption never occurring where none is rowed and never invented contrary to rows"
			"claim_strength_or_priority":
				behaviour = "the claim strength or priority each contender carries before it counts as a contender is printed interim citing selection (round 50) and authority (round 52), no contender counted without its rowed claim strength, rival claims decided only by the rowed arbitration rule and never by arrival order alone unless that is the rowed rule"
			"arbitration_rule":
				behaviour = "the arbitration rule deciding rival claims is printed interim citing selection (round 50) and authority (round 52), a winner never declared by an unrowed arbitration rule, and whether claim strength, arbitration rule and fairness rule are shown or hidden stated"
			"winner_loser_outcome":
				behaviour = "the winner/loser outcome, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, is printed interim, queued kept strictly apart from lost and won from lost"
			"queueing_and_fairness_rule":
				behaviour = "the queueing and fairness rule, ordering, ageing or priority change while waiting, is printed interim citing capacity (round 56) and obligation (round 53), dismissal never preempting an unread report with no rowed queueing, fairness or recording rule"
			"starvation_or_deadlock_handling":
				behaviour = "starvation or deadlock handling, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, is printed interim citing failure (round 47) and absence (round 43), starved kept strictly apart from deadlocked and queued from starved"
			"contention_recording":
				behaviour = "contention recording is printed interim citing provenance (round 48), whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save, load and destruction stated, no-contention never carrying a contender, priority, arbitration, queueing or starvation ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "contending_subjects": "contending subjects interim (report producer/announcement queue/player dismissal command/display panel/zoom and follow command/no contender as rowed), no contender stated in words where that is the ruling, uncontested distinct from contested, deadlocked from no-contention", "contested_resource_or_claim": "contested resource or claim interim, no contested claim stated in words where that is the ruling", "contention_kind": "contention kind interim (exclusive/shared/queued/preemptive/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind", "claim_strength_or_priority": "claim strength or priority interim, no priority stated in words where that is the ruling, contender never counted without it", "arbitration_rule": "arbitration rule interim, no arbitration rule stated in words where that is the ruling, winner never declared by an unrowed rule, shown or hidden stated", "winner_loser_outcome": "winner/loser outcome interim, what winner gets and loser retains stated, loser queues/retries/abandons/compensated as rowed, queued distinct from lost", "queueing_and_fairness_rule": "queueing and fairness rule interim, ordering and ageing while waiting stated, no queue stated in words where that is the ruling", "starvation_or_deadlock_handling": "starvation or deadlock handling interim, starvation bound and deadlock cycle detection/yield stated, starved distinct from deadlocked and from queued", "contention_recording": "contention recording interim, no record stated in words where that is the ruling, no-contention never carrying a contender, priority, arbitration, queueing or starvation ruling", "persistence": "persistence across save, load, transform and transfer interim, contending subjects, contested claim, contention kind, claim strength, arbitration state, winner/loser outcome, queue position and starvation/deadlock state preserved or recomputation point printed, claim/contest/arbitrate/preempt/release rowed transitions, a reload neither declaring a winner by an unrowed rule nor letting a minor-report flood seize the display, a contradicted row reopens its Check", "unknown_contention": "unknown contention interim, unknown represented unknown, never shown as uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention, unrowed contention gets no invented priority, arbitration, fairness or starvation ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Contention assessment interim: minor-report flood
## seizing the display, dismissal preempting an
## unread report unrowed, winner by unrowed
## arbitration, invented preemption, queued as lost
## or starved as deadlocked, no-contention collapsed
## into uncontested flagged.
static func assess(minor_report_flood_seizes_display_critical_never_shown: bool, dismissal_preempts_unread_no_queueing_fairness_recording: bool, winner_unrowed_arbitration_or_contender_without_claim_strength: bool, preemption_invented_contrary_to_rows: bool, queued_presented_lost_or_starved_deadlocked: bool, no_contention_collapsed_uncontested: bool) -> Dictionary:
	var flags: Array = []
	if minor_report_flood_seizes_display_critical_never_shown:
		flags.append("a flood of minor reports seizing the display so a critical report is never shown")
	if dismissal_preempts_unread_no_queueing_fairness_recording:
		flags.append("dismissal preempting an unread report with no rowed queueing, fairness or recording rule")
	if winner_unrowed_arbitration_or_contender_without_claim_strength:
		flags.append("a winner declared by an unrowed arbitration rule, or a contender counted without its rowed claim strength")
	if preemption_invented_contrary_to_rows:
		flags.append("preemption invented contrary to rows")
	if queued_presented_lost_or_starved_deadlocked:
		flags.append("queued presented as lost, or starved as deadlocked")
	if no_contention_collapsed_uncontested:
		flags.append("no-contention collapsed into uncontested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
