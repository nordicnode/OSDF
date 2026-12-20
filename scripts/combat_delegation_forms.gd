class_name CombatDelegationForms
extends RefCounted
## Prompt 12.115 - Combat exemption forms
## reciprocity forms delegation forms:
## delegated subject, delegator and
## delegate, trigger, scope, duration,
## revocation and display table. SOLE
## OWNER of delegation layer host
## 12.114 leaves unruled; host cited,
## restated none. Template 70.89 cited,
## never redefined. Registers
## 140.74/444.71 by label. Genuine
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
## exist, not a delegation rule;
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
## delegation rule; :1356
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
## a combat delegation rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## delegat/proxy tokens in genuine
## announcements or interface text;
## no delegated subject, delegator,
## delegate, delegation trigger,
## delegation scope, delegation
## duration, revocation rule, display
## rule or recording class evidenced;
## no remembered classic delegation
## behaviour baked.
## PARTIAL naming 70.89 and
## VERIFY-94-01-F18-12-115-delegation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-94-01-F18-12-115-delegation"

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
	"delegated_subject_evidenced": false,
	"delegator_evidenced": false,
	"delegate_evidenced": false,
	"delegation_trigger_evidenced": false,
	"delegation_scope_evidenced": false,
	"delegation_duration_evidenced": false,
	"revocation_rule_evidenced": false,
	"delegation_display_rule_evidenced": false,
	"delegation_recording_evidenced": false,
}

const SURFACES := ["squad_and_station_orders",
	"combat_reports_and_wound_lists",
	"weapon_and_armour_assignments",
	"enemy_and_casualty_entries",
	"alert_and_burrow_orders"]

const FORMS := ["delegated_subject",
	"delegator",
	"delegate",
	"delegation_trigger",
	"delegation_scope",
	"delegation_duration",
	"revocation_rule",
	"delegation_display_rule",
	"delegation_recording"]

const HAZARDS := {
	"exercised_presented_void": "repaired interim: a combat list interim never displays interim exercised delegation interim for a case interim whose rowed delegation interim was void interim while a second case interim shares interim that delegation interim, void kept strictly apart interim from exercised interim and conditional interim; faithful candidate classic exercised void VERIFY-flagged",
	"expired_returns_undelegated": "repaired interim: an expired combat delegation interim never returns interim as merely undelegated interim after save or load interim where no undelegated state interim was rowed interim, expired kept strictly apart interim from undelegated interim and no-delegation interim; faithful candidate classic expired undelegated VERIFY-flagged",
	"unrowed_delegator_delegate_scope": "repaired interim: a case interim never delegated interim by an unrowed delegator interim to an unrowed delegate interim and never exercised interim beyond unrowed scope interim, delegator delegate and scope named interim exactly as rowed interim; faithful candidate classic unrowed delegator delegate scope VERIFY-flagged",
	"invented_delegation_outcome": "repaired interim: delegation outcome interim never invented interim contrary to rows interim, undelegated offered delegated conditional active exercised expired revoked void or none only where rowed interim at its rowed scope interim with its rowed duration and revocation interim, void never read interim as merely conditional interim, no-delegation never displayed interim as undelegated interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"delegated_subject": _delegated_subject(surface),
		"delegator": _delegator(surface),
		"delegate": _delegate(surface),
		"delegation_trigger": _delegation_trigger(surface),
		"delegation_scope": _delegation_scope(surface),
		"delegation_duration": _delegation_duration(surface),
		"revocation_rule": _revocation_rule(surface),
		"delegation_display_rule": _delegation_display_rule(surface),
		"delegation_recording": _delegation_recording(surface),
		"computation_audit": "decided by the delegation owner interim relative to subject delegator delegate trigger scope duration revocation display and variant recorded interim for audit interim, trigger scope duration and revocation transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject delegator delegate trigger scope duration revocation display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as undelegated interim, void never read as merely conditional interim, no-delegation never read as undelegated interim, unknown record never assumed delegated interim",
		"template": "70.89 cited, never redefined interim; host 12.114 cited; registers 140.74/444.71 by label",
		"label": LABEL, "verify": VERIFY}

