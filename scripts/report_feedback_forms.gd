class_name ReportFeedbackForms
extends RefCounted
## Prompt 13.48 sole owner: report feedback forms.
## Host Prompt 13.47 cited, restated none; cites
## knowledge 40 and representation 59 (sensing),
## boundary 45 and selection 50 (setpoint, comparator),
## authority 52 and obligation 53 (controller,
## response), measurement 36 and concurrency 39 (gain,
## delay, stability), capacity 56 and cost 55
## (saturation), provenance 48 (recording),
## interruption 64, dependency 60 and causality 42
## neighbouring layers, 70.60 feedback template,
## registers 140.45/444.42 by label; none restated.
## No live consumers rewired, no screen changed.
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
## Zero feedback/setpoint/comparator/oscillation/
## overshoot/saturation/feedforward/sensor/deadband/
## regulation tokens in genuine announcements,
## interface and d_init text (grep verified; gain hits
## are REGAIN_CONSCIOUSNESS, GAIN_SITE_CONTROL and
## LAND_GAINS_STATUS announcements plus "against" in
## d_init, none a report feedback rule). No regulated
## subject, sensed variable, sensor, setpoint,
## comparator, controller, response, gain, delay,
## stability, saturation or feedback recording rule is
## evidenced for reports, and no classic report
## feedback behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-65-01-F19-13-48-feedback,
## VERIFY-145-01-F18-13-48-feedback, template 70.60.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-145-01-F18-13-48-feedback"
const SPEC_VERIFY := "VERIFY-65-01-F19-13-48-feedback"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "regulated_subject_evidenced": false, "sensed_variable_evidenced": false, "sensor_source_evidenced": false, "setpoint_target_evidenced": false, "comparator_threshold_evidenced": false, "controller_decision_rule_evidenced": false, "response_actuator_evidenced": false, "gain_response_strength_evidenced": false, "delay_lag_evidenced": false, "stability_oscillation_overshoot_evidenced": false, "saturation_evidenced": false, "feedback_recording_evidenced": false}
const SURFACES := ["announcement_generation", "report_filtering_and_categories", "report_scrolling_and_retention", "alert_and_pause_on_report_handling", "report_zoom_to_location", "combat_and_sparring_report_streams"]
const FORMS := ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "feedback_recording"],
	"report_filtering_and_categories": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"report_scrolling_and_retention": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"alert_and_pause_on_report_handling": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"report_zoom_to_location": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"combat_and_sparring_report_streams": ["regulated_subject", "sensed_variable", "sensor_source", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
}
const HAZARDS := {
	"report_volume_filtering_suppresses_correcting_reports": "repaired interim",
	"pause_on_report_gain_halts_play_repeatedly_no_saturation": "repaired interim",
	"zoom_response_acts_on_stale_location": "repaired interim",
	"loop_responds_unsensed_variable_or_unrowed_setpoint": "repaired interim",
	"gain_or_delay_invented_contrary_to_rows": "repaired interim",
	"positive_presented_negative_feedforward_as_feedback_oscillating_as_stable": "repaired interim",
}
## One census row interim: surface x feedback form,
## full 70.60 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"regulated_subject":
				behaviour = "the regulated subject, a report stream, a category, a single report, an alert rule or the retention store, is printed interim, regulated distinct from unregulated, feedback from feedforward, positive-feedback from negative-feedback, stable from oscillating, oscillating from overshooting, overshooting from saturated, saturated from stable, no-feedback from unregulated, feedforward from no-feedback, absence of a sensor, a setpoint, a comparator, a controller or a response stated in words never left blank, an unregulated or no-feedback surface rowed as such rather than omitted"
			"sensed_variable":
				behaviour = "the sensed variable, drawn from report rate, category, unread state, alert threshold state or retained count as rowed, is printed interim citing knowledge (round 40) and representation (round 59), a loop never responding to an unsensed variable"
			"sensor_source":
				behaviour = "the sensor or source, how often it senses and with what staleness, is printed interim citing knowledge (round 40) and representation (round 59), a zoom response never acting on a stale location sensed before the subject moved without that staleness stated"
			"setpoint_or_target":
				behaviour = "the setpoint or target turning a sensed value into a deviation is printed interim citing boundary (round 45) and selection (round 50), a loop never responding to an unrowed setpoint, no setpoint stated in words where that is the ruling"
			"comparator_threshold":
				behaviour = "the comparator or threshold, including deadbands and one-sided thresholds where rowed, is printed interim citing boundary (round 45) and selection (round 50)"
			"controller_decision_rule":
				behaviour = "the controller or decision rule choosing the response, and who or what may override it, is printed interim citing authority (round 52) and obligation (round 53), report volume triggering filtering never suppressing the very reports which would correct the filter contrary to rows"
			"response_actuator":
				behaviour = "the response or actuator that acts is printed interim citing authority (round 52) and obligation (round 53), whether category, unread, alert and filter state are shown, whether a suppressed report is distinguishable from one never generated, and whether setpoint, deviation, gain, delay and saturation are shown or hidden stated"
			"gain_response_strength":
				behaviour = "gain or response strength is printed interim as a rowed quantity or rule, never a builder-chosen constant, citing measurement (round 36) and concurrency (round 39), pause-on-report gain never halting play repeatedly for one event class with no saturation row, gain never invented contrary to rows"
			"delay_lag":
				behaviour = "the delay or lag between sensing, deciding and responding, and what happens to deviations sensed inside that lag, is printed interim citing measurement (round 36) and concurrency (round 39), delay never invented contrary to rows"
			"stability_oscillation_overshoot":
				behaviour = "whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation is printed interim citing measurement (round 36) and concurrency (round 39), positive feedback amplifying, negative feedback correcting and feedforward acting on a disturbance before deviation rowed separately and never relabelled, oscillating or overshooting never presented as stable"
			"saturation":
				behaviour = "where response strength, rate or subject range caps out, and what is discarded, queued or clamped beyond the cap, is printed interim citing capacity (round 56) and cost (round 55), saturated never presented as responsive or stable"
			"feedback_recording":
				behaviour = "feedback recording is printed interim citing provenance (round 48), whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save, load and destruction of the regulated subject stated, no-feedback never carrying a sensor, setpoint, comparator, controller, gain, delay or saturation ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "regulated_subject": "regulated subject interim (report stream/category/single report/alert rule/retention store), no subject stated in words where that is the ruling, regulated distinct from unregulated, no-feedback from unregulated", "sensed_variable": "sensed variable interim (report rate/category/unread state/alert threshold state/retained count as rowed), no sensed variable stated in words where that is the ruling", "sensor_source": "sensor/source interim with sensing interval and staleness, no sensor stated in words where that is the ruling", "setpoint_or_target": "setpoint or target interim, no setpoint stated in words where that is the ruling", "comparator_threshold": "comparator/threshold interim with deadband or one-sided threshold where rowed, no comparator stated in words where that is the ruling", "controller_decision_rule": "controller/decision rule interim with override stated, no controller stated in words where that is the ruling", "response_actuator": "response/actuator interim, no response stated in words where that is the ruling, feedforward distinct from feedback", "gain_response_strength": "gain/response strength interim as a rowed quantity or rule, no gain stated in words where that is the ruling", "delay_lag": "delay/lag interim with deviations inside the lag stated, no delay stated in words where that is the ruling", "stability_oscillation_overshoot": "stability/oscillation/overshoot interim, positive-feedback distinct from negative-feedback, stable from oscillating, oscillating from overshooting, no stability ruling stated in words where that is the ruling", "saturation": "saturation interim with discarded, queued or clamped stated, saturated distinct from stable and from responsive, no saturation stated in words where that is the ruling", "feedback_recording": "feedback recording interim, no record stated in words where that is the ruling, no-feedback never carrying a sensor, setpoint, comparator, controller, gain, delay or saturation ruling", "persistence": "persistence across save, load, transform and transfer interim, subject, sensed variable, sensor, setpoint, comparator, controller, response, gain, delay, stability, saturation and record preserved or recomputation point printed, sense, compare, decide, respond and saturate rowed transitions, a contradicted row reopens its Check", "unknown_feedback": "unknown feedback interim, unknown represented unknown, never shown as regulated, stable or no-feedback, unrowed feedback gets no invented sensor, setpoint, gain or delay ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Feedback assessment interim: report volume filtering
