class_name PanelFeedbackForms
extends RefCounted

## Prompt 16.45 sole owner: panel
## feedback forms -- sensed variable
## and setpoint, comparator,
## controller, response, gain, delay
## and stability table for status and
## stocks panels, unit and job lists,
## noble and justice panels, military
## and squad panels, sorting and
## filtering of list panels, and panel
## refresh on state change, the
## feedback, regulation and
## control-loop layer only. Distinct
## file and class PanelFeedbackForms
## from Prompt 16.44
## PanelInterruptionForms
## (panel_interruption_forms.gd) and
## every earlier panel owner 16 to
## 16.43 named in those files and
## their predecessors, whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier
## panel feedback-form owner existed.
##
## Cited never restated: host Prompt
## 16.44 exactly as the spec states
## for 16.45, the single feedback
## record template 70.60 (regulated
## subject, sensed variable,
## sensor/source, setpoint or target,
## comparator/threshold,
## controller/decision rule,
## response/actuator, gain/response
## strength, delay/lag,
## stability/oscillation/overshoot,
## saturation, feedback recording,
## unknown and no-feedback, VERIFY
## status per row), subordinate
## registers 140.45 and 444.42 by
## label only, neighbours by label
## only (knowledge 40 and
## representation 59 for sensing;
## boundary 45 and selection 50 for
## setpoint and comparator; authority
## 52 and obligation 53 for
## controller and response;
## measurement 36 and concurrency 39
## for gain, delay and stability;
## capacity 56 and cost 55 for
## saturation; provenance 48 for
## recording; interruption 64,
## dependency 60 and causality 42 for
## neighbouring layers), and fixture
## contract 6.14. This insert mints
## no rival feedback vocabulary and
## prints only its own rows
## instantiating the 70.60 template;
## built before 70.60 lands, its rows
## print labelled interim and the
## build reports PARTIAL naming
## 70.60.
##
## No faithful quirk -- a list
## re-sorting under the selection so
## the highlighted entry changes
## without any input; displayed
## totals lagging the sensed state
## and driving a correction against a
## stale value; filter saturation
## hiding entries while the panel
## presents as showing the full
## regulated set; a loop responding
## to an unsensed variable or an
## unrowed setpoint; gain or delay
## invented contrary to rows -- is
## silently preserved or fixed; each
## of the exactly 5 hazards is ruled
## repaired interim below, labelled
## interim, project-chosen and
## non-classic, and no 6th hazard is
## invented. PARTIAL naming the 1
## open row
## VERIFY-65-01-F22-16-45-feedback
## (owner Prompt 16.45, type
## EVIDENCE, deadline before
## consumers rely on this insert):
## classic 0.47.05 panel regulated
## subjects, sensed variables,
## sensors, setpoints, comparators,
## controllers, responses, gains,
## delays, stability, saturation and
## recording for every row below are
## unpinned, no remembered classic
## behaviour and no invented classic
## feedback behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic,
## and while the row is open this
## prompt and its consumers report
## PARTIAL naming it, never pass.
## Owner not yet wired into any live
## panel system. Interim rows are
## project-chosen and non-classic.

const PROMPT_OWNER := "16.45"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-65-01-F22-16-45-feedback"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"status_stocks_panels",
	"unit_job_lists",
	"noble_justice_panels",
	"military_squad_panels",
	"sorting_filtering_list_panels",
	"panel_refresh_state_change",]

const FORMS: Array[String] = [
	"regulated_subject",
	"sensed_variable",
	"sensor_source",
	"setpoint_target",
	"comparator_threshold",
	"controller_decision_rule",
	"response_actuator",
	"gain_response_strength",
	"delay_lag",
	"stability_oscillation_overshoot",
	"saturation",
	"feedback_recording",]

const STEPS: Array[String] = [
	"sense",
	"compare",
	"decide",
	"respond",]

