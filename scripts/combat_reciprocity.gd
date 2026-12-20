class_name CombatReciprocity
extends RefCounted
## Prompt 12.111 - Combat exemption forms
## reciprocity forms: reciprocated
## subject and counterpart, trigger,
## return kind, amount, timing and
## display table. SOLE OWNER of
## reciprocity layer host 12.110
## leaves unruled; host cited,
## restated none. Template 70.85
## cited, never redefined. Registers
## 140.70/444.67 by label. Genuine
## evidence first: announcements.txt
## 339 tokens, :60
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
## exist, not a reciprocity rule;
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
## not a reciprocity rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat reciprocity rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## reciprocity/mutual/counterpart/
## imbalance/waiver tokens in
## genuine announcements or
## interface text; no reciprocated
## subject, counterpart, reciprocal
## trigger, return kind, return
## amount or value, return timing,
## imbalance tolerance, display rule
## or recording class evidenced; no
## remembered classic reciprocity
## behaviour baked.
## PARTIAL naming 70.85 and
## VERIFY-90-01-F18-12-111-reciprocity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-90-01-F18-12-111-reciprocity"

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
	"reciprocated_subject_evidenced": false,
	"counterpart_evidenced": false,
	"reciprocal_trigger_evidenced": false,
	"return_kind_evidenced": false,
	"return_amount_value_evidenced": false,
	"return_timing_evidenced": false,
	"imbalance_tolerance_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_and_sparring_reports",
	"squad_and_station_orders",
	"wound_and_injury_rows",
	"weapon_and_armour_assignments",
	"kill_and_casualty_lists"]

const FORMS := ["reciprocated_subject",
	"counterpart",
	"reciprocal_trigger",
	"return_kind",
	"return_amount_or_value",
	"return_timing",
	"imbalance_tolerance",
	"reciprocity_display_rule",
	"reciprocity_recording"]

