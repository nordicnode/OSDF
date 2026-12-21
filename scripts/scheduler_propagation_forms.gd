class_name SchedulerPropagationForms
extends RefCounted
## Prompt 14.72 sole owner: interim
## scheduler propagation forms,
## source and medium, spread
## rule, reach, speed,
## attenuation, barrier and
## extinction. Cites host 14.71,
## neighbours 14.46/14.47,
## template 70.61, registers
## 140.46/444.43 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## BUILDJOB add/cancel and
## D_STOCKPILES binds, so a
## designation, workshop order or
## stockpile need seeding jobs
## into a job list, workshop
## queue or hauling network is
## evidenced in outline;
## announcements pin CANCEL_JOB
## and DIG_CANCEL_WARM/DAMP
## A_D:D_D:P:R. Research R1
## (2026-12-20) pins the job
## auction checked every 100
## ticks staggered with heap cap
## 2000, manager orders validated
## in the office before workshop
## tasks, stockpiles stopping
## fetch jobs when there is no
## path, and the burrow
## accept-cancel-retake loop.
## Zero propagation, attenuation,
## extinction, diffusion, barrier
## or amplification vocabulary in
## genuine interface, d_init,
## init and announcements text
## (grep verified 2026-12-20;
## spread hits are spatter and
## rumor only). No classic spread
## rule, reach, speed,
## attenuation, barrier,
## amplification, extinction or
## recording rule evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-245-01-F18-14-72-propagation,
## spec VERIFY-66-01-F20-14-72-propagation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-245-01-F18-14-72-propagation"
const SPEC_VERIFY := "VERIFY-66-01-F20-14-72-propagation"
const GENUINE := {"joblist_buildjob_binds_evidenced": true, "stockpile_binds_evidenced": true, "cancel_announcements_evidenced": true, "auction_cadence_heap_evidenced": true, "manager_validation_evidenced": true, "stockpile_no_path_stop_evidenced": true, "burrow_cancel_loop_evidenced": true, "spread_rule_evidenced": false, "reach_evidenced": false, "speed_evidenced": false, "attenuation_evidenced": false, "barrier_evidenced": false, "amplification_evidenced": false, "extinction_evidenced": false, "propagation_recording_evidenced": false}
const SURFACES := ["job_scheduling_assignment", "workshop_construction_queueing", "hauling_task_creation", "cancellation_requeueing", "scheduled_pause_save_load"]
const PROPAGATION_FORMS := ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end", "propagation_recording"]
const FORMS := ["propagation_census", "propagation_tuple", "originate_spread_attenuate", "barrier_amplify_extinct", "hazard_labelling", "propagation_surface"]
const VARIANTS := ["propagating", "contained", "blocked", "attenuating", "amplifying", "diffusing", "directed", "extinct", "latent", "no_propagation"]
const SOURCES := ["designation", "workshop_order", "stockpile_need", "cancellation_command"]
const MEDIUMS := ["job_list", "workshop_queue", "hauling_network", "worker_assignment"]
static func reachable(surface: String, propagation_form: String) -> bool:
	if not SURFACES.has(surface) or not PROPAGATION_FORMS.has(propagation_form):
		return false
	if surface == "cancellation_requeueing" and propagation_form == "amplification":
		return false
	return true
const HAZARDS := {
	"designation_spawns_duplicates": "repaired interim",
	"cancelled_tasks_keep_propagating": "repaired interim",
	"extinct_resumes_after_reload": "repaired interim",
	"latent_discarded_as_extinct": "repaired interim",
	"blocked_presented_propagating": "repaired interim",
	"contained_presented_extinct": "repaired interim",
}
## Interim origination: only a
## rowed source seeding through
## a rowed medium starts spread,
## one source spawns exactly the
## single rowed job rather than
## duplicates across every queue,
## and an unrowed source or
## medium is refused stated.
static func originate(source: String, medium: String, spawned: int) -> String:
	if spawned < 0:
		return "refused"
	if not SOURCES.has(source):
		return "origination_refused_unrowed_source_stated"
	if not MEDIUMS.has(medium):
		return "origination_refused_unrowed_medium_stated"
	if spawned == 0:
		return "no_propagation_source_" + source + "_spawned_none_stated"
	if spawned > 1:
		return "duplicate_spawn_" + str(spawned) + "_refused_single_rowed_job_stated"
	return "propagating_from_" + source + "_through_" + medium + "_single_job_stated"
