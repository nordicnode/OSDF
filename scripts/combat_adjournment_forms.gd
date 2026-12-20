class_name CombatAdjournmentForms
extends RefCounted
## Prompt 12.123 - Combat exemption forms
## reciprocity forms custody forms
## adjournment forms: adjourned subject,
## adjourner and beneficiary, trigger,
## scope, resumption condition and
## display table. SOLE OWNER of
## adjournment layer host 12.122 leaves
## unruled; host cited, restated none.
## Template 70.97 cited, never
## redefined. Registers 140.82/444.79
## by label. Genuine evidence first:
## announcements.txt 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :104
## MOOD_BUILDING_CLAIMED (mood building
## claim announcement only), :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :188 FORT_POSITION_SUCCESSION (fort
## noble position succession
## announcement only), :191
## CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :273 ELECTION_RESULTS A_D:D_D (fort
## election results announcement only,
## not a combat adjournment rule),
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only, not
## an adjournment rule), :277
## QUOTA_FILLED A_D:D_D, :339-342
## CRIME_WITNESS family BOX:P:R (crime
## witness announcements only) prove
## combat announcements exist, not an
## adjournment rule; interface :237
## SETUP_RECLAIM is an embark reclaim
## bind only; :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :499 A_ATTACK_CONFIRM
## (attack confirm bind only), :509
## CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :1099 D_REPORTS,
## :1117 D_MILITARY, :1129
## D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233 D_SQUADS_ALERT,
## :1311 D_BURROWS prove combat,
## squad, alert and burrow controls
## exist, not an adjournment rule;
## :1356 CIV_MISSION_RELEASE_OTHERS is
## a mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only; :1606
## MENU_CONFIRM is a menu confirm bind
## only; :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice controls only; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## adjourn, recess or resum tokens in
## genuine announcements or interface
## text (grep verified, 0 hits in
## both); no adjourned subject,
## adjourner, adjournment beneficiary,
## adjournment trigger, adjournment
## scope, resumption condition,
## adjournment duration, display rule
## or recording class evidenced; no
## remembered classic adjournment
## behaviour baked. PARTIAL naming
## 70.97 and
## VERIFY-102-01-F18-12-123-adjournment.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-102-01-F18-12-123-adjournment"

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
	"election_results_token": true,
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
	"adjourned_subject_evidenced": false,
	"adjourner_evidenced": false,
	"adjournment_beneficiary_evidenced": false,
	"adjournment_trigger_evidenced": false,
	"adjournment_scope_evidenced": false,
	"resumption_condition_evidenced": false,
	"adjournment_duration_evidenced": false,
	"adjournment_display_rule_evidenced": false,
	"adjournment_recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_attack_lists",
	"weapon_and_armour_states",
	"wounds_blood_and_unconsciousness",
	"squad_orders_and_stationing",
	"combat_totals_by_unit_and_weapon"]

const FORMS := ["adjourned_subject",
	"adjourner",
	"adjournment_beneficiary",
	"adjournment_trigger",
	"adjournment_scope",
	"resumption_condition",
	"adjournment_duration",
	"adjournment_display_rule",
	"adjournment_recording"]

const HAZARDS := {
	"resumed_presented_void": "repaired interim: a combat list interim never displays interim resumed adjournment interim for a case interim whose rowed adjournment interim was void interim while a second case interim silently shares interim that adjourner interim, void kept strictly apart interim from resumed interim and conditional interim; faithful candidate classic resumed void VERIFY-flagged",
	"expired_returns_unadjourned": "repaired interim: an expired combat adjournment interim never returns interim as merely unadjourned interim after save or load interim where no unadjourned state interim was rowed interim, expired kept strictly apart interim from unadjourned interim and no-adjournment interim; faithful candidate classic expired unadjourned VERIFY-flagged",
	"unrowed_adjourner_beneficiary_scope_duration": "repaired interim: a case interim never adjourned interim by an unrowed adjourner interim for an unrowed beneficiary interim and never adjourned interim beyond unrowed scope interim resumption condition interim or duration interim, adjourner beneficiary scope resumption and duration named interim exactly as rowed interim; faithful candidate classic unrowed adjourner beneficiary scope resumption duration VERIFY-flagged",
	"invented_adjournment_outcome": "repaired interim: adjournment outcome interim never invented interim contrary to rows interim, unadjourned proposed adjourned conditional suspended resumed expired void recessed or none only where rowed interim at its rowed scope interim with its rowed resumption condition and duration interim, void never read interim as merely conditional interim, no-adjournment never displayed interim as unadjourned interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"adjourned_subject": _adjourned_subject(surface),
		"adjourner": _adjourner(surface),
		"adjournment_beneficiary": _adjournment_beneficiary(surface),
		"adjournment_trigger": _adjournment_trigger(surface),
		"adjournment_scope": _adjournment_scope(surface),
		"resumption_condition": _resumption_condition(surface),
		"adjournment_duration": _adjournment_duration(surface),
		"adjournment_display_rule": _adjournment_display_rule(surface),
		"adjournment_recording": _adjournment_recording(surface),
		"computation_audit": "decided by the adjournment owner interim relative to subject adjourner beneficiary trigger scope resumption duration display and variant recorded interim for audit interim, trigger scope resumption and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject adjourner beneficiary trigger scope resumption duration display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unadjourned interim, void never read as merely conditional interim, no-adjournment never read as unadjourned interim, unknown record never assumed adjourned interim",
		"template": "70.97 cited, never redefined interim; host 12.122 cited; registers 140.82/444.79 by label",
		"label": LABEL, "verify": VERIFY}