const MATRIX := {
	"status_stocks_panels": {
		"regulated_subject": "subject_status", "sensed_variable": "sensed_status", "sensor_source": "sensor_status", "setpoint_target": "setpoint_status", "comparator_threshold": "comparator_status", "controller_decision_rule": "controller_status", "response_actuator": "response_status", "gain_response_strength": "gain_status", "delay_lag": "delay_status", "stability_oscillation_overshoot": "stability_status", "saturation": "saturation_status", "feedback_recording": "recording_status"
	},
	"unit_job_lists": {
		"regulated_subject": "subject_unit", "sensed_variable": "sensed_unit", "sensor_source": "sensor_unit", "setpoint_target": "setpoint_unit", "comparator_threshold": "comparator_unit", "controller_decision_rule": "controller_unit", "response_actuator": "response_unit", "gain_response_strength": "gain_unit", "delay_lag": "delay_unit", "stability_oscillation_overshoot": "stability_unit", "saturation": "saturation_unit", "feedback_recording": "recording_unit"
	},
	"noble_justice_panels": {
		"regulated_subject": "subject_noble", "sensed_variable": "sensed_noble", "sensor_source": "sensor_noble", "setpoint_target": "setpoint_noble", "comparator_threshold": "comparator_noble", "controller_decision_rule": "controller_noble", "response_actuator": "response_noble", "gain_response_strength": "gain_noble", "delay_lag": "delay_noble", "stability_oscillation_overshoot": "stability_noble", "saturation": "saturation_noble", "feedback_recording": "recording_noble"
	},
	"military_squad_panels": {
		"regulated_subject": "subject_military", "sensed_variable": "sensed_military", "sensor_source": "sensor_military", "setpoint_target": "setpoint_military", "comparator_threshold": "comparator_military", "controller_decision_rule": "controller_military", "response_actuator": "response_military", "gain_response_strength": "gain_military", "delay_lag": "delay_military", "stability_oscillation_overshoot": "stability_military", "saturation": "saturation_military", "feedback_recording": "recording_military"
	},
	"sorting_filtering_list_panels": {
		"regulated_subject": "subject_sorting", "sensed_variable": "sensed_sorting", "sensor_source": "sensor_sorting", "setpoint_target": "setpoint_sorting", "comparator_threshold": "comparator_sorting", "controller_decision_rule": "controller_sorting", "response_actuator": "response_sorting", "gain_response_strength": "gain_sorting", "delay_lag": "delay_sorting", "stability_oscillation_overshoot": "stability_sorting", "saturation": "saturation_sorting", "feedback_recording": "recording_sorting"
	},
	"panel_refresh_state_change": {
		"regulated_subject": "subject_refresh", "sensed_variable": "sensed_refresh", "sensor_source": "sensor_refresh", "setpoint_target": "setpoint_refresh", "comparator_threshold": "comparator_refresh", "controller_decision_rule": "controller_refresh", "response_actuator": "response_refresh", "gain_response_strength": "gain_refresh", "delay_lag": "delay_refresh", "stability_oscillation_overshoot": "stability_refresh", "saturation": "saturation_refresh", "feedback_recording": "recording_refresh"
	},
}
const SURFACE_ROWS := {
	"status_stocks_panels": {
		"feedback": "feedback interim: 1 status and stocks panels feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering a displayed total correcting toward the rowed setpoint without lagging the sensed state",
		"subject": "subject interim: the regulated subject for status and stocks panels, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for status and stocks panels, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for status and stocks panels, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for status and stocks panels, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for status and stocks panels, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for status and stocks panels, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for status and stocks panels, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for status and stocks panels, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for status and stocks panels, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for status and stocks panels, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for status and stocks panels, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for status and stocks panels, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: status and stocks panels states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
	"unit_job_lists": {
		"feedback": "feedback interim: 1 unit and job lists feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering entry count and selection position sensed as rowed, never re-sorting under the selection",
		"subject": "subject interim: the regulated subject for unit and job lists, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for unit and job lists, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for unit and job lists, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for unit and job lists, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for unit and job lists, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for unit and job lists, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for unit and job lists, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for unit and job lists, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for unit and job lists, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for unit and job lists, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for unit and job lists, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for unit and job lists, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: unit and job lists states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
	"noble_justice_panels": {
		"feedback": "feedback interim: 1 noble and justice panels feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering the displayed set staying the full regulated set unless filter saturation is rowed and shown",
		"subject": "subject interim: the regulated subject for noble and justice panels, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for noble and justice panels, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for noble and justice panels, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for noble and justice panels, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for noble and justice panels, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for noble and justice panels, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for noble and justice panels, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for noble and justice panels, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for noble and justice panels, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for noble and justice panels, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for noble and justice panels, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for noble and justice panels, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: noble and justice panels states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
	"military_squad_panels": {
		"feedback": "feedback interim: 1 military and squad panels feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering squad list state responding only to sensed variables at the rowed setpoint",
		"subject": "subject interim: the regulated subject for military and squad panels, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for military and squad panels, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for military and squad panels, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for military and squad panels, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for military and squad panels, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for military and squad panels, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for military and squad panels, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for military and squad panels, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for military and squad panels, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for military and squad panels, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for military and squad panels, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for military and squad panels, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: military and squad panels states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
	"sorting_filtering_list_panels": {
		"feedback": "feedback interim: 1 sorting and filtering of list panels feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering sort and filter state never changing the highlighted entry without input",
		"subject": "subject interim: the regulated subject for sorting and filtering of list panels, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for sorting and filtering of list panels, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for sorting and filtering of list panels, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for sorting and filtering of list panels, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for sorting and filtering of list panels, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for sorting and filtering of list panels, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for sorting and filtering of list panels, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for sorting and filtering of list panels, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for sorting and filtering of list panels, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for sorting and filtering of list panels, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for sorting and filtering of list panels, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for sorting and filtering of list panels, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: sorting and filtering of list panels states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
	"panel_refresh_state_change": {
		"feedback": "feedback interim: 1 panel refresh on state change feedback loop over a panel, a list, a filter or sort state, a selected entry, or a displayed total, covering refresh lag, gain and saturation printed as rowed, never builder-chosen",
		"subject": "subject interim: the regulated subject for panel refresh on state change, a panel, a list, a filter or sort state, a selected entry, or a displayed total, prints as rowed, or no regulated subject in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; a list re-sorting under the selection so the highlighted entry changes without any input is rejected",
		"sensed": "sensed interim: the sensed variable for panel refresh on state change, entry count, total, filter state, selection position or underlying subject state, as rowed, prints as rowed, or no sensed variable in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unsensed variable is rejected",
		"sensor": "sensor interim: the sensor/source for panel refresh on state change, what senses the variable, how often, and with what staleness, prints as rowed, or no sensor/source in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; displayed totals lagging the sensed state and driving a correction against a stale value is rejected",
		"setpoint": "setpoint interim: the setpoint or target for panel refresh on state change, the target a sensed value is compared against, prints as rowed, or no setpoint or target in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a loop responding to an unrowed setpoint is rejected",
		"comparator": "comparator interim: the comparator/threshold for panel refresh on state change, the threshold, deadband or one-sided bound that turns a sensed value into a deviation, prints as rowed, or no comparator/threshold in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable",
		"controller": "controller interim: the controller/decision rule for panel refresh on state change, the rule that chooses the response and who or what may override it, prints as rowed, or no controller/decision rule in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; positive feedback is never presented as negative, and feedforward is never presented as feedback",
		"response": "response interim: the response/actuator for panel refresh on state change, what acts on the deviation, prints as rowed, or no response/actuator in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a response acting without its rowed controller decision is rejected",
		"gain": "gain interim: the gain/response strength for panel refresh on state change, response strength as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no gain/response strength in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; gain invented contrary to rows is rejected",
		"delay": "delay interim: the delay/lag for panel refresh on state change, lag between sensing, deciding and responding, and deviations sensed inside that lag, prints as rowed, or no delay/lag in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected",
		"stability": "stability interim: the stability/oscillation/overshoot for panel refresh on state change, whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, prints as rowed, or no stability/oscillation/overshoot in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; oscillation, overshoot and saturation are never collapsed into stable",
		"saturation": "saturation interim: the saturation for panel refresh on state change, where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, prints as rowed, or no saturation in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive",
		"recording": "recording interim: the feedback recording for panel refresh on state change, whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, prints as rowed, or no feedback recording in words; absence of a sensor, a setpoint, a comparator, a controller or a response is stated in words, never left blank; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected",
		"display": "feedback display interim: panel refresh on state change states regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback state, and whether totals, filter, sort and selection state are shown, whether a stale, clamped or unregulated panel is distinguishable from a stable one, and whether setpoint, deviation, gain, delay and saturation are shown or hidden"
	},
}
const FORM_ROWS := {
	"regulated_subject": {
		"template_form": "regulated subject interim in 70.60 terms: a panel, a list, a filter or sort state, a selected entry, or a displayed total, distinct from sensed variable",
		"behaviour": "behaviour interim: regulated subject prints as rowed or no regulated subject in words; an unregulated or no-feedback surface is rowed as such rather than omitted, and unregulated is never presented as regulated; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves; a list re-sorting under the selection so the highlighted entry changes without any input is rejected"},
	"sensed_variable": {
		"template_form": "sensed variable interim in 70.60 terms: entry count, total, filter state, selection position or underlying subject state, as rowed, distinct from sensor/source",
		"behaviour": "behaviour interim: sensed variable prints as rowed or no sensed variable in words; a loop responding to an unsensed variable is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"sensor_source": {
		"template_form": "sensor/source interim in 70.60 terms: what senses the variable, how often, and with what staleness, distinct from setpoint or target",
		"behaviour": "behaviour interim: sensor/source prints as rowed or no sensor/source in words; displayed totals lagging the sensed state and driving a correction against a stale value is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"setpoint_target": {
		"template_form": "setpoint or target interim in 70.60 terms: the target a sensed value is compared against, distinct from comparator/threshold",
		"behaviour": "behaviour interim: setpoint or target prints as rowed or no setpoint or target in words; a loop responding to an unrowed setpoint is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"comparator_threshold": {
		"template_form": "comparator/threshold interim in 70.60 terms: the threshold, deadband or one-sided bound that turns a sensed value into a deviation, distinct from controller/decision rule",
		"behaviour": "behaviour interim: comparator/threshold prints as rowed or no comparator/threshold in words; a deviation judged against an unrowed threshold is rejected, and oscillating or overshooting is never presented as stable; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"controller_decision_rule": {
		"template_form": "controller/decision rule interim in 70.60 terms: the rule that chooses the response and who or what may override it, distinct from response/actuator",
		"behaviour": "behaviour interim: controller/decision rule prints as rowed or no controller/decision rule in words; positive feedback is never presented as negative, and feedforward is never presented as feedback; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"response_actuator": {
		"template_form": "response/actuator interim in 70.60 terms: what acts on the deviation, distinct from gain/response strength",
		"behaviour": "behaviour interim: response/actuator prints as rowed or no response/actuator in words; a response acting without its rowed controller decision is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"gain_response_strength": {
		"template_form": "gain/response strength interim in 70.60 terms: response strength as a rowed quantity or rule, never a builder-chosen constant, distinct from delay/lag",
		"behaviour": "behaviour interim: gain/response strength prints as rowed or no gain/response strength in words; gain invented contrary to rows is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"delay_lag": {
		"template_form": "delay/lag interim in 70.60 terms: lag between sensing, deciding and responding, and deviations sensed inside that lag, distinct from stability/oscillation/overshoot",
		"behaviour": "behaviour interim: delay/lag prints as rowed or no delay/lag in words; delay invented contrary to rows is rejected, and a correction against a stale value sensed inside the lag is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"stability_oscillation_overshoot": {
		"template_form": "stability/oscillation/overshoot interim in 70.60 terms: whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, distinct from saturation",
		"behaviour": "behaviour interim: stability/oscillation/overshoot prints as rowed or no stability/oscillation/overshoot in words; oscillation, overshoot and saturation are never collapsed into stable; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"saturation": {
		"template_form": "saturation interim in 70.60 terms: where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, distinct from feedback recording",
		"behaviour": "behaviour interim: saturation prints as rowed or no saturation in words; filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and saturated is never presented as responsive; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
	"feedback_recording": {
		"template_form": "feedback recording interim in 70.60 terms: whether each sense, compare, decide, respond and saturate event is recorded, where, and whether it survives save/load and destruction of the regulated subject, distinct from regulated subject",
		"behaviour": "behaviour interim: feedback recording prints as rowed or no feedback recording in words; a sense, compare, decide, respond or saturate event recorded contrary to rows is rejected; regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback each print as themselves"},
}

const UNKNOWN := "unknown and no-feedback interim: a regulated subject, sensed variable, sensor, setpoint, comparator, controller, response, gain, delay, stability or saturation fact that is unrecorded prints unknown feedback with the missing fact named, distinct from no-feedback, where no loop is rowed, from unregulated, and from merely unrecorded; unknown feedback is never shown as regulated, stable or responsive and gets no invented sensed variable, setpoint, gain or delay"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently senses, compares, decides, responds or saturates"
const JOINT := "joint feedback interim: joint changes compose row-by-row per surface, form and transition, and panel and list, or filter state and displayed total, where they diverge each carry their own row and loop rather than inheriting the other feedback outcome silently, never ordering accident, and no panel loop silently regulates another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, sensed variable, sensor, setpoint, comparator, controller, response, gain, delay, stability or saturation claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides feedback state at sense, compare, decide and respond commit, before any act it gates; the surviving record names the regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation, owner, panel row, readers and boundary outcome, so a disputed feedback loop is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"list_resorts_under_selection_highlight_changes_without_input": "repaired",
	"displayed_totals_lag_sensed_state_correction_against_stale_value": "repaired",
	"filter_saturation_hides_entries_panel_presents_full_regulated_set": "repaired",
	"loop_responds_to_unsensed_variable_or_unrowed_setpoint": "repaired",
	"gain_or_delay_invented_contrary_to_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"regulated",
	"unregulated",
	"feedback",
	"feedforward",
	"positive_feedback",
	"negative_feedback",
	"stable",
	"oscillating",
	"overshooting",
	"saturated",
	"no_feedback",]


static func feedback_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "sense":
		behaviour += "; transition sense interim: what is sensed, by what sensor or source, how often, and with what staleness prints as rowed, a loop responding to an unsensed variable is rejected, and displayed totals lagging the sensed state and driving a correction against a stale value is rejected"
	elif step == "compare":
		behaviour += "; transition compare interim: the rowed setpoint or target and comparator or threshold, including deadbands and one-sided thresholds where rowed, turn a sensed value into a deviation, and a loop responding to an unrowed setpoint is rejected"
	elif step == "decide":
		behaviour += "; transition decide interim: the rowed controller or decision rule chooses the response, who or what may override it prints as rowed, positive feedback amplifying, negative feedback correcting and feedforward acting on a disturbance before deviation are rowed separately and never relabelled"
	else:
		behaviour += "; transition respond interim: the rowed response or actuator acts with gain or response strength as a rowed quantity or rule and delay or lag as rowed, gain or delay invented contrary to rows is rejected, stability settles, oscillates, overshoots or runs away only as rowed, saturation caps and discards, queues or clamps only as rowed, a list re-sorting under the selection so the highlighted entry changes without any input is rejected, filter saturation hiding entries while the panel presents as showing the full regulated set is rejected, and save, load, transform and transfer preserve feedback state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently sense, compare, decide, respond or saturate at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_feedback": str(s["feedback"]),
		"standing": standing,
		"feedback_form": str(f["template_form"]),
		"regulated_subject": str(s["subject"]),
		"sensed_variable": str(s["sensed"]),
		"sensor_source": str(s["sensor"]),
		"setpoint_target": str(s["setpoint"]),
		"comparator_threshold": str(s["comparator"]),
		"controller_decision_rule": str(s["controller"]),
		"response_actuator": str(s["response"]),
		"gain_response_strength": str(s["gain"]),
		"delay_lag": str(s["delay"]),
		"stability_oscillation_overshoot": str(s["stability"]),
		"saturation": str(s["saturation"]),
		"feedback_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_feedback": UNKNOWN,
		"joint_feedback": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed feedback shows no invented sensed variable, setpoint, gain or delay, where a row grants no surface no surface prints in words, and no surface presents interim as classic, unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, or no-feedback as regulated",
		"template_cited": "70.60",
		"host_cited": "16.44",
		"parallel_registers_cited": "140.45 and 444.42 by label only",
		"neighbours_cited": "knowledge 40 and representation 59, boundary 45 and selection 50, authority 52 and obligation 53, measurement 36 and concurrency 39, capacity 56 and cost 55, provenance 48, interruption 64, dependency 60 and causality 42 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged regulated, unregulated, feedback, feedforward, positive-feedback, negative-feedback, stable, oscillating, overshooting, saturated and no-feedback status and stocks panels, unit and job lists, noble and justice panels, military and squad panels, sorting and filtering of list panels, and panel refresh on state change taken through perturbing the sensed variable above and below setpoint, observing comparator, controller and response over time, driving the loop to saturation and boundary steps as negative controls for each other",
			"negative_assertions": [
				"a list re-sorts under the selection so the highlighted entry changes without any input",
				"displayed totals lag the sensed state and drive a correction against a stale value",
				"filter saturation hides entries while the panel presents as showing the full regulated set",
				"a loop responds to an unsensed variable or an unrowed setpoint",
				"gain or delay is invented contrary to rows",
				"regulated collapses with unregulated, feedback with feedforward, positive-feedback with negative-feedback, stable with oscillating, oscillating with overshooting, overshooting with saturated, saturated with stable, no-feedback with unregulated, or feedforward with no-feedback without a row",
				"unregulated prints as regulated, or positive feedback prints as negative",
				"feedforward prints as feedback, oscillating or overshooting prints as stable, saturated prints as responsive, or no-feedback prints as regulated",
				"unknown feedback prints as regulated, stable or responsive, or invented classic feedback behaviour is printed",
				"rival vocabulary against 70.60, host 16.44 restated, a row lacks 70.60 fields, or an interim feedback rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(feedback_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"subject_rows": int(by_prefix.get("subject", 0)),
		"sensed_rows": int(by_prefix.get("sensed", 0)),
		"sensor_rows": int(by_prefix.get("sensor", 0)),
		"setpoint_rows": int(by_prefix.get("setpoint", 0)),
		"comparator_rows": int(by_prefix.get("comparator", 0)),
		"controller_rows": int(by_prefix.get("controller", 0)),
		"response_rows": int(by_prefix.get("response", 0)),
		"gain_rows": int(by_prefix.get("gain", 0)),
		"delay_rows": int(by_prefix.get("delay", 0)),
		"stability_rows": int(by_prefix.get("stability", 0)),
		"saturation_rows": int(by_prefix.get("saturation", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 12 or int(c["steps"]) != 4 or int(c["rows"]) != 288 \
			or int(c["subject_rows"]) != 24 or int(c["sensed_rows"]) != 24 or int(c["sensor_rows"]) != 24 \
			or int(c["setpoint_rows"]) != 24 or int(c["comparator_rows"]) != 24 or int(c["controller_rows"]) != 24 \
			or int(c["response_rows"]) != 24 or int(c["gain_rows"]) != 24 or int(c["delay_rows"]) != 24 \
			or int(c["stability_rows"]) != 24 or int(c["saturation_rows"]) != 24 or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 11:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := feedback_row(surface, form, step)
				if  \
						str(r["panel_feedback"]).is_empty() or str(r["feedback_form"]).is_empty() \
						or not str(r["regulated_subject"]).contains("subject") or not str(r["sensed_variable"]).contains("sensed") \
						or not str(r["sensor_source"]).contains("sensor") or not str(r["setpoint_target"]).contains("setpoint") \
						or not str(r["comparator_threshold"]).contains("comparator") or not str(r["controller_decision_rule"]).contains("controller") \
						or not str(r["response_actuator"]).contains("response") or not str(r["gain_response_strength"]).contains("gain") \
						or not str(r["delay_lag"]).contains("delay") or not str(r["stability_oscillation_overshoot"]).contains("stability") \
						or not str(r["saturation"]).contains("saturation") or not str(r["feedback_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_feedback"]).contains("never shown as regulated") or not str(r["joint_feedback"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented sensed variable, setpoint, gain or delay") or str(r["template_cited"]) != "70.60" \
						or str(r["host_cited"]) != "16.44" or str(r["parallel_registers_cited"]) != "140.45 and 444.42 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var resort := feedback_row("sorting_filtering_list_panels", "regulated_subject", "respond")
	if not str(resort["regulated_subject"]).contains("a list re-sorting under the selection so the highlighted entry changes without any input is rejected"):
		errs.append("re-sort selection")
	var stale := feedback_row("status_stocks_panels", "sensor_source", "sense")
	if not str(stale["sensor_source"]).contains("displayed totals lagging the sensed state and driving a correction against a stale value is rejected"):
		errs.append("stale totals")
	var hidden := feedback_row("noble_justice_panels", "saturation", "respond")
	if not str(hidden["saturation"]).contains("filter saturation hiding entries while the panel presents as showing the full regulated set is rejected"):
		errs.append("filter saturation")
	var unsensed := feedback_row("unit_job_lists", "sensed_variable", "sense")
	if not str(unsensed["sensed_variable"]).contains("a loop responding to an unsensed variable is rejected"):
		errs.append("unsensed variable")
	var unrowed := feedback_row("military_squad_panels", "setpoint_target", "compare")
	if not str(unrowed["setpoint_target"]).contains("a loop responding to an unrowed setpoint is rejected"):
		errs.append("unrowed setpoint")
	var gain := feedback_row("panel_refresh_state_change", "gain_response_strength", "respond")
	if not str(gain["gain_response_strength"]).contains("gain invented contrary to rows is rejected"):
		errs.append("invented gain")
	var delay := feedback_row("panel_refresh_state_change", "delay_lag", "respond")
	if not str(delay["delay_lag"]).contains("delay invented contrary to rows is rejected"):
		errs.append("invented delay")
	var boundary := feedback_row("status_stocks_panels", "regulated_subject", "respond")
	if not str(boundary["behaviour"]).contains("never silently sense, compare, decide, respond or saturate"):
		errs.append("boundary feedback")
	if str(feedback_row("nope", "regulated_subject", "sense")["standing"]) != "rejected_unknown_surface" \
			or str(feedback_row("unit_job_lists", "nope", "sense")["standing"]) != "rejected_unknown_form" \
			or str(feedback_row("unit_job_lists", "regulated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

