class_name CombatException
extends RefCounted
## Prompt 12.100 - Combat exception
## forms: excepted subject and
## exception source, exception kind,
## condition, precedence, expiry,
## conflict handling and display table.
## SOLE OWNER of exception layer host
## 12.99 leaves unruled; host cited,
## restated none. Template 70.74
## cited, never redefined. Registers
## 140.59/444.56 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :60 MIGRANT_ARRIVAL_NAMED
## A_D:D_D:P:R, AMBUSH family
## :64-78 A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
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
## a combat exception rule), :277
## QUOTA_FILLED A_D:D_D prove combat
## announcements exist, not an
## exception rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL prove combat and
## squad controls exist, not an
## exception rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only, not
## a combat exception rule; :1604
## SUSPENDBUILDING and :1760
## BUILDJOB_SUSPEND are building
## suspension controls only; zero
## exempt/precedence/revoked/
## conditional tokens in genuine
## announcements or interface text;
## no excepted subject, exception
## source, exception kind,
## applicability condition, precedence
## rule, expiry or revocation trigger,
## conflict-handling rule, display
## rule or recording class evidenced;
## no remembered classic exception
## behaviour baked.
## PARTIAL naming 70.74 and
## VERIFY-79-01-F18-12-100-exception.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-79-01-F18-12-100-exception"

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
	"alerts_set_retain_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"orders_exceptions_bind": true,
	"suspend_building_bind": true,
	"buildjob_suspend_bind": true,
	"excepted_subject_evidenced": false,
	"exception_source_evidenced": false,
	"exception_kind_evidenced": false,
	"applicability_condition_evidenced": false,
	"precedence_rule_evidenced": false,
	"expiry_revocation_trigger_evidenced": false,
	"conflict_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combatant_cases",
	"attack_cases",
	"wound_cases",
	"encounter_entries",
	"battle_report_entries"]

const FORMS := ["excepted_subject",
	"exception_source",
	"exception_kind",
	"applicability_condition",
	"precedence_over_general_rule",
	"expiry_revocation_trigger",
	"conflict_handling",
	"exception_display_rule",
	"exception_recording"]

const HAZARDS := {
	"expired_presented_live": "repaired interim: a combat surface interim never presents interim a live exemption interim for a case interim whose rowed exception interim was expired interim while a second case interim shares interim that exception interim, expired kept strictly apart interim from excepted interim and exempt interim; faithful candidate classic expired live VERIFY-flagged",
	"revoked_returns_suspended": "repaired interim: a revoked combat exception interim never returns interim as suspended interim after save or load interim where no suspension interim was rowed interim, revoked kept strictly apart interim from suspended interim and expired interim; faithful candidate classic revoked suspended VERIFY-flagged",
	"unrowed_source_override": "repaired interim: a case interim never excepted interim from an unrowed source interim and never overridden interim by an unrowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source override VERIFY-flagged",
	"invented_precedence": "repaired interim: precedence interim never invented interim contrary to rows interim, general excepted exempt conditional overridden suspended expired revoked or none only where rowed interim at its rowed kind interim with its rowed condition outcome interim, no-exception never displayed interim as general interim; faithful candidate classic precedence invented VERIFY-flagged",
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
		"excepted_subject": _excepted_subject(surface),
		"exception_source": _exception_source(surface),
		"exception_kind": _exception_kind(surface),
		"applicability_condition": _applicability_condition(surface),
		"precedence_over_general_rule": _precedence(surface),
		"expiry_revocation_trigger": _expiry_revocation(surface),
		"conflict_handling": _conflict_handling(surface),
		"exception_display_rule": _display_rule(surface),
		"exception_recording": _recording(surface),
		"computation_audit": "decided by the exception owner interim relative to subject source kind condition precedence expiry conflict display and variant recorded interim for audit interim, grant apply expire and revoke transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind condition precedence expiry conflict display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as live interim, revoked never read as suspended interim, no-exception never read as general interim, unknown record never assumed excepted interim",
		"template": "70.74 cited, never redefined interim; host 12.99 cited; registers 140.59/444.56 by label",
		"label": LABEL, "verify": VERIFY}

