class_name SchedulerDependencyForms
extends RefCounted
## Prompt 14.66 sole owner: interim
## scheduler dependency forms,
## prerequisite and satisfaction,
## blocking/unblocking, cascade,
## cycle and waiver. Cites host
## 14.65, neighbours 14.46/14.47,
## template 70.55, registers
## 140.40/444.37 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins MANAGER conditions
## and WORK_ORDER condition binds
## add-item, add-order, item type,
## material, traits, inequality,
## number, delete, order activation,
## reagents and products, so an
## order condition depending on
## another order and on reagent and
## product counts is evidenced;
## announcements pin CANCEL_JOB
## A_D:D_D. Research R1 (2026-12-20)
## pins manager orders validated in
## office before workshop tasks,
## labour as a hard gate regardless
## of skill, and suspended
## construction staying suspended
## until manual unsuspend. Zero
## dependency, prerequisite, waiver,
## cascade or cycle vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20). No classic
## hard/soft/partial/alternative
## kind, satisfaction judging,
## blocking/unblocking trigger,
## cascade on loss, cycle breaking
## or waiver authority evidenced,
## and no invented classic
## behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-239-01-F18-14-66-dependency,
## spec VERIFY-60-01-F20-14-66-dependency,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-239-01-F18-14-66-dependency"
const SPEC_VERIFY := "VERIFY-60-01-F20-14-66-dependency"
const GENUINE := {"work_order_condition_binds_evidenced": true, "order_condition_dependency_evidenced": true, "reagents_products_condition_evidenced": true, "cancel_job_announcements_evidenced": true, "manager_validation_labour_gate_evidenced": true, "dependency_kind_evidenced": false, "satisfaction_judging_evidenced": false, "blocking_unblocking_trigger_evidenced": false, "cascade_on_loss_evidenced": false, "cycle_detection_breaking_evidenced": false, "waiver_substitution_authority_evidenced": false, "dependency_recording_evidenced": false}
const SURFACES := ["job_order_creation", "worker_material_assignment", "priority_queueing_waiting", "completion_cancellation_dependent_orders", "scheduler_persistence_transfer"]
const DEPENDENCY_FORMS := ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"]
const FORMS := ["dependency_census", "dependency_tuple", "creation_assignment", "queueing_completion_cascade", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["satisfied", "unsatisfied", "partially_satisfied", "blocked", "waived", "substituted", "cyclic", "broken", "no_dependency"]
static func reachable(surface: String, dependency_form: String) -> bool:
	if not SURFACES.has(surface) or not DEPENDENCY_FORMS.has(dependency_form):
		return false
	if surface == "job_order_creation" and dependency_form == "cascade_on_prerequisite_loss":
		return false
	if surface == "priority_queueing_waiting" and dependency_form == "dependency_cycle":
		return false
	return true
const HAZARDS := {
	"start_before_prerequisite_satisfied": "repaired interim",
	"waiting_never_unblocks": "repaired interim",
	"cancellation_no_cascade": "repaired interim",
	"cycle_deadlock_silent": "repaired interim",
	"waiver_ungranted_actor": "repaired interim",
	"waived_shown_satisfied": "repaired interim",
}
## Interim satisfaction: a hard
## prerequisite starts only fully
## satisfied, soft starts stated,
## partial starts only with some
## satisfied stated, alternative
## starts with any one satisfied.
## Waived and substituted are
## distinct from satisfied.
static func can_start(kind: String, satisfied: int, required: int) -> String:
	if required < 1 or satisfied < 0 or satisfied > required:
		return "refused"
	match kind:
		"hard":
			if satisfied == required:
				return "start_satisfied"
			return "blocked_unsatisfied_hard"
		"soft":
			if satisfied == required:
				return "start_satisfied"
			return "start_soft_unsatisfied_stated"
		"partial":
			if satisfied == required:
				return "start_satisfied"
			if satisfied > 0:
				return "start_partially_satisfied_stated"
			return "blocked_none_satisfied"
		"alternative":
			if satisfied > 0:
				return "start_alternative_satisfied"
			return "blocked_no_alternative_satisfied"
	return "refused"
static func waiver(actor_authorised: bool, satisfied: bool) -> String:
	if satisfied:
		return "satisfied_not_waived"
	if actor_authorised:
		return "waived_stated_never_satisfied"
	return "waiver_refused_ungranted_actor"
static func substitution(equivalent: bool, satisfied: bool) -> String:
	if satisfied:
		return "satisfied_not_substituted"
	if equivalent:
		return "substituted_stated_never_originally_satisfied"
	return "substitution_refused_not_equivalent"
## Interim blocking: a waiting
## order holds its reserved
## materials stated, re-judges on
## its named trigger only, and
## unblocks exactly when the hard
## prerequisite becomes satisfied.
static func waiting_state(reserved_materials: int, trigger_fired: bool, now_satisfied: bool) -> String:
	if reserved_materials < 0:
		return "refused"
	if trigger_fired and now_satisfied:
		return "unblocked_on_trigger"
	if now_satisfied:
		return "satisfied_awaiting_trigger_stated"
	return "blocked_waiting_holds_" + str(reserved_materials) + "_reserved_stated"
## Interim cascade: cancelling or
## partially completing a depended
## order re-queues its dependents
## stated, never leaves them
## waiting with no cascade, and
## never cascades beyond rowed
## dependents.
static func cascade(event: String, dependents: int) -> String:
	if dependents < 0:
		return "refused"
	match event:
		"completed":
			return "dependents_unblocked_" + str(dependents)
		"cancelled":
			return "dependents_requeued_stated_" + str(dependents)
		"partially_completed":
			return "dependents_partially_satisfied_stated_" + str(dependents)
		"prerequisite_destroyed":
			return "dependents_broken_stated_" + str(dependents)
	return "refused"
## Interim cycle: two orders each
## requiring the other, or an order
## requiring itself, is cyclic
## stated and refused, never a
## silent deadlock; breaking one
## edge restores acyclic stated.
static func cycle_check(edges: Array) -> String:
	for e in edges:
		var pair: Array = e
		if pair.size() != 2:
			return "refused"
		if pair[0] == pair[1]:
			return "cyclic_self_dependency_refused_stated"
		for f in edges:
			var other: Array = f
			if other.size() == 2 and pair[0] == other[1] and pair[1] == other[0] and pair[0] != pair[1]:
				return "cyclic_mutual_dependency_refused_stated"
	return "acyclic_stated"
static func variant_state(variant: String) -> String:
	match variant:
		"satisfied":
			return "satisfied_may_start"
		"unsatisfied":
			return "unsatisfied_blocked_or_soft_stated"
		"partially_satisfied":
			return "partially_satisfied_stated_never_satisfied"
		"blocked":
			return "blocked_waiting_named_trigger"
		"waived":
			return "waived_stated_never_satisfied"
		"substituted":
			return "substituted_stated_never_originally_satisfied"
		"cyclic":
			return "cyclic_refused_stated_never_waiting"
		"broken":
			return "broken_stated_never_waiting"
		"no_dependency":
			return "no_dependency_no_prerequisite_invented"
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
		"dependency_census":
			behaviour = "every surface job and order creation worker and material assignment priority queueing and waiting completion cancellation and dependent orders and scheduler persistence and transfer crossed with start continue and complete transitions and every dependency form in the 70.55 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, creation carries no cascade on prerequisite loss before a dependent exists and priority queueing carries no dependency cycle under a total priority order, satisfied unsatisfied partially-satisfied blocked waived substituted cyclic broken and no-dependency variants kept distinct, no row inherits another fields and no-dependency rows print with no prerequisite invented"
		"dependency_tuple":
			behaviour = "the full 70.55 dependency tuple prints per row interim citing the template and restating none, dependent subject prerequisite and requirement dependency kind hard soft partial or alternative satisfaction state blocking and waiting unblocking trigger cascade on prerequisite loss dependency cycle waiver and substitution of prerequisite and dependency recording, neighbours precedence 35 selection 50 topology 51 authority 52 obligation 53 causality 42 capacity 56 and representation 59 cited by label, together with job order worker material product workshop priority queue position quantity and stored order record, no subject no prerequisite no kind no satisfaction no blocking no trigger no cascade no cycle no waiver-substitution and no recording ruling stated in words where ruled, satisfied distinct from waived and substituted partially-satisfied distinct from blocked cyclic distinct from broken no-dependency distinct from unsatisfied"
		"creation_assignment":
			behaviour = "job and order creation rows state interim workshop material product and quantity prerequisites with a missing-material order blocking at assignment not creation and the manager validation judging satisfiability before workshop tasks, worker and material assignment rows separate labour skill reachable material and hauling prerequisites with labour a hard gate, an equivalent substitute material or worker satisfying stated as substituted never originally satisfied and a taken worker or material blocking stated, genuine work-order condition binds including add-order reagents and products and cancel announcements printed with these rows"
		"queueing_completion_cascade":
			behaviour = "priority queueing and waiting rows state interim priority suspension and repeat prerequisites, a waiting order holding its reserved materials stated against later dependents and re-judging only on its named trigger unblocking exactly when satisfied, completion cancellation and dependent order rows state product quantity and quality facts satisfying a dependent, completion unblocking dependents cancellation re-queueing them stated partial completion partially satisfying them stated and a destroyed prerequisite breaking them stated, never waiting with no cascade and never beyond rowed dependents, persistence rows re-judge stored order assignment and queue prerequisites on load and a mutual product requirement is cyclic refused stated, satisfying withdrawing and substituting prerequisites blocking unblocking cascade cycle formation and breaking and waiver are rowed change events with named actors and triggers, save load and transfer preserve the tuple or print the recomputation point"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, an order starting before its worker material or workshop prerequisite was satisfied a waiting order whose materials and worker arrive but which never unblocks cancellation or partial completion leaving dependent orders waiting with no cascade two orders each requiring the other product into deadlock and a material waiver by an actor the row does not grant are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, waived shown as satisfied likewise repaired, genuine condition binds and announcements printed with these rows and not ruled away, no dependency form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job or order worker and material assignment priority and queue state and dependent order the full 70.55 tuple and satisfied unsatisfied partially-satisfied blocked waived substituted cyclic broken or no-dependency state interim where the row grants a surface, unrowed dependency shows no invented prerequisite, satisfied shows satisfied unsatisfied shows unsatisfied partially-satisfied shows partially-satisfied blocked shows blocked waived shows waived substituted shows substituted cyclic shows cyclic broken shows broken no-dependency shows no-dependency unknown shows unknown, no surface presents interim as classic blocked or partially-satisfied as satisfied waived or substituted as originally satisfied or cyclic or broken as merely waiting, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "dependency_census": "dependency census interim as rowed, five surfaces ten dependency forms forty-eight reachable two impossible, none classic", "dependency_tuple": "dependency tuple interim as rowed, citing 70.55, none classic", "creation_assignment": "creation and assignment interim as rowed, blocks at assignment labour hard gate substitute stated, none classic", "queueing_completion_cascade": "queueing completion and cascade interim as rowed, holds reserved unblocks on trigger cascade stated cycle refused, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never satisfied, none classic", "persistence": "persistence interim, prerequisite kind satisfaction blocking trigger cascade cycle waiver and recording carried across pause save load retire transform transfer and re-judged on load, never starting unsatisfied hard never unblocking, leaving dependents without cascade, deadlocking silently or waiving ungranted", "unknown_surface": "unknown surface interim, unknown dependency represented unknown, never shown as satisfied waived substituted or classic, unrowed dependency gets no invented prerequisite", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(start_unsatisfied: bool, never_unblocks: bool, no_cascade: bool, cycle_deadlock: bool, waiver_ungranted: bool, waived_as_satisfied: bool) -> Dictionary:
	var flags: Array = []
	if start_unsatisfied:
		flags.append("start before prerequisite satisfied")
	if never_unblocks:
		flags.append("waiting never unblocks")
	if no_cascade:
		flags.append("cancellation no cascade")
	if cycle_deadlock:
		flags.append("cycle deadlock silent")
	if waiver_ungranted:
		flags.append("waiver ungranted actor")
	if waived_as_satisfied:
		flags.append("waived shown satisfied")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in DEPENDENCY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "dependency_forms": DEPENDENCY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * DEPENDENCY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * DEPENDENCY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