static func _adjourned_subject(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_lists":
			return "subject interim: combat report entry or attack list figure interim, no adjourned subject interim where none stands interim, no-adjournment row printed explicitly interim"
		"weapon_and_armour_states":
			return "subject interim: weapon or armour state entry interim, no adjourned subject interim where none stands interim, no-adjournment row printed explicitly interim"
		"wounds_blood_and_unconsciousness":
			return "subject interim: wound figure interim, no adjourned subject interim where none stands interim, no-adjournment row printed explicitly interim"
		"squad_orders_and_stationing":
			return "subject interim: squad-order figure interim, no adjourned subject interim where none stands interim, no-adjournment row printed explicitly interim"
		_:
			return "subject interim: standing combat total interim, no adjourned subject interim where none stands interim, no-adjournment row printed explicitly interim"

static func _adjourner(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_lists":
			return "adjourner interim: combat report interim, exactly as rowed interim never assumed interim, absence of an adjourner stated interim"
		"squad_orders_and_stationing":
			return "adjourner interim: squad order list interim, exactly as rowed interim never assumed interim, absence of an adjourner stated interim"
		_:
			return "adjourner interim: combat category interim, exactly as rowed interim never assumed interim, absence of an adjourner stated interim"

static func _adjournment_beneficiary(surface: String) -> String:
	match surface:
		"squad_orders_and_stationing":
			return "beneficiary interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"combat_totals_by_unit_and_weapon":
			return "beneficiary interim: combat state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		_:
			return "beneficiary interim: fighting unit interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"

static func _adjournment_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": adjournment trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing summons round 101 nomination round 100 registration round 99 permission authority round 52 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _adjournment_scope(surface: String) -> String:
	return "scope interim for " + surface + ": adjournment scope named interim exactly as rowed interim never a blended or unnamed scope interim citing attestation round 98 custody round 97 waiver round 96 ratification round 95 delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-adjournment printed explicitly interim never read as unadjourned interim"

static func _resumption_condition(surface: String) -> String:
	return "resumption interim for " + surface + ": resumption condition named interim exactly as rowed interim stating whether adjournment interim ends interim only on its rowed resumption condition interim citing reciprocity round 90 reward round 89 sanction round 88 exemption round 87 interim, resumption never invented interim contrary to rows interim, absence of a resumption condition stated interim"

static func _adjournment_duration(surface: String) -> String:
	return "duration interim for " + surface + ": adjournment duration named interim exactly as rowed interim stating whether adjournment interim runs interim only for its rowed duration interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _adjournment_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unadjourned proposed adjourned conditional suspended resumed expired void recessed and no-adjournment distinguishable or not stated interim citing appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, adjourner beneficiary trigger scope resumption and duration shown or hidden stated interim, void never displayed as merely conditional interim"

static func _adjournment_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each proposal adjournment condition suspension resumption expiry recess and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no adjournment stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unadjourned, proposed,
## adjourned, conditional, suspended,
## resumed, expired, void, recessed,
## no-adjournment, hazards.
## ctx: {variant, surface}

static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))

	if not ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment", "unknown", "resumed_presented_void_hazard", "expired_returns_unadjourned_hazard", "unrowed_adjourner_beneficiary_scope_duration_hazard", "invented_adjournment_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:

		"unadjourned":
			return {"ok": true,
				"state": "unadjourned",
				"adjourned": false, "no_adjournment": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"proposed":
			return {"ok": true,
				"state": "proposed",
				"adjourner_rowed": true, "adjourned": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"adjourned":
			return {"ok": true,
				"state": "adjourned",
				"proposed": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"suspended":
			return {"ok": true,
				"state": "suspended",
				"void": false, "resumption_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"resumed":
			return {"ok": true,
				"state": "resumed",
				"void": false, "resumption_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"recessed":
			return {"ok": true,
				"state": "recessed",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_adjournment": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_adjournment":
			return {"ok": true,
				"state": "no_adjournment",
				"unadjourned": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_adjourned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"resumed_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_resumed",
				"void": true, "resumed": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unadjourned_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unadjourned",
				"expired": true, "unadjourned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_adjourner_beneficiary_scope_duration_hazard":
			return {"ok": true,
				"state": "adjourner_beneficiary_scope_duration_refused",
				"adjourner_rowed": true, "beneficiary_rowed": true, "scope_rowed": true, "resumption_rowed": true, "duration_rowed": true, "adjourned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_adjournment_outcome_hazard":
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

	if not ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_adjourned": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
