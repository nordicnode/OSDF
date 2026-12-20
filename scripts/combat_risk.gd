class_name CombatRisk
extends RefCounted
## Prompt 12.75 - Combat risk forms:
## friendly-fire/fall/equipment
## exposure, engagement pathways,
## mitigation, realised-harm
## recording. SOLE OWNER of risk
## layer host 12.74 leaves unruled;
## host cited, restated none.
## Template 70.49 cited, never
## redefined. Registers 140.34/
## 444.31 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :107 BERSERK_CITIZEN A_D:D_D:P:R,
## :119 CITIZEN_DEATH, :134
## EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D,
## :336 AGREEMENT_WARNING A_D:D_D;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :1117 D_MILITARY, :1119
## D_MILITARY_CREATE_SQUAD, :1125
## D_MILITARY_CANCEL_ORDERS, :1129
## D_MILITARY_ALERTS.
## No hazard source, exposed party,
## exposure pathway, probability
## basis, severity, warning,
## mitigation, residual, acceptance,
## transfer/sharing or realised-harm
## class evidenced in genuine init
## text; no risk/friendly-fire/
## hazard/exposure/mitigation token
## in init text (AGREEMENT_WARNING
## is agreement, not combat risk);
## no remembered classic risk
## behaviour or numbers baked.
## PARTIAL naming 70.49 and
## VERIFY-54.18-12-75-risk.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-54.18-12-75-risk"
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
	"agreement_warning_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"create_squad_bind": true,
	"cancel_orders_bind": true,
	"alerts_bind": true,
	"hazard_source_evidenced": false,
	"exposed_party_evidenced": false,
	"exposure_pathway_evidenced": false,
	"probability_basis_evidenced": false,
	"severity_evidenced": false,
	"warning_evidenced": false,
	"mitigation_evidenced": false,
	"residual_acceptance_evidenced": false,
	"transfer_sharing_evidenced": false,
	"realised_harm_evidenced": false,
}
const SURFACES := ["melee_combat",
	"ranged_combat", "wrestling",
	"charge_dodge", "combat_reports"]
const FORMS := ["hazard_source",
	"exposed_party_asset",
	"exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence",
	"detectability_warning",
	"mitigation_prevention",
	"residual_risk",
	"acceptance_tolerance",
	"transfer_sharing",
	"realised_harm_recording"]
