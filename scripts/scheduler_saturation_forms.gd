class_name SchedulerSaturationForms
extends RefCounted
## Prompt 14.87 sole owner: interim
## scheduler saturation forms,
## saturated subject and source,
## kind, onset, marginal effect,
## cap, overflow, relief, display.
## Cites host 14.86, neighbours
## 14.46/14.47, template 70.76,
## registers 140.61/444.58 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, BUILDJOB_NOW and
## MANAGER_NEW_ORDER; announcements
## pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins job auction
## every 100 ticks staggered, heap
## cap 2000, priority 1-7 strict;
## R11 manager quantity 0 perpetual,
## no 30-job cap. Zero saturation
## or diminishing vocabulary in
## genuine interface, d_init, init
## and announcements (grep verified
## 2026-12-20). Interim candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-260-01-F18-14-87-saturation,
## spec VERIFY-81-01-F20-14-87-saturation,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-260-01-F18-14-87-saturation"
const SPEC_VERIFY := "VERIFY-81-01-F20-14-87-saturation"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_evidenced": true, "saturated_subject_evidenced": false, "saturation_source_evidenced": false, "saturation_kind_evidenced": false, "onset_threshold_evidenced": false, "marginal_effect_rule_evidenced": false, "hard_cap_evidenced": false, "overflow_handling_evidenced": false, "relief_trigger_evidenced": false, "display_rule_evidenced": false, "saturation_recording_evidenced": false}
const SURFACES := ["job_task_queues", "workshop_order_lists", "labour_assignment_entries", "hauling_construction_queues", "scheduled_order_totals"]
const SATURATION_FORMS := ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"]
const FORMS := ["saturation_census", "saturation_tuple", "onset_marginal_rule", "cap_overflow_relief_boundary", "hazard_labelling", "saturation_surface"]
const VARIANTS := ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation"]
static func reachable(surface: String, saturation_form: String) -> bool:
	if not SURFACES.has(surface) or not SATURATION_FORMS.has(saturation_form):
		return false
	if surface == "scheduled_order_totals" and saturation_form == "overflow_handling":
		return false
	if surface == "labour_assignment_entries" and saturation_form == "relief_trigger":
		return false
	return true
const HAZARDS := {
	"saturated_relieved_second_shares_saturation": "repaired interim",
	"overflow_diminishing_after_reload_no_diminishing": "repaired interim",
	"saturated_from_unrowed_source": "repaired interim",
	"capped_by_unrowed_onset": "repaired interim",
	"marginal_effect_invented_contrary_rows": "repaired interim",
	"overflow_presented_as_diminishing": "repaired interim",
	"relieved_presented_as_unsaturated": "repaired interim",
	"no_saturation_collapsed_into_unsaturated": "repaired interim",
}
## Interim onset: load counts only
## from rowed source and kind;
## below onset approaching stated,
## at onset onset stated, never
## diminishing by display accident.
static func onset(source_rowed: bool, kind_rowed: bool, threshold_reached: bool) -> String:
	if not source_rowed:
		return "onset_refused_no_rowed_source_nothing_saturated_stated"
	if not kind_rowed:
		return "onset_refused_no_rowed_kind_nothing_saturated_stated"
	if not threshold_reached:
		return "approaching_onset_unreached_stated_never_onset"
	return "onset_rowed_source_kind_threshold_stated_never_diminishing"
