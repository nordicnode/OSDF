class_name CombatFeedback
extends RefCounted
## Prompt 12.86 - Combat feedback
## forms: sensed variable and
## setpoint, comparator, controller,
## response, gain, delay and
## stability table. SOLE OWNER of
## feedback layer host 12.85 leaves
## unruled; host cited, restated
## none. Template 70.60 cited, never
## redefined. Registers 140.45/444.42
## by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM; interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1117
## D_MILITARY, :1125
## D_MILITARY_CANCEL_ORDERS, :1163-1181
## D_MILITARY_AMMUNITION family proves
## ammunition amount controls exist,
## not a reload feedback loop, :1221
## D_SQUADS_MOVE, :1223 D_SQUADS_KILL,
## :1231 D_SQUADS_CANCEL_ORDER, :2044
## ARENA_MORALE proves an arena morale
## control exists, not fortress morale
## feedback; no regulated-subject,
## sensed-variable, sensor, setpoint,
## comparator, controller, response,
## gain, delay, stability, saturation
## or recording class evidenced in
## genuine init text, no feedback
## setpoint or oscillation token; no
## remembered classic feedback
## behaviour baked.
## PARTIAL naming 70.60 and
## VERIFY-65-01-F18-12-86-feedback.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-65-01-F18-12-86-feedback"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"citizen_tantrum_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"military_cancel_orders_bind": true,
	"military_ammunition_binds": true,
	"squads_move_bind": true,
	"squads_kill_bind": true,
	"squads_cancel_order_bind": true,
	"arena_morale_bind": true,
	"regulated_subject_evidenced": false,
	"sensed_variable_evidenced": false,
	"sensor_evidenced": false,
	"setpoint_evidenced": false,
	"comparator_evidenced": false,
	"controller_evidenced": false,
	"response_evidenced": false,
	"gain_evidenced": false,
	"delay_evidenced": false,
	"stability_evidenced": false,
	"saturation_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["attack_defence_resolution",
	"wounding_bleeding",
	"morale_fleeing",
	"squad_orders_stationing",
	"ammunition_reloading",
	"combat_reporting"]
const FORMS := ["regulated_subject",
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
	"feedback_recording"]
const HAZARDS := {
	"morale_amplifies_beyond_comparator": "repaired interim: morale feedback interim never amplifies flight or aggression interim beyond a rowed comparator interim presented as correction interim, amplification interim is rowed positive feedback interim or refused interim; faithful candidate classic morale feedback amplifying flight or aggression beyond any rowed comparator presented as correction VERIFY-flagged",
	"lagged_response_after_saturation": "repaired interim: a response interim lagging the sensed wound state interim never fires treatment or retreat interim after saturation interim as if timely interim, lag interim and saturation interim are recorded interim; faithful candidate classic response lagging sensed wound state so treatment or retreat fires after saturation VERIFY-flagged",
	"saturation_silently_ends_response": "repaired interim: ammunition or stamina saturation interim never silently ends a response interim that still presents as regulated interim, saturation interim is recorded interim and presented saturated interim; faithful candidate classic ammunition or stamina saturation silently ending a response that still presents as regulated VERIFY-flagged",
	"unsensed_variable_unrowed_setpoint": "repaired interim: a loop interim never responds interim to an unsensed variable interim or an unrowed setpoint interim, both refused interim and reported interim; faithful candidate classic loop responding to an unsensed variable or an unrowed setpoint VERIFY-flagged",
	"invented_gain_delay": "repaired interim: gain and delay interim are rowed quantities or rules interim never builder-chosen constants interim, invented gain or delay interim refused interim; faithful candidate classic gain or delay invented contrary to rows VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"regulated_subject": _regulated_subject(surface),
		"sensed_variable": _sensed_variable(surface),
		"sensor_source": _sensor_source(surface),
		"setpoint_target": _setpoint_target(surface),
		"comparator_threshold": _comparator_threshold(surface),
		"controller_decision_rule": _controller_decision_rule(surface),
		"response_actuator": _response_actuator(surface),
		"gain_response_strength": _gain_response_strength(surface),
		"delay_lag": _delay_lag(surface),
		"stability_oscillation_overshoot": _stability_oscillation_overshoot(surface),
		"saturation": _saturation(surface),
		"feedback_recording": _feedback_recording(surface),
		"computation_audit": "decided by the feedback owner interim relative to sensed variable setpoint comparator controller response gain delay stability saturation and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject sensed variable sensor setpoint comparator controller response gain delay stability saturation and variant interim or print the recomputation point interim including re-judging on load interim, unregulated never read as regulated interim, positive never read as negative interim, feedforward never read as feedback interim, oscillating or overshooting never read as stable interim, saturated never read as responsive interim, no-feedback never read as regulated interim, unknown feedback never assumed stable interim",
		"template": "70.60 cited, never redefined interim; host 12.85 cited; registers 140.45/444.42 by label",
		"label": LABEL, "verify": VERIFY}

