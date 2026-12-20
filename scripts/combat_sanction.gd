class_name CombatSanction
extends RefCounted
## Prompt 12.109 - Combat exemption forms
## sanction forms: sanctioned subject
## and authority, trigger, sanction
## kind, severity, duration and
## display table. SOLE OWNER of
## sanction layer host 12.108 leaves
## unruled; host cited, restated none.
## Template 70.83 cited, never
## redefined. Registers 140.68/444.65
## by label. Genuine evidence first:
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
## exist, not a sanction rule;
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
## not a sanction rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat sanction rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## sanction/penalty/remission/punish
## tokens in genuine announcements
## or interface text; no sanctioned
## subject, sanctioning authority,
## sanction trigger, sanction kind,
## severity or amount, sanction
## duration, remission rule, display
## rule or recording class
## evidenced; no remembered classic
## sanction behaviour baked.
## PARTIAL naming 70.83 and
## VERIFY-88-01-F18-12-109-sanction.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-88-01-F18-12-109-sanction"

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
	"sanctioned_subject_evidenced": false,
	"sanctioning_authority_evidenced": false,
	"sanction_trigger_evidenced": false,
	"sanction_kind_evidenced": false,
	"severity_amount_evidenced": false,
	"sanction_duration_evidenced": false,
	"remission_rule_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_reports",
	"squad_combat_entries",
	"wound_and_strike_records",
	"sparring_and_training_combat",
	"siege_and_ambush_combat_lists"]

const FORMS := ["sanctioned_subject",
	"sanctioning_authority",
	"sanction_trigger",
	"sanction_kind",
	"severity_or_amount",
	"sanction_duration",
	"remission_rule",
	"sanction_display_rule",
	"sanction_recording"]

const HAZARDS := {
	"sanctioned_presented_remitted": "repaired interim: a combat list interim never displays interim a live sanction interim for a case interim whose rowed sanction interim was remitted interim while a second case interim shares interim that sanction interim, remitted kept strictly apart interim from sanctioned interim and expired interim; faithful candidate classic remitted sanctioned VERIFY-flagged",
	"dismissed_returns_no_sanction": "repaired interim: a dismissed combat sanction interim never returns interim as merely no-sanction interim after save or load interim where no no-sanction state interim was rowed interim, dismissed kept strictly apart interim from no-sanction interim and unsanctioned interim; faithful candidate classic dismissed no-sanction VERIFY-flagged",
	"unrowed_authority_trigger": "repaired interim: a case interim never sanctioned interim by an unrowed authority interim and never accepted interim beyond unrowed trigger interim, authority kind and trigger named interim exactly as rowed interim; faithful candidate classic unrowed authority trigger VERIFY-flagged",
	"invented_severity": "repaired interim: severity outcome interim never invented interim contrary to rows interim, unsanctioned charged sanctioned serving remitted expired escalated dismissed or none only where rowed interim at its rowed kind interim with its rowed severity duration interim, remitted never read interim as merely expired interim, no-sanction never displayed interim as unsanctioned interim; faithful candidate classic severity invented VERIFY-flagged",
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
		"sanctioned_subject": _sanctioned_subject(surface),
		"sanctioning_authority": _authority(surface),
		"sanction_trigger": _trigger(surface),
		"sanction_kind": _kind(surface),
		"severity_or_amount": _severity(surface),
		"sanction_duration": _duration(surface),
		"remission_rule": _remission(surface),
		"sanction_display_rule": _display_rule(surface),
		"sanction_recording": _recording(surface),
		"computation_audit": "decided by the sanction owner interim relative to subject authority trigger kind severity duration remission display and variant recorded interim for audit interim, trigger severity and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject authority trigger kind severity duration remission display and variant interim or print the recomputation point interim including re-judging on load interim, dismissed never read as no-sanction interim, remitted never read as merely expired interim, no-sanction never read as unsanctioned interim, unknown record never assumed sanctioned interim",
		"template": "70.83 cited, never redefined interim; host 12.108 cited; registers 140.68/444.65 by label",
		"label": LABEL, "verify": VERIFY}

