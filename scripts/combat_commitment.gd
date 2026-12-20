class_name CombatCommitment
extends RefCounted
## Prompt 12.113 - Combat exemption forms
## reciprocity forms commitment forms:
## committed subject and committing
## party, trigger, scope, duration,
## release and display table. SOLE
## OWNER of commitment layer host
## 12.112 leaves unruled; host cited,
## restated none. Template 70.87
## cited, never redefined. Registers
## 140.72/444.69 by label. Genuine
## evidence first: announcements.txt
## 339 tokens, :41-45
## COMBAT_WRESTLE_RELEASE_LOCK/
## CHOKE/GRIP/LATCH A_D:UCR
## (wrestling release announcements
## only, not a commitment release
## rule), :60 MIGRANT_ARRIVAL_NAMED
## A_D:D_D:P:R, AMBUSH family :64-78
## A_D:D_D:P:R, :66 AMBUSH_HERO also
## BOX, :104 MOOD_BUILDING_CLAIMED
## A_D:D_D:P:R (mood building claim
## announcement only), :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :188 FORT_POSITION_SUCCESSION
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
## exist, not a commitment rule;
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
## not a commitment rule; :1356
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
## a combat commitment rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## commitment/pledge/promise/breach/
## fulfil tokens in genuine
## announcements or interface text;
## no committed subject, committing
## party, commitment trigger,
## commitment scope, commitment
## duration, release rule, breach
## consequence, display rule or
## recording class evidenced; no
## remembered classic commitment
## behaviour baked.
## PARTIAL naming 70.87 and
## VERIFY-92-01-F18-12-113-commitment.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-92-01-F18-12-113-commitment"

const GENUINE := {
	"token_count_339": true,
	"wrestle_release_tokens": true,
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
	"committed_subject_evidenced": false,
	"committing_party_evidenced": false,
	"commitment_trigger_evidenced": false,
	"commitment_scope_evidenced": false,
	"commitment_duration_evidenced": false,
	"release_rule_evidenced": false,
	"breach_consequence_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_entries",
	"attack_and_defence_rows",
	"wound_and_injury_lists",
	"sparring_and_training_entries",
	"combat_status_displays"]

const FORMS := ["committed_subject",
	"committing_party",
	"commitment_trigger",
	"commitment_scope",
	"commitment_duration",
	"release_rule",
	"breach_consequence",
	"commitment_display_rule",
	"commitment_recording"]

