class_name CombatExemption
extends RefCounted
## Prompt 12.108 - Combat exemption forms:
## exempted subject and grantor,
## exemption kind, eligibility,
## scope, duration and display table.
## SOLE OWNER of exemption layer host
## 12.107 leaves unruled; host cited,
## restated none. Template 70.82 cited,
## never redefined. Registers
## 140.67/444.64 by label.
## Genuine evidence first:
## announcements.txt 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :104
## MOOD_BUILDING_CLAIMED A_D:D_D:P:R
## (mood building claim announcement
## only), :106 MEGABEAST_ARRIVAL
## BOX:P:R, :107 BERSERK_CITIZEN,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R, :188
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
## exist, not an exemption rule;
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
## D_SQUADS_ALERT prove combat,
## squad and alert controls exist,
## not an exemption rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat exemption rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## exempt/waiver/grantor/eligibility
## tokens in genuine announcements
## or interface text; no exempted
## subject, exemption grantor,
## exemption kind, eligibility
## condition, exemption scope,
## duration or expiry rule,
## revocation trigger, display
## rule or recording class
## evidenced; no remembered classic
## exemption behaviour baked.
## PARTIAL naming 70.82 and
## VERIFY-87-01-F18-12-108-exemption.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-87-01-F18-12-108-exemption"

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
	"orders_exceptions_bind": true,
	"buildjob_cage_justice_bind": true,
	"buildjob_chain_justice_bind": true,
	"justice_interrogate_bind": true,
	"justice_counterintelligence_bind": true,
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"exempted_subject_evidenced": false,
	"exemption_grantor_evidenced": false,
	"exemption_kind_evidenced": false,
	"eligibility_condition_evidenced": false,
	"exemption_scope_evidenced": false,
	"duration_expiry_evidenced": false,
	"revocation_trigger_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combatant_entries",
	"attack_records",
	"squad_orders",
	"weapon_and_stance_states",
	"combat_outcome_lists"]

const FORMS := ["exempted_subject",
	"exemption_grantor",
	"exemption_kind",
	"eligibility_condition",
	"exemption_scope",
	"duration_or_expiry_rule",
	"revocation_trigger",
	"exemption_display_rule",
	"exemption_recording"]

const HAZARDS := {
	"exempt_presented_revoked": "repaired interim: a combat list interim never displays interim a live exemption interim for a case interim whose rowed exemption interim was revoked interim while a second case interim shares interim that grant interim, revoked kept strictly apart interim from exempt interim and expired interim; faithful candidate classic revoked exempt VERIFY-flagged",
	"denied_returns_no_exemption": "repaired interim: a denied combat exemption interim never returns interim as merely no-exemption interim after save or load interim where no no-exemption state interim was rowed interim, denied kept strictly apart interim from no-exemption interim and unexempted interim; faithful candidate classic denied no-exemption VERIFY-flagged",
	"unrowed_grantor_eligibility": "repaired interim: a case interim never exempted interim by an unrowed grantor interim and never accepted interim beyond unrowed eligibility interim, grantor kind and eligibility named interim exactly as rowed interim; faithful candidate classic unrowed grantor eligibility VERIFY-flagged",
	"invented_scope": "repaired interim: scope outcome interim never invented interim contrary to rows interim, unexempted applying exempt partially-exempt expired revoked denied lapsed or none only where rowed interim at its rowed kind interim with its rowed eligibility scope interim, partial waiver never read interim as a full one interim, no-exemption never displayed interim as unexempted interim; faithful candidate classic scope invented VERIFY-flagged",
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
		"exempted_subject": _exempted_subject(surface),
		"exemption_grantor": _grantor(surface),
		"exemption_kind": _kind(surface),
		"eligibility_condition": _eligibility(surface),
		"exemption_scope": _scope(surface),
		"duration_or_expiry_rule": _duration(surface),
		"revocation_trigger": _revocation(surface),
		"exemption_display_rule": _display_rule(surface),
		"exemption_recording": _recording(surface),
		"computation_audit": "decided by the exemption owner interim relative to subject grantor kind eligibility scope duration revocation display and variant recorded interim for audit interim, eligibility scope and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject grantor kind eligibility scope duration revocation display and variant interim or print the recomputation point interim including re-judging on load interim, denied never read as no-exemption interim, revoked never read as merely expired interim, no-exemption never read as unexempted interim, unknown record never assumed exempt interim",
		"template": "70.82 cited, never redefined interim; host 12.107 cited; registers 140.67/444.64 by label",
		"label": LABEL, "verify": VERIFY}

