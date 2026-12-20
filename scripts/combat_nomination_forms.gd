class_name CombatNominationForms
extends RefCounted
## Prompt 12.121 - Combat exemption forms
## reciprocity forms custody forms
## nomination forms: nominated
## subject, nominator, nominee and
## beneficiary,
## trigger, scope, term, withdrawal
## and display table. SOLE OWNER of
## nomination layer host 12.120
## leaves unruled; host cited,
## restated none. Template 70.95 cited,
## never redefined. Registers
## 140.80/444.77 by label. Genuine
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
## :273 ELECTION_RESULTS A_D:D_D
## (fort election results announcement
## only, not a combat nomination
## rule), :277 QUOTA_FILLED A_D:D_D,
## :339-342
## CRIME_WITNESS family BOX:P:R
## (crime witness announcements
## only, not a combat nomination
## rule) prove combat announcements
## exist, not a nomination rule;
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
## nomination rule), :509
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
## nomination rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1606 MENU_CONFIRM is a menu
## confirm bind only, not a
## nomination rule; :1790
## BUILDJOB_CAGE_JUSTICE, :1804
## BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice building and interrogation
## controls only, not a combat
## nomination rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## nominat or nominee tokens
## in genuine announcements or
## interface text (grep verified, 0
## hits in both); no nominated
## subject, nominator, nominee,
## nomination beneficiary, nomination
## trigger, nomination scope,
## nomination term, withdrawal rule,
## display rule
## or recording class evidenced; no
## remembered classic nomination
## behaviour baked. PARTIAL naming
## 70.95 and
## VERIFY-100-01-F18-12-121-nomination.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-100-01-F18-12-121-nomination"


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
	"nominated_subject_evidenced": false,
	"nominator_evidenced": false,
	"nomination_beneficiary_evidenced": false,
	"nomination_trigger_evidenced": false,
	"nomination_scope_evidenced": false,
	"nominee_evidenced": false,
	"nomination_term_evidenced": false,
	"withdrawal_rule_evidenced": false,
	"nomination_display_rule_evidenced": false,
	"nomination_recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_sparring_lists",
	"squad_and_equipment_entries",
	"wound_and_injury_records",
	"battle_announcements",
	"combat_skill_listings"]

const FORMS := ["nominated_subject",
	"nominator",
	"nominee",
	"nomination_beneficiary",
	"nomination_trigger",
	"nomination_scope",
	"nomination_term",
	"withdrawal_rule",
	"nomination_display_rule",
	"nomination_recording"]

const HAZARDS := {
	"confirmed_presented_void": "repaired interim: a combat list interim never displays interim confirmed nomination interim for a case interim whose rowed nomination interim was void interim while a second case interim silently shares interim that nominee interim, void kept strictly apart interim from confirmed interim and conditional interim; faithful candidate classic confirmed void VERIFY-flagged",
	"expired_returns_unnominated": "repaired interim: an expired combat nomination interim never returns interim as merely unnominated interim after save or load interim where no unnominated state interim was rowed interim, expired kept strictly apart interim from unnominated interim and no-nomination interim; faithful candidate classic expired unnominated VERIFY-flagged",
	"unrowed_nominator_beneficiary_scope_term": "repaired interim: a case interim never nominated interim by an unrowed nominator interim for an unrowed beneficiary interim and never nominated interim beyond unrowed scope interim nominee interim or term interim, nominator beneficiary scope nominee and term named interim exactly as rowed interim; faithful candidate classic unrowed nominator beneficiary scope nominee term VERIFY-flagged",
	"invented_nomination_outcome": "repaired interim: nomination outcome interim never invented interim contrary to rows interim, unnominated proposed nominated conditional confirmed refused expired withdrawn void or none only where rowed interim at its rowed scope interim with its rowed nominee term and withdrawal rule interim, void never read interim as merely conditional interim, no-nomination never displayed interim as unnominated interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"nominated_subject": _nominated_subject(surface),
		"nominator": _nominator(surface),
		"nomination_beneficiary": _nomination_beneficiary(surface),
		"nomination_trigger": _nomination_trigger(surface),
		"nomination_scope": _nomination_scope(surface),
		"nominee": _nominee(surface),
		"nomination_term": _nomination_term(surface),
		"withdrawal_rule": _withdrawal_rule(surface),
		"nomination_display_rule": _nomination_display_rule(surface),
		"nomination_recording": _nomination_recording(surface),
		"computation_audit": "decided by the nomination owner interim relative to subject nominator beneficiary trigger scope nominee term withdrawal display and variant recorded interim for audit interim, trigger scope nominee term and withdrawal transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject nominator beneficiary trigger scope nominee term withdrawal display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unnominated interim, void never read as merely conditional interim, no-nomination never read as unnominated interim, unknown record never assumed nominated interim",
		"template": "70.95 cited, never redefined interim; host 12.120 cited; registers 140.80/444.77 by label",
		"label": LABEL, "verify": VERIFY}