## suppressing the reports which would correct the
## filter, pause-on-report gain halting play repeatedly
## with no saturation row, zoom response acting on a
## stale location, loop responding to an unsensed
## variable or unrowed setpoint, gain or delay invented
## contrary to rows, positive presented as negative,
## feedforward as feedback or oscillating, overshooting
## or saturated as stable flagged.
static func assess(report_volume_filtering_suppresses_correcting_reports: bool, pause_on_report_gain_halts_play_repeatedly_no_saturation: bool, zoom_response_acts_on_stale_location: bool, loop_responds_unsensed_variable_or_unrowed_setpoint: bool, gain_or_delay_invented_contrary_to_rows: bool, positive_presented_negative_feedforward_as_feedback_oscillating_as_stable: bool) -> Dictionary:
	var flags: Array = []
	if report_volume_filtering_suppresses_correcting_reports:
		flags.append("report volume triggering filtering that suppresses the very reports which would correct the filter")
	if pause_on_report_gain_halts_play_repeatedly_no_saturation:
		flags.append("pause-on-report gain halting play repeatedly for one event class with no saturation row")
	if zoom_response_acts_on_stale_location:
		flags.append("zoom response acting on a stale location sensed before the subject moved")
	if loop_responds_unsensed_variable_or_unrowed_setpoint:
		flags.append("loop responding to an unsensed variable or an unrowed setpoint")
	if gain_or_delay_invented_contrary_to_rows:
		flags.append("gain or delay invented contrary to rows")
	if positive_presented_negative_feedforward_as_feedback_oscillating_as_stable:
		flags.append("positive feedback presented as negative, feedforward as feedback, or oscillating, overshooting or saturated as stable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 12, "label": LABEL, "verify": VERIFY}
