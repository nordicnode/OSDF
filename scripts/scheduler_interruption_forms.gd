class_name SchedulerInterruptionForms
extends RefCounted
## Prompt 14.70 sole owner: interim
## scheduler interruption forms,
## source and priority, suspension
## point, saved state, resumption
## and nesting. Cites host 14.69,
## neighbours 14.46/14.47,
## template 70.59, registers
## 140.44/444.41 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins SUSPENDBUILDING,
## BUILDJOB_NOW and
## BUILDJOB_SUSPEND binds;
## announcements pin CANCEL_JOB
## and CONSTRUCTION_SUSPENDED and
## LINKAGE_SUSPENDED, all A_D:D_D,
## plus DIG_CANCEL_WARM/DAMP.
## Research R1 (2026-12-20) pins
## need interruption: a busy dwarf
## keeps working past the early
## thresholds and is pulled off
## only at hunger 65000, thirst
## 35000, drowsiness 65000, job
## cancelled, quittable jobs
## excepted; do-it-now and
## critical tasks preempt a dwarf
## not carrying something and the
## displaced job is not cancelled;
## suspended construction stays
## suspended until manual
## unsuspend, no automatic retest.
## Zero preempt, nesting, resumption
## point, saved-state or
## interruption-cost vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20; the only
## interrupted labels are adventure
## sleep and combat attack). No
## classic suspension point, saved
## state, nesting, cost or
## recording rule evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-243-01-F18-14-70-interruption,
## spec VERIFY-64-01-F20-14-70-interruption,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-243-01-F18-14-70-interruption"
const SPEC_VERIFY := "VERIFY-64-01-F20-14-70-interruption"
const GENUINE := {"suspend_building_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "buildjob_suspend_bind_evidenced": true, "cancel_job_announcement_evidenced": true, "construction_suspended_announcement_evidenced": true, "need_cancel_thresholds_evidenced": true, "do_it_now_preemption_outline_evidenced": true, "manual_unsuspend_evidenced": true, "suspension_point_evidenced": false, "saved_state_evidenced": false, "resumption_point_evidenced": false, "interruption_cost_evidenced": false, "nested_handling_evidenced": false, "interruption_recording_evidenced": false}
const SURFACES := ["job_scheduling_assignment", "need_driven_task_selection", "hauling_dispatch", "workshop_queueing", "idle_worker_handling"]
const INTERRUPTION_FORMS := ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"]
const FORMS := ["interruption_census", "interruption_tuple", "source_priority_suspension", "resumption_nesting", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["running", "interrupted", "preempted", "suspended", "resumed", "restarted", "abandoned", "compensated", "uninterruptible", "no_interruption"]
const SOURCES := ["danger", "need", "order", "cancellation", "incapacity", "destruction", "save_load"]
static func reachable(surface: String, interruption_form: String) -> bool:
	if not SURFACES.has(surface) or not INTERRUPTION_FORMS.has(interruption_form):
		return false
	if surface == "idle_worker_handling" and interruption_form == "state_saved_on_suspension":
		return false
	if surface == "idle_worker_handling" and interruption_form == "nested_interruption_handling":
		return false
	return true
const HAZARDS := {
	"preempted_job_two_workers": "repaired interim",
	"resume_prerequisites_vanished": "repaired interim",
	"abandoned_entry_silently_completes": "repaired interim",
	"unrowed_source_or_priority": "repaired interim",
	"nested_corrupts_outer": "repaired interim",
	"suspended_presented_running": "repaired interim",
}
## Interim interruption decision:
## only rowed sources may
## interrupt; a source strictly
## above the subject priority
## preempts and the displaced job
## is re-queued, never cancelled
## and never held by two workers;
## equal or lower queues; a dwarf
## carrying something is not
## snatched; uninterruptible
## subjects queue every source.
static func interrupt(source: String, source_priority: int, subject_priority: int, carrying: bool, uninterruptible: bool) -> String:
	if not SOURCES.has(source):
		return "interruption_refused_unrowed_source_stated"
	if uninterruptible:
		return "queued_subject_uninterruptible_source_" + source + "_stated"
	if carrying:
		return "queued_worker_carrying_not_snatched_stated"
	if source_priority > subject_priority:
		return "preempted_by_" + source + "_displaced_job_requeued_not_cancelled_one_holder_stated"
	return "queued_source_priority_not_above_subject_stated"
## Genuine need thresholds, interim
## application: a busy dwarf is
## pulled off only at the cancel
## threshold, a quittable job may
## be left at any counter, an idle
## dwarf decides at the early
## threshold stated by the caller.
static func need_interrupt(need: String, counter: int, busy: bool, quittable: bool) -> String:
	var cancel_at := 0
	match need:
		"hunger", "drowsiness":
			cancel_at = 65000
		"thirst":
			cancel_at = 35000
		_:
			return "refused"
	if counter < 0:
		return "refused"
	if not busy:
		return "idle_decides_need_" + need + "_counter_" + str(counter) + "_stated"
	if quittable:
		return "quittable_job_left_for_" + need + "_counter_" + str(counter) + "_stated"
	if counter >= cancel_at:
		return "busy_job_cancelled_at_" + need + "_" + str(cancel_at) + "_stated"
	return "busy_keeps_working_" + need + "_below_" + str(cancel_at) + "_stated"
## Interim suspension: work stops
## only at a rowed point, saved
## progress inputs position and
## claimant are stated exactly,
## nothing invented or lost, and
## suspended construction resumes
## only on manual unsuspend.
static func suspend(point: String, progress_permille: int, inputs_consumed: int) -> String:
	if progress_permille < 0 or progress_permille > 1000 or inputs_consumed < 0:
		return "refused"
	match point:
		"immediately", "safe_boundary":
			return "suspended_at_" + point + "_progress_" + str(progress_permille) + "_inputs_" + str(inputs_consumed) + "_saved_stated"
		"never":
			return "suspension_refused_never_point_stated"
	return "suspension_refused_unrowed_point_stated"
## Interim resumption: trigger and
## prerequisites are rechecked,
## vanished prerequisites refuse
## resumption stated rather than
## resuming into nothing; continue
## keeps saved progress, restart
## discards it stated, compensate
## credits partial work stated,
## abandon closes and never
## completes silently.
static func resume(path: String, trigger: String, prerequisites_met: bool, saved_progress_permille: int) -> String:
	if saved_progress_permille < 0 or saved_progress_permille > 1000:
		return "refused"
	if trigger == "":
		return "resumption_refused_no_trigger_stated"
	if not prerequisites_met:
		return "resumption_refused_prerequisites_vanished_stated_never_resumed"
	match path:
		"continue":
			return "resumed_continue_from_progress_" + str(saved_progress_permille) + "_on_" + trigger + "_stated"
		"restart":
			return "resumed_restart_progress_" + str(saved_progress_permille) + "_discarded_stated"
		"compensate":
			return "compensated_partial_progress_" + str(saved_progress_permille) + "_credited_stated_never_completed"
		"abandon":
			return "abandoned_closed_stated_never_completes"
	return "resumption_refused_unrowed_path_stated"
## Interim nesting: a second
## interruption stacks inside the
## first and resumes last-in
## first-out, depth is capped
## stated, and abandoning the
## outer subject abandons the
## inner stated, never corrupting
## or silently completing it.
static func nest(depth: int, outer_abandoned: bool) -> String:
	if depth < 0:
		return "refused"
	if outer_abandoned:
		return "outer_abandoned_inner_depth_" + str(depth) + "_abandoned_stated_never_completes"
	if depth == 0:
		return "no_nesting_single_suspension_stated"
	if depth > 8:
		return "nesting_refused_depth_" + str(depth) + "_above_cap_8_stated"
	return "nested_depth_" + str(depth) + "_resumes_last_in_first_out_stated"
## Interim interruption cost: the
## path taken states its cost in
## permille of the work, continue
## cheapest, restart dearest, and
## no path is shown costless when
## progress was saved.
static func cost(path: String, saved_progress_permille: int) -> String:
	if saved_progress_permille < 0 or saved_progress_permille > 1000:
		return "refused"
	match path:
		"continue":
			return "cost_continue_50_permille_stated"
		"compensate":
			return "cost_compensate_" + str(1000 - saved_progress_permille) + "_permille_unfinished_stated"
		"restart":
			return "cost_restart_" + str(saved_progress_permille) + "_permille_discarded_stated"
		"abandon":
			return "cost_abandon_" + str(saved_progress_permille) + "_permille_lost_stated"
	return "refused"
## Interim boundary rows: a
## destroyed workshop orphans and
## abandons its queue entry stated,
## a dead holder re-queues the job,
## no interrupting source and no
## resumption path are stated in
## words, never blank.
static func boundary(event: String) -> String:
	match event:
		"workshop_destroyed":
			return "queue_entry_abandoned_stated_never_completes"
		"holder_died":
			return "job_requeued_one_holder_stated"
		"no_source":
			return "no_interrupting_source_absence_stated_never_blank"
		"no_resumption_path":
			return "no_resumption_path_absence_stated_never_blank"
		"no_interruption":
			return "no_interruption_stated_never_interrupted"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"running":
			return "running_stated_never_suspended"
		"interrupted":
			return "interrupted_stated_never_preempted"
		"preempted":
			return "preempted_stated_never_suspended"
		"suspended":
			return "suspended_stated_never_running"
		"resumed":
			return "resumed_stated_never_restarted"
		"restarted":
			return "restarted_stated_never_resumed"
		"abandoned":
			return "abandoned_stated_never_completed"
		"compensated":
			return "compensated_stated_never_abandoned"
		"uninterruptible":
			return "uninterruptible_stated_never_interruptible"
		"no_interruption":
			return "no_interruption_stated_never_running"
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
		"interruption_census":
			behaviour = "every surface job scheduling and assignment need-driven task selection hauling dispatch workshop queueing and idle-worker handling crossed with every interruption form in the 70.59 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, an idle worker has no progress to save and no outer suspension to nest inside, running interrupted preempted suspended resumed restarted abandoned compensated uninterruptible and no-interruption variants kept distinct, no row inherits another fields and absence of an interrupting source a suspension point or a resumption path is stated never blank"
		"interruption_tuple":
			behaviour = "the full 70.59 interruption tuple prints per row interim citing the template and restating none, interruptible subject interruption source preemption priority suspension point state saved on suspension resumption trigger resumption point restart continue compensate or abandon interruption cost nested interruption handling and interruption recording, neighbours failure authority precedence selection lifecycle persistence dependency reversibility cost capacity aggregation provenance and granularity cited by label, absent fields stated in words, running distinct from interrupted interrupted from preempted preempted from suspended suspended from resumed resumed from restarted restarted from abandoned abandoned from compensated uninterruptible from running no-interruption from running"
		"source_priority_suspension":
			behaviour = "source rows name interim danger need order cancellation incapacity destruction and save or load as rowed sources and refuse unrowed sources stated, a source strictly above the subject priority preempts with the displaced job re-queued not cancelled and one holder only, equal or lower queues, a carrying worker is not snatched, uninterruptible subjects queue every source, genuine need thresholds hunger and drowsiness 65000 and thirst 35000 pull a busy dwarf off with the job cancelled and quittable jobs excepted, suspension stops only immediately or at a safe boundary with progress inputs position and claimant saved stated and never at an unrowed point, genuine suspend and do-it-now binds and suspended announcements printed with these rows"
		"resumption_nesting":
			behaviour = "resumption rows name interim the trigger and recheck prerequisites, vanished prerequisites refuse resumption stated, continue keeps saved progress restart discards it stated compensate credits partial work stated never completed and abandon closes stated never completing silently, suspended construction resumes only on manual unsuspend with no automatic retest, nested rows stack a second interruption inside the first resuming last-in first-out to a stated depth cap and abandoning the outer abandons the inner stated, cost rows state continue compensate restart and abandon costs in permille, boundary rows state a destroyed workshop abandons its queue entry and a dead holder re-queues the job, save load and transfer preserve the tuple or print the recomputation point"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a preempted job assigned to two workers at once a suspended assignment resuming after its prerequisites vanish and an abandoned queue entry silently completing are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, work interrupted by an unrowed source or at an unrowed priority nested interruption corrupting the outer suspension and a suspended subject presented as running likewise repaired, genuine binds announcements and need thresholds printed with these rows and not ruled away, no interruption form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the subject source priority suspension point saved state trigger resumption point cost nesting or recording flag the full 70.59 tuple and running interrupted preempted suspended resumed restarted abandoned compensated uninterruptible or no-interruption state interim where the row grants a surface, suspended and abandoned subjects are distinguishable from running ones and the interrupting source and saved progress show where rowed, unrowed interruption shows no invented source, running shows running interrupted shows interrupted preempted shows preempted suspended shows suspended resumed shows resumed restarted shows restarted abandoned shows abandoned compensated shows compensated uninterruptible shows uninterruptible no-interruption shows no-interruption unknown shows unknown, no surface presents interim as classic suspended as running uninterruptible as interruptible abandoned as completed or no-interruption as interrupted, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "interruption_census": "interruption census interim as rowed, five surfaces ten interruption forms forty-eight reachable two impossible, none classic", "interruption_tuple": "interruption tuple interim as rowed, citing 70.59, none classic", "source_priority_suspension": "source priority and suspension interim as rowed, preempt re-queues one holder, none classic", "resumption_nesting": "resumption and nesting interim as rowed, prerequisites rechecked last-in first-out, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never running, none classic", "persistence": "persistence interim, subject source priority suspension point saved state trigger resumption point cost nesting and recording carried across pause save load retire transform transfer and re-judged on load, never two holders, resuming without prerequisites, abandoned completing, unrowed source, nested corruption, or suspended as running", "unknown_surface": "unknown surface interim, unknown interruption represented unknown, never shown as running resumed completed interruptible or classic, unrowed interruption gets no invented source", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(two_workers: bool, resume_vanished: bool, abandoned_completes: bool, unrowed_source: bool, nested_corrupts: bool, suspended_as_running: bool) -> Dictionary:
	var flags: Array = []
	if two_workers:
		flags.append("preempted job two workers")
	if resume_vanished:
		flags.append("resume prerequisites vanished")
	if abandoned_completes:
		flags.append("abandoned entry silently completes")
	if unrowed_source:
		flags.append("unrowed source or priority")
	if nested_corrupts:
		flags.append("nested corrupts outer")
	if suspended_as_running:
		flags.append("suspended presented running")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in INTERRUPTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "interruption_forms": INTERRUPTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * INTERRUPTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * INTERRUPTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
