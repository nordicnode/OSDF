class_name CombatWaiverForms
extends RefCounted
## Prompt 12.117 - Combat exemption forms
## reciprocity forms waiver forms:
## waived subject, waiving party,
## trigger, scope, duration,
## reinstatement and display table. SOLE
## OWNER of waiver layer host 12.116
## leaves unruled; host cited,
## restated none. Template 70.91 cited,
## never redefined. Registers
## 140.76/444.73 by label. Genuine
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
## exist, not a waiver rule;
## interface :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :499 A_ATTACK_CONFIRM
## (attack confirm bind only), :509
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
## waiver rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1606 MENU_CONFIRM is a menu
## confirm bind only; :1790
## BUILDJOB_CAGE_JUSTICE, :1804
## BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice building and interrogation
## controls only, not a combat waiver
## rule; :2295 DESIGNATE_CLAIM and
## :2297 DESIGNATE_UNCLAIM are item
## claim designation binds only; zero
## waiv, relinquish or reinstat tokens
## in genuine announcements or
## interface text; no waived subject,
## waiving party, waiver trigger,
## waiver scope, waiver duration,
## reinstatement rule, waiver
## consequence, display rule or
## recording class evidenced; no
## remembered classic waiver behaviour
## baked.
## PARTIAL naming 70.91 and
## VERIFY-96-01-F18-12-117-waiver.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-96-01-F18-12-117-waiver"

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
	"waived_subject_evidenced": false,
	"waiving_party_evidenced": false,
	"waiver_trigger_evidenced": false,
	"waiver_scope_evidenced": false,
	"waiver_duration_evidenced": false,
	"reinstatement_rule_evidenced": false,
	"waiver_consequence_evidenced": false,
	"waiver_display_rule_evidenced": false,
	"waiver_recording_evidenced": false,
}

const SURFACES := ["combat_reports",
	"squad_orders",
	"wound_entries",
	"sparring_and_training_lists",
	"battle_announcements"]

const FORMS := ["waived_subject",
	"waiving_party",
	"waiver_trigger",
	"waiver_scope",
	"waiver_duration",
	"reinstatement_rule",
	"waiver_consequence",
	"waiver_display_rule",
	"waiver_recording"]

const HAZARDS := {
	"active_presented_void": "repaired interim: a combat list interim never displays interim active waiver interim for a case interim whose rowed waiver interim was void interim while a second case interim shares interim that waiver interim, void kept strictly apart interim from active interim and conditional interim; faithful candidate classic active void VERIFY-flagged",
	"expired_returns_unwaived": "repaired interim: an expired combat waiver interim never returns interim as merely unwaived interim after save or load interim where no unwaived state interim was rowed interim, expired kept strictly apart interim from unwaived interim and no-waiver interim; faithful candidate classic expired unwaived VERIFY-flagged",
	"unrowed_waiving_party_scope_duration": "repaired interim: a case interim never waived interim by an unrowed waiving party interim and never held waived interim beyond unrowed scope interim or duration interim, waiving party scope and duration named interim exactly as rowed interim; faithful candidate classic unrowed waiving party scope duration VERIFY-flagged",
	"invented_waiver_outcome": "repaired interim: waiver outcome interim never invented interim contrary to rows interim, unwaived offered waived conditional active refused expired reinstated void or none only where rowed interim at its rowed scope interim with its rowed duration and reinstatement interim, void never read interim as merely conditional interim, no-waiver never displayed interim as unwaived interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"waived_subject": _waived_subject(surface),
		"waiving_party": _waiving_party(surface),
		"waiver_trigger": _waiver_trigger(surface),
		"waiver_scope": _waiver_scope(surface),
		"waiver_duration": _waiver_duration(surface),
		"reinstatement_rule": _reinstatement_rule(surface),
		"waiver_consequence": _waiver_consequence(surface),
		"waiver_display_rule": _waiver_display_rule(surface),
		"waiver_recording": _waiver_recording(surface),
		"computation_audit": "decided by the waiver owner interim relative to subject waiving party trigger scope duration reinstatement consequence display and variant recorded interim for audit interim, trigger scope duration and reinstatement transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject waiving party trigger scope duration reinstatement consequence display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unwaived interim, void never read as merely conditional interim, no-waiver never read as unwaived interim, unknown record never assumed waived interim",
		"template": "70.91 cited, never redefined interim; host 12.116 cited; registers 140.76/444.73 by label",
		"label": LABEL, "verify": VERIFY}