## Interim spread: strength
## attenuates by a stated
## permille each step, reach is
## a stated number of steps, and
## spread past its reach or
## attenuated to nothing is
## extinct stated, never
## silently extended.
static func spread(strength: int, distance: int, attenuation_permille: int, reach: int) -> String:
	if strength < 0 or distance < 0 or attenuation_permille < 0 or attenuation_permille > 1000 or reach < 0:
		return "refused"
	if distance > reach:
		return "extinct_past_reach_" + str(reach) + "_distance_" + str(distance) + "_stated"
	var remaining := strength
	for i in distance:
		remaining = remaining * (1000 - attenuation_permille) / 1000
	if remaining <= 0:
		return "extinct_attenuated_to_nothing_distance_" + str(distance) + "_stated"
	if attenuation_permille > 0 and distance > 0:
		return "attenuating_strength_" + str(remaining) + "_distance_" + str(distance) + "_stated"
	return "propagating_strength_" + str(remaining) + "_distance_" + str(distance) + "_stated"
## Interim speed: spread advances
## one step per stated number of
## ticks, arrival is steps times
## that rate, and instant spread
## with no stated rate is refused
## rather than invented.
static func speed(steps: int, ticks_per_step: int) -> String:
	if steps < 0 or ticks_per_step < 0:
		return "refused"
	if ticks_per_step == 0:
		return "speed_refused_instant_unrowed_stated"
	return "arrives_after_" + str(steps * ticks_per_step) + "_ticks_rate_" + str(ticks_per_step) + "_per_step_stated"
## Interim barrier: a locked
## door, burrow boundary or
## missing path blocks spread
## stated, containment holds
## spread in place without ending
## it, and neither is presented
## as propagating or extinct.
static func barrier(kind: String) -> String:
	match kind:
		"locked_door", "burrow_boundary", "no_path":
			return "blocked_by_" + kind + "_stated_never_propagating"
		"contained":
			return "contained_held_in_place_stated_never_extinct"
		"open":
			return "passes_open_barrier_stated"
		"none":
			return "no_barrier_absence_stated_never_blank"
	return "barrier_refused_unrowed_stated"
## Interim amplification: a stated
## permille factor strengthens
## spread up to a stated cap with
## the excess stated discarded,
## and amplification is never
## collapsed into attenuation.
static func amplify(strength: int, factor_permille: int, cap: int) -> String:
	if strength < 0 or factor_permille < 0 or cap < 0:
		return "refused"
	if factor_permille < 1000:
		return "amplification_refused_factor_below_unity_is_attenuation_stated"
	var raw := strength * factor_permille / 1000
	if raw > cap:
		return "amplifying_strength_" + str(cap) + "_capped_excess_" + str(raw - cap) + "_discarded_stated"
	return "amplifying_strength_" + str(raw) + "_factor_" + str(factor_permille) + "_permille_stated"
## Interim extinction and latency:
## cancellation, completion or a
## vanished source extinguishes
## spread and extinct spread
## never resumes after reload,
## while latent spread is dormant
## and resumes only on its named
## trigger, never discarded as
## extinct.
static func extinct(state: String, trigger_fired: bool) -> String:
	match state:
		"cancelled", "completed", "source_vanished":
			return "extinct_" + state + "_stated_never_resumes_after_reload"
		"latent":
			if trigger_fired:
				return "latent_trigger_fired_resumes_stated_never_extinct"
			return "latent_dormant_awaiting_trigger_stated_never_extinct"
		"propagating":
			return "propagating_stated_never_extinct"
	return "extinction_refused_unrowed_state_stated"