const HAZARDS := {
	"bystander_friendly_fire_unrowed": "repaired interim: a bystander in a friendly-fire line arc or adjacency pathway is exposed interim before any shot interim, realised harm recorded against that exposure interim never as enemy action interim or unexplained interim; faithful candidate classic bystander struck by friendly fire with no prior exposure row VERIFY-flagged",
	"dodge_into_hazard_safe": "repaired interim: dodging into a hazard opens exposure interim at the dodge decision interim, never treated as safe movement interim, residual risk stands interim until the window closes interim; faithful candidate classic dodge into a hazard treated as safe movement VERIFY-flagged",
	"armour_failure_no_mitigation": "repaired interim: armour failure is recorded interim against the mitigation row interim that was in place interim, residual risk after mitigation stated interim, never as though no mitigation had been rowed interim; faithful candidate classic armour failure recorded as though no mitigation had been rowed VERIFY-flagged",
	"realised_harm_wrong_combatant": "repaired interim: realised harm is attributed interim between attacker defender equipment failure terrain and friendly source interim as rowed interim, never to the wrong combatant interim and never unrecorded interim; faithful candidate classic realised harm attributed to the wrong combatant VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report records risk; it mitigates
	# nothing and transfers no risk itself.
	return surface == "combat_reports" \
		and form in ["mitigation_prevention",
			"transfer_sharing"]

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if _impossible(surface, form):
		return {"ok": true,
			"key": surface + "__" + form,
			"reachable": false,
			"impossible": true,
			"reason": "impossible interim: a combat report records hazard exposed party and realised harm interim, it mitigates prevents transfers or shares no risk interim, no fields inherited interim",
			"template": "70.49 cited, never redefined interim; host 12.74 cited; registers 140.34/444.31 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"hazard_source": _hazard(surface),
		"exposed_party_asset": _exposed(surface),
		"exposure_window_pathway": _window(surface),
		"probability_likelihood_basis": _probability(surface),
		"severity_consequence": _severity(surface),
		"detectability_warning": _warning(surface),
		"mitigation_prevention": _mitigation(surface),
		"residual_risk": _residual(surface),
		"acceptance_tolerance": _acceptance(surface),
		"transfer_sharing": _transfer(surface),
		"realised_harm_recording": _realised(surface),
		"computation_audit": "decided by the risk owner interim relative to the exposure it governs interim, hazard exposed party window warning mitigation residual and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim",
		"persistence": "save load retire transform transfer mode-transfer preserve hazard exposed party window mitigation and residual state interim or print the recomputation point interim, unknown unmapped risk represented unknown interim never safe interim, no invented hazard warning mitigation or tolerance interim",
		"template": "70.49 cited, never redefined interim; host 12.74 cited; registers 140.34/444.31 by label",
		"label": LABEL, "verify": VERIFY}

static func _hazard(surface: String) -> String:
	match surface:
		"melee_combat":
			return "hazard interim: missed deflected and friendly melee blows interim, weapon and armour failure interim, markers combatant bystander weapon armour squad engagement interim, no hazard source interim where no engagement stands interim"
		"ranged_combat":
			return "hazard interim: friendly fire and missed or deflected shots interim along the firing line interim, equipment failure interim, no hazard source interim where no shot is loosed interim"
		"wrestling":
			return "hazard interim: falls joint injury and being thrown into hazards interim, equipment failure interim, no hazard source interim where no grapple stands interim"
		"charge_dodge":
			return "hazard interim: momentum collision and dodging into danger interim, fall and equipment failure interim, exposure opens at the charge or dodge decision interim"
		_:
			return "hazard interim: report cites the hazard source of the exposure interim, report itself is no hazard interim, unknown hazard never invented interim"

static func _exposed(surface: String) -> String:
	return "exposed interim for " + surface \
		+ ": combatants and bystanders in the pathway interim are exposed interim before harm interim, exposed distinct from mitigated interim, unexposed distinct from no-risk interim, no exposed party or asset interim where nobody stands in the pathway interim"

static func _window(surface: String) -> String:
	return "window interim for " + surface \
		+ ": line arc or adjacency pathway interim citing round 51 topology interim never restated interim, window opens when the engagement pathway forms interim and closes when it breaks interim, no exposure window or pathway interim where no pathway stands interim"

static func _probability(surface: String) -> String:
	return "probability interim for " + surface \
		+ ": likelihood basis is the rowed draw interim citing round 38 randomness interim and round 36 measurement interim for what any number means interim, no invented classic risk numbers interim, no probability basis interim where no draw is rowed interim"

static func _severity(surface: String) -> String:
	return "severity interim for " + surface \
		+ ": consequence is the wound fall or equipment loss the hazard can realise interim, severity stated interim never averaged away interim, no severity interim where no hazard stands interim"

static func _warning(surface: String) -> String:
	return "warning interim for " + surface \
		+ ": detectability citing round 40 knowledge interim, warning issued interim only where the exposed party can perceive the pathway interim, withheld interim where they cannot interim, no warning interim invented for unrowed risk interim"

static func _mitigation(surface: String) -> String:
	match surface:
		"wrestling":
			return "mitigation interim: equipment and skill mitigate fall and joint exposure interim, positioning mitigates throw-into-hazard interim, citing round 53 obligation interim for who must mitigate interim, no mitigation interim where none is rowed interim"
		"combat_reports":
			return "mitigation interim: report records the mitigation that was in place interim, report applies no mitigation interim"
		_:
			return "mitigation interim for " + surface \
				+ ": positioning and equipment mitigate exposure interim, mitigated distinct from residual interim, citing round 53 obligation interim for who must mitigate interim and round 52 authority interim for who may accept or forbid interim, no mitigation interim where none is rowed interim"

static func _residual(surface: String) -> String:
	return "residual interim for " + surface \
		+ ": risk remaining after mitigation interim stands interim until the window closes interim, residual distinct from accepted interim and from mitigated interim, no residual risk interim where mitigation removes the pathway interim or no hazard stands interim"

static func _acceptance(surface: String) -> String:
	return "acceptance interim for " + surface \
		+ ": residual risk accepted interim only within rowed tolerance interim by who may accept interim citing round 52 authority interim, beyond tolerance acceptance is refused interim and exposure reported interim, no acceptance interim where no tolerance is rowed interim"

static func _transfer(surface: String) -> String:
	return "transfer interim for " + surface \
		+ ": risk transferred or shared interim binds its new bearer interim only as rowed interim and only where the bearer is named interim, unnamed transfer refused interim, no transfer or sharing interim where none is rowed interim"

static func _realised(surface: String) -> String:
	return "realised interim for " + surface \
		+ ": realised harm recorded interim against its prior exposure interim attributed between attacker defender equipment failure terrain and friendly source interim citing round 42 causality interim and round 47 failure interim, realised distinct from averted interim, friendly-fire injury never recorded as enemy action interim or unexplained interim, no realised-harm recording interim where no harm realised interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 2,
		"impossible": 2,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: exposed, unexposed,
## mitigated, residual, accepted,
## realised, averted, no-risk.
## ctx: {variant, hazard, mitigation,
## prior_row, bearer_named,
## tolerance_exceeded, attribution}
## variant: exposed/unexposed/
## mitigated/residual/accepted/
## realised/averted/no_risk/unknown/
## transfer; hazard: friendly_fire/
## fall/equipment_failure/
## charge_collision/none; mitigation:
## none/positioning/equipment/skill.
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var hazard := String(ctx.get("hazard", "none"))
	var mitigation := String(ctx.get(
		"mitigation", "none"))
	if not ["exposed", "unexposed",
			"mitigated", "residual",
			"accepted", "realised",
			"averted", "no_risk",
			"unknown", "transfer"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["friendly_fire", "fall",
			"equipment_failure",
			"charge_collision",
			"none"].has(hazard):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["none", "positioning",
			"equipment", "skill"].has(mitigation):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if variant == "unknown":
		return {"ok": true,
			"state": "unknown",
			"safe": false,
			"exposed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "no_risk":
		if hazard != "none":
			return {"ok": true,
				"state": "invalid_no_risk",
				"safe": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "no_risk",
			"safe": true,
			"exposed": false,
			"residual": false,
			"reported": false,
			"label": LABEL, "verify": VERIFY}
	if variant == "unexposed":
		# Hazard may stand elsewhere; this
		# party is outside the pathway.
		return {"ok": true,
			"state": "unexposed",
			"safe": false,
			"exposed": false,
			"residual": false,
			"reported": false,
			"label": LABEL, "verify": VERIFY}
	if variant == "transfer":
		if not bool(ctx.get("bearer_named", false)):
			return {"ok": true,
				"state": "transfer_refused",
				"bound": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "transferred",
			"bound": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "realised":
		if not bool(ctx.get("prior_row", false)):
			return {"ok": true,
				"state": "realised_unrowed",
				"recorded": true,
				"attribution": String(ctx.get(
					"attribution", "unknown")),
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "realised",
			"recorded": true,
			"attribution": String(ctx.get(
				"attribution", "unknown")),
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "averted":
		if mitigation == "none":
			return {"ok": true,
				"state": "averted_unrowed",
				"recorded": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "averted",
			"recorded": true,
			"residual": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "accepted":
		if bool(ctx.get(
				"tolerance_exceeded", false)):
			return {"ok": true,
				"state": "acceptance_refused",
				"exposed": true,
				"residual": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "accepted",
			"exposed": true,
			"residual": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "mitigated" \
			or (variant == "exposed" \
				and mitigation != "none"):
		return {"ok": true,
			"state": "mitigated",
			"exposed": true,
			"residual": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "residual":
		return {"ok": true,
			"state": "residual",
			"exposed": true,
			"residual": true,
			"accepted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "state": "exposed",
		"exposed": true,
		"residual": true,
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
	if not ["exposed", "unexposed",
			"mitigated", "residual",
			"accepted", "realised",
			"averted", "no_risk",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_safe": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