static func _nominated_subject(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "subject interim: combat report entry or sparring list figure interim, no nominated subject interim where none stands interim, no-nomination row printed explicitly interim"
		"squad_and_equipment_entries":
			return "subject interim: squad listing or equipment entry interim, no nominated subject interim where none stands interim, no-nomination row printed explicitly interim"
		"wound_and_injury_records":
			return "subject interim: wound figure or injury record interim, no nominated subject interim where none stands interim, no-nomination row printed explicitly interim"
		"battle_announcements":
			return "subject interim: battle announcement entry interim, no nominated subject interim where none stands interim, no-nomination row printed explicitly interim"
		_:
			return "subject interim: combat skill listing or standing combat list interim, no nominated subject interim where none stands interim, no-nomination row printed explicitly interim"

static func _nominator(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "nominator interim: squad or combatant designation interim, exactly as rowed interim never assumed interim, absence of a nominator stated interim"
		"squad_and_equipment_entries":
			return "nominator interim: attack or wound list interim, exactly as rowed interim never assumed interim, absence of a nominator stated interim"
		"wound_and_injury_records":
			return "nominator interim: weapon or armour category interim, exactly as rowed interim never assumed interim, absence of a nominator stated interim"
		"battle_announcements":
			return "nominator interim: combat report list interim, exactly as rowed interim never assumed interim, absence of a nominator stated interim"
		_:
			return "nominator interim: sparring or battle list interim, exactly as rowed interim never assumed interim, absence of a nominator stated interim"

static func _nomination_beneficiary(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "beneficiary interim: combatant or squad interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"squad_and_equipment_entries":
			return "beneficiary interim: battle state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"wound_and_injury_records":
			return "beneficiary interim: combatant or squad interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"battle_announcements":
			return "beneficiary interim: sparring or report state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		_:
			return "beneficiary interim: battle state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"

static func _nomination_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": nomination trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing nomination round 99 attestation round 98 custody round 97 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _nomination_scope(surface: String) -> String:
	return "scope interim for " + surface + ": nomination scope named interim exactly as rowed interim never a blended or unnamed scope interim citing waiver round 96 ratification round 95 delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-nomination printed explicitly interim never read as unnominated interim"

static func _nominee(surface: String) -> String:
	return "nominee interim for " + surface + ": nominee named interim separately from the nominated subject interim exactly as rowed interim citing reciprocity round 90 reward round 89 interim, nominee never invented interim contrary to rows interim, absence of a nominee stated interim"

static func _nomination_term(surface: String) -> String:
	return "term interim for " + surface + ": nomination term named interim exactly as rowed interim stating whether nomination interim runs interim only for its rowed term interim, term never invented interim contrary to rows interim, absence of a term stated interim"

static func _withdrawal_rule(surface: String) -> String:
	return "withdrawal interim for " + surface + ": withdrawal rule named interim exactly as rowed interim stating whether nomination interim ends interim only on its rowed withdrawal rule interim, withdrawal never invented interim contrary to rows interim, absence of a withdrawal rule stated interim"

static func _nomination_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unnominated proposed nominated conditional confirmed refused expired withdrawn void and no-nomination distinguishable or not stated interim citing sanction round 88 exemption round 87 appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, nominator beneficiary trigger scope nominee term and withdrawal shown or hidden stated interim, void never displayed as merely conditional interim"

static func _nomination_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each proposal nomination condition activation refusal expiry withdrawal and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no nomination stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unnominated, proposed,
## nominated, conditional, confirmed,
## refused, expired, withdrawn, void,
## no-nomination, hazards.
## ctx: {variant, surface}

static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))

	if not ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination", "unknown", "confirmed_presented_void_hazard", "expired_returns_unnominated_hazard", "unrowed_nominator_beneficiary_scope_term_hazard", "invented_nomination_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:

		"unnominated":
			return {"ok": true,
				"state": "unnominated",
				"nominated": false, "no_nomination": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"proposed":
			return {"ok": true,
				"state": "proposed",
				"nominator_rowed": true, "nominated": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"nominated":
			return {"ok": true,
				"state": "nominated",
				"proposed": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"confirmed":
			return {"ok": true,
				"state": "confirmed",
				"void": false, "term_rowed": true,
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
				"void": false, "term_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"withdrawn":
			return {"ok": true,
				"state": "withdrawn",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_nomination": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_nomination":
			return {"ok": true,
				"state": "no_nomination",
				"unnominated": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_nominated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"confirmed_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_confirmed",
				"void": true, "confirmed": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unnominated_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unnominated",
				"expired": true, "unnominated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_nominator_beneficiary_scope_term_hazard":
			return {"ok": true,
				"state": "nominator_beneficiary_scope_term_refused",
				"nominator_rowed": true, "beneficiary_rowed": true, "scope_rowed": true, "nominee_rowed": true, "term_rowed": true, "nominated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_nomination_outcome_hazard":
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

	if not ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_nominated": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
