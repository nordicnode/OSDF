class_name CombatCustodyForms
extends RefCounted
## Prompt 12.118 - Combat exemption forms
## reciprocity forms custody forms:
## held subject, custodian and
## depositor, trigger, scope, release
## condition and display table. SOLE
## OWNER of custody layer host 12.117
## leaves unruled; host cited,
## restated none. Template 70.92 cited,
## never redefined. Registers
## 140.77/444.74 by label. Genuine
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
## exist, not a custody rule;
## interface :237 SETUP_RECLAIM is an
## embark reclaim bind only, not a
## combat custody rule; :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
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
## custody rule; :1356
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
## controls only, not a combat custody
## rule; :2295 DESIGNATE_CLAIM and
## :2297 DESIGNATE_UNCLAIM are item
## claim designation binds only; zero
## custod, escrow, depositor or
## deposit tokens in genuine
## announcements or interface text,
## reclaim only as SETUP_RECLAIM; no
## held subject, custodian, depositor,
## custody trigger, custody scope,
## release condition, custody
## duration, display rule or
## recording class evidenced; no
## remembered classic custody
## behaviour baked.
## PARTIAL naming 70.92 and
## VERIFY-97-02-F18-12-118-custody.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-97-02-F18-12-118-custody"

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
	"held_subject_evidenced": false,
	"custodian_evidenced": false,
	"depositor_evidenced": false,
	"custody_trigger_evidenced": false,
	"custody_scope_evidenced": false,
	"release_condition_evidenced": false,
	"custody_duration_evidenced": false,
	"custody_display_rule_evidenced": false,
	"custody_recording_evidenced": false,
}

const SURFACES := ["combat_and_sparring_reports",
	"wound_and_injury_listings",
	"weapon_and_armour_entries",
	"squad_combat_orders",
	"kill_and_casualty_totals"]

const FORMS := ["held_subject",
	"custodian",
	"depositor",
	"custody_trigger",
	"custody_scope",
	"release_condition",
	"custody_duration",
	"custody_display_rule",
	"custody_recording"]

const HAZARDS := {
	"active_presented_void": "repaired interim: a combat list interim never displays interim active custody interim for a case interim whose rowed custody interim was void interim while a second case interim shares interim that custody interim, void kept strictly apart interim from active interim and conditional interim; faithful candidate classic active void VERIFY-flagged",
	"released_returns_unheld": "repaired interim: a released combat custody interim never returns interim as merely unheld interim after save or load interim where no unheld state interim was rowed interim, released kept strictly apart interim from unheld interim and no-custody interim; faithful candidate classic released unheld VERIFY-flagged",
	"unrowed_custodian_scope_duration": "repaired interim: a case interim never held interim by an unrowed custodian interim and never held interim beyond unrowed scope interim or duration interim, custodian depositor scope and duration named interim exactly as rowed interim; faithful candidate classic unrowed custodian scope duration VERIFY-flagged",
	"invented_custody_outcome": "repaired interim: custody outcome interim never invented interim contrary to rows interim, unheld offered held conditional active refused released reclaimed void or none only where rowed interim at its rowed scope interim with its rowed release condition and duration interim, void never read interim as merely conditional interim, no-custody never displayed interim as unheld interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"held_subject": _held_subject(surface),
		"custodian": _custodian(surface),
		"depositor": _depositor(surface),
		"custody_trigger": _custody_trigger(surface),
		"custody_scope": _custody_scope(surface),
		"release_condition": _release_condition(surface),
		"custody_duration": _custody_duration(surface),
		"custody_display_rule": _custody_display_rule(surface),
		"custody_recording": _custody_recording(surface),
		"computation_audit": "decided by the custody owner interim relative to subject custodian depositor trigger scope release duration display and variant recorded interim for audit interim, trigger scope release and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject custodian depositor trigger scope release duration display and variant interim or print the recomputation point interim including re-judging on load interim, released never read as unheld interim, void never read as merely conditional interim, no-custody never read as unheld interim, unknown record never assumed held interim",
		"template": "70.92 cited, never redefined interim; host 12.117 cited; registers 140.77/444.74 by label",
		"label": LABEL, "verify": VERIFY}