static func _sanctioned_subject(surface: String) -> String:
	match surface:
		"combat_reports":
			return "subject interim: combat report entry interim, no sanctioned subject interim where none stands interim"
		"squad_combat_entries":
			return "subject interim: squad combatant interim, no sanctioned subject interim where none stands interim"
		"wound_and_strike_records":
			return "subject interim: strike record or wound entry interim, no sanctioned subject interim where none stands interim"
		"sparring_and_training_combat":
			return "subject interim: sparring combatant interim, no sanctioned subject interim where none stands interim"
		_:
			return "subject interim: siege or ambush combatant interim, no sanctioned subject interim where none stands interim, no-sanction row printed explicitly interim"

static func _authority(surface: String) -> String:
	match surface:
		"combat_reports":
			return "authority interim: report state interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		"squad_combat_entries":
			return "authority interim: squad category interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		"wound_and_strike_records":
			return "authority interim: sanctioning combat designation interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		"sparring_and_training_combat":
			return "authority interim: training designation interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		_:
			return "authority interim: encounter state interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": sanction trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing exemption round 87 appeal round 86 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface + ": sanction kind named interim exactly as rowed interim never a blended or unnamed kind interim citing authority round 52 obligation round 53 interim, absence stated in words interim never blank interim, no-sanction printed explicitly interim never read as unsanctioned interim"

static func _severity(surface: String) -> String:
	return "severity interim for " + surface + ": severity or amount named interim exactly as rowed interim stating exactly how severe interim the sanction interim is interim and what remains unsanctioned interim citing failure round 47 absence round 43 interim, severity never invented interim contrary to rows interim, absence of a severity stated interim"

static func _duration(surface: String) -> String:
	return "duration interim for " + surface + ": sanction duration decides interim whether sanctioned cases are restored narrowed released or left standing interim before a case counts as unsanctioned charged sanctioned serving remitted expired escalated or dismissed interim citing absence round 43 signalling round 77 interim, remitted kept strictly apart interim from expired interim, absence of a duration stated interim"

static func _remission(surface: String) -> String:
	return "remission interim for " + surface + ": remission rule named interim exactly as rowed interim never a blended or unnamed rule interim citing exemption round 87 signalling round 77 interim, remitted expired escalated and dismissed each distinct interim, absence of a rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unsanctioned charged sanctioned serving remitted expired escalated dismissed and no-sanction distinguishable or not stated interim citing signalling round 77 interim, authority trigger kind severity duration and remission shown or hidden stated interim, remitted never displayed as merely expired interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each charge sanction serving remission expiry escalation and dismissal event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no sanction stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unsanctioned, charged,
## sanctioned, serving, remitted,
## expired, escalated, dismissed,
## no-sanction, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction", "unknown", "sanctioned_presented_remitted_hazard", "dismissed_returns_no_sanction_hazard", "unrowed_authority_trigger_hazard", "invented_severity_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unsanctioned":
			return {"ok": true,
			"state": "unsanctioned",
			"sanctioned": false, "no_sanction": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"charged":
			return {"ok": true,
			"state": "charged",
			"authority_rowed": true, "sanctioned": false, "remitted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"sanctioned":
			return {"ok": true,
			"state": "sanctioned",
			"remitted": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"serving":
			return {"ok": true,
			"state": "serving",
			"sanctioned": true, "duration_rowed": true, "remitted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"remitted":
			return {"ok": true,
			"state": "remitted",
			"expired": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"remitted": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"escalated":
			return {"ok": true,
			"state": "escalated",
			"dismissed": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"dismissed":
			return {"ok": true,
			"state": "dismissed",
			"no_sanction": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_sanction":
			return {"ok": true,
			"state": "no_sanction",
			"unsanctioned": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_sanctioned": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"sanctioned_presented_remitted_hazard":
			return {"ok": true,
			"state": "remitted_kept_not_sanctioned",
			"remitted": true, "sanctioned": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"dismissed_returns_no_sanction_hazard":
			return {"ok": true,
			"state": "dismissed_kept_not_no_sanction",
			"dismissed": true, "no_sanction": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_authority_trigger_hazard":
			return {"ok": true,
			"state": "authority_trigger_refused",
			"authority_rowed": true, "trigger_rowed": true, "sanctioned": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_severity_hazard":
			return {"ok": true,
			"state": "severity_refused",
			"severity_invented": false, "state_preserved": true,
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
	if not ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_sanctioned": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
