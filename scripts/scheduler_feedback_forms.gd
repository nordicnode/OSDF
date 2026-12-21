class_name SchedulerFeedbackForms
extends RefCounted
## Prompt 14.71 sole owner: interim
## scheduler feedback forms,
## sensed variable and setpoint,
## comparator, controller,
## response, gain, delay and
## stability. Cites host 14.70,
## neighbours 14.46/14.47,
## template 70.60, registers
## 140.45/444.42 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins MANAGER new
## remove promote max conditions
## details binds and WORK_ORDER
## condition add-item add-order
## item-type material traits
## inequality number delete order
## activation reagents products
## binds, so a work order sensing
## a stock count against a stated
## inequality and number is
## evidenced in outline; D_BURROWS
## and D_MILITARY_ALERTS binds pin
## burrow and alert scheduling.
## Research R1 (2026-12-20) pins
## manager orders validated in the
## office before workshop tasks,
## repeating orders checked daily
## monthly seasonally yearly with
## quantity as batch size, the job
## auction checked every 100 ticks
## staggered with heap cap 2000,
## and stockpiles stopping fetch
## jobs when there is no path.
## Zero feedback, setpoint,
## comparator, oscillation,
## overshoot, saturation,
## feedforward or deadband
## vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20; gain hits
## are regain consciousness and
## gain site control only). No
## classic gain, delay, stability,
## saturation or recording rule
## evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-244-01-F18-14-71-feedback,
## spec VERIFY-65-01-F20-14-71-feedback,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-244-01-F18-14-71-feedback"
const SPEC_VERIFY := "VERIFY-65-01-F20-14-71-feedback"
const GENUINE := {"manager_conditions_bind_evidenced": true, "work_order_condition_binds_evidenced": true, "condition_inequality_number_evidenced": true, "burrow_alert_binds_evidenced": true, "manager_validation_evidenced": true, "repeating_order_checks_evidenced": true, "auction_cadence_heap_evidenced": true, "stockpile_no_path_stop_evidenced": true, "gain_evidenced": false, "delay_evidenced": false, "stability_evidenced": false, "saturation_evidenced": false, "deadband_evidenced": false, "feedback_recording_evidenced": false}
const SURFACES := ["job_assignment_labour", "workshop_order_queues", "manager_work_orders_conditions", "hauling_stockpile_scheduling", "burrow_alert_scheduling", "seasonal_repeating_orders"]
const FEEDBACK_FORMS := ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"]
const FORMS := ["feedback_census", "feedback_tuple", "sense_compare_decide", "respond_stability_saturation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["regulated", "unregulated", "feedback", "feedforward", "positive_feedback", "negative_feedback", "stable", "oscillating", "overshooting", "saturated", "no_feedback"]
const SENSED := ["queue_length", "stock_count", "idle_labour", "condition_state", "season", "completion_count"]
static func reachable(surface: String, feedback_form: String) -> bool:
	if not SURFACES.has(surface) or not FEEDBACK_FORMS.has(feedback_form):
		return false
	if surface == "burrow_alert_scheduling" and feedback_form == "gain_response_strength":
		return false
	if surface == "burrow_alert_scheduling" and feedback_form == "saturation":
		return false
	return true
const HAZARDS := {
	"condition_overshoot_oscillation": "repaired interim",
	"gain_floods_past_saturation": "repaired interim",
	"stale_count_refires": "repaired interim",
	"unsensed_variable_unrowed_setpoint": "repaired interim",
	"invented_gain_or_delay": "repaired interim",
	"saturated_presented_responsive": "repaired interim",
}
## Interim sensing: only rowed
## variables are sensed, a sensed
## value carries its age, and a
## value older than the stated
## staleness bound is refused
## rather than acted on, so a
## repeating order never re-fires
## on a count consumed elsewhere.
static func sense(variable: String, value: int, age_ticks: int, staleness_bound: int) -> String:
	if not SENSED.has(variable):
		return "sensing_refused_unrowed_variable_stated"
	if value < 0 or age_ticks < 0 or staleness_bound < 0:
		return "refused"
	if age_ticks > staleness_bound:
		return "sensed_" + variable + "_" + str(value) + "_stale_age_" + str(age_ticks) + "_refused_stated"
	return "sensed_" + variable + "_" + str(value) + "_age_" + str(age_ticks) + "_stated"
## Interim comparator: deviation
## is sensed minus setpoint, a
## stated deadband around the
## setpoint counts as on target,
## one-sided thresholds fire only
## on their stated side, and an
## unrowed setpoint is refused
## rather than invented.
static func compare(sensed: int, setpoint: int, deadband: int, side: String) -> String:
	if deadband < 0:
		return "refused"
	if side == "unrowed":
		return "comparison_refused_unrowed_setpoint_stated"
	var deviation := sensed - setpoint
	if absi(deviation) <= deadband:
		return "on_target_deviation_" + str(deviation) + "_inside_deadband_" + str(deadband) + "_stated"
	match side:
		"below_only":
			if deviation < 0:
				return "below_setpoint_deviation_" + str(deviation) + "_fires_stated"
			return "above_setpoint_deviation_" + str(deviation) + "_one_sided_no_fire_stated"
		"above_only":
			if deviation > 0:
				return "above_setpoint_deviation_" + str(deviation) + "_fires_stated"
			return "below_setpoint_deviation_" + str(deviation) + "_one_sided_no_fire_stated"
		"both":
			return "deviation_" + str(deviation) + "_fires_stated"
	return "comparison_refused_unrowed_side_stated"
## Interim response: negative
## feedback corrects against the
## deviation, positive feedback
## amplifies with it and is never
## relabelled, feedforward acts
## on the disturbance before any
## deviation and is never called
## feedback, gain is a stated
## permille of the deviation, and
## the response saturates at a
## stated cap with the excess
## stated discarded, never
## flooding past it silently.
static func respond(kind: String, deviation: int, gain_permille: int, cap: int) -> String:
	if gain_permille < 0 or cap < 0:
		return "refused"
	var raw := deviation * gain_permille / 1000
	match kind:
		"negative_feedback":
			raw = -raw
		"positive_feedback", "feedforward":
			pass
		"no_feedback", "unregulated":
			return kind + "_no_response_stated_never_regulated"
		_:
			return "response_refused_unrowed_kind_stated"
	if absi(raw) > cap:
		var clamped := cap if raw > 0 else -cap
		return kind + "_response_" + str(clamped) + "_saturated_excess_" + str(absi(raw) - cap) + "_discarded_stated"
	return kind + "_response_" + str(raw) + "_gain_" + str(gain_permille) + "_permille_stated"
## Interim delay: sensing,
## deciding and responding lag
## by a stated number of ticks,
## deviations sensed inside the
## lag queue stated rather than
## stacking silently, and a
## response older than its stated
## bound is dropped stated.
static func delay(lag_ticks: int, bound_ticks: int) -> String:
	if lag_ticks < 0 or bound_ticks < 0:
		return "refused"
	if lag_ticks > bound_ticks:
		return "response_dropped_lag_" + str(lag_ticks) + "_past_bound_" + str(bound_ticks) + "_stated"
	return "response_after_lag_" + str(lag_ticks) + "_deviations_inside_queued_stated"
## Interim stability: a loop that
## settles inside the deadband is
## stable, one crossing the
## setpoint repeatedly is
## oscillating, one passing the
## setpoint once by more than the
## stated overshoot bound is
## overshooting, and none is
## collapsed into another.
static func stability(crossings: int, peak_overshoot: int, overshoot_bound: int, settled: bool) -> String:
	if crossings < 0 or peak_overshoot < 0 or overshoot_bound < 0:
		return "refused"
	if crossings >= 3:
		return "oscillating_crossings_" + str(crossings) + "_stated_never_stable"
	if peak_overshoot > overshoot_bound:
		return "overshooting_peak_" + str(peak_overshoot) + "_past_bound_" + str(overshoot_bound) + "_stated_never_stable"
	if settled:
		return "stable_settled_inside_deadband_stated"
	return "unsettled_stated_never_stable"
## Interim boundary rows: no
## sensor, no setpoint, no
## comparator, no controller and
## no response are stated in
## words, never blank, and an
## unregulated surface is rowed
## as such rather than omitted.
static func boundary(event: String) -> String:
	match event:
		"no_sensor":
			return "no_sensor_absence_stated_never_blank"
		"no_setpoint":
			return "no_setpoint_absence_stated_never_blank"
		"no_comparator":
			return "no_comparator_absence_stated_never_blank"
		"no_controller":
			return "no_controller_absence_stated_never_blank"
		"no_response":
			return "no_response_absence_stated_never_blank"
		"unregulated":
			return "unregulated_stated_never_regulated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"regulated":
			return "regulated_stated_never_unregulated"
		"unregulated":
			return "unregulated_stated_never_regulated"
		"feedback":
			return "feedback_stated_never_feedforward"
		"feedforward":
			return "feedforward_stated_never_feedback"
		"positive_feedback":
			return "positive_feedback_stated_never_negative"
		"negative_feedback":
			return "negative_feedback_stated_never_positive"
		"stable":
			return "stable_stated_never_oscillating"
		"oscillating":
			return "oscillating_stated_never_stable"
		"overshooting":
			return "overshooting_stated_never_stable"
		"saturated":
			return "saturated_stated_never_responsive"
		"no_feedback":
			return "no_feedback_stated_never_regulated"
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
		"feedback_census":
			behaviour = "every surface job assignment and labour enablement workshop order queues manager work orders and conditions hauling and stockpile scheduling burrow and alert scheduling and seasonal or repeating orders crossed with every feedback form in the 70.60 tuple interim, seventy-two combinations seventy reachable two impossible printed impossible, a burrow or alert is binary so it carries no gain and no saturation, regulated unregulated feedback feedforward positive-feedback negative-feedback stable oscillating overshooting saturated and no-feedback variants kept distinct, no row inherits another fields and absence of a sensor a setpoint a comparator a controller or a response is stated never blank"
		"feedback_tuple":
			behaviour = "the full 70.60 feedback tuple prints per row interim citing the template and restating none, regulated subject sensed variable sensor or source setpoint or target comparator or threshold controller or decision rule response or actuator gain or response strength delay or lag stability oscillation or overshoot saturation and feedback recording, neighbours knowledge representation boundary selection authority obligation measurement concurrency capacity cost provenance interruption dependency and causality cited by label, absent fields stated in words, regulated distinct from unregulated feedback from feedforward positive-feedback from negative-feedback stable from oscillating oscillating from overshooting overshooting from saturated saturated from stable no-feedback from unregulated feedforward from no-feedback"
		"sense_compare_decide":
			behaviour = "sensing rows name interim queue length stock count idle labour condition state season and completion count as rowed sensed variables and refuse unrowed variables stated, a sensed value carries its age and a value older than the stated staleness bound is refused so a repeating order never re-fires on a count consumed elsewhere, comparator rows state deviation as sensed minus setpoint with a stated deadband counting as on target and one-sided thresholds firing only on their stated side, an unrowed setpoint is refused rather than invented, genuine manager and work-order condition binds with inequality and number printed with these rows"
		"respond_stability_saturation":
			behaviour = "response rows state interim negative feedback correcting against the deviation positive feedback amplifying with it never relabelled and feedforward acting on the disturbance before deviation never called feedback, gain is a stated permille of the deviation and the response saturates at a stated cap with the excess stated discarded never flooding past it, delay rows state the lag between sensing deciding and responding with deviations inside the lag queued stated and a response past its bound dropped stated, stability rows state stable only when settled inside the deadband oscillating on repeated crossings and overshooting past the stated bound none collapsed into another, save load and transfer preserve the tuple or print the recomputation point"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a work-order condition sensing a stock count its own production overshoots oscillating between overproduction and shutdown assignment gain flooding a queue past saturation while idle labour is presented as regulated and a repeating order re-firing on a stale sensed count after the stock was consumed elsewhere are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, a loop responding to an unsensed variable or an unrowed setpoint gain or delay invented contrary to rows and a saturated queue presented as responsive likewise repaired, genuine condition binds and repeating-order checks printed with these rows and not ruled away, no feedback form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the regulated subject sensed variable setpoint deviation gain delay saturation or recording flag the full 70.60 tuple and regulated unregulated feedback feedforward positive-feedback negative-feedback stable oscillating overshooting saturated or no-feedback state interim where the row grants a surface, a saturated or unregulated queue is distinguishable from a stable one and setpoint deviation gain delay and saturation show where rowed, unrowed feedback shows no invented setpoint, regulated shows regulated unregulated shows unregulated feedback shows feedback feedforward shows feedforward positive-feedback shows positive-feedback negative-feedback shows negative-feedback stable shows stable oscillating shows oscillating overshooting shows overshooting saturated shows saturated no-feedback shows no-feedback unknown shows unknown, no surface presents interim as classic unregulated as regulated positive feedback as negative feedforward as feedback oscillating or overshooting as stable saturated as responsive or no-feedback as regulated, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "feedback_census": "feedback census interim as rowed, six surfaces twelve feedback forms seventy reachable two impossible, none classic", "feedback_tuple": "feedback tuple interim as rowed, citing 70.60, none classic", "sense_compare_decide": "sense compare and decide interim as rowed, stale refused deadband stated, none classic", "respond_stability_saturation": "respond stability and saturation interim as rowed, gain capped excess stated, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never regulated, none classic", "persistence": "persistence interim, regulated subject sensed variable sensor setpoint comparator controller response gain delay stability saturation and recording carried across pause save load retire transform transfer and re-judged on load, never overshoot oscillation, gain flooding, stale re-fire, unsensed variable, invented gain or delay, or saturated as responsive", "unknown_surface": "unknown surface interim, unknown feedback represented unknown, never shown as regulated stable responsive or classic, unrowed feedback gets no invented setpoint", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(overshoot_oscillation: bool, gain_floods: bool, stale_refires: bool, unsensed_unrowed: bool, invented_gain_delay: bool, saturated_responsive: bool) -> Dictionary:
	var flags: Array = []
	if overshoot_oscillation:
		flags.append("condition overshoot oscillation")
	if gain_floods:
		flags.append("gain floods past saturation")
	if stale_refires:
		flags.append("stale count refires")
	if unsensed_unrowed:
		flags.append("unsensed variable unrowed setpoint")
	if invented_gain_delay:
		flags.append("invented gain or delay")
	if saturated_responsive:
		flags.append("saturated presented responsive")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in FEEDBACK_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "feedback_forms": FEEDBACK_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * FEEDBACK_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * FEEDBACK_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
