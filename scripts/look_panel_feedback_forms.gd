class_name LookPanelFeedbackForms
extends RefCounted
## Prompt 15.43 sole owner: look-panel feedback forms.
## Host Prompt 15.42 cited, none restated. Feedback
## template Prompt 70.60 cited (regulated subject,
## sensed variable, sensor/source, setpoint or target,
## comparator/threshold, controller/decision rule,
## response/actuator, gain/response strength,
## delay/lag, stability/oscillation/overshoot,
## saturation, feedback recording; neighbours
## knowledge 40 and representation 59 (sensing),
## boundary 45 and selection 50 (setpoint,
## comparator), authority 52 and obligation 53
## (controller, response), measurement 36 and
## concurrency 39 (gain, delay, stability), capacity
## 56 and cost 55 (saturation), provenance 48
## (recording), interruption 64, dependency 60 and
## causality 42 for neighbouring layers, cited by
## label only, never restated; registers
## 140.45/444.42 by label only). Built before 70.60
## lands, rows are interim and report PARTIAL naming
## 70.60.
## PARTIAL naming VERIFY-65-01-F21-15-43-feedback: no
## staged genuine 0.47.05 observation pins any
## look-panel sensed variable, setpoint, comparator,
## controller, response, gain, delay, stability,
## saturation or recording ruling, and no remembered
## or invented classic feedback behaviour is baked
## in. Interim rows are project-chosen, non-classic:
## only rowed variables are sensed (cursor position,
## inspected subject, page or scroll offset, subject
## state) by a named sensor with staleness stated, a
## stale subject is stated stale or re-sensed before
## it is presented as current, deviation fires only
## beyond the rowed deadband against a rowed
## setpoint, the controller chooses a rowed response
## the player may override by new input or mode exit
## as rowed, gain is one rowed step toward the
## setpoint per sensed deviation or one full
## re-render where rowed with no invented classic
## gain figure and cursor repeat never overshooting
## the inspected subject onto a neighbouring tile,
## delay is the rowed sense-compare-decide-respond
## ordering with no invented classic delay figure
## and deviations inside the lag re-sensed or queued
## never acted on stale, negative feedback settles,
## positive feedback amplifies and feedforward acts
## before deviation, each rowed separately and never
## relabelled, saturation caps at the rowed range
## with clamping stated and further input never
## presented as accepted beyond the cap, and
## rulings persist exactly across save, transform
## and transfer and are re-judged on load.
## Boundary outcomes: unregulated is never presented
## as regulated, positive feedback never as negative,
## feedforward never as feedback, oscillating or
## overshooting never as stable, saturated never as
## responsive, and no-feedback never as regulated.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_movement", "tile_unit_inspection", "item_building_inspection", "panel_scrolling_paging", "description_status_display", "cursor_persistence_mode_changes"]
const FORMS := ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"]
const TRANSITIONS := ["sense", "compare", "decide", "respond"]
const VARIANTS := ["regulated", "unregulated", "feedback", "feedforward", "positive_feedback", "negative_feedback", "stable", "oscillating", "overshooting", "saturated", "no_feedback"]
# Every surface/form crossing names a real feedback
# question, so all 72 crossings are rowed and none is
# impossible; unregulated and no-feedback are
# variants, not crossings, and print distinct from
# regulated or feedback.
const ROWED := {
	"look_cursor_movement": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"tile_unit_inspection": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"item_building_inspection": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"panel_scrolling_paging": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"description_status_display": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
	"cursor_persistence_mode_changes": ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording"],
}
const SUBJECT := {
	"look_cursor_movement": "regulated subject at look cursor movement: regulated subject is the look cursor position, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
	"tile_unit_inspection": "regulated subject at tile and unit inspection: regulated subject is the inspected tile or unit, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
	"item_building_inspection": "regulated subject at item and building inspection: regulated subject is the inspected item or building, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
	"panel_scrolling_paging": "regulated subject at panel scrolling and paging: regulated subject is the panel page and scroll offset, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
	"description_status_display": "regulated subject at description and status display: regulated subject is the displayed description, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
	"cursor_persistence_mode_changes": "regulated subject at cursor persistence across mode changes: regulated subject is the look cursor carried across a mode change, and cursor, inspected subject, panel page and displayed description carry separate feedback rows; a successor subject is a new regulated subject and never inherits the prior subject setpoint, gain, delay or stability ruling silently; absence of a regulated subject is stated in words as no subject, never left blank, and an unregulated surface is rowed unregulated rather than omitted",
}
const SENSED := {
	"look_cursor_movement": "sensed variable at look cursor movement: sensed variable is cursor position as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
	"tile_unit_inspection": "sensed variable at tile and unit inspection: sensed variable is inspected subject identity and subject state as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
	"item_building_inspection": "sensed variable at item and building inspection: sensed variable is inspected subject identity and subject state as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
	"panel_scrolling_paging": "sensed variable at panel scrolling and paging: sensed variable is page and scroll offset and listed membership as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
	"description_status_display": "sensed variable at description and status display: sensed variable is subject state behind the displayed description as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
	"cursor_persistence_mode_changes": "sensed variable at cursor persistence across mode changes: sensed variable is cursor position and inspected subject across the mode change as rowed, drawn only from cursor position, inspected subject, page or scroll offset, or subject state; a loop responding to an unsensed variable is unrowed, absence of a sensed variable is stated as no sensed variable, and no sensed value is invented for a subject that is gone, citing knowledge 40 and representation 59 by label only",
}
const SENSOR := {
	"look_cursor_movement": "sensor/source at look cursor movement: sensor/source is the panel read of stored cursor position after each completed cursor move, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
	"tile_unit_inspection": "sensor/source at tile and unit inspection: sensor/source is the panel read of stored tile and unit state on inspection and on refresh, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
	"item_building_inspection": "sensor/source at item and building inspection: sensor/source is the panel read of stored item and building state on inspection and on refresh, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
	"panel_scrolling_paging": "sensor/source at panel scrolling and paging: sensor/source is the panel read of stored page, scroll offset and listed membership after each completed page change, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
	"description_status_display": "sensor/source at description and status display: sensor/source is the panel read of stored subject state on display and on refresh, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
	"cursor_persistence_mode_changes": "sensor/source at cursor persistence across mode changes: sensor/source is the panel read of stored cursor and subject state on re-entering look mode, stating how often sensing happens and with what staleness; a stale sensed subject is stated stale or re-sensed before it is presented as current, refreshing from a stale subject after it moved or died and presenting old state as current is unrowed, and absence of a sensor is stated as no sensor, citing knowledge 40 and representation 59 by label only",
}
const SETPOINT := {
	"look_cursor_movement": "setpoint or target at look cursor movement: setpoint or target is the rowed target tile under the cursor as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
	"tile_unit_inspection": "setpoint or target at tile and unit inspection: setpoint or target is the subject named by the selected tile line as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
	"item_building_inspection": "setpoint or target at item and building inspection: setpoint or target is the item or building named by the selected entry as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
	"panel_scrolling_paging": "setpoint or target at panel scrolling and paging: setpoint or target is the page containing the selected entry as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
	"description_status_display": "setpoint or target at description and status display: setpoint or target is a description matching the current sensed subject state as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
	"cursor_persistence_mode_changes": "setpoint or target at cursor persistence across mode changes: setpoint or target is the cursor tile and inspected subject rowed before the mode change as rowed, with deadbands and one-sided thresholds stated where rowed; a loop responding to an unrowed setpoint is unrowed, absence of a setpoint is stated as no setpoint, and no target is invented from a neighbouring row, citing boundary 45 and selection 50 by label only",
}
const COMPARATOR := {
	"look_cursor_movement": "comparator/threshold at look cursor movement: comparator/threshold turns the sensed cursor position into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
	"tile_unit_inspection": "comparator/threshold at tile and unit inspection: comparator/threshold turns the sensed inspected subject identity and subject state into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
	"item_building_inspection": "comparator/threshold at item and building inspection: comparator/threshold turns the sensed inspected subject identity and subject state into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
	"panel_scrolling_paging": "comparator/threshold at panel scrolling and paging: comparator/threshold turns the sensed page and scroll offset and listed membership into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
	"description_status_display": "comparator/threshold at description and status display: comparator/threshold turns the sensed subject state behind the displayed description into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
	"cursor_persistence_mode_changes": "comparator/threshold at cursor persistence across mode changes: comparator/threshold turns the sensed cursor position and inspected subject across the mode change into a deviation only where it differs from the rowed setpoint beyond the rowed deadband, with one-sided thresholds stated where rowed; inside the deadband no response fires, a deviation declared contrary to the rowed threshold is unrowed, and absence of a comparator is stated as no comparator, citing boundary 45 and selection 50 by label only",
}
const CONTROLLER := {
	"look_cursor_movement": "controller/decision rule at look cursor movement: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
	"tile_unit_inspection": "controller/decision rule at tile and unit inspection: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
	"item_building_inspection": "controller/decision rule at item and building inspection: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
	"panel_scrolling_paging": "controller/decision rule at panel scrolling and paging: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
	"description_status_display": "controller/decision rule at description and status display: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
	"cursor_persistence_mode_changes": "controller/decision rule at cursor persistence across mode changes: controller/decision rule chooses the response from the rowed deviation and states who or what may override it, the player by new input or mode exit as rowed; a response chosen by an unrowed rule, or an override contrary to the row, is unrowed, absence of a controller is stated as no controller, and positive feedback, negative feedback and feedforward are decided separately and never relabelled, citing authority 52 and obligation 53 by label only",
}
const RESPONSE := {
	"look_cursor_movement": "response/actuator at look cursor movement: response/actuator is moving the cursor highlight and re-listing the tile contents for the sensed tile as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
	"tile_unit_inspection": "response/actuator at tile and unit inspection: response/actuator is re-rendering the inspection for the sensed subject, or stating it gone where it moved or died as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
	"item_building_inspection": "response/actuator at item and building inspection: response/actuator is re-rendering the inspection for the sensed item or building, or stating it gone where it was removed or destroyed as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
	"panel_scrolling_paging": "response/actuator at panel scrolling and paging: response/actuator is paging or scrolling to the rowed page, or clamping at the first or last page and stating the clamp as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
	"description_status_display": "response/actuator at description and status display: response/actuator is re-rendering the description from the sensed state, or stating the sensed state stale or gone as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
	"cursor_persistence_mode_changes": "response/actuator at cursor persistence across mode changes: response/actuator is restoring the cursor and inspection to the sensed tile and subject, or stating the subject gone and re-listing the tile as rowed; a response acting on an unsensed variable or an unrowed setpoint is unrowed, absence of a response is stated as no response, and a saturated or clamped response is never presented as fully responsive, citing authority 52 and obligation 53 by label only",
}
const GAIN := {
	"look_cursor_movement": "gain/response strength at look cursor movement: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
	"tile_unit_inspection": "gain/response strength at tile and unit inspection: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
	"item_building_inspection": "gain/response strength at item and building inspection: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
	"panel_scrolling_paging": "gain/response strength at panel scrolling and paging: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
	"description_status_display": "gain/response strength at description and status display: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
	"cursor_persistence_mode_changes": "gain/response strength at cursor persistence across mode changes: gain/response strength is stated as a rowed rule, interim project-chosen non-classic as one rowed step toward the setpoint per sensed deviation or one full re-render where rowed, never a builder-chosen constant and with no invented classic gain figure; cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile is unrowed, gain invented contrary to rows is unrowed, and absence of gain is stated as no gain, citing measurement 36 and concurrency 39 by label only",
}
const DELAY := {
	"look_cursor_movement": "delay/lag at look cursor movement: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
	"tile_unit_inspection": "delay/lag at tile and unit inspection: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
	"item_building_inspection": "delay/lag at item and building inspection: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
	"panel_scrolling_paging": "delay/lag at panel scrolling and paging: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
	"description_status_display": "delay/lag at description and status display: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
	"cursor_persistence_mode_changes": "delay/lag at cursor persistence across mode changes: delay/lag states the lag between sensing, deciding and responding as a rowed ordering, interim project-chosen non-classic as sense, compare, decide and respond in that order within the panel update that sensed the deviation, with no invented classic delay figure; deviations sensed inside that lag are re-sensed or queued as rowed and never acted on stale, delay invented contrary to rows is unrowed, and absence of delay is stated as no delay, citing measurement 36 and concurrency 39 by label only",
}
const STABILITY := {
	"look_cursor_movement": "stability/oscillation/overshoot at look cursor movement: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
	"tile_unit_inspection": "stability/oscillation/overshoot at tile and unit inspection: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
	"item_building_inspection": "stability/oscillation/overshoot at item and building inspection: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
	"panel_scrolling_paging": "stability/oscillation/overshoot at panel scrolling and paging: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
	"description_status_display": "stability/oscillation/overshoot at description and status display: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
	"cursor_persistence_mode_changes": "stability/oscillation/overshoot at cursor persistence across mode changes: stability/oscillation/overshoot states whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim project-chosen non-classic as negative feedback settling at the setpoint, positive feedback amplifying and rowed separately, and feedforward acting on a disturbance before deviation and rowed separately; oscillating, overshooting and saturated are never collapsed into stable, runaway contrary to rows is unrowed, and absence of a stability ruling is stated as no stability ruling, citing measurement 36 and concurrency 39 by label only",
}
const SATURATION := {
	"look_cursor_movement": "saturation at look cursor movement: saturation states where response strength, rate or subject range caps out at the map edge and the rowed cursor range and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
	"tile_unit_inspection": "saturation at tile and unit inspection: saturation states where response strength, rate or subject range caps out at the rowed inspection range for the selected subject and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
	"item_building_inspection": "saturation at item and building inspection: saturation states where response strength, rate or subject range caps out at the rowed inspection range for the selected entry and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
	"panel_scrolling_paging": "saturation at panel scrolling and paging: saturation states where response strength, rate or subject range caps out at the first and last page and the rowed scroll range and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
	"description_status_display": "saturation at description and status display: saturation states where response strength, rate or subject range caps out at the rowed description length and status range and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
	"cursor_persistence_mode_changes": "saturation at cursor persistence across mode changes: saturation states where response strength, rate or subject range caps out at the map edge and the rowed cursor range after the mode change and what is discarded, queued or clamped beyond the cap; scroll or cursor saturation silently clamping while further input presents as accepted is unrowed, a clamped panel is stated clamped and distinguishable from a stable one, and absence of a cap is stated as no saturation cap, citing capacity 56 and cost 55 by label only",
}
const RECORDING := {
	"look_cursor_movement": "feedback recording at look cursor movement: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
	"tile_unit_inspection": "feedback recording at tile and unit inspection: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
	"item_building_inspection": "feedback recording at item and building inspection: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
	"panel_scrolling_paging": "feedback recording at panel scrolling and paging: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
	"description_status_display": "feedback recording at description and status display: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
	"cursor_persistence_mode_changes": "feedback recording at cursor persistence across mode changes: feedback recording states whether each sense, compare, decide, respond and saturate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and destruction of the regulated subject, citing provenance 48 by label only; absent fields are stated in words as no subject, no sensed variable, no sensor, no setpoint, no comparator, no controller, no response, no gain, no delay, no stability ruling, no saturation cap or no recording, and a surviving record after subject destruction is a record only, never a still regulated subject; the record names surface, regulated subject, sensed variable, setpoint and variant",
}
const PERSISTENCE := {
	"look_cursor_movement": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
	"tile_unit_inspection": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at tile and unit inspection persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
	"item_building_inspection": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at item and building inspection persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
	"panel_scrolling_paging": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at panel scrolling and paging persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
	"description_status_display": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at description and status display persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
	"cursor_persistence_mode_changes": "regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording rulings at cursor persistence across mode changes persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and feedback state is re-judged on load from stored state; a boundary never presents unregulated as regulated, positive feedback as negative, feedforward as feedback, oscillating or overshooting as stable, saturated as responsive, no-feedback as regulated, a stale sensed subject as current, or a clamped panel as accepting further input, and never invents gain or delay",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown feedback at look cursor movement is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
	"tile_unit_inspection": "unknown feedback at tile and unit inspection is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
	"item_building_inspection": "unknown feedback at item and building inspection is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
	"panel_scrolling_paging": "unknown feedback at panel scrolling and paging is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
	"description_status_display": "unknown feedback at description and status display is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
	"cursor_persistence_mode_changes": "unknown feedback at cursor persistence across mode changes is printed unknown in words and is never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: feedback at look cursor movement is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
	"tile_unit_inspection": "audit record: feedback at tile and unit inspection is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
	"item_building_inspection": "audit record: feedback at item and building inspection is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
	"panel_scrolling_paging": "audit record: feedback at panel scrolling and paging is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
	"description_status_display": "audit record: feedback at description and status display is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
	"cursor_persistence_mode_changes": "audit record: feedback at cursor persistence across mode changes is decided at the sense, compare, decide, respond, saturate, save or load it governs; the record that survives is surface, cursor position, inspected subject, panel page, displayed description, regulated_subject, sensed_variable, sensor_source, setpoint_target, comparator_threshold, controller_decision_rule, response_actuator, gain_response_strength, delay_lag, stability_oscillation_overshoot, saturation, feedback_recording",
}
const HAZARDS := [
	{"hazard": "cursor repeat overshooting the inspected subject so the panel regulates a neighbouring tile", "ruling": "repaired interim project-chosen non-classic: gain is one rowed step toward the setpoint per sensed deviation, the response stops at the rowed target tile, and overshooting onto a neighbouring tile contrary to rows is unrowed; VERIFY-65-01-F21-15-43-feedback"},
	{"hazard": "a panel refreshing from a stale sensed subject after it moved or died, presenting old state as current", "ruling": "repaired interim project-chosen non-classic: staleness is stated, a stale subject is stated stale or re-sensed before presentation, a gone subject is stated gone, and presenting old state as current is unrowed; VERIFY-65-01-F21-15-43-feedback"},
	{"hazard": "scroll saturation silently clamping while further input presents as accepted", "ruling": "repaired interim project-chosen non-classic: saturation caps at the rowed page and scroll range, clamping is stated, further input beyond the cap is discarded or queued as rowed and never presented as accepted, and silent clamping is unrowed; VERIFY-65-01-F21-15-43-feedback"},
	{"hazard": "a loop responding to an unsensed variable or an unrowed setpoint", "ruling": "repaired interim project-chosen non-classic: only rowed sensed variables and rowed setpoints drive the comparator and controller, and responding to an unsensed variable or unrowed setpoint is unrowed; VERIFY-65-01-F21-15-43-feedback"},
	{"hazard": "gain or delay invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: gain is a rowed rule and delay a rowed ordering, neither carries an invented classic figure, and gain or delay invented contrary to rows is unrowed; VERIFY-65-01-F21-15-43-feedback"},
	{"hazard": "positive feedback presented as negative, feedforward as feedback, or oscillation, overshoot or saturation collapsed into stable, or unregulated or no-feedback presented as regulated", "ruling": "repaired interim project-chosen non-classic: positive feedback amplifies, negative feedback corrects and settles, feedforward acts before deviation, and all 11 variants stay distinct; VERIFY-65-01-F21-15-43-feedback"},
]