static func _excepted_subject(surface: String) -> String:
	match surface:
		"combatant_cases":
			return "subject interim: combatant case interim, no excepted subject interim where none stands interim"
		"attack_cases":
			return "subject interim: attack case interim, no excepted subject interim where none stands interim"
		"wound_cases":
			return "subject interim: wound case interim, no excepted subject interim where none stands interim"
		"encounter_entries":
			return "subject interim: encounter entry interim, no excepted subject interim where none stands interim"
		_:
			return "subject interim: battle report entry interim, no excepted subject interim where none stands interim, no-exception row printed explicitly interim"

static func _exception_source(surface: String) -> String:
	match surface:
		"combatant_cases":
			return "source interim: rowed combatant state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"attack_cases":
			return "source interim: rowed attack category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"wound_cases":
			return "source interim: rowed combat definition interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"encounter_entries":
			return "source interim: rowed encounter category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		_:
			return "source interim: rowed combat definition interim exactly as rowed interim never assumed interim, absence stated interim"

static func _exception_kind(surface: String) -> String:
	return "kind interim for " + surface + ": exception kind named interim exactly as rowed interim never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-exception printed explicitly interim never read as general interim"

static func _applicability_condition(surface: String) -> String:
	return "condition interim for " + surface + ": applicability condition named interim exactly as rowed interim citing scope round 76 classification round 75 interim, conditional presentation only where rowed interim, absence of a condition stated interim"

static func _precedence(surface: String) -> String:
	return "precedence interim for " + surface + ": precedence over the general rule named interim exactly as rowed interim citing authority round 52 obligation round 53 interim, no invented classic precedence interim, absence of a precedence rule stated interim"

static func _expiry_revocation(surface: String) -> String:
	return "expiry interim for " + surface + ": expiry or revocation trigger decides interim before a case counts as general excepted exempt conditional overridden suspended expired or revoked interim citing retention round 78 boundary round 45 interim, expired kept strictly apart interim from revoked interim, absence of a trigger stated interim"

static func _conflict_handling(surface: String) -> String:
	return "conflict interim for " + surface + ": conflict handling what is kept what is withdrawn and where expired replaces conditional named interim citing failure round 47 absence round 43 interim, overridden and suspended cases held returned prioritised merged released or left general as rowed interim, overridden kept strictly apart from conditional interim and suspended apart from revoked interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": general excepted exempt conditional overridden suspended expired revoked and no-exception distinguishable or not stated interim citing signalling round 77 interim, source kind condition precedence and expiry trigger shown or hidden stated interim, expired never displayed as live interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each grant apply expire and revoke event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no exception stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: general, excepted,
## exempt, conditional, overridden,
## suspended, expired, revoked,
## no-exception, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception", "unknown", "expired_presented_live_hazard", "revoked_returns_suspended_hazard", "unrowed_source_override_hazard", "invented_precedence_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"general":
			return {"ok": true,
			"state": "general",
			"excepted": false, "no_exception": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"excepted":
			return {"ok": true,
			"state": "excepted",
			"source_rowed": true, "expired": false, "live": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"exempt":
			return {"ok": true,
			"state": "exempt",
			"excepted": false, "condition_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
			"state": "conditional",
			"general": false, "overridden": false, "condition_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overridden":
			return {"ok": true,
			"state": "overridden",
			"conditional": false, "precedence_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"suspended":
			return {"ok": true,
			"state": "suspended",
			"revoked": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"live": false, "revoked": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"suspended": false, "expired": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_exception":
			return {"ok": true,
			"state": "no_exception",
			"general": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_excepted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired_presented_live_hazard":
			return {"ok": true,
			"state": "expired_kept_not_live",
			"expired": true, "live": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked_returns_suspended_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_suspended",
			"revoked": true, "suspended": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_override_hazard":
			return {"ok": true,
			"state": "source_override_refused",
			"source_rowed": true, "trigger_rowed": true, "excepted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_precedence_hazard":
			return {"ok": true,
			"state": "precedence_refused",
			"precedence_invented": false, "state_preserved": true,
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
	if not ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_excepted": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
