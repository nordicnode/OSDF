class_name CombatBoundary
extends RefCounted
## Prompt 12.66 - Combat boundary
## forms: penetration/morale/
## stamina cliffs, exact-lethal
## edges and break hysteresis.
## SOLE OWNER of the boundary layer
## host 12.65 leaves unruled; host
## cited, restated none. Template
## 70.40 cited, never redefined.
## Registers 140.25/444.22 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R;
## interface.txt :2044 ARENA_MORALE,
## :2040/:2042 ARENA_CONFLICT_STATE_1/2,
## :1195 D_MILITARY_ADD_ARMOR,
## :1205 D_MILITARY_ADD_SHIELD,
## :1207 D_MILITARY_ADD_WEAPON;
## material_template_default.txt
## stone IMPACT_YIELD:120000,
## IMPACT_FRACTURE:120000,
## TENSILE_YIELD:15000 (raw values,
## no penetration rule). No armour
## penetration cliff/gradient,
## morale break/rally threshold or
## dead band, stamina floor,
## exact-lethal or threat-trigger
## inclusion class evidenced in
## genuine init/raw text; edge
## inclusion, overflow form,
## hysteresis, ownership and
## exact-at-threshold behaviour
## unevidenced; no remembered
## classic boundary baked. PARTIAL
## naming 70.40 and
## VERIFY-45.18-12-66-boundary.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-45.18-12-66-boundary"
const GENUINE := {
	"token_count_339": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"ambush_family_token": true,
	"arena_morale_bind": true,
	"arena_conflict_state_binds": true,
	"add_armor_bind": true,
	"add_shield_bind": true,
	"add_weapon_bind": true,
	"stone_impact_yield_120000": true,
	"stone_tensile_yield_15000": true,
	"penetration_cliff_evidenced": false,
	"penetration_gradient_evidenced": false,
	"morale_break_threshold_evidenced": false,
	"morale_rally_threshold_evidenced": false,
	"morale_dead_band_evidenced": false,
	"stamina_floor_evidenced": false,
	"exact_lethal_evidenced": false,
	"threat_trigger_inclusion_evidenced": false,
	"boundary_persistence_evidenced": false,
}
const SURFACES := ["armour_penetration",
	"morale_break_rally",
	"stamina_exhaustion",
	"lethal_damage", "threat_trigger"]
const FORMS := ["cliff", "gradient",
	"cap", "floor", "saturation",
	"hysteresis_dead_band"]
const REACHABLE := {
	"armour_penetration": ["cliff",
		"gradient"],
	"morale_break_rally": ["cliff",
		"hysteresis_dead_band"],
	"stamina_exhaustion": ["cap",
		"floor", "saturation"],
	"lethal_damage": ["cliff", "cap",
		"saturation"],
	"threat_trigger": ["cliff",
		"hysteresis_dead_band"],
}
## Interim thresholds, project-chosen
## units, never classic values.
const THRESHOLDS := {
	"armour_penetration": 100,
	"morale_break_rally": 25,
	"stamina_exhaustion": 0,
	"lethal_damage": 100,
	"threat_trigger": 50,
}
const RALLY_THRESHOLD := 40
const HAZARDS := {
	"penetration_flips_unrowed": "repaired interim: penetration flips only at the rowed interim threshold, exactly-at penetrates interim, one point either side a printed difference interim; faithful candidate classic unrowed flip value VERIFY-flagged",
	"rally_at_break_value": "repaired interim: break and rally are separate interim thresholds with a dead band in which current state persists interim, rallying at the break value refused interim; faithful candidate classic shared crossing with oscillation VERIFY-flagged",
	"exact_lethal_survives": "repaired interim: damage exactly at the interim lethal value kills approached by wounding or healing interim, extreme damage saturates with no wraparound to survival interim; faithful candidate classic exact-lethal survival VERIFY-flagged",
	"stamina_below_floor": "repaired interim: stamina saturates at the interim floor, further drain refuses the action interim, never wraps or goes negative interim; faithful candidate classic below-floor penalty form VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var reach: bool = REACHABLE[surface].has(form)
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": reach,
		"impossible": not reach,
		"subject_value_class": surface \
			+ " value interim, single owner interim",
		"boundary_form": _form(form, reach),
		"threshold_value_unit": _threshold(surface, reach),
		"below": _below(surface, form, reach),
		"exactly_at": _at(surface, form, reach),
		"above": _above(surface, form, reach),
		"approach_from_below": _approach(surface, true, reach),
		"approach_from_above": _approach(surface, false, reach),
		"boundary_ownership": "boundary owned solely by this owner interim, no second owner, host 12.65 cited never restated interim",
		"overflow_fate": _overflow(surface, form, reach),
		"rounding": _rounding(surface, reach),
		"persistence": "broken or rallied state, stamina position within its band and lethal-edge state persist and survive save load retire mode transfer as saved interim, morale state never re-derived from the bare value where history decides it interim",
		"template": "70.40 cited, never redefined interim; host 12.65 cited; registers 140.25/444.22 by label",
		"label": LABEL, "verify": VERIFY}