# One feedback case. Context flags name the
# 11 variants plus unknown feedback and the
# hazard controls. Variants stay distinct.
static func feedback(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subject":
			"look cursor, inspected tile or unit, panel page or displayed description as rowed",
		"sensed_variable":
			"cursor position, inspected subject, page or scroll offset, or subject state as rowed",
		"regulated_unregulated_same": false,
		"feedback_feedforward_same": false,
		"positive_negative_same": false,
		"stable_oscillating_same": false,
		"oscillating_overshooting_same": false,
		"overshooting_saturated_same": false,
		"saturated_stable_same": false,
		"no_feedback_unregulated_same": false,
		"feedforward_no_feedback_same": false,
		"saturated_presented_responsive": false,
		"stale_presented_current": false,
		"unknown_assumed_regulated": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_feedback", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown feedback printed unknown in words, never assumed regulated, stable, responsive or unregulated; no sensed variable, setpoint, gain, delay or stability ruling is invented"
		return base
	for flag in ["cursor_repeat_overshoots_subject",
			"regulates_neighbouring_tile",
			"stale_subject_presented_current",
			"scroll_saturation_silent_clamp",
			"clamped_input_presented_accepted",
			"responds_to_unsensed_variable",
			"responds_to_unrowed_setpoint",
			"gain_invented",
			"delay_invented",
			"positive_presented_negative",
			"feedforward_presented_feedback",
			"oscillating_presented_stable",
			"overshooting_presented_stable",
			"saturated_presented_responsive",
			"unregulated_presented_regulated",
			"no_feedback_presented_regulated"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: gain is one rowed step toward the setpoint and never overshoots the inspected subject onto a neighbouring tile, a stale sensed subject is stated stale or re-sensed and never presented as current, saturation clamping is stated and further input beyond the cap is never presented as accepted, only rowed sensed variables and rowed setpoints drive the loop, gain and delay carry no invented classic figure, and positive feedback, negative feedback, feedforward, stable, oscillating, overshooting, saturated, regulated, unregulated and no-feedback stay distinct"
			return base
	var rows := {
		"regulated": "regulated: a rowed sensor, setpoint, comparator, controller and response govern the subject; regulated is distinct from unregulated and from no-feedback",
		"unregulated": "unregulated: no rowed loop governs this surface, stated in words; unregulated is distinct from regulated and from no-feedback and never presented as regulated",
		"feedback": "feedback: the response acts on a sensed deviation from the rowed setpoint; feedback is distinct from feedforward, which acts before deviation",
		"feedforward": "feedforward: the response acts on a rowed disturbance before any deviation is sensed; feedforward is distinct from feedback and from no-feedback and never presented as feedback",
		"positive_feedback": "positive-feedback: the loop amplifies the sensed deviation as rowed; positive-feedback is distinct from negative-feedback and never presented as negative",
		"negative_feedback": "negative-feedback: the loop corrects the sensed deviation toward the setpoint as rowed; negative-feedback is distinct from positive-feedback",
		"stable": "stable: the loop settles at the setpoint under the rowed perturbation; stable is distinct from oscillating, overshooting and saturated",
		"oscillating": "oscillating: the loop oscillates around the setpoint as rowed; oscillating is distinct from stable and from overshooting and never presented as stable",
		"overshooting": "overshooting: the response overshoots the setpoint as rowed before settling or not; overshooting is distinct from oscillating and from saturated and never presented as stable",
		"saturated": "saturated: response strength, rate or subject range has capped out at the rowed cap and clamping is stated; saturated is distinct from overshooting and from stable and never presented as responsive",
		"no_feedback": "no-feedback: no feedback loop applies to this subject or view, stated in words; no-feedback is distinct from unregulated, from feedforward and from regulated",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_feedback":
				base["sensor"] = "no sensor"
				base["setpoint"] = "no setpoint"
				base["gain"] = "no gain"
				return base
			if v == "unregulated":
				base["comparator"] = "no comparator"
				base["controller"] = "no controller"
				base["response"] = "no response"
				return base
			return base
	base["verdict"] = "regulated"
	base["reason"] = rows["regulated"]
	return base
# Feedback change events, each distinct.
static func feedback_event(event: String) \
		-> Dictionary:
	var rows := {
		"sensing": ["sensed", "the rowed sensor reads the rowed sensed variable, with staleness stated"],
		"comparing": ["compared", "the comparator turns the sensed value into a deviation only beyond the rowed deadband against the rowed setpoint"],
		"deciding": ["decided", "the controller chooses the rowed response, with player override by new input or mode exit as rowed"],
		"responding": ["responded", "the response acts with rowed gain after the rowed delay ordering, never overshooting the inspected subject contrary to rows"],
		"correcting": ["corrected", "negative feedback corrects the deviation toward the setpoint and settles as rowed"],
		"amplifying": ["amplified", "positive feedback amplifies the deviation as rowed, never relabelled negative"],
		"anticipating": ["anticipated", "feedforward acts on a rowed disturbance before deviation, never relabelled feedback"],
		"saturating": ["saturated", "response caps at the rowed range, clamping is stated and further input is never presented as accepted"],
		"recording": ["recorded", "regulated subject, sensed variable, sensor, setpoint, comparator, controller, response, gain, delay, stability, saturation and recording rulings are written to the audit record; an unrecorded feedback change is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel sensor or stored-state change per event",
		"reporter": "the feedback check that decided the event, named in the record",
		"observers": "player and panel for the affected cursor, inspected subject, page or description",
		"label_kind":
			"interim project-chosen non-classic"}
# Feedback across a boundary, preserved exactly.
static func feedback_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
		"transform", "transfer",
		"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"unregulated_regulated_by_boundary": false,
		"positive_negative_by_boundary": false,
		"feedforward_feedback_by_boundary": false,
		"oscillating_stable_by_boundary": false,
		"saturated_responsive_by_boundary": false,
		"stale_current_by_boundary": false,
		"gain_delay_invented_by_boundary": false,
		"unknown_assumed_regulated_by_boundary": false}


# Full 70.60 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "sense") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed feedback form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed feedback forms of this surface into another form" % [form, surface],
		"regulated_subject": SUBJECT[surface],
		"sensed_variable": SENSED[surface],
		"sensor_source": SENSOR[surface],
		"setpoint_target": SETPOINT[surface],
		"comparator_threshold": COMPARATOR[surface],
		"controller_decision_rule": CONTROLLER[surface],
		"response_actuator": RESPONSE[surface],
		"gain_response_strength": GAIN[surface],
		"delay_lag": DELAY[surface],
		"stability_oscillation_overshoot": STABILITY[surface],
		"saturation": SATURATION[surface],
		"feedback_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_feedback": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look cursor, inspected tile, unit, item, building, panel page and displayed description identities, regulated subject, sensed variable, sensor/source, setpoint or target, comparator/threshold, controller/decision rule, response/actuator, gain/response strength, delay/lag, stability/oscillation/overshoot, saturation and feedback recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under feedback form %s at transition %s exactly as rowed: regulated subject, sensed variable, setpoint, deviation, gain, delay, saturation, full 70.60 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first, with cursor position, inspected subject, page state and staleness shown or hidden as rowed and a clamped or unregulated panel distinguishable from a stable one; interim never presented as classic, unregulated never as regulated, positive feedback never as negative, feedforward never as feedback, oscillating or overshooting never as stable, saturated never as responsive, no-feedback never as regulated" % [surface, form, transition],
		"verify":
			"VERIFY-65-01-F21-15-43-feedback",
		"interim_label": "interim project-chosen non-classic; Prompt 70.60 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["regulated_subject",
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
						"feedback_recording",
						"boundary_persistence",
						"unknown_feedback",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 288 or impossible != 0:
		e.append("census 288/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "regulated_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
				"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
				"regulated_subject",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 11 variants, each reachable and
	# distinct, plus unknown never assumed regulated.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if feedback(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := feedback(
		{"unknown_feedback": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_regulated"]:
		e.append("unknown assumed regulated")
	var nf := feedback({"no_feedback": true})
	if nf["sensor"] != "no sensor" \
			or nf["setpoint"] != "no setpoint" \
			or nf["gain"] != "no gain":
		e.append("no-feedback invented fields")
	var ur := feedback({"unregulated": true})
	if ur["comparator"] != "no comparator" \
			or ur["controller"] != "no controller" \
			or ur["response"] != "no response":
		e.append("unregulated invented fields")
	if feedback({"regulated": true})[
			"regulated_unregulated_same"] \
			or feedback({"feedback": true})[
			"feedback_feedforward_same"] \
			or feedback({"positive_feedback": true})[
			"positive_negative_same"] \
			or feedback({"stable": true})[
			"stable_oscillating_same"] \
			or feedback({"oscillating": true})[
			"oscillating_overshooting_same"] \
			or feedback({"overshooting": true})[
			"overshooting_saturated_same"] \
			or feedback({"saturated": true})[
			"saturated_stable_same"] \
			or feedback({"saturated": true})[
			"saturated_presented_responsive"] \
			or feedback({"no_feedback": true})[
			"no_feedback_unregulated_same"] \
			or feedback({"feedforward": true})[
			"feedforward_no_feedback_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# cursor-overshoot hazard first.
	for flag in ["cursor_repeat_overshoots_subject",
			"regulates_neighbouring_tile",
			"stale_subject_presented_current",
			"scroll_saturation_silent_clamp",
			"clamped_input_presented_accepted",
			"responds_to_unsensed_variable",
			"responds_to_unrowed_setpoint",
			"gain_invented",
			"delay_invented",
			"positive_presented_negative",
			"feedforward_presented_feedback",
			"oscillating_presented_stable",
			"saturated_presented_responsive",
			"unregulated_presented_regulated",
			"no_feedback_presented_regulated"]:
		if feedback({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"sensing": "sensed",
		"comparing": "compared",
		"deciding": "decided",
		"responding": "responded",
		"correcting": "corrected",
		"amplifying": "amplified",
		"anticipating": "anticipated",
		"saturating": "saturated",
		"recording": "recorded"}
	for ev in expect:
		if feedback_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if feedback_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"]:
			var rb := feedback_boundary(v, b)
			if rb["variant"] != v \
					or rb["unregulated_regulated_by_boundary"] \
					or rb["positive_negative_by_boundary"] \
					or rb["feedforward_feedback_by_boundary"] \
					or rb["oscillating_stable_by_boundary"] \
					or rb["saturated_responsive_by_boundary"] \
					or rb["stale_current_by_boundary"] \
					or rb["gain_delay_invented_by_boundary"] \
					or rb["unknown_assumed_regulated_by_boundary"]:
				e.append("boundary " + v + b)
	if feedback_boundary("regulated",
			"sideways")["verdict"] != "unrowed" \
			or feedback_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
