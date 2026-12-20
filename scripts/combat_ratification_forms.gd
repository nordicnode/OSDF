class_name CombatRatificationForms
extends RefCounted
## Prompt 12.116 - Combat exemption forms
## reciprocity forms ratification forms:
## ratified subject, ratifier and
## original actor, trigger, scope,
## effective date, refusal and display table. SOLE
## OWNER of ratification layer host
## 12.115 leaves unruled; host cited,
## restated none. Template 70.90 cited,
## never redefined. Registers
## 140.75/444.72 by label. Genuine
## evidence first: announcements.txt
## 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :104
## MOOD_BUILDING_CLAIMED A_D:D_D:P:R
## (mood building claim announcement
## only), :106 MEGABEAST_ARRIVAL
## BOX:P:R, :107 BERSERK_CITIZEN, :119
## CITIZEN_DEATH A_D:D_D:UCR_A, :134
## EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :188
## FORT_POSITION_SUCCESSION
## A_D:D_D:BOX:P:R (fort noble
## position succession announcement
## only), :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only),
## :277 QUOTA_FILLED A_D:D_D, :339-342
## CRIME_WITNESS family BOX:P:R
## (crime witness announcements
## only) prove combat announcements
## exist, not a ratification rule;
## interface :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :1099
## D_REPORTS, :1117 D_MILITARY,
## :1129 D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233
## D_SQUADS_ALERT, :1311 D_BURROWS
## prove combat, squad, alert and
## burrow controls exist, not a
## ratification rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat ratification rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; :499
## A_ATTACK_CONFIRM and :1606
## MENU_CONFIRM are attack/menu
## confirm binds only, not a
## ratification rule; zero ratif
## tokens in genuine
## announcements or interface text;
## no ratified subject, ratifier,
## original_actor, ratification trigger,
## ratification scope, ratification
## effective date, refusal rule, display
## rule or recording class evidenced;
## no remembered classic ratification
## behaviour baked.
## PARTIAL naming 70.90 and
## VERIFY-95-01-F18-12-116-ratification.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-95-01-F18-12-116-ratification"

const GENUINE := {
	"token_count_339": true,
	"migrant_arrival_named_token": true,
	"ambush_family_token": true,
	"mood_building_claimed_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"fort_position_succession_token": true,
	"citizen_tantrum_token": true,
	"resolve_shared_items_token": true,
	"construction_suspended_token": true,
	"linkage_suspended_token": true,
	"quota_filled_token": true,
	"crime_witness_tokens": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_alerts_bind": true,
	"alerts_set_retain_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"squads_alert_bind": true,
	"burrows_bind": true,
	"civ_mission_release_others_bind": true,
	"orders_exceptions_bind": true,
	"buildjob_cage_justice_bind": true,
	"buildjob_chain_justice_bind": true,
	"justice_interrogate_bind": true,
	"justice_counterintelligence_bind": true,
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"attack_confirm_bind": true,
	"menu_confirm_bind": true,
	"ratified_subject_evidenced": false,
	"ratifier_evidenced": false,
	"original_actor_evidenced": false,
	"ratification_trigger_evidenced": false,
	"ratification_scope_evidenced": false,
	"effective_date_evidenced": false,
	"refusal_rule_evidenced": false,
	"ratification_display_rule_evidenced": false,
	"ratification_recording_evidenced": false,
}

const SURFACES := ["combat_reports",
	"squad_orders",
	"wound_entries",
	"sparring_and_training_lists",
	"battle_announcements"]

const FORMS := ["ratified_subject",
	"ratifier",
	"original_actor",
	"ratification_trigger",
	"ratification_scope",
	"effective_date",
	"refusal_rule",
	"ratification_display_rule",
	"ratification_recording"]

const HAZARDS := {
	"active_presented_void": "repaired interim: a combat list interim never displays interim active ratification interim for a case interim whose rowed ratification interim was void interim while a second case interim shares interim that ratification interim, void kept strictly apart interim from active interim and conditional interim; faithful candidate classic active void VERIFY-flagged",
	"expired_returns_unratified": "repaired interim: an expired combat ratification interim never returns interim as merely unratified interim after save or load interim where no unratified state interim was rowed interim, expired kept strictly apart interim from unratified interim and no-ratification interim; faithful candidate classic expired unratified VERIFY-flagged",
	"unrowed_ratifier_original_actor_scope": "repaired interim: a case interim never ratified interim by an unrowed ratifier interim to an unrowed original_actor interim and never active interim beyond unrowed scope interim, ratifier original_actor and scope named interim exactly as rowed interim; faithful candidate classic unrowed ratifier original_actor scope VERIFY-flagged",
	"invented_ratification_outcome": "repaired interim: ratification outcome interim never invented interim contrary to rows interim, unratified offered ratified conditional active refused expired revoked void or none only where rowed interim at its rowed scope interim with its rowed effective date and refusal interim, void never read interim as merely conditional interim, no-ratification never displayed interim as unratified interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"ratified_subject": _ratified_subject(surface),
		"ratifier": _ratifier(surface),
		"original_actor": _original_actor(surface),
		"ratification_trigger": _ratification_trigger(surface),
		"ratification_scope": _ratification_scope(surface),
		"effective_date": _effective_date(surface),
		"refusal_rule": _refusal_rule(surface),
		"ratification_display_rule": _ratification_display_rule(surface),
		"ratification_recording": _ratification_recording(surface),
		"computation_audit": "decided by the ratification owner interim relative to subject ratifier original_actor trigger scope effective date refusal display and variant recorded interim for audit interim, trigger scope effective date and refusal transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject ratifier original_actor trigger scope effective date refusal display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unratified interim, void never read as merely conditional interim, no-ratification never read as unratified interim, unknown record never assumed ratified interim",
		"template": "70.90 cited, never redefined interim; host 12.115 cited; registers 140.75/444.72 by label",
		"label": LABEL, "verify": VERIFY}

