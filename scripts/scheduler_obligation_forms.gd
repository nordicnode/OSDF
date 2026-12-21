class_name SchedulerObligationForms
extends RefCounted
## Prompt 14.59 sole owner: interim
## scheduler obligation forms,
## whether jobs/manager orders
## oblige completion, cancellation
## effect and breach/excuse on
## starved jobs. Cites host 14.58,
## neighbours 14.46/14.47,
## template 70.48, registers
## 140.33/444.30 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt is created.
## Genuine evidence first: research
## R1/R4 (2026-12-20) pin manager
## orders validated in office,
## repeating orders checked on
## schedule, mandates with a
## timeout counter pair and expiry
## sentencing skill-appropriate
## dwarves (14.48 staged), workers
## cancelling for needs, and
## construction suspension. Shipped
## interface pins D_JOBLIST and
## BUILDJOB add/cancel/promote/now/
## repeat/suspend/profile binds;
## announcements pin CANCEL_JOB,
## NEW_MANDATE, NEW_WORK_MANDATE
## and MANDATE_ENDS, all A_D:D_D.
## Zero obligation, obligor, breach,
## excuse, sanction or duty
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic duty source, obligor,
## deadline, discharge, breach,
## excuse, sanction, delegation or
## transfer rule for queued jobs
## evidenced.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-232-01-F18-14-59-obligation,
## spec VERIFY-53.20-14-59-obligation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-232-01-F18-14-59-obligation"
const SPEC_VERIFY := "VERIFY-53.20-14-59-obligation"
const GENUINE := {"manager_validates_orders_evidenced": true, "mandate_timeout_expiry_sentencing_evidenced": true, "worker_cancels_for_needs_evidenced": true, "construction_suspension_evidenced": true, "buildjob_cancel_promote_now_repeat_suspend_binds_evidenced": true, "cancel_job_mandate_announcements_evidenced": true, "queued_job_obliges_completion_evidenced": false, "duty_source_obligor_obligee_evidenced": false, "breach_excuse_sanction_starved_job_evidenced": false, "cancellation_discharges_duty_evidenced": false, "delegation_substitution_transfer_evidenced": false, "conflicting_duty_resolution_evidenced": false}
const SURFACES := ["job_creation_assignment", "hauling", "workshop_jobs", "cancellations"]
const OBLIGATION_FORMS := ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "transfer_inheritance", "conflicting_duties", "player_simulation_boundary"]
const FORMS := ["obligation_census", "obligation_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["fulfilled", "pending", "overdue", "breached", "excused", "discharged", "transferred", "no_obligation"]
static func reachable(surface: String, obligation_form: String) -> bool:
	if not SURFACES.has(surface) or not OBLIGATION_FORMS.has(obligation_form):
		return false
	if surface == "cancellations" and obligation_form == "duty_source":
		return false
	if surface == "cancellations" and obligation_form == "delegation_substitution":
		return false
	return true
const HAZARDS := {
	"queued_job_binding_worker_never_assigned": "repaired interim",
	"cancelled_job_still_enforced": "repaired interim",
	"starved_job_sanctioned_missing_materials": "repaired interim",
	"mandate_deadline_missed_no_obligor_named": "repaired interim",
	"unknown_obligation_shown_binding": "repaired interim",
	"fulfilled_shown_discharged_or_breached_shown_excused": "repaired interim",
}
## Interim duty on queueing: a
## queued job only offers work and
## binds nobody until a worker is
## assigned; assignment names that
## worker obligor; a mandate names
## its office obligor at issue;
## no source is no-obligation in
## words, unknown never binding.
static func duty_on_queue(source: String, assigned: bool) -> String:
	match source:
		"player_designation", "manager_order", "simulation_generated":
			return "obligor_assigned_worker" if assigned else "offer_no_obligor_yet"
		"mandate":
			return "obligor_named_office"
		"none":
			return "no_obligation"
		"unknown":
			return "unknown_not_binding"
	return "refused"
## Interim state: fulfilment at or
## before the deadline is fulfilled,
## after it breached-then-fulfilled
## never plain fulfilled; pending
## strictly before deadline, overdue
## at or after it; cancellation by
## the issuer discharges, excuse and
## transfer keep their own states.
static func obligation_state(event: String, tick: int, deadline_tick: int) -> String:
	if tick < 0 or deadline_tick < 0:
		return "refused"
	match event:
		"fulfilled":
			return "fulfilled" if tick <= deadline_tick else "breached_then_fulfilled"
		"none":
			return "pending" if tick < deadline_tick else "overdue"
		"issuer_cancelled":
			return "discharged"
		"excused":
			return "excused"
		"transferred":
			return "transferred"
		"no_duty":
			return "no_obligation"
		"unknown":
			return "unknown_not_binding"
	return "refused"
## Interim cancellation effect:
## issuer cancellation discharges
## and nothing is enforced after;
## a worker cancelling for needs
## is excused and the duty transfers
## to the re-queued job; missing
## materials, tools or access excuse
## with no sanction; unknown stated.
static func cancellation_effect(actor: String, reason: String) -> String:
	match actor:
		"issuer":
			return "discharged_not_enforced"
		"worker":
			if ["hunger", "thirst", "drowsiness", "strange_mood", "incapacitated"].has(reason):
				return "excused_duty_transfers_to_requeue"
			if ["material_missing", "tool_missing", "access_lost"].has(reason):
				return "excused_no_sanction"
			if reason == "unknown":
				return "unknown_excuse_surfaced"
			return "refused"
		"simulation":
			return "discharged_not_enforced" if reason == "job_invalid" else "refused"
	return "refused"
## Interim breach and sanction: a
## starved job missing materials is
## excused, never sanctioned; a
## mandate deadline missed with a
## named obligor is breached with
## the genuine sentencing route;
## missed with no obligor named is
## refused as a record, never a
## silent breach; repeat-cancel for
## needs excuses every time.
static func breach_sanction(kind: String, obligor_named: bool) -> String:
	match kind:
		"starved_material_missing", "starved_tool_missing", "starved_access_lost":
			return "excused_no_sanction"
		"repeat_cancel_needs":
			return "excused_no_sanction"
		"mandate_deadline_missed":
			return "breached_sanction_named_obligor" if obligor_named else "refused_no_obligor_named"
		"assigned_abandoned_no_excuse":
			return "breached_sanction_named_obligor" if obligor_named else "refused_no_obligor_named"
		"unknown":
			return "unknown_not_binding"
	return "refused"
## Interim delegation and transfer:
## a delegated or substituted duty
## binds its new obligor only when
## named; mandate and office duties
## transfer to the successor on
## death, appointment or absence;
## a personal job duty ends
## excused on death, never inherited
## by an unnamed dwarf.
static func transfer(source: String, event: String, successor_named: bool) -> String:
	if not ["death", "appointment", "absence", "delegation", "substitution", "none"].has(event):
		return "refused"
	match source:
		"mandate", "office":
			if event == "none":
				return "held_by_office"
			return "transferred_to_named_successor" if successor_named else "refused_no_successor_named"
		"assigned_job":
			if event == "death":
				return "excused_ends_with_worker"
			if event in ["delegation", "substitution"]:
				return "transferred_to_named_substitute" if successor_named else "refused_no_substitute_named"
			return "held_by_assigned_worker"
		"unknown":
			return "unknown_not_binding"
	return "refused"
## Interim conflicting duties,
## citing round 35 for which duty
## wins: need over mandate over
## manager order over player job,
## stated once, never by ordering
## accident; equal rank holds.
static func conflicting_duty(first: String, second: String) -> String:
	var rank := {"need": 4, "mandate": 3, "manager_order": 2, "player_job": 1}
	if not rank.has(first) or not rank.has(second):
		return "refused"
	if rank[first] == rank[second]:
		return "conflict_held_equal_rank"
	return "conflict_" + (first if rank[first] > rank[second] else second) + "_wins"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"obligation_census":
			behaviour = "every surface job creation and assignment hauling workshop jobs and cancellations crossed with every obligation form duty source obligor obligee performance standard deadline discharge fulfilment breach default excuse impossibility sanction remedy delegation substitution transfer inheritance on death appointment absence conflicting duties and player-versus-simulation boundary interim, forty-four combinations forty-two reachable two impossible printed impossible, a cancellation creates no new duty source and a cancelled duty is discharged never delegated so those are impossible there, fulfilled pending overdue breached excused discharged transferred and no-obligation variants kept distinct, no row inherits another fields"
		"obligation_tuple":
			behaviour = "the full 70.48 obligation tuple prints per row interim citing the template and restating none, duty source office promise debt contract mandate custom or need obligor and obligee performance standard and deadline discharge fulfilment act breach default definition excuse impossibility sanction remedy delegation substitution transfer inheritance on death appointment absence conflicting-duty resolution player-versus-simulation boundary persistence across save load retire transform transfer and mode transfer unknown and unmapped obligation representation and VERIFY status per row, together with job manager order workshop hauler worker mandate cancellation and fortress identity markers, no duty source recorded no obligor or obligee no standard or deadline no discharge act no breach definition no excuse no sanction remedy no delegation substitution and no transfer inheritance stated in words where ruled, fulfilled distinct from discharged pending from overdue breached from excused transferred from discharged no-obligation from excused"
		"creation_and_assignment":
			behaviour = "creation rows state interim a queued player manager or simulation job only offers work and binds nobody until a worker is assigned, assignment names that worker obligor, a mandate names its office obligor at issue, no source is no-obligation in words and unknown is never binding, fulfilment at or before the deadline is fulfilled and after it breached-then-fulfilled never plain fulfilled, pending strictly before the deadline and overdue at or after it, taking another job transfers or excuses the first duty by the stated conflict rule need over mandate over manager order over player job citing round 35 never by ordering accident and equal rank holds, genuine manager validation mandate timeout and expiry sentencing printed with these rows"
		"hauling_workshop_cancellation":
			behaviour = "hauling and workshop rows state interim the completion standard is the job as issued and missing materials tools or access excuse with no sanction, cancellation rows state issuer cancellation discharges and nothing is enforced after, a worker cancelling for hunger thirst drowsiness strange mood or incapacity is excused and the duty transfers to the re-queued job, a starved job is excused never sanctioned, a mandate deadline missed with a named obligor is breached with the genuine sentencing route and missed with no obligor named is refused as a record never a silent breach, mandate and office duties transfer to a named successor on death appointment or absence a personal job duty ends excused on death and delegation binds only a named substitute, creation fulfilment deadline expiry breach excuse discharge delegation substitution transfer and inheritance are rowed change events with named actors reporters and observers, save load retire transform transfer and mode transfer preserve source obligor obligee standard and deadline or print the recomputation point, unknown obligation unknown never binding"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a queued job treated as binding on a worker never assigned a cancelled job still enforced a starved job sanctioned despite missing materials and a mandate deadline missed with no obligor named each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, unknown shown binding and fulfilled shown discharged or breached shown excused likewise repaired, genuine manager validation mandate announcements and expiry sentencing worker need cancellations construction suspension and job-list and build-job binds printed with these rows and not ruled away, no obligation form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states the job manager order worker workshop and pending cancelled or starved completion duty duty source obligor obligee standard deadline and fulfilled pending overdue breached excused discharged transferred or no-obligation state interim where the row grants a surface, unrowed obligation shows no invented obligor deadline or sanction, fulfilled shows fulfilled discharged shows discharged pending shows pending overdue shows overdue breached shows breached excused shows excused transferred shows transferred no-obligation shows no-obligation unknown shows unknown, no surface presents interim as classic fulfilled as discharged pending as overdue breached as excused transferred as discharged no-obligation as excused or unknown obligation as binding, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "obligation_census": "obligation census interim as rowed, four surfaces eleven obligation forms forty-two reachable two impossible, none classic", "obligation_tuple": "obligation tuple interim as rowed, citing 70.48, none classic", "creation_and_assignment": "creation and assignment interim as rowed, queued offers assignment obliges mandate named, none classic", "hauling_workshop_cancellation": "hauling workshop and cancellation interim as rowed, excuse discharge breach transfer, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, fulfilled discharged breached excused distinct, none classic", "persistence": "persistence interim, source obligor obligee standard deadline and state carried across pause save load retire transform transfer and mode transfer, never reviving a discharged duty or showing unknown as binding", "unknown_surface": "unknown surface interim, unknown obligation represented unknown, never shown as fulfilled breached binding or classic, unrowed obligation gets no invented obligor", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(binding_unassigned: bool, cancelled_enforced: bool, starved_sanctioned: bool, mandate_no_obligor: bool, unknown_binding: bool, forms_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if binding_unassigned:
		flags.append("queued job binding unassigned worker")
	if cancelled_enforced:
		flags.append("cancelled job still enforced")
	if starved_sanctioned:
		flags.append("starved job sanctioned")
	if mandate_no_obligor:
		flags.append("mandate missed with no obligor named")
	if unknown_binding:
		flags.append("unknown shown binding")
	if forms_collapsed:
		flags.append("obligation forms collapsed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in OBLIGATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "obligation_forms": OBLIGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * OBLIGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * OBLIGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
