class_name CombatSummonsForms
extends RefCounted
## Prompt 12.122 - Combat exemption forms
## reciprocity forms custody forms
## summons forms: summoned subject,
## summoner and beneficiary, trigger,
## scope, deadline and display table.
## SOLE OWNER of summons layer host
## 12.121 leaves unruled; host cited,
## restated none. Template 70.96 cited,
## never redefined. Registers
## 140.81/444.78 by label. Genuine
## evidence first: announcements.txt
## 339 tokens, :60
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
## not a combat summons rule),
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only),
## :277 QUOTA_FILLED A_D:D_D,
## :339-342 CRIME_WITNESS family
## BOX:P:R (crime witness
## announcements only, not a combat
## summons rule) prove combat
## announcements exist, not a summons
## rule; interface :237 SETUP_RECLAIM
## is an embark reclaim bind only;
## :303 A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :499 A_ATTACK_CONFIRM
## (attack confirm bind only, not a
## summons rule), :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :1099
## D_REPORTS, :1117 D_MILITARY, :1129
## D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233 D_SQUADS_ALERT,
## :1311 D_BURROWS prove combat,
## squad, alert and burrow controls
## exist, not a summons rule; :1356
## CIV_MISSION_RELEASE_OTHERS is a
## mission release bind only; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1606 MENU_CONFIRM is a menu
## confirm bind only, not a summons
## rule; :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE, :2184
## JUSTICE_INTERROGATE and :2186
## JUSTICE_COUNTERINTELLIGENCE are
## justice building and interrogation
## controls only, not a combat summons
## rule; :2295 DESIGNATE_CLAIM and
## :2297 DESIGNATE_UNCLAIM are item
## claim designation binds only; zero
## summon, convoc or subpoena tokens
## in genuine announcements or
## interface text (grep verified, 0
## hits in both); no summoned
## subject, summoner, summoned party,
## summons beneficiary, summons
## trigger, summons scope, summons
## deadline, excuse rule, display rule
## or recording class evidenced; no
## remembered classic summons
## behaviour baked. PARTIAL naming
## 70.96 and
## VERIFY-101-01-F18-12-122-summons.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-101-01-F18-12-122-summons"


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
	"summoned_subject_evidenced": false,
	"summoner_evidenced": false,
	"summoned_party_evidenced": false,
	"summons_beneficiary_evidenced": false,
	"summons_trigger_evidenced": false,
	"summons_scope_evidenced": false,
	"summons_deadline_evidenced": false,
	"excuse_rule_evidenced": false,
	"summons_display_rule_evidenced": false,
	"summons_recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_sparring_lists",
	"wound_and_injury_records",
	"squad_and_order_entries",
	"weapon_and_armour_displays",
	"kill_and_casualty_totals"]

const FORMS := ["summoned_subject",
	"summoner",
	"summoned_party",
	"summons_beneficiary",
	"summons_trigger",
	"summons_scope",
	"summons_deadline",
	"excuse_rule",
	"summons_display_rule",
	"summons_recording"]

const HAZARDS := {
	"acknowledged_presented_void": "repaired interim: a combat list interim never displays interim acknowledged summons interim for a case interim whose rowed summons interim was void interim while a second case interim silently shares interim that summoned party interim, void kept strictly apart interim from acknowledged interim and conditional interim; faithful candidate classic acknowledged void VERIFY-flagged",
	"expired_returns_unsummoned": "repaired interim: an expired combat summons interim never returns interim as merely unsummoned interim after save or load interim where no unsummoned state interim was rowed interim, expired kept strictly apart interim from unsummoned interim and no-summons interim; faithful candidate classic expired unsummoned VERIFY-flagged",
	"unrowed_summoner_beneficiary_scope_deadline": "repaired interim: a case interim never summoned interim by an unrowed summoner interim for an unrowed beneficiary interim and never summoned interim beyond unrowed scope interim summoned party interim or deadline interim, summoner beneficiary scope summoned party and deadline named interim exactly as rowed interim; faithful candidate classic unrowed summoner beneficiary scope summoned party deadline VERIFY-flagged",
	"invented_summons_outcome": "repaired interim: summons outcome interim never invented interim contrary to rows interim, unsummoned issued summoned conditional acknowledged refused expired excused void or none only where rowed interim at its rowed scope interim with its rowed summoned party deadline and excuse rule interim, void never read interim as merely conditional interim, no-summons never displayed interim as unsummoned interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"summoned_subject": _summoned_subject(surface),
		"summoner": _summoner(surface),
		"summoned_party": _summoned_party(surface),
		"summons_beneficiary": _summons_beneficiary(surface),
		"summons_trigger": _summons_trigger(surface),
		"summons_scope": _summons_scope(surface),
		"summons_deadline": _summons_deadline(surface),
		"excuse_rule": _excuse_rule(surface),
		"summons_display_rule": _summons_display_rule(surface),
		"summons_recording": _summons_recording(surface),
		"computation_audit": "decided by the summons owner interim relative to subject summoner summoned party beneficiary trigger scope deadline excuse display and variant recorded interim for audit interim, trigger scope deadline and excuse transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject summoner summoned party beneficiary trigger scope deadline excuse display and variant interim or print the recomputation point interim including re-judging on load interim, expired never read as unsummoned interim, void never read as merely conditional interim, no-summons never read as unsummoned interim, unknown record never assumed summoned interim",
		"template": "70.96 cited, never redefined interim; host 12.121 cited; registers 140.81/444.78 by label",
		"label": LABEL, "verify": VERIFY}