static func _threshold(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no threshold inherited interim"
	if surface == "morale_break_rally":
		return "interim break threshold 25 morale units approached by worsening, interim rally threshold 40 morale units approached by recovering, dead band 26 to 39 interim, project-chosen never classic interim"
	return "interim threshold %d project-chosen units interim, never a classic value interim" \
		% THRESHOLDS[surface]

static func _form(form: String,
		reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: form does not apply to this surface interim, no fields inherited interim, cliff never merged with gradient interim"
	match form:
		"cliff":
			return "cliff inclusive edge interim: verdict flips at the threshold interim, exactly-at rowed separately interim"
		"gradient":
			return "gradient interim: effect grades across rowed increments interim, distinct from cliff interim"
		"cap":
			return "cap interim: value stops at the cap interim, overflow fate rowed interim"
		"floor":
			return "floor interim: value stops at the floor interim, below-floor fate rowed interim"
		"saturation":
			return "saturation interim: extreme values saturate interim, never wraparound truncation or refusal silently interim"
		_:
			return "hysteresis dead band interim: two crossing values interim, current state persists between them interim"

static func _below(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no below behaviour inherited interim"
	match surface:
		"armour_penetration":
			return "below interim: blow does not penetrate interim, gradient form grades partial effect only interim"
		"morale_break_rally":
			return "below break interim: combatant broken interim, rally refused below rally threshold interim"
		"stamina_exhaustion":
			return "below floor interim: unreachable, drain saturates at floor and action refused interim"
		"lethal_damage":
			return "below interim: damage survivable interim, no death from this edge interim"
		_:
			return "below interim: threat trigger does not fire interim"

static func _at(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: exactly-at never assumed inside interim"
	match surface:
		"armour_penetration":
			return "exactly at interim: blow penetrates interim, inclusive edge interim"
		"morale_break_rally":
			return "exactly at break interim: combatant breaks approached by worsening interim; exactly at rally interim: combatant rallies approached by recovering interim"
		"stamina_exhaustion":
			return "exactly at floor interim: stamina permits no further exertion action interim, recovery still permitted interim"
		"lethal_damage":
			return "exactly at interim: damage kills interim, approached by wounding or healing alike interim"
		_:
			return "exactly at interim: threat trigger fires interim, inclusive edge interim"

static func _above(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no above behaviour inherited interim"
	match surface:
		"armour_penetration":
			return "above interim: blow penetrates interim, excess never wraps to non-penetration interim"
		"morale_break_rally":
			return "above rally interim: combatant rallied interim; inside dead band current state persists interim"
		"stamina_exhaustion":
			return "above floor interim: exertion permitted interim, drain toward floor rowed interim"
		"lethal_damage":
			return "above interim: damage kills interim, extreme damage saturates interim"
		_:
			return "above interim: threat trigger fires interim, latched until rowed clearing interim"

static func _approach(surface: String,
		from_below: bool, reach: bool) -> String:
	if not reach:
		return "impossible interim: no approach direction inherited interim"
	if surface == "morale_break_rally":
		if from_below:
			return "approach from below interim: recovering morale rallies only at rally threshold interim, dead band keeps broken state interim"
		return "approach from above interim: worsening morale breaks only at break threshold interim, dead band keeps rallied state interim"
	if surface == "lethal_damage":
		if from_below:
			return "approach from below interim: wounding up to exactly lethal kills interim"
		return "approach from above interim: healing back to exactly lethal still kills interim, healing below it survives interim"
	if from_below:
		return "approach from below interim: crossing upward takes the exactly-at verdict interim"
	return "approach from above interim: crossing downward takes the exactly-at verdict interim, no hysteresis unless rowed interim"

static func _overflow(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no overflow fate inherited interim"
	if form == "saturation" or form == "cap" \
			or form == "floor":
		return "overflow interim: excess discarded at saturation cap or floor interim, discarded quantity named interim, never wraparound interim"
	return "no overflow interim stated in words: values beyond threshold keep the above verdict interim, nothing discarded interim"

static func _rounding(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no rounding inherited interim"
	if surface == "armour_penetration":
		return "rounding interim: percentage or ratio penetration rounds down at the edge interim, exactly-at after rounding penetrates interim"
	return "no rounding interim stated in words: integer interim units compared exactly interim"

static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		reach += REACHABLE[s].size()
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": reach,
		"impossible": SURFACES.size() \
			* FORMS.size() - reach,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: threshold-1, threshold,
## threshold+1 from both directions.
static func evaluate(surface: String,
		value: int, prior_state: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var t: int = THRESHOLDS[surface]
	var verdict := ""
	match surface:
		"armour_penetration":
			verdict = "penetrates" if value >= t \
				else "does_not_penetrate"
		"morale_break_rally":
			if value <= t:
				verdict = "broken"
			elif value >= RALLY_THRESHOLD:
				verdict = "rallied"
			elif prior_state == "broken" \
					or prior_state == "rallied":
				verdict = prior_state
			else:
				return {"ok": false,
					"label": LABEL, "verify": VERIFY}
		"stamina_exhaustion":
			verdict = "exertion_refused_at_floor" \
				if value <= t else "exertion_permitted"
		"lethal_damage":
			verdict = "kills" if value >= t \
				else "survives"
		_:
			verdict = "trigger_fires" if value >= t \
				else "trigger_silent"
	return {"ok": true, "surface": surface,
		"value": value, "threshold": t,
		"verdict": verdict,
		"exactly_at": value == t,
		"wraparound": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
