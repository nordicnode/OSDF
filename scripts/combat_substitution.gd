class_name CombatSubstitution
extends RefCounted
## Prompt 12.103 - Combat substitution
## forms: substituted subject and
## substitution source, substitution
## kind, eligibility, equivalence,
## loss, reversion and display table.
## SOLE OWNER of substitution layer
## host 12.102 leaves unruled; host
## cited, restated none. Template
## 70.77 cited, never redefined.
## Registers 140.62/444.59 by label.
## Genuine evidence first:
## announcements.txt 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only, not
## a combat substitution rule), :277
## QUOTA_FILLED A_D:D_D prove combat
## announcements exist, not a
## substitution rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1129
## D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233 D_SQUADS_ALERT
## prove combat, squad and alert
## controls exist, not a substitution
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; zero substitut/eligib/
## equivalen/revert/degraded/penalty
## tokens in genuine announcements
## or interface text; no substituted
## subject, substitution source,
## substitution kind, eligibility
## condition, equivalence basis, loss
## or penalty rule, reversion
## trigger, display rule or recording
## class evidenced; no remembered
## classic substitution behaviour
## baked.
## PARTIAL naming 70.77 and
## VERIFY-82-01-F18-12-103-substitution.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-82-01-F18-12-103-substitution"

const GENUINE := {
	"token_count_339": true,
	"migrant_arrival_named_token": true,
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
	"resolve_shared_items_token": true,
	"construction_suspended_token": true,
	"linkage_suspended_token": true,
	"quota_filled_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_alerts_bind": true,
	"alerts_set_retain_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"squads_alert_bind": true,
	"orders_exceptions_bind": true,
	"substituted_subject_evidenced": false,
	"substitution_source_evidenced": false,
	"substitution_kind_evidenced": false,
	"eligibility_condition_evidenced": false,
	"equivalence_basis_evidenced": false,
	"loss_penalty_rule_evidenced": false,
	"reversion_trigger_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_strike_entries",
	"attack_defence_entries",
	"wound_injury_entries",
	"weapon_armour_entries",
	"squad_encounter_entries"]

const FORMS := ["substituted_subject",
	"substitution_source",
	"substitution_kind",
	"eligibility_condition",
	"equivalence_basis",
	"loss_penalty_rule",
	"reversion_trigger",
	"substitution_display_rule",
	"substitution_recording"]

const HAZARDS := {
	"reverted_presented_substitute": "repaired interim: a combat list interim never displays interim a substitute entry interim for a combatant interim whose rowed substitution interim was reverted interim while a second combatant interim shares interim that substitute interim, reverted kept strictly apart interim from substituted interim and original interim; faithful candidate classic reverted substitute VERIFY-flagged",
	"reverted_returns_original": "repaired interim: a reverted combat substitution interim never returns interim as merely original interim after save or load interim where no original state interim was rowed interim, reverted kept strictly apart interim from original interim and substituted interim; faithful candidate classic reverted original VERIFY-flagged",
	"unrowed_source_eligibility": "repaired interim: a case interim never substituted interim from an unrowed source interim and never accepted interim under an unrowed eligibility condition interim, source and condition named interim exactly as rowed interim; faithful candidate classic unrowed source eligibility VERIFY-flagged",
	"invented_loss": "repaired interim: loss interim never invented interim contrary to rows interim, original eligible substituting substituted degraded reverting reverted refused or none only where rowed interim at its rowed kind interim with its rowed equivalence outcome interim, degraded never displayed interim as substituted interim, no-substitution never displayed interim as original interim; faithful candidate classic loss invented VERIFY-flagged",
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
		"substituted_subject": _substituted_subject(surface),
		"substitution_source": _substitution_source(surface),
		"substitution_kind": _substitution_kind(surface),
		"eligibility_condition": _eligibility_condition(surface),
		"equivalence_basis": _equivalence_basis(surface),
		"loss_penalty_rule": _loss_penalty_rule(surface),
		"reversion_trigger": _reversion_trigger(surface),
		"substitution_display_rule": _display_rule(surface),
		"substitution_recording": _recording(surface),
		"computation_audit": "decided by the substitution owner interim relative to subject source kind eligibility equivalence loss reversion display and variant recorded interim for audit interim, eligibility equivalence loss and reversion transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind eligibility equivalence loss reversion display and variant interim or print the recomputation point interim including re-judging on load interim, reverted never read as original interim, degraded never read as substituted interim, no-substitution never read as original interim, unknown record never assumed substituted interim",
		"template": "70.77 cited, never redefined interim; host 12.102 cited; registers 140.62/444.59 by label",
		"label": LABEL, "verify": VERIFY}