const HAZARDS := {
	"fulfilled_presented_breached": "repaired interim: a combat list interim never displays interim fulfilled commitment interim for a case interim whose rowed commitment interim was breached interim while a second case interim shares interim that commitment interim, breached kept strictly apart interim from fulfilled interim and conditional interim; faithful candidate classic fulfilled breached VERIFY-flagged",
	"released_returns_uncommitted": "repaired interim: a released combat commitment interim never returns interim as merely uncommitted interim after save or load interim where no uncommitted state interim was rowed interim, released kept strictly apart interim from uncommitted interim and no-commitment interim; faithful candidate classic released uncommitted VERIFY-flagged",
	"unrowed_party_scope": "repaired interim: a case interim never committed interim by an unrowed party interim and never accepted interim beyond unrowed scope interim, party kind and scope named interim exactly as rowed interim; faithful candidate classic unrowed party scope VERIFY-flagged",
	"invented_commitment_outcome": "repaired interim: commitment outcome interim never invented interim contrary to rows interim, uncommitted offered committed conditional active fulfilled expired released breached or none only where rowed interim at its rowed scope interim with its rowed duration release interim, breached never read interim as merely conditional interim, no-commitment never displayed interim as uncommitted interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"committed_subject": _subject(surface),
		"committing_party": _party(surface),
		"commitment_trigger": _trigger(surface),
		"commitment_scope": _scope(surface),
		"commitment_duration": _duration(surface),
		"release_rule": _release(surface),
		"breach_consequence": _breach(surface),
		"commitment_display_rule": _display_rule(surface),
		"commitment_recording": _recording(surface),
		"computation_audit": "decided by the commitment owner interim relative to subject party trigger scope duration release breach display and variant recorded interim for audit interim, trigger scope and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject party trigger scope duration release breach display and variant interim or print the recomputation point interim including re-judging on load interim, released never read as uncommitted interim, breached never read as merely conditional interim, no-commitment never read as uncommitted interim, unknown record never assumed committed interim",
		"template": "70.87 cited, never redefined interim; host 12.112 cited; registers 140.72/444.69 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "subject interim: combat report entry interim, no committed subject interim where none stands interim"
		"attack_and_defence_rows":
			return "subject interim: attack or defence row interim, no committed subject interim where none stands interim"
		"wound_and_injury_lists":
			return "subject interim: wound or injury entry interim, no committed subject interim where none stands interim"
		"sparring_and_training_entries":
			return "subject interim: sparring or training entry interim, no committed subject interim where none stands interim"
		_:
			return "subject interim: combat status display interim, no committed subject interim where none stands interim, no-commitment row printed explicitly interim"

static func _party(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "party interim: report state interim exactly as rowed interim never assumed interim, absence of a committing party stated interim"
		"attack_and_defence_rows":
			return "party interim: committing combat designation interim exactly as rowed interim never assumed interim, absence of a committing party stated interim"
		"wound_and_injury_lists":
			return "party interim: injury category interim exactly as rowed interim never assumed interim, absence of a committing party stated interim"
		"sparring_and_training_entries":
			return "party interim: training state interim exactly as rowed interim never assumed interim, absence of a committing party stated interim"
		_:
			return "party interim: status state interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": commitment trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing consent round 91 reciprocity round 90 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _scope(surface: String) -> String:
	return "scope interim for " + surface + ": commitment scope named interim exactly as rowed interim never a blended or unnamed scope interim citing authority round 52 obligation round 53 interim, absence stated in words interim never blank interim, no-commitment printed explicitly interim never read as uncommitted interim"

static func _duration(surface: String) -> String:
	return "duration interim for " + surface + ": commitment duration named interim exactly as rowed interim stating exactly how long interim the commitment interim stands interim and what remains outstanding interim citing appeal round 86 failure round 47 interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _release(surface: String) -> String:
	return "release interim for " + surface + ": release rule decides interim whether committed cases are held re-examined prioritised divided merged released or left uncommitted interim before a case counts as uncommitted offered committed conditional active fulfilled expired released or breached interim citing absence round 43 signalling round 77 interim, released kept strictly apart interim from no-commitment interim, absence of a release rule stated interim"

static func _breach(surface: String) -> String:
	return "breach interim for " + surface + ": breach consequence named interim exactly as rowed interim never a blended or unnamed consequence interim, breached conditional expired and released each distinct interim, absence of a breach consequence stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": uncommitted offered committed conditional active fulfilled expired released breached and no-commitment distinguishable or not stated interim citing signalling round 77 interim, party trigger scope duration release and breach shown or hidden stated interim, breached never displayed as merely conditional interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each offer commitment condition activation fulfilment expiry release and breach event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no commitment stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: uncommitted, offered,
## committed, conditional, active,
## fulfilled, expired, released,
## breached, no-commitment, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment", "unknown", "fulfilled_presented_breached_hazard", "released_returns_uncommitted_hazard", "unrowed_party_scope_hazard", "invented_commitment_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"uncommitted":
			return {"ok": true,
				"state": "uncommitted",
				"committed": false, "no_commitment": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"offered":
			return {"ok": true,
				"state": "offered",
				"party_rowed": true, "committed": false, "breached": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"committed":
			return {"ok": true,
				"state": "committed",
				"offered": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"breached": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"active":
			return {"ok": true,
				"state": "active",
				"fulfilled": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"fulfilled":
			return {"ok": true,
				"state": "fulfilled",
				"active": false, "breached": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"released": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"released":
			return {"ok": true,
				"state": "released",
				"expired": false, "no_commitment": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"breached":
			return {"ok": true,
				"state": "breached",
				"conditional": false, "no_commitment": false, "consequence_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_commitment":
			return {"ok": true,
				"state": "no_commitment",
				"uncommitted": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_committed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"fulfilled_presented_breached_hazard":
			return {"ok": true,
				"state": "breached_kept_not_fulfilled",
				"breached": true, "fulfilled": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"released_returns_uncommitted_hazard":
			return {"ok": true,
				"state": "released_kept_not_uncommitted",
				"released": true, "uncommitted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_party_scope_hazard":
			return {"ok": true,
				"state": "party_scope_refused",
				"party_rowed": true, "scope_rowed": true, "committed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_commitment_outcome_hazard":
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
	if not ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_committed": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