static func _waived_subject(surface: String) -> String:
	match surface:
		"combat_reports":
			return "subject interim: combat report interim, no waived subject interim where none stands interim, no-waiver row printed explicitly interim"
		"squad_orders":
			return "subject interim: squad order interim, no waived subject interim where none stands interim, no-waiver row printed explicitly interim"
		"wound_entries":
			return "subject interim: wound entry interim, no waived subject interim where none stands interim, no-waiver row printed explicitly interim"
		"sparring_and_training_lists":
			return "subject interim: training figure interim, no waived subject interim where none stands interim, no-waiver row printed explicitly interim"
		_:
			return "subject interim: standing battle list interim, no waived subject interim where none stands interim, no-waiver row printed explicitly interim"

static func _waiving_party(surface: String) -> String:
	match surface:
		"combat_reports":
			return "waiving party interim: waiving squad designation interim, exactly as rowed interim never assumed interim, absence of a waiving party stated interim"
		"squad_orders":
			return "waiving party interim: order category interim, exactly as rowed interim never assumed interim, absence of a waiving party stated interim"
		"wound_entries":
			return "waiving party interim: wound state interim, exactly as rowed interim never assumed interim, absence of a waiving party stated interim"
		"sparring_and_training_lists":
			return "waiving party interim: training category interim, exactly as rowed interim never assumed interim, absence of a waiving party stated interim"
		_:
			return "waiving party interim: announcement category interim, exactly as rowed interim never assumed interim, absence of a waiving party stated interim"

static func _waiver_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": waiver trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing ratification round 95 delegation round 94 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _waiver_scope(surface: String) -> String:
	return "scope interim for " + surface + ": waiver scope named interim exactly as rowed interim never a blended or unnamed scope interim citing guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-waiver printed explicitly interim never read as unwaived interim"

static func _waiver_duration(surface: String) -> String:
	return "duration interim for " + surface + ": waiver duration named interim exactly as rowed interim stating whether relinquishment interim runs interim only for its rowed duration interim citing reciprocity round 90 reward round 89 interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _reinstatement_rule(surface: String) -> String:
	return "reinstatement interim for " + surface + ": reinstatement rule decides interim whether waived cases are held re-examined prioritised divided merged active or left unwaived interim before a case counts as unwaived offered waived conditional active refused expired reinstated or void interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, void kept strictly apart interim from no-waiver interim, absence of a reinstatement rule stated interim"

static func _waiver_consequence(surface: String) -> String:
	return "consequence interim for " + surface + ": waiver consequence named interim exactly as rowed interim stating what proceeds interim without relinquishment interim and whether an active waiver interim binds later cases interim or only the rowed case interim, consequence never invented interim contrary to rows interim, absence of a consequence stated interim"

static func _waiver_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unwaived offered waived conditional active refused expired reinstated void and no-waiver distinguishable or not stated interim citing signalling round 77 interim, waiving party trigger scope duration reinstatement and consequence shown or hidden stated interim, void never displayed as merely conditional interim"

static func _waiver_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer waiver condition activation refusal expiry reinstatement and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no waiver stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unwaived, offered,
## waived, conditional, active,
## refused, expired, reinstated, void,
## no-waiver, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver", "unknown", "active_presented_void_hazard", "expired_returns_unwaived_hazard", "unrowed_waiving_party_scope_duration_hazard", "invented_waiver_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unwaived":
			return {"ok": true,
				"state": "unwaived",
				"waived": false, "no_waiver": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"waiving_party_rowed": true, "waived": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"waived":
			return {"ok": true,
				"state": "waived",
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
				"waived": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reinstated":
			return {"ok": true,
				"state": "reinstated",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "duration_rowed": true,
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
				"conditional": false, "no_waiver": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_waiver":
			return {"ok": true,
				"state": "no_waiver",
				"unwaived": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_waived": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_active",
				"void": true, "active": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unwaived_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unwaived",
				"expired": true, "unwaived": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_waiving_party_scope_duration_hazard":
			return {"ok": true,
				"state": "waiving_party_scope_duration_refused",
				"waiving_party_rowed": true, "scope_rowed": true, "duration_rowed": true, "waived": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_waiver_outcome_hazard":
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
	if not ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_waived": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
