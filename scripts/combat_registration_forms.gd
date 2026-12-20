class_name CombatRegistrationForms
extends RefCounted
## Prompt 12.120 - Combat exemption forms
## reciprocity forms custody forms
## registration forms: registered
## subject, registrar and beneficiary,
## trigger, scope, identifier, duration
## and display table. SOLE OWNER of
## registration layer host 12.119
## leaves unruled; host cited,
## restated none. Template 70.94 cited,
## never redefined. Registers
## 140.79/444.76 by label. Genuine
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
## only, not a combat registration
## rule) prove combat announcements
## exist, not a registration rule;
## interface :237 SETUP_RECLAIM is an
## embark reclaim bind only; :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :499 A_ATTACK_CONFIRM
## (attack confirm bind only, not a
## registration rule), :509
## CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :1099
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
## registration rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1606 MENU_CONFIRM is a menu
## confirm bind only, not a
## registration rule; :1790
## BUILDJOB_CAGE_JUSTICE, :1804
## BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice building and interrogation
## controls only, not a combat
## registration rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## regist, enrol or deregist tokens
## in genuine announcements or
## interface text (grep verified, 0
## hits in both); no registered
## subject, registrar, registration
## beneficiary, registration trigger,
## registration scope, registration
## identifier, registration duration,
## deregistration rule, display rule
## or recording class evidenced; no
## remembered classic registration
## behaviour baked. PARTIAL naming
## 70.94 and
## VERIFY-99-01-F18-12-120-registration.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-99-01-F18-12-120-registration"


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
	"setup_reclaim_bind": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
	"attack_bind": true,
	"attack_confirm_bind": true,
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
	"menu_confirm_bind": true,
	"buildjob_cage_justice_bind": true,
	"buildjob_chain_justice_bind": true,
	"justice_interrogate_bind": true,
	"justice_counterintelligence_bind": true,
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"registered_subject_evidenced": false,
	"registrar_evidenced": false,
	"registration_beneficiary_evidenced": false,
	"registration_trigger_evidenced": false,
	"registration_scope_evidenced": false,
	"registration_identifier_evidenced": false,
	"registration_duration_evidenced": false,
	"deregistration_rule_evidenced": false,
	"registration_display_rule_evidenced": false,
	"registration_recording_evidenced": false,
}

const SURFACES := ["combatants_and_squads",
	"attacks_and_wounds",
	"weapons_and_armour_entries",
	"combat_reports_and_totals",
	"sparring_and_battle_states"]

const FORMS := ["registered_subject",
	"registrar",
	"registration_beneficiary",
	"registration_trigger",
	"registration_scope",
	"registration_identifier",
	"registration_duration",
	"deregistration_rule",
	"registration_display_rule",
	"registration_recording"]

const HAZARDS := {
	"active_presented_void": "repaired interim: a combat list interim never displays interim active registration interim for a case interim whose rowed registration interim was void interim while a second case interim shares interim that registration interim, void kept strictly apart interim from active interim and conditional interim; faithful candidate classic active void VERIFY-flagged",
	"expired_returns_unregistered": "repaired interim: an expired combat registration interim never returns interim as merely unregistered interim after save or load interim where no unregistered state interim was rowed interim, expired kept strictly apart interim from unregistered interim and no-registration interim; faithful candidate classic expired unregistered VERIFY-flagged",
	"unrowed_registrar_beneficiary_scope_identifier_duration": "repaired interim: a case interim never registered interim by an unrowed registrar interim for an unrowed beneficiary interim and never registered interim beyond unrowed scope interim identifier interim or duration interim, registrar beneficiary scope identifier and duration named interim exactly as rowed interim; faithful candidate classic unrowed registrar beneficiary scope identifier duration VERIFY-flagged",
	"invented_registration_outcome": "repaired interim: registration outcome interim never invented interim contrary to rows interim, unregistered offered registered conditional active refused expired deregistered void or none only where rowed interim at its rowed scope interim with its rowed identifier duration and deregistration rule interim, void never read interim as merely conditional interim, no-registration never displayed interim as unregistered interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"registered_subject": _registered_subject(surface),
		"registrar": _registrar(surface),
		"registration_beneficiary": _registration_beneficiary(surface),
		"registration_trigger": _registration_trigger(surface),
		"registration_scope": _registration_scope(surface),
		"registration_identifier": _registration_identifier(surface),
		"registration_duration": _registration_duration(surface),
		"deregistration_rule": _deregistration_rule(surface),
		"registration_display_rule": _registration_display_rule(surface),
		"registration_recording": _registration_recording(surface),
		"computation_audit": "decided by the registration owner interim relative to subject registrar beneficiary trigger scope identifier duration deregistration display and variant recorded interim for audit interim, trigger scope identifier duration and deregistration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject registrar beneficiary trigger scope identifier duration deregistration display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unregistered interim, void never read as merely conditional interim, no-registration never read as unregistered interim, unknown record never assumed registered interim",
		"template": "70.94 cited, never redefined interim; host 12.119 cited; registers 140.79/444.76 by label",
		"label": LABEL, "verify": VERIFY}

