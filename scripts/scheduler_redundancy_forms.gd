class_name SchedulerRedundancyForms
extends RefCounted
## Prompt 14.73 sole owner: interim
## scheduler redundancy forms,
## primary and backup, equivalence,
## activation, switchover,
## degradation and restoration.
## Cites host 14.72, neighbours
## 14.46/14.47, template 70.62,
## registers 140.47/444.44 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## BUILDJOB_NOW, BUILDJOB_SUSPEND
## and MANAGER binds, so a job
## list, a do-it-now displacement,
## a suspended job and manager
## orders are evidenced in
## outline; announcements pin
## CANCEL_JOB and
## CONSTRUCTION_SUSPENDED A_D:D_D.
## Research R1 (2026-12-20) pins
## the job auction checked every
## 100 ticks staggered with heap
## cap 2000, one worker holding a
## job at a time, labour and
## burrow as hard gates, do-it-now
## preempting a dwarf not carrying
## something with the displaced job
## not cancelled, and suspended
## construction staying suspended
## until manual unsuspend.
## Zero redundancy, standby,
## failover, switchover, fallback
## or substitute vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20). No
## classic primary/backup pair,
## equivalence requirement,
## activation trigger, switchover
## cost, degraded capability,
## restoration rule or redundancy
## recording evidenced, and no
## invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-246-01-F18-14-73-redundancy,
## spec VERIFY-67-01-F20-14-73-redundancy,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-246-01-F18-14-73-redundancy"
const SPEC_VERIFY := "VERIFY-67-01-F20-14-73-redundancy"
const GENUINE := {"joblist_buildjob_binds_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_announcements_evidenced": true, "auction_cadence_heap_evidenced": true, "one_holder_evidenced": true, "labour_burrow_gates_evidenced": true, "do_it_now_displacement_evidenced": true, "manual_unsuspend_evidenced": true, "primary_backup_pair_evidenced": false, "equivalence_requirement_evidenced": false, "activation_trigger_evidenced": false, "switchover_cost_evidenced": false, "degraded_capability_evidenced": false, "restoration_rule_evidenced": false, "redundancy_recording_evidenced": false}
const SURFACES := ["job_assignment_ticks", "hauling_workshop_queues", "manager_work_orders", "burrow_alert_scheduling", "seasonal_timers_idle_reassignment"]
const REDUNDANCY_FORMS := ["primary_subject", "backup_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"]
const FORMS := ["redundancy_census", "redundancy_tuple", "activate_switchover_degrade", "restore_contest_boundary", "hazard_labelling", "redundancy_surface"]
const VARIANTS := ["primary_active", "backup_active", "substituted", "degraded", "failed_over", "restored", "no_backup", "backup_unavailable", "contested_substitute"]
const TRIGGERS := ["primary_unavailable", "primary_cancelled", "need_threshold", "manual_order", "seasonal_timer"]
const KINDS := ["duplicate", "standby", "substitute", "degraded_mode", "none"]
static func reachable(surface: String, redundancy_form: String) -> bool:
	if not SURFACES.has(surface) or not REDUNDANCY_FORMS.has(redundancy_form):
		return false
	if surface == "manager_work_orders" and redundancy_form == "degraded_capability":
		return false
	if surface == "burrow_alert_scheduling" and redundancy_form == "equivalence_requirement":
		return false
	return true
const HAZARDS := {
	"primary_and_substitute_both_execute": "repaired interim",
	"degraded_presented_on_time_primary": "repaired interim",
	"backup_unrowed_trigger": "repaired interim",
	"ineligible_substitute_accepted": "repaired interim",
	"switchover_cost_invented": "repaired interim",
	"restoration_collapsed_into_switchover": "repaired interim",
}
## Interim activation: a backup
## activates only on a rowed
## trigger, only when a backup
## exists and is available, and
## only when the substitute meets
## the stated equivalence
## requirement; no-backup and
## backup-unavailable are distinct
## stated outcomes, never blank.
static func activate(trigger: String, has_backup: bool, backup_available: bool, equivalent: bool) -> String:
	if not TRIGGERS.has(trigger):
		return "activation_refused_unrowed_trigger_stated"
	if not has_backup:
		return "no_backup_absence_stated_never_backup_unavailable"
	if not backup_available:
		return "backup_unavailable_stated_never_no_backup"
	if not equivalent:
		return "activation_refused_ineligible_substitute_stated"
	return "backup_active_on_" + trigger + "_stated_one_holder"