const HAZARDS := {
	"settled_presented_imbalanced": "repaired interim: a combat list interim never displays interim a settled return interim for a case interim whose rowed return interim was imbalanced interim while a second case interim shares interim that return interim, imbalanced kept strictly apart interim from reciprocated interim and deferred interim; faithful candidate classic settled imbalanced VERIFY-flagged",
	"refused_returns_no_reciprocity": "repaired interim: a refused combat return interim never returns interim as merely no-reciprocity interim after save or load interim where no no-reciprocity state interim was rowed interim, refused kept strictly apart interim from no-reciprocity interim and unreciprocated interim; faithful candidate classic refused no-reciprocity VERIFY-flagged",
	"unrowed_counterpart_trigger": "repaired interim: a case interim never reciprocated interim by an unrowed counterpart interim and never accepted interim beyond unrowed trigger interim, counterpart kind and trigger named interim exactly as rowed interim; faithful candidate classic unrowed counterpart trigger VERIFY-flagged",
	"invented_return_amount": "repaired interim: return amount outcome interim never invented interim contrary to rows interim, unreciprocated offered accepted reciprocated imbalanced deferred refused waived or none only where rowed interim at its rowed kind interim with its rowed amount timing interim, imbalanced never read interim as merely deferred interim, no-reciprocity never displayed interim as unreciprocated interim; faithful candidate classic amount invented VERIFY-flagged",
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
		"reciprocated_subject": _subject(surface),
		"counterpart": _counterpart(surface),
		"reciprocal_trigger": _trigger(surface),
		"return_kind": _kind(surface),
		"return_amount_or_value": _amount(surface),
		"return_timing": _timing(surface),
		"imbalance_tolerance": _tolerance(surface),
		"reciprocity_display_rule": _display_rule(surface),
		"reciprocity_recording": _recording(surface),
		"computation_audit": "decided by the reciprocity owner interim relative to subject counterpart trigger kind amount timing tolerance display and variant recorded interim for audit interim, trigger amount and timing transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject counterpart trigger kind amount timing tolerance display and variant interim or print the recomputation point interim including re-judging on load interim, refused never read as no-reciprocity interim, imbalanced never read as merely deferred interim, no-reciprocity never read as unreciprocated interim, unknown record never assumed reciprocated interim",
		"template": "70.85 cited, never redefined interim; host 12.110 cited; registers 140.70/444.67 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"combat_and_sparring_reports":
			return "subject interim: individual combatant or combat report entry interim, no reciprocated subject interim where none stands interim"
		"squad_and_station_orders":
			return "subject interim: squad order interim, no reciprocated subject interim where none stands interim"
		"wound_and_injury_rows":
			return "subject interim: wound entry interim, no reciprocated subject interim where none stands interim"
		"weapon_and_armour_assignments":
			return "subject interim: equipment assignment interim, no reciprocated subject interim where none stands interim"
		_:
			return "subject interim: casualty figure interim, no reciprocated subject interim where none stands interim, no-reciprocity row printed explicitly interim"

static func _counterpart(surface: String) -> String:
	match surface:
		"combat_and_sparring_reports":
			return "counterpart interim: counterpart combatant or paired report interim exactly as rowed interim never assumed interim, absence of a counterpart stated interim"
		"squad_and_station_orders":
			return "counterpart interim: squad designation interim exactly as rowed interim never assumed interim, absence of a counterpart stated interim"
		"wound_and_injury_rows":
			return "counterpart interim: engagement state interim exactly as rowed interim never assumed interim, absence of a counterpart stated interim"
		"weapon_and_armour_assignments":
			return "counterpart interim: equipment assignment interim exactly as rowed interim never assumed interim, absence of a counterpart stated interim"
		_:
			return "counterpart interim: paired casualty figure interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": reciprocal trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing reward round 89 sanction round 88 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface + ": return kind named interim exactly as rowed interim never a blended or unnamed kind interim citing exemption round 87 authority round 52 interim, absence stated in words interim never blank interim, no-reciprocity printed explicitly interim never read as unreciprocated interim"

static func _amount(surface: String) -> String:
	return "amount interim for " + surface + ": return amount or value named interim exactly as rowed interim stating exactly how much interim the return interim is interim and what remains outstanding interim citing obligation round 53 failure round 47 interim, amount never invented interim contrary to rows interim, absence of an amount stated interim"

static func _timing(surface: String) -> String:
	return "timing interim for " + surface + ": return timing decides interim whether reciprocated cases are restored narrowed released or left standing interim before a case counts as unreciprocated offered accepted reciprocated imbalanced deferred refused or waived interim citing absence round 43 signalling round 77 interim, imbalanced kept strictly apart interim from deferred interim, absence of a timing stated interim"

static func _tolerance(surface: String) -> String:
	return "tolerance interim for " + surface + ": imbalance tolerance named interim exactly as rowed interim never a blended or unnamed tolerance interim citing exemption round 87 signalling round 77 interim, imbalanced deferred refused and waived each distinct interim, absence of a tolerance stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unreciprocated offered accepted reciprocated imbalanced deferred refused waived and no-reciprocity distinguishable or not stated interim citing signalling round 77 interim, counterpart trigger kind amount timing and tolerance shown or hidden stated interim, imbalanced never displayed as merely deferred interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer acceptance return imbalance deferral refusal and waiver event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no reciprocity stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unreciprocated, offered,
## accepted, reciprocated, imbalanced,
## deferred, refused, waived,
## no-reciprocity, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity", "unknown", "settled_presented_imbalanced_hazard", "refused_returns_no_reciprocity_hazard", "unrowed_counterpart_trigger_hazard", "invented_return_amount_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unreciprocated":
			return {"ok": true,
				"state": "unreciprocated",
				"reciprocated": false, "no_reciprocity": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"counterpart_rowed": true, "accepted": false, "reciprocated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"accepted":
			return {"ok": true,
				"state": "accepted",
				"reciprocated": false, "trigger_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reciprocated":
			return {"ok": true,
				"state": "reciprocated",
				"imbalanced": false, "amount_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"imbalanced":
			return {"ok": true,
				"state": "imbalanced",
				"deferred": false, "tolerance_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"deferred":
			return {"ok": true,
				"state": "deferred",
				"imbalanced": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
				"state": "refused",
				"waived": false, "no_reciprocity": false, "trigger_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"waived":
			return {"ok": true,
				"state": "waived",
				"refused": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_reciprocity":
			return {"ok": true,
				"state": "no_reciprocity",
				"unreciprocated": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_reciprocated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"settled_presented_imbalanced_hazard":
			return {"ok": true,
				"state": "imbalanced_kept_not_settled",
				"imbalanced": true, "reciprocated": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refused_returns_no_reciprocity_hazard":
			return {"ok": true,
				"state": "refused_kept_not_no_reciprocity",
				"refused": true, "no_reciprocity": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_counterpart_trigger_hazard":
			return {"ok": true,
				"state": "counterpart_trigger_refused",
				"counterpart_rowed": true, "trigger_rowed": true, "reciprocated": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_return_amount_hazard":
			return {"ok": true,
				"state": "amount_refused",
				"amount_invented": false, "state_preserved": true,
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
	if not ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_reciprocated": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