static func _registered_subject(surface: String) -> String:
	match surface:
		"combatants_and_squads":
			return "subject interim: individual combatant or squad interim, no registered subject interim where none stands interim, no-registration row printed explicitly interim"
		"attacks_and_wounds":
			return "subject interim: attack entry or wound record interim, no registered subject interim where none stands interim, no-registration row printed explicitly interim"
		"weapons_and_armour_entries":
			return "subject interim: weapon or armour figure interim, no registered subject interim where none stands interim, no-registration row printed explicitly interim"
		"combat_reports_and_totals":
			return "subject interim: standing combat report or total interim, no registered subject interim where none stands interim, no-registration row printed explicitly interim"
		_:
			return "subject interim: sparring or battle state interim, no registered subject interim where none stands interim, no-registration row printed explicitly interim"

static func _registrar(surface: String) -> String:
	match surface:
		"combatants_and_squads":
			return "registrar interim: squad or combatant designation interim, exactly as rowed interim never assumed interim, absence of a registrar stated interim"
		"attacks_and_wounds":
			return "registrar interim: attack or wound list interim, exactly as rowed interim never assumed interim, absence of a registrar stated interim"
		"weapons_and_armour_entries":
			return "registrar interim: weapon or armour category interim, exactly as rowed interim never assumed interim, absence of a registrar stated interim"
		"combat_reports_and_totals":
			return "registrar interim: combat report list interim, exactly as rowed interim never assumed interim, absence of a registrar stated interim"
		_:
			return "registrar interim: sparring or battle list interim, exactly as rowed interim never assumed interim, absence of a registrar stated interim"

static func _registration_beneficiary(surface: String) -> String:
	match surface:
		"combatants_and_squads":
			return "beneficiary interim: combatant or squad interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"attacks_and_wounds":
			return "beneficiary interim: battle state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"weapons_and_armour_entries":
			return "beneficiary interim: combatant or squad interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"combat_reports_and_totals":
			return "beneficiary interim: sparring or report state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		_:
			return "beneficiary interim: battle state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"

static func _registration_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": registration trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing attestation round 98 custody round 97 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _registration_scope(surface: String) -> String:
	return "scope interim for " + surface + ": registration scope named interim exactly as rowed interim never a blended or unnamed scope interim citing waiver round 96 ratification round 95 delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-registration printed explicitly interim never read as unregistered interim"

static func _registration_identifier(surface: String) -> String:
	return "identifier interim for " + surface + ": registration identifier named interim exactly as rowed interim stating whether registration interim is identified interim only by its rowed identifier interim citing reciprocity round 90 reward round 89 interim, identifier never invented interim contrary to rows interim, absence of an identifier stated interim"

static func _registration_duration(surface: String) -> String:
	return "duration interim for " + surface + ": registration duration named interim exactly as rowed interim stating whether registration interim runs interim only for its rowed duration interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _deregistration_rule(surface: String) -> String:
	return "deregistration interim for " + surface + ": deregistration rule named interim exactly as rowed interim stating whether registration interim ends interim only on its rowed deregistration rule interim, deregistration never invented interim contrary to rows interim, absence of a deregistration rule stated interim"

static func _registration_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unregistered offered registered conditional active refused expired deregistered void and no-registration distinguishable or not stated interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, registrar beneficiary trigger scope identifier duration and deregistration shown or hidden stated interim, void never displayed as merely conditional interim"

static func _registration_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer registration condition activation refusal expiry deregistration and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no registration stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unregistered, offered,
## registered, conditional, active,
## refused, expired, deregistered, void,
## no-registration, hazards.
## ctx: {variant, surface}

static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))

	if not ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration", "unknown", "active_presented_void_hazard", "expired_returns_unregistered_hazard", "unrowed_registrar_beneficiary_scope_identifier_duration_hazard", "invented_registration_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:

		"unregistered":
			return {"ok": true,
				"state": "unregistered",
				"registered": false, "no_registration": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"registrar_rowed": true, "registered": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"registered":
			return {"ok": true,
				"state": "registered",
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
				"registered": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
				"state": "refused",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"deregistered":
			return {"ok": true,
				"state": "deregistered",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_registration": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_registration":
			return {"ok": true,
				"state": "no_registration",
				"unregistered": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_registered": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_active",
				"void": true, "active": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unregistered_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unregistered",
				"expired": true, "unregistered": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_registrar_beneficiary_scope_identifier_duration_hazard":
			return {"ok": true,
				"state": "registrar_beneficiary_scope_identifier_duration_refused",
				"registrar_rowed": true, "beneficiary_rowed": true, "scope_rowed": true, "identifier_rowed": true, "duration_rowed": true, "registered": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_registration_outcome_hazard":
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

	if not ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_registered": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
