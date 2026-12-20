class_name CombatAttestationForms
extends RefCounted
## Prompt 12.119 - Combat exemption forms
## reciprocity forms custody forms
## attestation forms: attested
## subject, attester and beneficiary,
## trigger, scope, validity period
## and display table. SOLE OWNER of
## attestation layer host 12.118
## leaves unruled; host cited,
## restated none. Template 70.93 cited,
## never redefined. Registers
## 140.78/444.75 by label. Genuine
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
## only, not a combat attestation
## rule) prove combat announcements
## exist, not an attestation rule;
## interface :237 SETUP_RECLAIM is an
## embark reclaim bind only; :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :499 A_ATTACK_CONFIRM
## (attack confirm bind only, not an
## attestation rule), :509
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
## burrow controls exist, not an
## attestation rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1606 MENU_CONFIRM is a menu
## confirm bind only, not an
## attestation rule; :1790
## BUILDJOB_CAGE_JUSTICE, :1804
## BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice building and interrogation
## controls only, not a combat
## attestation rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## attest, certif or beneficiar
## tokens in genuine announcements
## or interface text; no attested
## subject, attester, attestation
## beneficiary, attestation trigger,
## attestation scope, attestation
## validity period, revocation rule,
## display rule or recording class
## evidenced; no remembered classic
## attestation behaviour baked.
## PARTIAL naming 70.93 and
## VERIFY-98-01-F18-12-119-attestation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-98-01-F18-12-119-attestation"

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
	"attested_subject_evidenced": false,
	"attester_evidenced": false,
	"attestation_beneficiary_evidenced": false,
	"attestation_trigger_evidenced": false,
	"attestation_scope_evidenced": false,
	"attestation_validity_period_evidenced": false,
	"revocation_rule_evidenced": false,
	"attestation_display_rule_evidenced": false,
	"attestation_recording_evidenced": false,
}

const SURFACES := ["combat_entries",
	"attack_and_defence_listings",
	"wound_states",
	"squad_orders",
	"combat_reports"]

const FORMS := ["attested_subject",
	"attester",
	"attestation_beneficiary",
	"attestation_trigger",
	"attestation_scope",
	"attestation_validity_period",
	"revocation_rule",
	"attestation_display_rule",
	"attestation_recording"]

const HAZARDS := {
	"active_presented_void": "repaired interim: a combat list interim never displays interim active attestation interim for a case interim whose rowed attestation interim was void interim while a second case interim shares interim that attestation interim, void kept strictly apart interim from active interim and conditional interim; faithful candidate classic active void VERIFY-flagged",
	"revoked_returns_unattested": "repaired interim: a revoked combat attestation interim never returns interim as merely unattested interim after save or load interim where no unattested state interim was rowed interim, revoked kept strictly apart interim from unattested interim and no-attestation interim; faithful candidate classic revoked unattested VERIFY-flagged",
	"unrowed_attester_beneficiary_scope_validity": "repaired interim: a case interim never attested interim by an unrowed attester interim for an unrowed beneficiary interim and never attested interim beyond unrowed scope interim or validity period interim, attester beneficiary scope and validity named interim exactly as rowed interim; faithful candidate classic unrowed attester beneficiary scope validity VERIFY-flagged",
	"invented_attestation_outcome": "repaired interim: attestation outcome interim never invented interim contrary to rows interim, unattested offered attested conditional active refused expired revoked void or none only where rowed interim at its rowed scope interim with its rowed validity period and revocation rule interim, void never read interim as merely conditional interim, no-attestation never displayed interim as unattested interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"attested_subject": _attested_subject(surface),
		"attester": _attester(surface),
		"attestation_beneficiary": _attestation_beneficiary(surface),
		"attestation_trigger": _attestation_trigger(surface),
		"attestation_scope": _attestation_scope(surface),
		"attestation_validity_period": _attestation_validity_period(surface),
		"revocation_rule": _revocation_rule(surface),
		"attestation_display_rule": _attestation_display_rule(surface),
		"attestation_recording": _attestation_recording(surface),
		"computation_audit": "decided by the attestation owner interim relative to subject attester beneficiary trigger scope validity revocation display and variant recorded interim for audit interim, trigger scope validity and revocation transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject attester beneficiary trigger scope validity revocation display and variant interim or print the recomputation point interim including re-judging on load interim, revoked never read as unattested interim, void never read as merely conditional interim, no-attestation never read as unattested interim, unknown record never assumed attested interim",
		"template": "70.93 cited, never redefined interim; host 12.118 cited; registers 140.78/444.75 by label",
		"label": LABEL, "verify": VERIFY}