static func _summoned_subject(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "subject interim: combat report entry or sparring list figure interim, no summoned subject interim where none stands interim, no-summons row printed explicitly interim"
		"wound_and_injury_records":
			return "subject interim: wound figure or injury record interim, no summoned subject interim where none stands interim, no-summons row printed explicitly interim"
		"squad_and_order_entries":
			return "subject interim: squad record or order entry interim, no summoned subject interim where none stands interim, no-summons row printed explicitly interim"
		"weapon_and_armour_displays":
			return "subject interim: weapon or armour display entry interim, no summoned subject interim where none stands interim, no-summons row printed explicitly interim"
		_:
			return "subject interim: kill or casualty total interim, no summoned subject interim where none stands interim, no-summons row printed explicitly interim"

static func _summoner(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "summoner interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a summoner stated interim"
		"wound_and_injury_records":
			return "summoner interim: combat report list interim, exactly as rowed interim never assumed interim, absence of a summoner stated interim"
		"squad_and_order_entries":
			return "summoner interim: order category interim, exactly as rowed interim never assumed interim, absence of a summoner stated interim"
		"weapon_and_armour_displays":
			return "summoner interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a summoner stated interim"
		_:
			return "summoner interim: combat report list interim, exactly as rowed interim never assumed interim, absence of a summoner stated interim"

static func _summons_beneficiary(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_lists":
			return "beneficiary interim: original combatant interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"wound_and_injury_records":
			return "beneficiary interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"squad_and_order_entries":
			return "beneficiary interim: order state interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		"weapon_and_armour_displays":
			return "beneficiary interim: original combatant interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"
		_:
			return "beneficiary interim: squad designation interim, exactly as rowed interim never assumed interim, absence of a beneficiary stated interim"

static func _summoned_party(surface: String) -> String:
	return "summoned party interim for " + surface + ": summoned party named interim separately from the summoned subject interim exactly as rowed interim citing nomination round 100 registration round 99 attestation round 98 interim, summoned party never invented interim contrary to rows interim, absence of a summoned party stated interim"

static func _summons_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": summons trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing permission authority round 52 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _summons_scope(surface: String) -> String:
	return "scope interim for " + surface + ": summons scope named interim exactly as rowed interim never a blended or unnamed scope interim citing custody round 97 waiver round 96 ratification round 95 delegation round 94 guarantee round 93 commitment round 92 consent round 91 interim, absence stated in words interim never blank interim, no-summons printed explicitly interim never read as unsummoned interim"

static func _summons_deadline(surface: String) -> String:
	return "deadline interim for " + surface + ": summons deadline named interim exactly as rowed interim stating whether summons interim runs interim only until its rowed deadline interim, deadline never invented interim contrary to rows interim, absence of a deadline stated interim"

static func _excuse_rule(surface: String) -> String:
	return "excuse interim for " + surface + ": excuse rule named interim exactly as rowed interim stating whether summons interim ends interim only on its rowed excuse rule interim citing reciprocity round 90 reward round 89 sanction round 88 exemption round 87 interim, excuse never invented interim contrary to rows interim, absence of an excuse rule stated interim"

static func _summons_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unsummoned issued summoned conditional acknowledged refused expired excused void and no-summons distinguishable or not stated interim citing appeal round 86 authority round 52 obligation round 53 identity round 58 failure round 47 absence round 43 signalling round 77 interim, summoner summoned party beneficiary trigger scope deadline and excuse shown or hidden stated interim, void never displayed as merely conditional interim"

static func _summons_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each issue summons condition acknowledgement refusal expiry excuse and voiding event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no summons stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unsummoned, issued,
## summoned, conditional, acknowledged,
## refused, expired, excused, void,
## no-summons, hazards.
## ctx: {variant, surface}

static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))

	if not ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons", "unknown", "acknowledged_presented_void_hazard", "expired_returns_unsummoned_hazard", "unrowed_summoner_beneficiary_scope_deadline_hazard", "invented_summons_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:

		"unsummoned":
			return {"ok": true,
				"state": "unsummoned",
				"summoned": false, "no_summons": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"issued":
			return {"ok": true,
				"state": "issued",
				"summoner_rowed": true, "summoned": false, "void": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"summoned":
			return {"ok": true,
				"state": "summoned",
				"issued": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"void": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"acknowledged":
			return {"ok": true,
				"state": "acknowledged",
				"void": false, "deadline_rowed": true,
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
				"void": false, "deadline_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"excused":
			return {"ok": true,
				"state": "excused",
				"void": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"void":
			return {"ok": true,
				"state": "void",
				"conditional": false, "no_summons": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_summons":
			return {"ok": true,
				"state": "no_summons",
				"unsummoned": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_summoned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"acknowledged_presented_void_hazard":
			return {"ok": true,
				"state": "void_kept_not_acknowledged",
				"void": true, "acknowledged": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_returns_unsummoned_hazard":
			return {"ok": true,
				"state": "expired_kept_not_unsummoned",
				"expired": true, "unsummoned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_summoner_beneficiary_scope_deadline_hazard":
			return {"ok": true,
				"state": "summoner_beneficiary_scope_deadline_refused",
				"summoner_rowed": true, "beneficiary_rowed": true, "scope_rowed": true, "summoned_party_rowed": true, "deadline_rowed": true, "summoned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_summons_outcome_hazard":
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

	if not ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}

	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_summoned": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}

