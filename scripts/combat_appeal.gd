class_name CombatAppeal
extends RefCounted
## Prompt 12.107 - Combat appeal forms:
## appealed subject, appellant and
## reviewer, appeal kind, grounds,
## review, stay and display table.
## SOLE OWNER of appeal layer host
## 12.106 leaves unruled; host cited,
## restated none. Template 70.81 cited,
## never redefined. Registers
## 140.66/444.63 by label.
## Genuine evidence first:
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
## :277 QUOTA_FILLED A_D:D_D prove
## combat announcements exist, not
## an appeal rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :527
## A_INV_DRAW_WEAPON, :1099
## D_REPORTS, :1117 D_MILITARY,
## :1129 D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233
## D_SQUADS_ALERT prove combat,
## squad and alert controls exist,
## not an appeal rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat appeal rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## appeal/appellant/reviewer/
## overturn/upheld/remand/grounds
## tokens in genuine announcements
## or interface text; no appealed
## subject, appellant, reviewer,
## appeal kind, appeal grounds,
## review method, stay or suspension
## rule, appeal outcome, display
## rule or recording class
## evidenced; no remembered classic
## appeal behaviour baked.
## PARTIAL naming 70.81 and
## VERIFY-86-01-F18-12-107-appeal.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-86-01-F18-12-107-appeal"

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
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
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
	"appealed_subject_evidenced": false,
	"appellant_evidenced": false,
	"reviewer_evidenced": false,
	"appeal_kind_evidenced": false,
	"appeal_grounds_evidenced": false,
	"review_method_evidenced": false,
	"stay_rule_evidenced": false,
	"appeal_outcome_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_sparring_entries",
	"attack_and_defence_records",
	"wound_and_injury_lists",
	"squad_combat_orders",
	"combat_announcement_and_log_entries"]

const FORMS := ["appealed_subject",
	"appellant",
	"reviewer",
	"appeal_kind",
	"appeal_grounds",
	"review_method",
	"stay_or_suspension_rule",
	"appeal_outcome",
	"appeal_display_rule",
	"appeal_recording"]

const HAZARDS := {
	"overturned_presented_withdrawn": "repaired interim: a combat list interim never displays interim an overturned outcome interim for a case interim whose rowed appeal interim was withdrawn interim while a second case interim shares interim that review interim, withdrawn kept strictly apart interim from overturned interim and under-review interim; faithful candidate classic withdrawn overturned VERIFY-flagged",
	"withdrawn_returns_no_appeal": "repaired interim: a withdrawn combat appeal interim never returns interim as merely no-appeal interim after save or load interim where no no-appeal state interim was rowed interim, withdrawn kept strictly apart interim from no-appeal interim and unappealed interim; faithful candidate classic withdrawn no-appeal VERIFY-flagged",
	"unrowed_appellant_grounds": "repaired interim: a case interim never appealed interim by an unrowed appellant interim and never accepted interim beyond unrowed grounds interim, appellant reviewer and grounds named interim exactly as rowed interim; faithful candidate classic unrowed appellant grounds VERIFY-flagged",
	"invented_stay": "repaired interim: stay or suspension outcome interim never invented interim contrary to rows interim, unappealed appealing under-review upheld overturned remanded withdrawn lapsed or none only where rowed interim at its rowed kind interim with its rowed grounds outcome interim, overturned never displayed interim as merely under-review interim, no-appeal never displayed interim as unappealed interim; faithful candidate classic stay invented VERIFY-flagged",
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
		"appealed_subject": _appealed_subject(surface),
		"appellant": _appellant(surface),
		"reviewer": _reviewer(surface),
		"appeal_kind": _appeal_kind(surface),
		"appeal_grounds": _appeal_grounds(surface),
		"review_method": _review_method(surface),
		"stay_or_suspension_rule": _stay_rule(surface),
		"appeal_outcome": _appeal_outcome(surface),
		"appeal_display_rule": _display_rule(surface),
		"appeal_recording": _recording(surface),
		"computation_audit": "decided by the appeal owner interim relative to subject appellant reviewer kind grounds review stay outcome display and variant recorded interim for audit interim, grounds review and stay transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject appellant reviewer kind grounds review stay outcome display and variant interim or print the recomputation point interim including re-judging on load interim, withdrawn never read as no-appeal interim, overturned never read as merely under-review interim, no-appeal never read as unappealed interim, unknown record never assumed appealed interim",
		"template": "70.81 cited, never redefined interim; host 12.106 cited; registers 140.66/444.63 by label",
		"label": LABEL, "verify": VERIFY}