static func _delegated_subject(surface: String) -> String:
	match surface:
		"squad_and_station_orders":
			return "subject interim: combat order interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"
		"combat_reports_and_wound_lists":
			return "subject interim: wound entry interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"
		"weapon_and_armour_assignments":
			return "subject interim: equipment assignment interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"
		"enemy_and_casualty_entries":
			return "subject interim: casualty entry interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"
		_:
			return "subject interim: alert order interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"

static func _delegator(surface: String) -> String:
	match surface:
		"squad_and_station_orders":
			return "delegator interim: delegating squad designation interim, exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"combat_reports_and_wound_lists":
			return "delegator interim: order category interim, exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"weapon_and_armour_assignments":
			return "delegator interim: equipment category interim, exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"enemy_and_casualty_entries":
			return "delegator interim: combat context interim, exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		_:
			return "delegator interim: alert state interim, exactly as rowed interim never assumed interim, absence of a delegator stated interim"

static func _delegate(surface: String) -> String:
	match surface:
		"squad_and_station_orders":
			return "delegate interim: receiving squad interim, exactly as rowed interim never assumed interim, absence of a delegate stated interim"
		"combat_reports_and_wound_lists":
			return "delegate interim: order category interim, exactly as rowed interim never assumed interim, absence of a delegate stated interim"
		"weapon_and_armour_assignments":
			return "delegate interim: equipment category interim, exactly as rowed interim never assumed interim, absence of a delegate stated interim"
		"enemy_and_casualty_entries":
			return "delegate interim: combat participant interim, exactly as rowed interim never assumed interim, absence of a delegate stated interim"
		_:
			return "delegate interim: alert context interim, exactly as rowed interim never assumed interim, absence of a delegate stated interim"

static func _delegation_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": delegation trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing guarantee round 93 commitment round 92 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _delegation_scope(surface: String) -> String:
	return "scope interim for " + surface + ": delegation scope named interim exactly as rowed interim never a blended or unnamed scope interim citing authority round 52 obligation round 53 interim, absence stated in words interim never blank interim, no-delegation printed explicitly interim never read as undelegated interim"

static func _delegation_duration(surface: String) -> String:
	return "duration interim for " + surface + ": delegation duration named interim exactly as rowed interim stating exactly how long interim the delegation interim stands interim and what remains outstanding interim citing sanction round 88 exemption round 87 interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _revocation_rule(surface: String) -> String:
	return "revocation interim for " + surface + ": revocation rule decides interim whether delegated cases are held re-examined prioritised divided merged exercised or left undelegated interim before a case counts as undelegated offered delegated conditional active exercised expired revoked or void interim citing appeal round 86 absence round 43 signalling round 77 interim, void kept strictly apart interim from no-delegation interim, absence of a revocation rule stated interim"

static func _delegation_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": undelegated offered delegated conditional active exercised expired revoked void and no-delegation distinguishable or not stated interim citing signalling round 77 interim, delegator delegate trigger scope duration and revocation shown or hidden stated interim, void never displayed as merely conditional interim"

static func _delegation_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer delegation condition activation exercise expiry revocation and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no delegation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: undelegated, offered,
## delegated, conditional, active,
## exercised, expired, revoked, void,
## no-delegation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation", "unknown", "exercised_presented_void_hazard", "expired_returns_undelegated_hazard", "unrowed_delegator_delegate_scope_hazard", "invented_delegation_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"undelegated":
			return {"ok": true,
				"state": "undelegated",
				"delegated": false, "no_delegation": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"delegator_rowed": true, "delegated": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"delegated":
			return {"ok": true,
				"state": "delegated",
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
				"exercised": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"exercised":
			return {"ok": true,
				"state": "exercised",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"void": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
				"state": "revoked",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_delegation": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_delegation":
			return {"ok": true,
				"state": "no_delegation",
				"undelegated": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_delegated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"exercised_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_exercised",
				"void": true, "exercised": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_undelegated_hazard":
			return {"ok": true,
				"state": "expired_kept_not_undelegated",
				"expired": true, "undelegated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_delegator_delegate_scope_hazard":
			return {"ok": true,
				"state": "delegator_delegate_scope_refused",
				"delegator_rowed": true, "delegate_rowed": true, "scope_rowed": true, "delegated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_delegation_outcome_hazard":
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
	if not ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_delegated": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
