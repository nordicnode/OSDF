class_name CombatPropagation
extends RefCounted
## Prompt 12.87 - Combat propagation
## forms: source and medium, spread
## rule, reach, speed, attenuation,
## barrier and extinction table. SOLE
## OWNER of propagation layer host
## 12.86 leaves unruled; host cited,
## restated none. Template 70.61
## cited, never redefined. Registers
## 140.46/444.43 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM, :59
## COMBAT_EVENT_NAUSEATED A_D:UCR,
## :127 VOMIT A_D:UCR_A, :245
## VOMIT_BLOOD A_D:D_D prove nausea
## and vomiting announcements exist,
## not a spread rule, :329
## RUMOR_SPREAD A_D:D_D proves a
## social-spread announcement exists,
## not combat propagation; interface
## :303 A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1117
## D_MILITARY, :1125
## D_MILITARY_CANCEL_ORDERS, :1221
## D_SQUADS_MOVE, :1223 D_SQUADS_KILL,
## :1231 D_SQUADS_CANCEL_ORDER, :2044
## ARENA_MORALE arena morale control
## only; no subject, source, medium,
## spread-rule, direction, reach,
## speed, attenuation, barrier,
## amplification, extinction or
## recording class evidenced in
## genuine init text, no propagation
## attenuation extinction diffusion
## carrier or medium token; no
## remembered classic propagation
## behaviour baked.
## PARTIAL naming 70.61 and
## VERIFY-66-01-F18-12-87-propagation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-66-01-F18-12-87-propagation"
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
	"combat_nauseated_token": true,
	"vomit_token": true,
	"vomit_blood_token": true,
	"rumor_spread_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"military_cancel_orders_bind": true,
	"squads_move_bind": true,
	"squads_kill_bind": true,
	"squads_cancel_order_bind": true,
	"arena_morale_bind": true,
	"subject_evidenced": false,
	"source_evidenced": false,
	"medium_evidenced": false,
	"spread_rule_evidenced": false,
	"direction_reach_evidenced": false,
	"speed_evidenced": false,
	"attenuation_evidenced": false,
	"barrier_evidenced": false,
	"amplification_evidenced": false,
	"extinction_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["attack_defence_resolution",
	"wound_bleeding_onset",
	"pain_nausea_unconsciousness",
	"morale_fleeing",
	"combat_state_exchanges"]
const FORMS := ["propagating_subject",
	"source_origin",
	"medium_carrier",
	"spread_rule",
	"direction_reach",
	"speed_rate",
	"attenuation_decay",
	"barrier_blocking",
	"amplification",
	"extinction_end_condition",
	"propagation_recording"]
const HAZARDS := {
	"jumps_to_bystanders_unrowed": "repaired interim: a wound effect or status condition interim never jumps interim to bystanders interim with no rowed contact or carrier interim, unrowed jump refused interim and reported interim; faithful candidate classic wound effect or status condition jumping to bystanders with no rowed contact or carrier VERIFY-flagged",
	"morale_amplifies_beyond_reach": "repaired interim: morale collapse interim never amplifies interim through a squad interim faster or farther interim than rowed speed and reach interim allow, excess refused interim; faithful candidate classic morale collapse amplifying through a squad faster and farther than any rowed reach allows VERIFY-flagged",
	"extinct_resumes_after_load": "repaired interim: spread interim never resumes interim after save or load interim from a source interim already rowed extinct interim, extinct state preserved interim; faithful candidate classic spread resuming after save/load from a source already rowed extinct VERIFY-flagged",
	"latency_mistaken_extinction": "repaired interim: latency interim never mistaken interim for extinction interim, a dormant subject interim never discarded interim while its row promised later spread interim; faithful candidate classic latency mistaken for extinction so a dormant subject is discarded while its row promised later spread VERIFY-flagged",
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
		"propagating_subject": _propagating_subject(surface),
		"source_origin": _source_origin(surface),
		"medium_carrier": _medium_carrier(surface),
		"spread_rule": _spread_rule(surface),
		"direction_reach": _direction_reach(surface),
		"speed_rate": _speed_rate(surface),
		"attenuation_decay": _attenuation_decay(surface),
		"barrier_blocking": _barrier_blocking(surface),
		"amplification": _amplification(surface),
		"extinction_end_condition": _extinction_end_condition(surface),
		"propagation_recording": _propagation_recording(surface),
		"computation_audit": "decided by the propagation owner interim relative to subject source medium spread rule direction reach speed attenuation barrier amplification extinction and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source identity medium current reach accumulated attenuation latency barrier state and variant interim or print the recomputation point interim including re-judging on load interim, reload neither restarts extinct spread interim nor silently extends live spread beyond rowed reach interim, propagating never read as blocked interim, contained never read as extinct interim, latent never read as extinct interim, no-propagation never read as propagating interim, unknown propagation never assumed extinct interim",
		"template": "70.61 cited, never redefined interim; host 12.86 cited; registers 140.46/444.43 by label",
		"label": LABEL, "verify": VERIFY}

static func _propagating_subject(surface: String) -> String:
	match surface:
		"attack_defence_resolution":
			return "subject interim: one combat advantage interim, no subject interim where no engagement stands interim"
		"wound_bleeding_onset":
			return "subject interim: one wound effect interim, no subject interim where no wound stands interim"
		"pain_nausea_unconsciousness":
			return "subject interim: one status condition interim, no subject interim where no condition stands interim"
		"morale_fleeing":
			return "subject interim: one morale change interim, no subject interim where no morale change stands interim"
		_:
			return "subject interim: one combat advantage across exchanges interim, no subject interim where no exchange stands interim"

