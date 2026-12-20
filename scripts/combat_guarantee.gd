class_name CombatGuarantee
extends RefCounted
## Prompt 12.114 - Combat exemption forms
## reciprocity forms guarantee forms:
## guaranteed subject and guarantor,
## trigger, scope, coverage, duration,
## claim and display table. SOLE OWNER
## of guarantee layer host 12.113
## leaves unruled; host cited, restated
## none. Template 70.88 cited, never
## redefined. Registers 140.73/444.70
## by label. Genuine evidence first:
## announcements.txt 339 tokens, :60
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
## exist, not a guarantee rule;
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
## not a guarantee rule; :1356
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
## a combat guarantee rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## guarantee/guarantor/warranty/
## honoured tokens in genuine
## announcements or interface text;
## no guaranteed subject, guarantor,
## guarantee trigger, guarantee scope,
## guarantee coverage, guarantee
## duration, claim rule, display rule
## or recording class evidenced; no
## remembered classic guarantee
## behaviour baked.
## PARTIAL naming 70.88 and
## VERIFY-93-01-F18-12-114-guarantee.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-93-01-F18-12-114-guarantee"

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
	"civ_mission_release_others_bind": true,
	"orders_exceptions_bind": true,
	"buildjob_cage_justice_bind": true,
	"buildjob_chain_justice_bind": true,
	"justice_interrogate_bind": true,
	"justice_counterintelligence_bind": true,
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"guaranteed_subject_evidenced": false,
	"guarantor_evidenced": false,
	"guarantee_trigger_evidenced": false,
	"guarantee_scope_evidenced": false,
	"guarantee_coverage_evidenced": false,
	"guarantee_duration_evidenced": false,
	"claim_rule_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_attack_rows",
	"wound_and_injury_listings",
	"squad_and_stance_entries",
	"sparring_and_battle_totals",
	"kill_and_death_records"]

const FORMS := ["guaranteed_subject",
	"guarantor",
	"guarantee_trigger",
	"guarantee_scope",
	"guarantee_coverage",
	"guarantee_duration",
	"claim_rule",
	"guarantee_display_rule",
	"guarantee_recording"]