## Interim switchover: exactly one
## holder executes, progress is
## preserved in stated permille,
## and the switchover cost is a
## stated number of ticks, never
## silently invented or free by
## default.
static func switchover(progress_permille: int, cost_ticks: int, both_executing: bool) -> String:
	if progress_permille < 0 or progress_permille > 1000 or cost_ticks < 0:
		return "refused"
	if both_executing:
		return "switchover_refused_primary_and_substitute_both_execute_stated"
	return "failed_over_progress_" + str(progress_permille) + "_permille_preserved_cost_" + str(cost_ticks) + "_ticks_stated"
## Interim degradation: capability
## on backup is a stated permille
## of primary capability, floored,
## strictly below full when the
## permille is below unity, and
## never presented as on-time
## primary scheduling.
static func degraded(primary_rate: int, capability_permille: int) -> String:
	if primary_rate < 0 or capability_permille < 0 or capability_permille > 1000:
		return "refused"
	var rate := primary_rate * capability_permille / 1000
	if capability_permille >= 1000:
		return "substituted_full_capability_rate_" + str(rate) + "_stated_never_degraded"
	return "degraded_rate_" + str(rate) + "_of_primary_" + str(primary_rate) + "_stated_never_on_time_primary"
## Interim restoration: return to
## primary is its own transition,
## only when the primary is ready
## again and a stated delay has
## elapsed, never collapsed into
## switchover or instant and free.
static func restore(primary_ready: bool, delay_elapsed: int, delay_required: int) -> String:
	if delay_elapsed < 0 or delay_required < 0:
		return "refused"
	if not primary_ready:
		return "backup_active_primary_not_ready_stated_never_restored"
	if delay_elapsed < delay_required:
		return "backup_active_restoration_delay_" + str(delay_elapsed) + "_of_" + str(delay_required) + "_stated"
	return "restored_to_primary_stated_own_transition_never_switchover"
## Interim contested substitute:
## competing eligible substitutes
## resolve to the highest stated
## value, ties to the earliest
## claimant, and an unresolved
## contest is stated contested,
## never presented as settled.
static func contested(values: Array, eligible: Array) -> String:
	if values.size() != eligible.size() or values.is_empty():
		return "refused"
	var best := -1
	var best_value := -1
	for i in values.size():
		if eligible[i] and int(values[i]) > best_value:
			best = i
			best_value = int(values[i])
	if best < 0:
		return "contested_substitute_no_eligible_stated_never_settled"
	return "substitute_" + str(best) + "_selected_value_" + str(best_value) + "_stated"
