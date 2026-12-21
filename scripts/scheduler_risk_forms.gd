class_name SchedulerRiskForms
extends RefCounted
## Prompt 14.60 sole owner: interim
## scheduler risk forms, hazardous
## assignment and delayed critical
## job exposure, scheduling windows,
## mitigation and residual risk.
## Cites host 14.59, neighbours
## 14.46/14.47, template 70.49,
## registers 140.34/444.31 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: research
## R5 (2026-12-20) pins traffic
## PATH_COST 1:2:5:25 high normal
## low restricted, restricted a
## cost not a prohibition (a dwarf
## enters restricted tiles if a job
## requires it), traffic weighting
## path choice only not job choice
## or standing position, burrows
## confining work, civilian alert
## native. Shipped interface pins
## DESIGNATE_TRAFFIC binds and
## D_BURROWS/D_MILITARY_ALERTS;
## announcements pin CANCEL_JOB
## and DIG_CANCEL_WARM/DAMP
## A_D:D_D:P:R. Zero risk, hazard,
## exposure, mitigation, residual,
## tolerance, probability or
## severity vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20). No classic
## exposure record, warning rule,
## mitigation, residual, acceptance,
## transfer or realised-harm
## attribution for scheduled jobs
## evidenced, and no invented
## classic risk numbers.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-233-01-F18-14-60-risk,
## spec VERIFY-54.20-14-60-risk,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-233-01-F18-14-60-risk"
const SPEC_VERIFY := "VERIFY-54.20-14-60-risk"
const GENUINE := {"traffic_path_cost_1_2_5_25_evidenced": true, "restricted_cost_not_prohibition_evidenced": true, "traffic_weights_path_not_job_choice_evidenced": true, "burrows_confine_work_evidenced": true, "civilian_alert_native_evidenced": true, "dig_cancel_warm_damp_announcements_evidenced": true, "exposure_record_assignment_evidenced": false, "warning_delayed_critical_job_evidenced": false, "mitigation_residual_acceptance_evidenced": false, "risk_transfer_sharing_evidenced": false, "realised_harm_attribution_evidenced": false, "probability_severity_numbers_evidenced": false}
const SURFACES := ["job_creation_assignment", "hauling", "workshop_jobs", "cancellations"]
const RISK_FORMS := ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "acceptance_tolerance", "transfer_sharing", "realised_harm_recording"]
const FORMS := ["risk_census", "risk_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["exposed", "unexposed", "mitigated", "residual", "accepted", "realised", "averted", "no_risk"]
static func reachable(surface: String, risk_form: String) -> bool:
	if not SURFACES.has(surface) or not RISK_FORMS.has(risk_form):
		return false
	if surface == "cancellations" and risk_form == "transfer_sharing":
		return false
	if surface == "cancellations" and risk_form == "acceptance_tolerance":
		return false
	return true
const HAZARDS := {
	"worker_assigned_through_danger_never_rowed_exposure": "repaired interim",
	"critical_job_delayed_past_harm_no_warning": "repaired interim",
	"cancellation_removes_mitigation_with_job": "repaired interim",
	"realised_harm_blamed_on_worker_not_assignment": "repaired interim",
	"unknown_risk_shown_safe": "repaired interim",
	"exposed_mitigated_residual_accepted_collapsed": "repaired interim",
}
## Interim exposure state: no hazard
## is no-risk in words, a hazard
## nobody is assigned into is
## unexposed, assigned is exposed,
## mitigation applied is mitigated
## with residual stated separately,
## residual at or under tolerance
## is accepted, harm done is
## realised, harm prevented by a
## mitigation row is averted, and
## unknown is never shown safe.
static func exposure_state(hazard: String, assigned: bool, mitigated: bool, residual_permille: int, tolerance_permille: int, outcome: String) -> String:
	if residual_permille < 0 or residual_permille > 1000 or tolerance_permille < 0 or tolerance_permille > 1000:
		return "refused"
	if hazard == "unknown":
		return "unknown_not_safe"
	if hazard == "none":
		return "no_risk"
	if hazard != "known":
		return "refused"
	match outcome:
		"harmed":
			return "realised"
		"prevented":
			return "averted" if mitigated else "refused_no_mitigation_row"
		"pending":
			if not assigned:
				return "unexposed"
			if mitigated:
				return "accepted" if residual_permille <= tolerance_permille else "residual"
			return "exposed"
	return "refused"
## Genuine route rule with interim
## exposure rowing: restricted
## traffic is a cost (25 against
## high 1, normal 2, low 5), never
## a prohibition; a job requiring
## restricted tiles exposes the
## assigned worker and that
## exposure is rowed, a safer
## route is the mitigation, and
## traffic never changes which job
## is chosen.
static func route_exposure(traffic_class: String, job_requires: bool, safer_route_taken: bool) -> String:
	match traffic_class:
		"high", "normal":
			return "unexposed"
		"low":
			return "mitigated" if safer_route_taken else "exposed"
		"restricted":
			if safer_route_taken and not job_requires:
				return "mitigated"
			return "exposed_rowed_job_requires" if job_requires else "exposed"
		"unknown":
			return "unknown_not_safe"
	return "refused"
static func traffic_cost(traffic_class: String) -> int:
	match traffic_class:
		"high": return 1
		"normal": return 2
		"low": return 5
		"restricted": return 25
	return -1
## Interim residual arithmetic:
## residual severity in permille
## after mitigation, exact integer
## floor, mitigation never below
## zero or above full; acceptance
## only at or under the stated
## tolerance, never enforced above
## it, unknown refused.
static func residual_permille(severity_permille: int, mitigation_permille: int) -> int:
	if severity_permille < 0 or severity_permille > 1000:
		return -1
	if mitigation_permille < 0 or mitigation_permille > 1000:
		return -1
	return severity_permille * (1000 - mitigation_permille) / 1000
static func acceptance(residual: int, tolerance: int, accepted_by_named: bool) -> String:
	if residual < 0 or residual > 1000 or tolerance < 0 or tolerance > 1000:
		return "refused"
	if residual > tolerance:
		return "refused_above_tolerance"
	return "accepted" if accepted_by_named else "refused_no_named_acceptor"
## Interim delayed-critical warning:
## a critical job warns inside the
## stated window before its harm
## tick, at the harm tick the harm
## is realised against the
## schedule, a non-critical delay
## warns never, unknown criticality
## is surfaced never assumed safe.
const WARNING_WINDOW_TICKS := 1200
static func delay_warning(critical: String, tick: int, harm_tick: int) -> String:
	if tick < 0 or harm_tick < 0:
		return "refused"
	match critical:
		"critical":
			if tick >= harm_tick:
				return "realised_harm_against_schedule"
			return "warning_issued" if harm_tick - tick <= WARNING_WINDOW_TICKS else "pending_no_warning_yet"
		"non_critical":
			return "no_warning"
		"unknown":
			return "unknown_criticality_surfaced"
	return "refused"
## Interim mitigation and transfer:
## safer route, escort, delay,
## burrow confinement and civilian
## alert are the named mitigations;
## cancelling a job never removes
## its mitigation silently, the
## mitigation is kept or its removal
## is surfaced; transferred or
## shared risk binds only a named
## new bearer.
static func mitigation(kind: String, available: bool) -> String:
	if not ["safer_route", "escort", "delay", "burrow", "civilian_alert", "reassignment", "refusal"].has(kind):
		return "refused"
	return "mitigation_applied_" + kind if available else "mitigation_unavailable_residual_stated"
static func cancellation_effect(removes_mitigation: bool, critical_delayed: bool) -> String:
	if removes_mitigation:
		return "mitigation_kept_or_removal_surfaced"
	return "exposure_ends_delay_harm_against_schedule" if critical_delayed else "exposure_ends"
static func transfer(bearer_named: bool, shared: bool) -> String:
	if not bearer_named:
		return "refused_unnamed_bearer"
	return "shared_with_named_bearer" if shared else "transferred_to_named_bearer"
## Interim realised-harm recording:
## harm is recorded against the
## assignment and its exposure row,
## never blamed on the worker who
## was assigned through it; harm
## with no prior exposure row is
## refused as a record and surfaced.
static func realised_harm(prior_exposure_row: bool, blamed_on: String) -> String:
	if not prior_exposure_row:
		return "refused_no_prior_exposure_row_surfaced"
	match blamed_on:
		"assignment", "schedule":
			return "recorded_against_" + blamed_on
		"worker":
			return "refused_blamed_on_worker_corrected_to_assignment"
		"unknown":
			return "unknown_attribution_surfaced"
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
		"risk_census":
			behaviour = "every surface job creation and assignment hauling workshop jobs and cancellations crossed with every risk form hazard source exposed party asset exposure window pathway probability likelihood basis severity consequence detectability warning mitigation prevention residual risk acceptance tolerance transfer sharing and realised harm recording interim, forty-four combinations forty-two reachable two impossible printed impossible, a cancellation transfers no risk to a new bearer and accepts no residual tolerance so those are impossible there, exposed unexposed mitigated residual accepted realised averted and no-risk variants kept distinct, no row inherits another fields"
		"risk_tuple":
			behaviour = "the full 70.49 risk tuple prints per row interim citing the template and restating none, hazard source exposed party asset exposure window pathway citing round 51 topology probability likelihood basis citing round 38 randomness and round 36 measurement with no invented classic risk numbers severity consequence detectability warning citing round 40 knowledge mitigation prevention citing round 53 obligation and round 52 authority residual risk acceptance tolerance transfer sharing realised harm recording citing round 42 causality and round 47 failure exposure boundary round 45 candidate selection round 50 persistence across save load retire transform transfer and mode transfer unknown and unmapped risk and VERIFY per row, together with job worker hauling route workshop critical asset queue position and cancellation identities, no hazard source no exposed party asset no exposure window pathway no probability basis no severity no warning no mitigation no residual risk no acceptance no transfer sharing and no realised harm recording stated in words where ruled, exposed distinct from mitigated mitigated from residual residual from accepted realised from averted no-risk from unexposed"
		"creation_and_assignment":
			behaviour = "creation rows state interim which workers are exposed by assignment to hazardous work and what the scheduler could detect at assignment, no hazard is no-risk in words a hazard nobody is assigned into is unexposed assigned is exposed mitigation applied is mitigated with residual stated separately residual at or under tolerance is accepted only by a named acceptor and never enforced above tolerance harm done is realised harm prevented only with a mitigation row is averted and unknown is never shown safe, reassignment and refusal are the rowed mitigations, genuine traffic costs burrow confinement and civilian alert printed with these rows"
		"hauling_workshop_cancellation":
			behaviour = "hauling rows state interim the route exposure including danger crossed entered or waited in, restricted traffic is the genuine cost twenty-five against high one normal two low five and never a prohibition, a job requiring restricted tiles exposes the assigned worker and that exposure is rowed, safer route escort delay burrow and civilian alert are the named mitigations and traffic never changes which job is chosen, workshop rows state which jobs expose worker product or workshop and how materials and queue order change it, cancellation and delay rows state a critical job warns inside the stated twelve-hundred-tick window before its harm tick and at the harm tick harm is realised against the schedule never the worker, cancelling never removes a mitigation silently, transferred or shared risk binds only a named bearer, exposure opening warning mitigation acceptance transfer realisation and averting are rowed change events with named actors reporters and observers, save load retire transform transfer and mode transfer preserve hazard exposed party window mitigation and residual or print the recomputation point, unknown risk unknown never safe"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a worker assigned through danger never rowed as exposure a critical job delayed past the point of harm with no warning a cancellation that removes the mitigation along with the job and realised harm blamed on the worker rather than the assignment each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, unknown shown safe and exposed mitigated residual accepted collapsed likewise repaired, genuine traffic path costs restricted entry burrows civilian alert and dig-cancel warm and damp announcements printed with these rows and not ruled away, no risk form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states the job worker route workshop queue position and delayed critical asset hazard source exposed party or asset exposure window warning mitigation residual risk and exposed unexposed mitigated residual accepted realised averted or no-risk state interim where the row grants a surface, unrowed risk shows no invented hazard warning mitigation or tolerance, exposed shows exposed unexposed shows unexposed mitigated shows mitigated residual shows residual accepted shows accepted realised shows realised averted shows averted no-risk shows no-risk unknown shows unknown, no surface presents interim as classic exposed as mitigated mitigated as residual residual as accepted realised as averted no-risk as unexposed or unknown risk as safe, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "risk_census": "risk census interim as rowed, four surfaces eleven risk forms forty-two reachable two impossible, none classic", "risk_tuple": "risk tuple interim as rowed, citing 70.49, none classic", "creation_and_assignment": "creation and assignment interim as rowed, exposed mitigated residual accepted distinct, none classic", "hauling_workshop_cancellation": "hauling workshop and cancellation interim as rowed, route delay warning transfer, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never safe, none classic", "persistence": "persistence interim, hazard exposed party window mitigation residual and state carried across pause save load retire transform transfer and mode transfer, never showing unknown as safe or reviving realised harm as pending", "unknown_surface": "unknown surface interim, unknown risk represented unknown, never shown as safe exposed accepted or classic, unrowed risk gets no invented hazard", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(unrowed_exposure: bool, delayed_no_warning: bool, mitigation_removed: bool, harm_blamed_worker: bool, unknown_safe: bool, forms_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if unrowed_exposure:
		flags.append("worker assigned through danger never rowed")
	if delayed_no_warning:
		flags.append("critical job delayed past harm no warning")
	if mitigation_removed:
		flags.append("cancellation removes mitigation")
	if harm_blamed_worker:
		flags.append("realised harm blamed on worker")
	if unknown_safe:
		flags.append("unknown shown safe")
	if forms_collapsed:
		flags.append("risk forms collapsed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in RISK_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "risk_forms": RISK_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * RISK_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * RISK_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