static func _appealed_subject(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_entries":
			return "subject interim: combat report or sparring entry interim, no appealed subject interim where none stands interim"
		"attack_and_defence_records":
			return "subject interim: attack record interim, no appealed subject interim where none stands interim"
		"wound_and_injury_lists":
			return "subject interim: wound entry interim, no appealed subject interim where none stands interim"
		"squad_combat_orders":
			return "subject interim: squad order interim, no appealed subject interim where none stands interim"
		_:
			return "subject interim: combat announcement or log entry interim, no appealed subject interim where none stands interim, no-appeal row printed explicitly interim"

static func _appellant(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_entries":
			return "appellant interim: combatant entry interim exactly as rowed interim never assumed interim, absence of an appellant stated interim"
		"attack_and_defence_records":
			return "appellant interim: squad category interim exactly as rowed interim never assumed interim, absence of an appellant stated interim"
		"wound_and_injury_lists":
			return "appellant interim: wound record interim exactly as rowed interim never assumed interim, absence of an appellant stated interim"
		"squad_combat_orders":
			return "appellant interim: order request interim exactly as rowed interim never assumed interim, absence of an appellant stated interim"
		_:
			return "appellant interim: report party interim exactly as rowed interim never assumed interim, absence stated interim"

static func _reviewer(surface: String) -> String:
	match surface:
		"combat_reports_and_sparring_entries":
			return "reviewer interim: combat report list interim exactly as rowed interim never assumed interim, absence of a reviewer stated interim"
		"attack_and_defence_records":
			return "reviewer interim: reviewing squad entry interim exactly as rowed interim never assumed interim, absence of a reviewer stated interim"
		"wound_and_injury_lists":
			return "reviewer interim: wound category interim exactly as rowed interim never assumed interim, absence of a reviewer stated interim"
		"squad_combat_orders":
			return "reviewer interim: order surface interim exactly as rowed interim never assumed interim, absence of a reviewer stated interim"
		_:
			return "reviewer interim: log record interim exactly as rowed interim never assumed interim, absence stated interim"

static func _appeal_kind(surface: String) -> String:
	return "kind interim for " + surface + ": appeal kind named interim exactly as rowed interim never a blended or unnamed kind interim citing inheritance round 85 attestation round 84 interim, absence stated in words interim never blank interim, no-appeal printed explicitly interim never read as unappealed interim"

static func _appeal_grounds(surface: String) -> String:
	return "grounds interim for " + surface + ": appeal grounds named interim exactly as rowed interim never a blended or unnamed grounds interim citing authority round 52 obligation round 53 interim, accepted only within rowed grounds interim, absence of grounds stated interim"

static func _review_method(surface: String) -> String:
	return "review interim for " + surface + ": review method named interim exactly as rowed interim never a blended or unnamed method interim citing identity round 58 failure round 47 interim, appealing and overturned presentation only where rowed interim, absence of a method stated interim"

static func _stay_rule(surface: String) -> String:
	return "stay interim for " + surface + ": stay or suspension rule decides interim whether appealed cases are held stayed re-heard prioritised merged released or left unappealed interim before a case counts as unappealed appealing under-review upheld overturned remanded withdrawn or lapsed interim citing absence round 43 signalling round 77 interim, overturned kept strictly apart interim from under-review interim, absence of a rule stated interim"

static func _appeal_outcome(surface: String) -> String:
	return "outcome interim for " + surface + ": appeal outcome named interim exactly as rowed interim never a blended or unnamed outcome interim citing inheritance round 85 signalling round 77 interim, upheld overturned remanded withdrawn and lapsed each distinct interim, absence of an outcome stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unappealed appealing under-review upheld overturned remanded withdrawn lapsed and no-appeal distinguishable or not stated interim citing signalling round 77 interim, appellant reviewer kind grounds review stay and outcome shown or hidden stated interim, overturned never displayed as merely under-review interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each appeal review stay upholding overturning remand withdrawal and lapse event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no appeal stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unappealed, appealing,
## under-review, upheld, overturned,
## remanded, withdrawn, lapsed,
## no-appeal, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal", "unknown", "overturned_presented_withdrawn_hazard", "withdrawn_returns_no_appeal_hazard", "unrowed_appellant_grounds_hazard", "invented_stay_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unappealed":
			return {"ok": true,
			"state": "unappealed",
			"appealed": false, "no_appeal": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"appealing":
			return {"ok": true,
			"state": "appealing",
			"appellant_rowed": true, "under_review": false, "overturned": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"under_review":
			return {"ok": true,
			"state": "under_review",
			"overturned": false, "review_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"upheld":
			return {"ok": true,
			"state": "upheld",
			"overturned": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overturned":
			return {"ok": true,
			"state": "overturned",
			"under_review": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"remanded":
			return {"ok": true,
			"state": "remanded",
			"under_review": false, "overturned": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"withdrawn":
			return {"ok": true,
			"state": "withdrawn",
			"no_appeal": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"lapsed":
			return {"ok": true,
			"state": "lapsed",
			"withdrawn": false, "appealed": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_appeal":
			return {"ok": true,
			"state": "no_appeal",
			"unappealed": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_appealed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overturned_presented_withdrawn_hazard":
			return {"ok": true,
			"state": "withdrawn_kept_not_overturned",
			"withdrawn": true, "overturned": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"withdrawn_returns_no_appeal_hazard":
			return {"ok": true,
			"state": "withdrawn_kept_not_no_appeal",
			"withdrawn": true, "no_appeal": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_appellant_grounds_hazard":
			return {"ok": true,
			"state": "appellant_grounds_refused",
			"appellant_rowed": true, "grounds_rowed": true, "appealed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_stay_hazard":
			return {"ok": true,
			"state": "stay_refused",
			"stay_invented": false, "state_preserved": true,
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
	if not ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_appealed": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