## Interim boundary rows: no
## source, no medium, no barrier
## and no extinction path are
## stated in words, never blank,
## and a surface with no
## propagation prints its
## no-propagation row explicitly.
static func boundary(event: String) -> String:
	match event:
		"no_source":
			return "no_source_absence_stated_never_blank"
		"no_medium":
			return "no_medium_absence_stated_never_blank"
		"no_barrier":
			return "no_barrier_absence_stated_never_blank"
		"no_extinction_path":
			return "no_extinction_path_absence_stated_never_blank"
		"no_propagation":
			return "no_propagation_stated_never_propagating"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"propagating":
			return "propagating_stated_never_contained"
		"contained":
			return "contained_stated_never_extinct"
		"blocked":
			return "blocked_stated_never_propagating"
		"attenuating":
			return "attenuating_stated_never_amplifying"
		"amplifying":
			return "amplifying_stated_never_attenuating"
		"diffusing":
			return "diffusing_stated_never_directed"
		"directed":
			return "directed_stated_never_diffusing"
		"extinct":
			return "extinct_stated_never_latent"
		"latent":
			return "latent_stated_never_extinct"
		"no_propagation":
			return "no_propagation_stated_never_propagating"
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
		"propagation_census":
			behaviour = "every surface job scheduling and assignment workshop and construction queueing hauling task creation cancellation and requeueing and scheduled work across pause save and load crossed with every propagation form in the 70.61 tuple interim, fifty-five combinations fifty-four reachable one impossible printed impossible, cancellation extinguishes rather than amplifies so it carries no amplification, propagating contained blocked attenuating amplifying diffusing directed extinct latent and no-propagation variants kept distinct, no row inherits another fields and absence of a source a medium a barrier or an extinction path is stated never blank"
		"propagation_tuple":
			behaviour = "the full 70.61 propagation tuple prints per row interim citing the template and restating none, propagating subject source or origin medium or carrier spread rule direction or reach speed or rate attenuation or decay with distance or time barrier or blocking amplification extinction or end condition and propagation recording, neighbours causality custody topology granularity measurement feedback boundary capacity lifecycle absence and provenance cited by label, absent fields stated in words, propagating distinct from contained contained from blocked blocked from attenuating attenuating from amplifying amplifying from diffusing diffusing from directed directed from extinct extinct from latent latent from no-propagation contained from extinct blocked from propagating latent from extinct"
		"originate_spread_attenuate":
			behaviour = "origination rows name interim designation workshop order stockpile need and cancellation command as rowed sources and job list workshop queue hauling network and worker assignment as rowed mediums and refuse unrowed sources or mediums stated, one source spawns exactly the single rowed job never duplicates across every queue, spread rows state strength attenuating by a stated permille each step inside a stated reach with spread past its reach or attenuated to nothing extinct stated, speed rows state one step per stated number of ticks with instant unrowed spread refused, genuine job-list build-job and stockpile binds printed with these rows"
		"barrier_amplify_extinct":
			behaviour = "barrier rows state interim a locked door burrow boundary or missing path blocking spread stated and containment holding spread in place without ending it, neither presented as propagating or extinct, amplification rows state a stated permille factor strengthening spread to a stated cap with the excess stated discarded and a factor below unity refused as attenuation never collapsed, extinction rows state cancellation completion or a vanished source extinguishing spread that never resumes after reload while latent spread stays dormant and resumes only on its named trigger, save load and transfer preserve source identity current reach accumulated attenuation latency and barrier state or print the recomputation point so a reload neither restarts extinct spread nor extends live spread beyond its rowed reach"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, one designation spawning duplicate jobs across every queue instead of the single rowed job a cancelled job tasks continuing to propagate to workers after cancellation was rowed as extinction spread resuming after save and load from a source already rowed extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, blocked presented as propagating and contained presented as extinct likewise repaired, genuine cancel announcements and the burrow cancel loop printed with these rows and not ruled away, no propagation form collapsed and no quirk silently preserved fixed or presented as classic"
		"propagation_surface":
			behaviour = "each row states the propagating subject source medium reach speed attenuation barrier amplification extinction or recording flag the full 70.61 tuple and propagating contained blocked attenuating amplifying diffusing directed extinct latent or no-propagation state interim where the row grants a surface, a blocked or contained queue is distinguishable from a propagating one and source reach attenuation and extinction show where rowed, unrowed propagation shows no invented spread, propagating shows propagating contained shows contained blocked shows blocked attenuating shows attenuating amplifying shows amplifying diffusing shows diffusing directed shows directed extinct shows extinct latent shows latent no-propagation shows no-propagation unknown shows unknown, no surface presents interim as classic blocked as propagating contained as extinct latent as extinct amplifying as attenuating or no-propagation as propagating, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "propagation_census": "propagation census interim as rowed, five surfaces eleven propagation forms fifty-four reachable one impossible, none classic", "propagation_tuple": "propagation tuple interim as rowed, citing 70.61, none classic", "originate_spread_attenuate": "originate spread and attenuate interim as rowed, single job stated reach, none classic", "barrier_amplify_extinct": "barrier amplify and extinct interim as rowed, capped excess stated, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "propagation_surface": "propagation surface interim as rowed, unknown never propagating, none classic", "persistence": "persistence interim, propagating subject source medium spread rule reach speed attenuation barrier amplification extinction and recording carried across pause save load retire transform transfer and re-judged on load, never duplicate spawn, cancelled propagation, extinct resume, latent discard, blocked as propagating, or contained as extinct", "unknown_surface": "unknown surface interim, unknown propagation represented unknown, never shown as propagating extinct or classic, unrowed propagation gets no invented spread", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(duplicate_spawn: bool, cancelled_continues: bool, extinct_resumes: bool, latent_discarded: bool, blocked_propagating: bool, contained_extinct: bool) -> Dictionary:
	var flags: Array = []
	if duplicate_spawn:
		flags.append("designation spawns duplicates")
	if cancelled_continues:
		flags.append("cancelled tasks keep propagating")
	if extinct_resumes:
		flags.append("extinct resumes after reload")
	if latent_discarded:
		flags.append("latent discarded as extinct")
	if blocked_propagating:
		flags.append("blocked presented propagating")
	if contained_extinct:
		flags.append("contained presented extinct")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in PROPAGATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "propagation_forms": PROPAGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * PROPAGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * PROPAGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