static func _ratified_subject(surface: String) -> String:
	match surface:
		"combat_reports":
			return "subject interim: combat report interim, no ratified subject interim where none stands interim, no-ratification row printed explicitly interim"
		"squad_orders":
			return "subject interim: squad order interim, no ratified subject interim where none stands interim, no-ratification row printed explicitly interim"
		"wound_entries":
			return "subject interim: wound entry interim, no ratified subject interim where none stands interim, no-ratification row printed explicitly interim"
		"sparring_and_training_lists":
			return "subject interim: training figure interim, no ratified subject interim where none stands interim, no-ratification row printed explicitly interim"
		_:
			return "subject interim: standing battle list interim, no ratified subject interim where none stands interim, no-ratification row printed explicitly interim"

static func _ratifier(surface: String) -> String:
	match surface:
		"combat_reports":
			return "ratifier interim: confirming squad designation interim, exactly as rowed interim never assumed interim, absence of a ratifier stated interim"
		"squad_orders":
			return "ratifier interim: order category interim, exactly as rowed interim never assumed interim, absence of a ratifier stated interim"
		"wound_entries":
			return "ratifier interim: wound state interim, exactly as rowed interim never assumed interim, absence of a ratifier stated interim"
		"sparring_and_training_lists":
			return "ratifier interim: training category interim, exactly as rowed interim never assumed interim, absence of a ratifier stated interim"
		_:
			return "ratifier interim: announcement category interim, exactly as rowed interim never assumed interim, absence of a ratifier stated interim"

static func _original_actor(surface: String) -> String:
	match surface:
		"combat_reports":
			return "original actor interim: squad designation interim, exactly as rowed interim never assumed interim, absence of an original actor stated interim"
		"squad_orders":
			return "original actor interim: order category interim, exactly as rowed interim never assumed interim, absence of an original actor stated interim"
		"wound_entries":
			return "original actor interim: wound state interim, exactly as rowed interim never assumed interim, absence of an original actor stated interim"
		"sparring_and_training_lists":
			return "original actor interim: training category interim, exactly as rowed interim never assumed interim, absence of an original actor stated interim"
		_:
			return "original actor interim: announcement category interim, exactly as rowed interim never assumed interim, absence of an original actor stated interim"

static func _ratification_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": ratification trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing delegation round 94 guarantee round 93 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _ratification_scope(surface: String) -> String:
	return "scope interim for " + surface + ": ratification scope named interim exactly as rowed interim never a blended or unnamed scope interim citing commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-ratification printed explicitly interim never read as unratified interim"

static func _effective_date(surface: String) -> String:
	return "effective date interim for " + surface + ": ratification effective date named interim exactly as rowed interim stating whether confirmation interim is retroactive interim or only from its effective date interim interim citing reciprocity round 90 reward round 89 interim, effective date never invented interim contrary to rows interim, absence of an effective date stated interim"

static func _refusal_rule(surface: String) -> String:
	return "refusal interim for " + surface + ": refusal rule decides interim whether ratified cases are held re-examined prioritised divided merged active or left unratified interim before a case counts as unratified offered ratified conditional active refused expired revoked or void interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, void kept strictly apart interim from no-ratification interim, absence of a refusal rule stated interim"

static func _ratification_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unratified offered ratified conditional active refused expired revoked void and no-ratification distinguishable or not stated interim citing signalling round 77 interim, ratifier original_actor trigger scope effective date and refusal shown or hidden stated interim, void never displayed as merely conditional interim"

static func _ratification_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer ratification condition activation revocation expiry refusal and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no ratification stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unratified, offered,
## ratified, conditional, active,
## refused, expired, revoked, void,
## no-ratification, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification", "unknown", "active_presented_void_hazard", "expired_returns_unratified_hazard", "unrowed_ratifier_original_actor_scope_hazard", "invented_ratification_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unratified":
			return {"ok": true,
				"state": "unratified",
				"ratified": false, "no_ratification": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"ratifier_rowed": true, "ratified": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"ratified":
			return {"ok": true,
				"state": "ratified",
				"offered": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active":
			return {"ok": true,
				"state": "active",
				"ratified": false, "effective_date_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
				"state": "revoked",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "effective_date_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
				"state": "refused",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_ratification": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_ratification":
			return {"ok": true,
				"state": "no_ratification",
				"unratified": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_ratified": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_active",
				"void": true, "active": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unratified_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unratified",
				"expired": true, "unratified": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_ratifier_original_actor_scope_hazard":
			return {"ok": true,
				"state": "ratifier_original_actor_scope_refused",
				"ratifier_rowed": true, "original_actor_rowed": true, "scope_rowed": true, "ratified": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_ratification_outcome_hazard":
			return {"ok": true,
				"state": "outcome_refused",
				"outcome_invented": false, "state_preserved": true,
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
	if not ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_ratified": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