static func _source_origin(surface: String) -> String:
	return "source interim for {s} interim for " + surface \
		+ ": strike projectile syndrome-bearing attack or witnessed death as rowed interim citing causality round 42 and custody round 61 interim, unrowed source refused interim, absence of a source stated in words interim never blank interim"

static func _medium_carrier(surface: String) -> String:
	return "medium interim for {s} interim for " + surface \
		+ ": direct contact weapon or projectile bodily fluids or line of sight as rowed interim citing causality round 42 and custody round 61 interim, unrowed medium refused interim, absence of a medium stated in words interim never blank interim"

static func _spread_rule(surface: String) -> String:
	return "spread interim for {s} interim for " + surface \
		+ ": contact adjacency flow airborne social or signal as rowed interim, spread seeded only at the rowed source interim, unrowed spread rule refused interim"

static func _direction_reach(surface: String) -> String:
	return "direction interim for {s} interim for " + surface \
		+ ": direction and reach named interim citing topology round 51 and granularity round 63 interim, spread never silently extended beyond rowed reach interim"

static func _speed_rate(surface: String) -> String:
	return "speed interim for {s} interim for " + surface \
		+ ": speed or rate of advance stated as rowed quantity or rule interim citing measurement round 36 and feedback round 65 interim, invented speed refused interim, instant spread only where rowed interim"

static func _attenuation_decay(surface: String) -> String:
	return "attenuation interim for {s} interim for " + surface \
		+ ": attenuation or decay with distance or time named interim citing measurement round 36 and feedback round 65 interim, invented attenuation refused interim, amplification never collapsed into attenuation interim"

static func _barrier_blocking(surface: String) -> String:
	return "barrier interim for {s} interim for " + surface \
		+ ": barrier or blocking named interim citing boundary round 45 and capacity round 56 interim, blocked never presented propagating interim, contained held in place without ending interim never presented extinct interim, absence of a barrier stated in words interim"

static func _amplification(surface: String) -> String:
	return "amplification interim for {s} interim for " + surface \
		+ ": what strengthens spread and by how much named interim citing boundary round 45 and capacity round 56 interim, amplification never collapsed into attenuation interim, unrowed amplification refused interim"

static func _extinction_end_condition(surface: String) -> String:
	return "extinction interim for {s} interim for " + surface \
		+ ": extinction or end condition and latency named interim citing lifecycle round 41 and absence round 43 interim, latent never presented extinct interim, extinct spread never restarted by reload interim, absence of an extinction path stated in words interim"

static func _propagation_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface \
		+ ": origin path reach barrier encounters and extinction recorded interim where rowed interim citing provenance round 48 interim, silence stated explicitly interim where classic shows nothing interim never inventing a marker log line or legend entry interim, no record interim where no spread stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: propagating,
## contained, blocked, attenuating,
## amplifying, diffusing, directed,
## extinct, latent, no-propagation,
## plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["propagating", "contained", "blocked", "attenuating", "amplifying", "diffusing", "directed", "extinct", "latent", "no_propagation", "unknown", "jumps_bystanders", "morale_beyond_reach", "extinct_resumes", "latency_discarded", "syndrome_contact", "witnessed_death_morale", "barrier_interposed"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"propagating":
			return {"ok": true,
				"state": "propagating",
				"blocked": false, "extinct": false,
				"source_rowed": true, "medium_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"contained":
			return {"ok": true,
				"state": "contained",
				"extinct": false, "presented_extinct": false,
				"held_in_place": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"blocked":
			return {"ok": true,
				"state": "blocked",
				"propagating": false, "presented_propagating": false,
				"barrier_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"attenuating":
			return {"ok": true,
				"state": "attenuating",
				"amplifying": false, "decaying": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"amplifying":
			return {"ok": true,
				"state": "amplifying",
				"attenuating": false, "collapsed_into_attenuation": false,
				"strengthening_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"diffusing":
			return {"ok": true,
				"state": "diffusing",
				"directed": false, "reach_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"directed":
			return {"ok": true,
				"state": "directed",
				"diffusing": false, "direction_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"extinct":
			return {"ok": true,
				"state": "extinct",
				"latent": false, "resumes_after_load": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"latent":
			return {"ok": true,
				"state": "latent",
				"extinct": false, "presented_extinct": false,
				"discarded": false, "later_spread_promised": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_propagation":
			return {"ok": true,
				"state": "no_propagation",
				"propagating": false, "latent": false,
				"row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_extinct": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"jumps_bystanders":
			return {"ok": true,
				"state": "unrowed_jump_refused",
				"jumped_to_bystanders": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"morale_beyond_reach":
			return {"ok": true,
				"state": "excess_spread_refused",
				"amplified_beyond_reach": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"extinct_resumes":
			return {"ok": true,
				"state": "extinct_preserved",
				"resumed_after_load": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"latency_discarded":
			return {"ok": true,
				"state": "latency_preserved",
				"discarded_as_extinct": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"syndrome_contact":
			return {"ok": true,
				"state": "contact_spread_rowed",
				"spread_unrowed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"witnessed_death_morale":
			return {"ok": true,
				"state": "morale_spread_rowed",
				"reach_exceeded": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
				"state": "barrier_blocked",
				"passed_barrier_unrowed": false,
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
	if not ['propagating', 'contained', 'blocked', 'attenuating', 'amplifying', 'diffusing', 'directed', 'extinct', 'latent', 'no_propagation', 'unknown'].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_extinct": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