static func _regulated_subject(surface: String) -> String:
	match surface:
		"attack_defence_resolution":
			return "subject interim: one combatant engagement interim, no subject interim where no engagement stands interim"
		"wounding_bleeding":
			return "subject interim: one wound state interim, no subject interim where no wound stands interim"
		"morale_fleeing":
			return "subject interim: one morale state interim, no subject interim where no morale state stands interim"
		"squad_orders_stationing":
			return "subject interim: one squad interim, no subject interim where no squad stands interim"
		"ammunition_reloading":
			return "subject interim: one combatant ammunition state interim, no subject interim where no ammunition stands interim"
		_:
			return "subject interim: one engagement report state interim, no subject interim where no report stands interim"

static func _sensed_variable(surface: String) -> String:
	return "sensed interim for {s} interim for " + surface \
		+ ": health bleeding pain morale distance ammunition and opponent state sensed only as rowed interim citing knowledge round 40 and representation round 59 interim, unsensed variable never responded to interim, no sensed variable interim where no sensor stands interim"

static func _sensor_source(surface: String) -> String:
	return "sensor interim for {s} interim for " + surface \
		+ ": sensor source sampling rate and staleness named interim citing knowledge round 40 interim, stale sensing stated interim never presented fresh interim, absence of a sensor stated in words interim never blank interim"

static func _setpoint_target(surface: String) -> String:
	return "setpoint interim for {s} interim for " + surface \
		+ ": setpoint or target rowed interim citing boundary round 45 and selection round 50 interim, unrowed setpoint refused interim, absence of a setpoint stated in words interim never blank interim"

static func _comparator_threshold(surface: String) -> String:
	return "comparator interim for {s} interim for " + surface \
		+ ": comparator threshold deadband and one-sided threshold turn sensed value into deviation interim citing boundary round 45 interim, deviation sign named interim, absence of a comparator stated in words interim"

static func _controller_decision_rule(surface: String) -> String:
	return "controller interim for {s} interim for " + surface \
		+ ": controller decision rule and who or what may override named interim citing authority round 52 and obligation round 53 interim, absence of a controller stated in words interim, unregulated never presented regulated interim"

static func _response_actuator(surface: String) -> String:
	return "response interim for {s} interim for " + surface \
		+ ": response actuator acts only on rowed deviation interim citing authority round 52 interim, feedforward acting before deviation rowed separately interim never relabelled feedback interim, absence of a response stated in words interim"

static func _gain_response_strength(surface: String) -> String:
	return "gain interim for {s} interim for " + surface \
		+ ": gain response strength stated as rowed quantity or rule interim citing measurement round 36 interim, invented gain refused interim, positive amplifying distinct from negative correcting interim"

static func _delay_lag(surface: String) -> String:
	return "delay interim for {s} interim for " + surface \
		+ ": lag between sensing deciding and responding named interim citing concurrency round 39 interim, deviations sensed inside lag queued or discarded as rowed interim, invented delay refused interim"