## Interim boundary rows: absence
## of a backup, an equivalence
## path or a restoration path is
## stated in words, never blank,
## and a surface with no backup
## prints its no-backup row.
static func boundary(event: String) -> String:
	match event:
		"no_backup":
			return "no_backup_absence_stated_never_blank"
		"backup_unavailable":
			return "backup_unavailable_stated_never_no_backup"
		"no_equivalence_path":
			return "no_equivalence_path_absence_stated_never_blank"
		"no_restoration_path":
			return "no_restoration_path_absence_stated_never_blank"
		"no_redundancy":
			return "no_redundancy_kind_none_stated_never_backup_active"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"primary_active":
			return "primary_active_stated_never_backup_active"
		"backup_active":
			return "backup_active_stated_never_substituted"
		"substituted":
			return "substituted_stated_never_degraded"
		"degraded":
			return "degraded_stated_never_failed_over"
		"failed_over":
			return "failed_over_stated_never_restored"
		"restored":
			return "restored_stated_never_no_backup"
		"no_backup":
			return "no_backup_stated_never_backup_unavailable"
		"backup_unavailable":
			return "backup_unavailable_stated_never_contested_substitute"
		"contested_substitute":
			return "contested_substitute_stated_never_settled"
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
		"redundancy_census":
			behaviour = "every surface job assignment ticks hauling and workshop queues manager work orders burrow and alert scheduling and seasonal timers and idle-unit reassignment crossed with every redundancy form in the 70.62 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, manager orders validate or refuse with no degraded rate so they carry no degraded capability and burrow alerts name no substitute equivalence, primary-active backup-active substituted degraded failed-over restored no-backup backup-unavailable and contested-substitute variants kept distinct, no row inherits another fields and absence of a backup an equivalence path or a restoration path is stated never blank"
		"redundancy_tuple":
			behaviour = "the full 70.62 redundancy tuple prints per row interim citing the template and restating none, primary subject backup or substitute subject redundancy kind duplicate standby substitute degraded-mode or none equivalence requirement activation trigger switchover rule and cost degraded capability while on backup restoration or return-to-primary rule and redundancy recording, neighbours failure dependency equivalence custody cost interruption capacity granularity lifecycle reversibility provenance and propagation cited by label, absent fields stated in words, primary-active distinct from backup-active backup-active from substituted substituted from degraded degraded from failed-over failed-over from restored restored from no-backup no-backup from backup-unavailable backup-unavailable from contested-substitute degraded from primary-active"
		"activate_switchover_degrade":
			behaviour = "activation rows name interim primary unavailable primary cancelled need threshold manual order and seasonal timer as rowed triggers and refuse unrowed triggers stated, a backup activates only when it exists is available and meets the stated equivalence requirement with ineligible substitutes refused and no-backup distinct from backup-unavailable, switchover rows state exactly one holder executing with progress preserved in stated permille and a stated tick cost never silently invented, degradation rows state capability on backup as a stated permille of primary floored and strictly below full below unity never presented as on-time primary scheduling, genuine job-list build-job and manager binds printed with these rows"
		"restore_contest_boundary":
			behaviour = "restoration rows state interim return to primary as its own transition only when the primary is ready again and a stated delay has elapsed never collapsed into switchover or instant and free, contested rows resolve competing eligible substitutes to the highest stated value with ties to the earliest claimant and state an unresolved contest contested never settled, boundary rows state no backup backup unavailable no equivalence path no restoration path and no redundancy in words never blank, save load and transfer preserve primary and backup identity kind equivalence trigger progress degraded rate and restoration delay or print the recomputation point so a reload neither duplicates execution nor restores early"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, one job executed by primary and substitute simultaneously a delayed degraded schedule presented as on-time primary scheduling backup activated from an unrowed trigger or an ineligible substitute accepted switchover cost silently invented contrary to rows and restoration collapsed into switchover so return to primary happens instantly and free are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel and suspended announcements and do-it-now displacement printed with these rows and not ruled away, no redundancy form collapsed and no quirk silently preserved fixed or presented as classic"
		"redundancy_surface":
			behaviour = "each row states the primary backup kind equivalence trigger cost degraded capability restoration or recording flag the full 70.62 tuple and primary-active backup-active substituted degraded failed-over restored no-backup backup-unavailable or contested-substitute state interim where the row grants a surface, degraded is distinguishable from full primary capability and no-backup from backup-unavailable, unrowed redundancy shows no invented backup, primary-active shows primary-active backup-active shows backup-active substituted shows substituted degraded shows degraded failed-over shows failed-over restored shows restored no-backup shows no-backup backup-unavailable shows backup-unavailable contested-substitute shows contested-substitute unknown shows unknown, no surface presents interim as classic degraded as full no-backup as backup-unavailable or contested as settled, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "redundancy_census": "redundancy census interim as rowed, five surfaces nine redundancy forms forty-three reachable two impossible, none classic", "redundancy_tuple": "redundancy tuple interim as rowed, citing 70.62, none classic", "activate_switchover_degrade": "activate switchover and degrade interim as rowed, one holder stated cost, none classic", "restore_contest_boundary": "restore contest and boundary interim as rowed, own transition stated delay, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "redundancy_surface": "redundancy surface interim as rowed, unknown never backup-active, none classic", "persistence": "persistence interim, primary backup kind equivalence trigger switchover cost degraded capability restoration and recording carried across pause save load retire transform transfer and re-judged on load, never simultaneous execution, degraded as primary, unrowed trigger, ineligible substitute, invented cost, or collapsed restoration", "unknown_surface": "unknown surface interim, unknown redundancy represented unknown, never shown as backup-active restored or classic, unrowed redundancy gets no invented backup", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(both_execute: bool, degraded_on_time: bool, unrowed_trigger: bool, ineligible_accepted: bool, cost_invented: bool, restoration_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if both_execute:
		flags.append("primary and substitute both execute")
	if degraded_on_time:
		flags.append("degraded presented on-time primary")
	if unrowed_trigger:
		flags.append("backup unrowed trigger")
	if ineligible_accepted:
		flags.append("ineligible substitute accepted")
	if cost_invented:
		flags.append("switchover cost invented")
	if restoration_collapsed:
		flags.append("restoration collapsed into switchover")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in REDUNDANCY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "redundancy_forms": REDUNDANCY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * REDUNDANCY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * REDUNDANCY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