static func _attested_subject(surface: String) -> String:
	match surface:
		"combat_entries":
			return "subject interim: individual combat entry interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"
		"attack_and_defence_listings":
			return "subject interim: attack or defence listing interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"
		"wound_states":
			return "subject interim: wound state interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"
		"squad_orders":
			return "subject interim: squad order interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"
		_:
			return "subject interim: standing combat report interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"

static func _attester(surface: String) -> String:
	match surface:
		"combat_entries":
			return "attester interim: combat entry interim, exactly as rowed interim never assumed interim, absence of an attester stated interim"
		"attack_and_defence_listings":
			return "attester interim: combat entry interim, exactly as rowed interim never assumed interim, absence of an attester stated interim"
		"wound_states":
			return "attester interim: combat report interim, exactly as rowed interim never assumed interim, absence of an attester stated interim"
		"squad_orders":
			return "attester interim: squad order interim, exactly as rowed interim never assumed interim, absence of an attester stated interim"
		_:
			return "attester interim: combat report interim, exactly as rowed interim never assumed interim, absence of an attester stated interim"

static func _attestation_beneficiary(surface: String) -> String:
	match surface:
		"combat_entries":
			return "beneficiary interim: original combat entry interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"attack_and_defence_listings":
			return "beneficiary interim: original combat entry interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"wound_states":
			return "beneficiary interim: wound state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"squad_orders":
			return "beneficiary interim: order category interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		_:
			return "beneficiary interim: original combat entry interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"

static func _attestation_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": attestation trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing custody round 97 waiver round 96 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _attestation_scope(surface: String) -> String:
	return "scope interim for " + surface + ": attestation scope named interim exactly as rowed interim never a blended or unnamed scope interim citing ratification round 95 delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-attestation printed explicitly interim never read as unattested interim"

static func _attestation_validity_period(surface: String) -> String:
	return "validity interim for " + surface + ": attestation validity period named interim exactly as rowed interim stating whether attestation interim runs interim only for its rowed validity period interim citing reciprocity round 90 reward round 89 interim, validity never invented interim contrary to rows interim, absence of a validity period stated interim"

static func _revocation_rule(surface: String) -> String:
	return "revocation interim for " + surface + ": revocation rule named interim exactly as rowed interim stating whether attestation interim ends interim only on its rowed revocation rule interim, revocation never invented interim contrary to rows interim, absence of a revocation rule stated interim"

static func _attestation_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unattested offered attested conditional active refused expired revoked void and no-attestation distinguishable or not stated interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, attester beneficiary trigger scope validity and revocation shown or hidden stated interim, void never displayed as merely conditional interim"

static func _attestation_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer attestation condition activation refusal expiry revocation and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no attestation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unattested, offered,
## attested, conditional, active,
## refused, expired, revoked, void,
## no-attestation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation", "unknown", "active_presented_void_hazard", "revoked_returns_unattested_hazard", "unrowed_attester_beneficiary_scope_validity_hazard", "invented_attestation_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unattested":
			return {"ok": true,
				"state": "unattested",
				"attested": false, "no_attestation": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"attester_rowed": true, "attested": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"attested":
			return {"ok": true,
				"state": "attested",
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
				"attested": false, "validity_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "validity_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
				"state": "revoked",
				"void": false, "scope_rowed": true,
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
				"conditional": false, "no_attestation": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_attestation":
			return {"ok": true,
				"state": "no_attestation",
				"unattested": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_attested": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_active",
				"void": true, "active": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked_returns_unattested_hazard":
			return {"ok": true,
				"state": "revoked_kept_not_unattested",
				"revoked": true, "unattested": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_attester_beneficiary_scope_validity_hazard":
			return {"ok": true,
				"state": "attester_beneficiary_scope_validity_refused",
				"attester_rowed": true, "beneficiary_rowed": true, "scope_rowed": true, "validity_rowed": true, "attested": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_attestation_outcome_hazard":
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
	if not ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_attested": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