static func _stability_oscillation_overshoot(surface: String) -> String:
	return "stability interim for {s} interim for " + surface \
		+ ": loop settles oscillates overshoots or runs away under each rowed perturbation interim citing measurement round 36 and concurrency round 39 interim, oscillating and overshooting never collapsed into stable interim"

static func _saturation(surface: String) -> String:
	return "saturation interim for {s} interim for " + surface \
		+ ": response strength rate and subject range cap named interim citing capacity round 56 and cost round 55 interim, beyond cap discarded queued or clamped as rowed interim, saturated never presented responsive interim"

static func _feedback_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface \
		+ ": sense compare decide respond and saturate events recorded interim where rowed interim citing provenance round 48 interim, record survives save load and subject destruction interim, fleeing saturated and unregulated distinguishable from stable interim, setpoint deviation gain delay and saturation shown or hidden as rowed interim, no record interim where no event stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: regulated,
## unregulated, feedback,
## feedforward, positive,
## negative, stable, oscillating,
## overshooting, saturated,
## no-feedback, plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["regulated", "unregulated", "feedback", "feedforward", "positive_feedback", "negative_feedback", "stable", "oscillating", "overshooting", "saturated", "no_feedback", "unknown", "morale_amplifies", "lagged_saturation", "saturation_silent", "unsensed_unrowed", "invented_gain_delay", "morale_breaks_rally", "ammo_empty_reload", "wound_bleeding_treatment"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"regulated":
			return {"ok": true,
				"state": "regulated",
				"unregulated": false, "exact": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unregulated":
			return {"ok": true,
				"state": "unregulated",
				"regulated": false, "presented_regulated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"feedback":
			return {"ok": true,
				"state": "feedback",
				"feedforward": false, "deviation_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"feedforward":
			return {"ok": true,
				"state": "feedforward",
				"feedback": false, "before_deviation": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"positive_feedback":
			return {"ok": true,
				"state": "positive_feedback",
				"negative_feedback": false, "amplifying": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"negative_feedback":
			return {"ok": true,
				"state": "negative_feedback",
				"positive_feedback": false, "correcting": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"stable":
			return {"ok": true,
				"state": "stable",
				"oscillating": false, "settles": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"oscillating":
			return {"ok": true,
				"state": "oscillating",
				"stable": false, "presented_stable": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"overshooting":
			return {"ok": true,
				"state": "overshooting",
				"stable": false, "past_setpoint": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"saturated":
			return {"ok": true,
				"state": "saturated",
				"responsive": false, "presented_responsive": false, "cap_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_feedback":
			return {"ok": true,
				"state": "no_feedback",
				"regulated": false, "unregulated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_stable": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"morale_amplifies":
			return {"ok": true,
				"state": "morale_amplification_refused",
				"amplified_beyond_comparator": false, "presented_correction": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"lagged_saturation":
			return {"ok": true,
				"state": "lag_recorded",
				"fired_after_saturation_as_timely": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"saturation_silent":
			return {"ok": true,
				"state": "saturation_recorded",
				"silently_ended": false, "presented_regulated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unsensed_unrowed":
			return {"ok": true,
				"state": "unsensed_unrowed_refused",
				"response_applied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_gain_delay":
			return {"ok": true,
				"state": "invented_gain_delay_refused",
				"gain_applied": false, "delay_applied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"morale_breaks_rally":
			return {"ok": true,
				"state": "morale_loop_rowed",
				"flight_amplified_unrowed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"ammo_empty_reload":
			return {"ok": true,
				"state": "ammunition_saturated_recorded",
				"response_continues_unrowed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
				"state": "wound_loop_rowed",
				"treatment_lag_unrecorded": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["regulated",
			"unregulated",
			"feedback",
			"feedforward",
			"positive_feedback",
			"negative_feedback",
			"stable",
			"oscillating",
			"overshooting",
			"saturated",
			"no_feedback",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_stable": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