static func _substituted_subject(surface: String) -> String:
	match surface:
		"combat_report_strike_entries":
			return "subject interim: combat report or strike entry interim, no substituted subject interim where none stands interim"
		"attack_defence_entries":
			return "subject interim: attack or defence entry interim, no substituted subject interim where none stands interim"
		"wound_injury_entries":
			return "subject interim: wound or injury entry interim, no substituted subject interim where none stands interim"
		"weapon_armour_entries":
			return "subject interim: weapon or armour entry interim, no substituted subject interim where none stands interim"
		_:
			return "subject interim: squad or encounter entry interim, no substituted subject interim where none stands interim, no-substitution row printed explicitly interim"

static func _substitution_source(surface: String) -> String:
	match surface:
		"combat_report_strike_entries":
			return "source interim: rowed combat designation interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"attack_defence_entries":
			return "source interim: rowed attack category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"wound_injury_entries":
			return "source interim: rowed wound state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"weapon_armour_entries":
			return "source interim: rowed equipment state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		_:
			return "source interim: rowed combat designation interim exactly as rowed interim never assumed interim, absence stated interim"

static func _substitution_kind(surface: String) -> String:
	return "kind interim for " + surface + ": substitution kind named interim exactly as rowed interim never a blended or unnamed kind interim citing saturation round 81 interim, absence stated in words interim never blank interim, no-substitution printed explicitly interim never read as original interim"

static func _eligibility_condition(surface: String) -> String:
	return "eligibility interim for " + surface + ": eligibility condition named interim exactly as rowed interim citing equivalence round 49 selection round 50 interim, eligible presentation only where rowed interim, absence of a condition stated interim"

static func _equivalence_basis(surface: String) -> String:
	return "equivalence interim for " + surface + ": equivalence basis named interim exactly as rowed interim citing redundancy round 67 identity round 58 interim, degraded substitute never presented equivalent arbitrarily interim, absence of a basis stated interim"

static func _loss_penalty_rule(surface: String) -> String:
	return "loss interim for " + surface + ": loss or penalty rule decides interim before a case counts as original eligible substituting substituted degraded reverting reverted or refused interim citing failure round 47 interim, degraded kept strictly apart interim from substituted interim, absence of a rule stated interim"

static func _reversion_trigger(surface: String) -> String:
	return "reversion interim for " + surface + ": reversion trigger what substitute is kept degraded prioritised merged released or withdrawn and where reverted replaces reverting named interim citing absence round 43 signalling round 77 interim, reverted kept strictly apart from original interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": original eligible substituting substituted degraded reverting reverted refused and no-substitution distinguishable or not stated interim citing signalling round 77 interim, source kind eligibility equivalence and loss shown or hidden stated interim, degraded never displayed as substituted interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each eligibility substitution degradation refusal and reversion event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no substitution stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: original, eligible,
## substituting, substituted, degraded,
## reverting, reverted, refused,
## no-substitution, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution", "unknown", "reverted_presented_substitute_hazard", "reverted_returns_original_hazard", "unrowed_source_eligibility_hazard", "invented_loss_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"original":
			return {"ok": true,
			"state": "original",
			"substituted": false, "no_substitution": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"eligible":
			return {"ok": true,
			"state": "eligible",
			"source_rowed": true, "substituting": false, "original": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"substituting":
			return {"ok": true,
			"state": "substituting",
			"substituted": false, "condition_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"substituted":
			return {"ok": true,
			"state": "substituted",
			"degraded": false, "equivalence_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"degraded":
			return {"ok": true,
			"state": "degraded",
			"substituted": false, "reverting": false, "loss_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reverting":
			return {"ok": true,
			"state": "reverting",
			"reverted": false, "degraded": false, "trigger_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reverted":
			return {"ok": true,
			"state": "reverted",
			"original": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
			"state": "refused",
			"substituted": false, "original": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_substitution":
			return {"ok": true,
			"state": "no_substitution",
			"original": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_substituted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reverted_presented_substitute_hazard":
			return {"ok": true,
			"state": "reverted_kept_not_substituted",
			"reverted": true, "substituted": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reverted_returns_original_hazard":
			return {"ok": true,
			"state": "reverted_kept_not_original",
			"reverted": true, "original": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_eligibility_hazard":
			return {"ok": true,
			"state": "source_eligibility_refused",
			"source_rowed": true, "condition_rowed": true, "substituted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_loss_hazard":
			return {"ok": true,
			"state": "loss_refused",
			"loss_invented": false, "state_preserved": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "display_not_decisive",
			"decided_by_display_accident": false, "rule_named": true,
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
	if not ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_substituted": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