## Interim marginal effect: only
## onset/diminishing diminishes,
## only rowed rule; at hard cap
## saturated stated, full marginal
## effect never kept past onset.
static func diminish(state: String, rule_rowed: bool, at_cap: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["onset", "diminishing"].has(state):
		return "diminish_refused_state_" + state + "_stated_never_diminishing"
	if not rule_rowed:
		return "diminish_refused_no_rowed_rule_case_held_stated_never_diminishing"
	if at_cap:
		return "saturated_rowed_hard_cap_reached_stated_never_diminishing"
	return "diminishing_rowed_marginal_rule_stated_never_saturated"
## Interim overflow: only saturated
## overflows, only rowed handling;
## overflow never diminishing.
static func overflow(state: String, handling_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "saturated":
		return "overflow_refused_state_" + state + "_stated_never_overflow"
	if not handling_rowed:
		return "overflow_refused_no_rowed_handling_held_saturated_stated_never_overflow"
	return "overflow_rowed_handling_stated_never_diminishing"
## Interim relief: only diminishing,
## saturated, overflow or relieving
## relieves, only rowed trigger;
## floor relieved, never unsaturated.
static func relieve(state: String, trigger_rowed: bool, at_floor: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["diminishing", "saturated", "overflow", "relieving"].has(state):
		return "relief_refused_state_" + state + "_stated_never_relieved"
	if not trigger_rowed:
		return "relief_refused_no_rowed_trigger_case_held_stated_never_relieving"
	if at_floor:
		return "relieved_rowed_floor_reached_stated_never_unsaturated"
	return "relieving_rowed_trigger_stated_never_relieved"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_saturated_subject_absence_stated_never_blank"
		"no_source":
			return "no_saturation_source_absence_stated_nothing_saturated"
		"no_kind":
			return "no_saturation_kind_absence_stated_nothing_saturated"
		"no_onset":
			return "no_onset_threshold_absence_stated_never_onset"
		"no_marginal_rule":
			return "no_marginal_effect_rule_absence_stated_never_diminishing"
		"no_cap":
			return "no_hard_cap_absence_stated_never_saturated"
		"no_overflow":
			return "no_overflow_handling_absence_stated_never_overflow"
		"no_relief_trigger":
			return "no_relief_trigger_absence_stated_never_relieved"
		"no_saturation":
			return "no_saturation_surface_row_stated_never_unsaturated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unsaturated":
			return "unsaturated_stated_never_approaching"
		"approaching":
			return "approaching_stated_never_onset"
		"onset":
			return "onset_stated_never_diminishing"
		"diminishing":
			return "diminishing_stated_never_saturated"
		"saturated":
			return "saturated_stated_never_overflow"
		"overflow":
			return "overflow_stated_never_relieving"
		"relieving":
			return "relieving_stated_never_relieved"
		"relieved":
			return "relieved_stated_never_no_saturation"
		"no_saturation":
			return "no_saturation_stated_never_unsaturated"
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
		"saturation_census":
			behaviour = "every surface job and task queues workshop order lists labour assignment entries hauling and construction queues and scheduled order totals crossed with every saturation form in the 70.76 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, scheduled order totals print no overflow handling of their own and labour assignment entries print no relief trigger, unsaturated approaching onset diminishing saturated overflow relieving relieved and no-saturation variants distinct, absence stated never blank, no-saturation row explicit never unsaturated"
		"saturation_tuple":
			behaviour = "the full 70.76 saturation tuple prints per row interim citing template restating none, saturated subject source kind onset threshold marginal-effect rule hard cap overflow handling relief trigger display rule recording, subjects queued job workshop order labour entry hauling task scheduled order, sources order designation labour state workshop category queue setting exactly as rowed, neighbours escalation capacity feedback boundary allocation aggregation failure absence signalling cited by label, absent fields stated, variants distinct"
		"onset_marginal_rule":
			behaviour = "onset and marginal rows state interim what saturates from which source kind and what onset marginal rule and hard cap decide approaching onset diminishing saturated overflow relieving relieved, saturation only rowed rule never display accident or unrowed source, overflow or relieved only where rowed, genuine job-list stockpile do-it-now manager binds heap-capped auction strict priority printed"
		"cap_overflow_relief_boundary":
			behaviour = "cap overflow relief rows state interim relief trigger marginal effect kept reduced withdrawn overflow beyond hard cap handling and relieved rather than relieving, no invented classic threshold, further load held diminished prioritised merged released or left unsaturated exactly as stated, saturated apart from diminishing overflow apart from saturated, boundary absences stated, save load transform transfer preserve tuple or recomputation point, overflow never returns merely diminishing where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, saturated shown for relieved case while second silently shares and overflow returning merely diminishing after save load where no diminishing rowed and unrowed source or onset and marginal effect invented and overflow as diminishing relieved as unsaturated no-saturation as unsaturated ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"saturation_surface":
			behaviour = "each row states subject source kind onset marginal cap overflow relief display recording full 70.76 tuple and variant interim, overflow distinguishable from diminishing relieved from unsaturated no-saturation from unsaturated, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "saturation_census": "saturation census interim, five surfaces ten forms forty-eight reachable two impossible, none classic", "saturation_tuple": "saturation tuple interim citing 70.76, none classic", "onset_marginal_rule": "onset marginal interim rowed source only, none classic", "cap_overflow_relief_boundary": "cap overflow relief interim, overflow never diminishing, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "saturation_surface": "saturation surface interim unknown never saturated, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed source onset invented marginal overflow as diminishing relieved as unsaturated no-saturation as unsaturated", "unknown_surface": "unknown surface interim represented unknown never saturated unsaturated or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("saturated shown relieved second shares saturation")
	if b: flags.append("overflow returned diminishing after reload no diminishing rowed")
	if c: flags.append("saturated from unrowed source")
	if d: flags.append("capped by unrowed onset")
	if e: flags.append("marginal effect invented contrary to rows")
	if f: flags.append("overflow presented as diminishing")
	if g: flags.append("relieved presented as unsaturated")
	if h: flags.append("no-saturation collapsed into unsaturated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SATURATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "saturation_forms": SATURATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SATURATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SATURATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