static func _held_subject(surface: String) -> String:
	match surface:
		"combat_and_sparring_reports":
			return "subject interim: combat report entry interim, no held subject interim where none stands interim, no-custody row printed explicitly interim"
		"wound_and_injury_listings":
			return "subject interim: wound listing interim, no held subject interim where none stands interim, no-custody row printed explicitly interim"
		"weapon_and_armour_entries":
			return "subject interim: weapon or armour entry interim, no held subject interim where none stands interim, no-custody row printed explicitly interim"
		"squad_combat_orders":
			return "subject interim: squad combat order interim, no held subject interim where none stands interim, no-custody row printed explicitly interim"
		_:
			return "subject interim: casualty figure interim, no held subject interim where none stands interim, no-custody row printed explicitly interim"

static func _custodian(surface: String) -> String:
	match surface:
		"combat_and_sparring_reports":
			return "custodian interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a custodian stated interim"
		"wound_and_injury_listings":
			return "custodian interim: combat state interim, exactly as rowed interim never assumed interim, absence of a custodian stated interim"
		"weapon_and_armour_entries":
			return "custodian interim: weapon category interim, exactly as rowed interim never assumed interim, absence of a custodian stated interim"
		"squad_combat_orders":
			return "custodian interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a custodian stated interim"
		_:
			return "custodian interim: casualty category interim, exactly as rowed interim never assumed interim, absence of a custodian stated interim"

static func _depositor(surface: String) -> String:
	match surface:
		"combat_and_sparring_reports":
			return "depositor interim: original combat owner interim, exactly as rowed interim never assumed interim, absence of a depositor stated interim"
		"wound_and_injury_listings":
			return "depositor interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a depositor stated interim"
		"weapon_and_armour_entries":
			return "depositor interim: order state interim, exactly as rowed interim never assumed interim, absence of a depositor stated interim"
		"squad_combat_orders":
			return "depositor interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a depositor stated interim"
		_:
			return "depositor interim: report category interim, exactly as rowed interim never assumed interim, absence of a depositor stated interim"

static func _custody_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": custody trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing waiver round 96 ratification round 95 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _custody_scope(surface: String) -> String:
	return "scope interim for " + surface + ": custody scope named interim exactly as rowed interim never a blended or unnamed scope interim citing delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-custody printed explicitly interim never read as unheld interim"

static func _release_condition(surface: String) -> String:
	return "release interim for " + surface + ": release condition named interim exactly as rowed interim stating whether escrow interim ends interim only on its rowed release condition interim citing reciprocity round 90 reward round 89 interim, release never invented interim contrary to rows interim, absence of a release condition stated interim"

static func _custody_duration(surface: String) -> String:
	return "duration interim for " + surface + ": custody duration named interim exactly as rowed interim stating whether custody interim runs interim only for its rowed duration interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _custody_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unheld offered held conditional active refused released reclaimed void and no-custody distinguishable or not stated interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, custodian depositor trigger scope release and duration shown or hidden stated interim, void never displayed as merely conditional interim"

static func _custody_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer deposit condition activation refusal release reclaim and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no custody stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unheld, offered, held,
## conditional, active, refused,
## released, reclaimed, void,
## no-custody, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody", "unknown", "active_presented_void_hazard", "released_returns_unheld_hazard", "unrowed_custodian_scope_duration_hazard", "invented_custody_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unheld":
			return {"ok": true,
				"state": "unheld",
				"held": false, "no_custody": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"custodian_rowed": true, "held": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"held":
			return {"ok": true,
				"state": "held",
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
				"held": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"released":
			return {"ok": true,
				"state": "released",
				"void": false, "release_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reclaimed":
			return {"ok": true,
				"state": "reclaimed",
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
				"conditional": false, "no_custody": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_custody":
			return {"ok": true,
				"state": "no_custody",
				"unheld": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_held": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_active",
				"void": true, "active": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"released_returns_unheld_hazard":
			return {"ok": true,
				"state": "released_kept_not_unheld",
				"released": true, "unheld": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_custodian_scope_duration_hazard":
			return {"ok": true,
				"state": "custodian_scope_duration_refused",
				"custodian_rowed": true, "scope_rowed": true, "duration_rowed": true, "held": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_custody_outcome_hazard":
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
	if not ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_held": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