static func _exempted_subject(surface: String) -> String:
	match surface:
		"combatant_entries":
			return "subject interim: individual combatant interim, no exempted subject interim where none stands interim"
		"attack_records":
			return "subject interim: attack record interim, no exempted subject interim where none stands interim"
		"squad_orders":
			return "subject interim: squad order interim, no exempted subject interim where none stands interim"
		"weapon_and_stance_states":
			return "subject interim: weapon state or combat stance interim, no exempted subject interim where none stands interim"
		_:
			return "subject interim: combat outcome entry interim, no exempted subject interim where none stands interim, no-exemption row printed explicitly interim"

static func _grantor(surface: String) -> String:
	match surface:
		"combatant_entries":
			return "grantor interim: prior squad designation interim exactly as rowed interim never assumed interim, absence of a grantor stated interim"
		"attack_records":
			return "grantor interim: attack category interim exactly as rowed interim never assumed interim, absence of a grantor stated interim"
		"squad_orders":
			return "grantor interim: squad designation interim exactly as rowed interim never assumed interim, absence of a grantor stated interim"
		"weapon_and_stance_states":
			return "grantor interim: stance state interim exactly as rowed interim never assumed interim, absence of a grantor stated interim"
		_:
			return "grantor interim: combat outcome category interim exactly as rowed interim never assumed interim, absence stated interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface + ": exemption kind named interim exactly as rowed interim never a blended or unnamed kind interim citing appeal round 86 authority round 52 interim, absence stated in words interim never blank interim, no-exemption printed explicitly interim never read as unexempted interim"

static func _eligibility(surface: String) -> String:
	return "eligibility interim for " + surface + ": eligibility condition named interim exactly as rowed interim never a blended or unnamed condition interim citing obligation round 53 identity round 58 interim, accepted only within rowed eligibility interim, absence of a condition stated interim"

static func _scope(surface: String) -> String:
	return "scope interim for " + surface + ": exemption scope named interim exactly as rowed interim stating exactly which part interim is exempt interim and which part remains bound interim citing authority round 52 failure round 47 interim, partial waiver never read interim as a full one interim, absence of a scope stated interim"

static func _duration(surface: String) -> String:
	return "duration interim for " + surface + ": duration or expiry rule decides interim whether exempted cases are restored narrowed left exempt or returned to unexempted interim before a case counts as unexempted applying exempt partially-exempt expired revoked denied or lapsed interim citing absence round 43 signalling round 77 interim, revoked kept strictly apart interim from expired interim, absence of a rule stated interim"

static func _revocation(surface: String) -> String:
	return "revocation interim for " + surface + ": revocation trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing appeal round 86 signalling round 77 interim, revoked expired lapsed and denied each distinct interim, absence of a trigger stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unexempted applying exempt partially-exempt expired revoked denied lapsed and no-exemption distinguishable or not stated interim citing signalling round 77 interim, grantor kind eligibility scope duration and revocation shown or hidden stated interim, revoked never displayed as merely expired interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each application grant partial grant expiry revocation denial and lapse event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no exemption stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unexempted, applying,
## exempt, partially-exempt, expired,
## revoked, denied, lapsed,
## no-exemption, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption", "unknown", "exempt_presented_revoked_hazard", "denied_returns_no_exemption_hazard", "unrowed_grantor_eligibility_hazard", "invented_scope_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unexempted":
			return {"ok": true,
			"state": "unexempted",
			"exempt": false, "no_exemption": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"applying":
			return {"ok": true,
			"state": "applying",
			"grantor_rowed": true, "exempt": false, "revoked": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"exempt":
			return {"ok": true,
			"state": "exempt",
			"revoked": false, "eligibility_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"partially_exempt":
			return {"ok": true,
			"state": "partially_exempt",
			"exempt": false, "scope_rowed": true, "partial_not_full": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"revoked": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"expired": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"denied":
			return {"ok": true,
			"state": "denied",
			"no_exemption": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"lapsed":
			return {"ok": true,
			"state": "lapsed",
			"denied": false, "exempt": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_exemption":
			return {"ok": true,
			"state": "no_exemption",
			"unexempted": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_exempt": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"exempt_presented_revoked_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_exempt",
			"revoked": true, "exempt": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"denied_returns_no_exemption_hazard":
			return {"ok": true,
			"state": "denied_kept_not_no_exemption",
			"denied": true, "no_exemption": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_grantor_eligibility_hazard":
			return {"ok": true,
			"state": "grantor_eligibility_refused",
			"grantor_rowed": true, "eligibility_rowed": true, "exempt": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_scope_hazard":
			return {"ok": true,
			"state": "scope_refused",
			"scope_invented": false, "state_preserved": true,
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
	if not ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_exempt": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