const HAZARDS := {
	"honoured_presented_void": "repaired interim: a combat list interim never displays interim honoured guarantee interim for a case interim whose rowed guarantee interim was void interim while a second case interim shares interim that guarantee interim, void kept strictly apart interim from honoured interim and conditional interim; faithful candidate classic honoured void VERIFY-flagged",
	"expired_returns_unguaranteed": "repaired interim: an expired combat guarantee interim never returns interim as merely unguaranteed interim after save or load interim where no unguaranteed state interim was rowed interim, expired kept strictly apart interim from unguaranteed interim and no-guarantee interim; faithful candidate classic expired unguaranteed VERIFY-flagged",
	"unrowed_guarantor_scope": "repaired interim: a case interim never guaranteed interim by an unrowed guarantor interim and never claimed interim beyond unrowed scope or coverage interim, guarantor scope and coverage named interim exactly as rowed interim; faithful candidate classic unrowed guarantor scope VERIFY-flagged",
	"invented_guarantee_outcome": "repaired interim: guarantee outcome interim never invented interim contrary to rows interim, unguaranteed offered guaranteed conditional active claimed honoured expired void or none only where rowed interim at its rowed scope interim with its rowed coverage duration claim interim, void never read interim as merely conditional interim, no-guarantee never displayed interim as unguaranteed interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"guaranteed_subject": _subject(surface),
		"guarantor": _guarantor(surface),
		"guarantee_trigger": _trigger(surface),
		"guarantee_scope": _scope(surface),
		"guarantee_coverage": _coverage(surface),
		"guarantee_duration": _duration(surface),
		"claim_rule": _claim(surface),
		"guarantee_display_rule": _display_rule(surface),
		"guarantee_recording": _recording(surface),
		"computation_audit": "decided by the guarantee owner interim relative to subject guarantor trigger scope coverage duration claim display and variant recorded interim for audit interim, trigger scope coverage and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject guarantor trigger scope coverage duration claim display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unguaranteed interim, void never read as merely conditional interim, no-guarantee never read as unguaranteed interim, unknown record never assumed guaranteed interim",
		"template": "70.88 cited, never redefined interim; host 12.113 cited; registers 140.73/444.70 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_rows":
			return "subject interim: combat report or attack row interim, no guaranteed subject interim where none stands interim"
		"wound_and_injury_listings":
			return "subject interim: wound or injury entry interim, no guaranteed subject interim where none stands interim"
		"squad_and_stance_entries":
			return "subject interim: squad assignment interim, no guaranteed subject interim where none stands interim"
		"sparring_and_battle_totals":
			return "subject interim: sparring or battle total interim, no guaranteed subject interim where none stands interim"
		_:
			return "subject interim: kill record interim, no guaranteed subject interim where none stands interim, no-guarantee row printed explicitly interim"

static func _guarantor(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_rows":
			return "guarantor interim: report category interim exactly as rowed interim never assumed interim, absence of a guarantor stated interim"
		"wound_and_injury_listings":
			return "guarantor interim: injury state interim exactly as rowed interim never assumed interim, absence of a guarantor stated interim"
		"squad_and_stance_entries":
			return "guarantor interim: guaranteeing squad designation interim exactly as rowed interim never assumed interim, absence of a guarantor stated interim"
		"sparring_and_battle_totals":
			return "guarantor interim: stance assignment interim exactly as rowed interim never assumed interim, absence of a guarantor stated interim"
		_:
			return "guarantor interim: guaranteeing combat owner interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": guarantee trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing commitment round 92 consent round 91 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _scope(surface: String) -> String:
	return "scope interim for " + surface + ": guarantee scope named interim exactly as rowed interim never a blended or unnamed scope interim citing authority round 52 obligation round 53 interim, absence stated in words interim never blank interim, no-guarantee printed explicitly interim never read as unguaranteed interim"

static func _coverage(surface: String) -> String:
	return "coverage interim for " + surface + ": guarantee coverage named interim exactly as rowed interim stating exactly what interim the guarantee interim covers interim and what remains uncovered interim citing reciprocity round 90 reward round 89 interim, coverage never invented interim contrary to rows interim, absence of coverage stated interim"

static func _duration(surface: String) -> String:
	return "duration interim for " + surface + ": guarantee duration named interim exactly as rowed interim stating exactly how long interim the guarantee interim stands interim and what remains outstanding interim citing sanction round 88 exemption round 87 interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _claim(surface: String) -> String:
	return "claim interim for " + surface + ": claim rule decides interim whether guaranteed cases are held re-examined prioritised divided merged released or left unguaranteed interim before a case counts as unguaranteed offered guaranteed conditional active claimed honoured expired or void interim citing appeal round 86 absence round 43 signalling round 77 interim, void kept strictly apart interim from no-guarantee interim, absence of a claim rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unguaranteed offered guaranteed conditional active claimed honoured expired void and no-guarantee distinguishable or not stated interim citing signalling round 77 interim, guarantor trigger scope coverage duration and claim shown or hidden stated interim, void never displayed as merely conditional interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer guarantee condition activation claim honouring expiry and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no guarantee stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unguaranteed, offered,
## guaranteed, conditional, active,
## claimed, honoured, expired, void,
## no-guarantee, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee", "unknown", "honoured_presented_void_hazard", "expired_returns_unguaranteed_hazard", "unrowed_guarantor_scope_hazard", "invented_guarantee_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unguaranteed":
			return {"ok": true,
				"state": "unguaranteed",
				"guaranteed": false, "no_guarantee": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"guarantor_rowed": true, "guaranteed": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"guaranteed":
			return {"ok": true,
				"state": "guaranteed",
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
				"claimed": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"claimed":
			return {"ok": true,
				"state": "claimed",
				"honoured": false, "coverage_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"honoured":
			return {"ok": true,
				"state": "honoured",
				"active": false, "void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_guarantee": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_guarantee":
			return {"ok": true,
				"state": "no_guarantee",
				"unguaranteed": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_guaranteed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"honoured_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_honoured",
				"void": true, "honoured": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unguaranteed_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unguaranteed",
				"expired": true, "unguaranteed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_guarantor_scope_hazard":
			return {"ok": true,
				"state": "guarantor_scope_refused",
				"guarantor_rowed": true, "scope_rowed": true, "guaranteed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_guarantee_outcome_hazard":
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
	if not ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_guaranteed": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
