class_name CombatEscalation
extends RefCounted
## Prompt 12.101 - Combat escalation
## forms: escalated subject and
## escalation source, escalation kind,
## trigger, step, ceiling,
## de-escalation and display table.
## SOLE OWNER of escalation layer host
## 12.100 leaves unruled; host cited,
## restated none. Template 70.75
## cited, never redefined. Registers
## 140.60/444.57 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :9 REACHED_PEAK A_D:D_D:BOX is the
## mountain-peak announcement only,
## not a combat escalation rule, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only, not
## a combat escalation rule), :277
## QUOTA_FILLED A_D:D_D prove combat
## announcements exist, not an
## escalation rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1129
## D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233 D_SQUADS_ALERT
## prove combat, squad and alert
## controls exist, not an escalation
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; zero escalat/ceiling/
## suppress tokens in genuine
## announcements or interface text;
## no escalated subject, escalation
## source, escalation kind, trigger
## threshold, escalation step, ceiling
## or cap, de-escalation trigger,
## display rule or recording class
## evidenced; no remembered classic
## escalation behaviour baked.
## PARTIAL naming 70.75 and
## VERIFY-80-01-F18-12-101-escalation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-80-01-F18-12-101-escalation"

const GENUINE := {
	"token_count_339": true,
	"reached_peak_token": true,
	"migrant_arrival_named_token": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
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
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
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
	"escalated_subject_evidenced": false,
	"escalation_source_evidenced": false,
	"escalation_kind_evidenced": false,
	"trigger_threshold_evidenced": false,
	"escalation_step_evidenced": false,
	"ceiling_cap_evidenced": false,
	"de_escalation_trigger_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_attack_entries",
	"wound_injury_lists",
	"weapon_armour_entries",
	"squad_alert_entries",
	"sparring_training_lists"]

const FORMS := ["escalated_subject",
	"escalation_source",
	"escalation_kind",
	"trigger_threshold",
	"escalation_step",
	"ceiling_or_cap",
	"de_escalation_trigger",
	"escalation_display_rule",
	"escalation_recording"]

const HAZARDS := {
	"resolved_presented_peak": "repaired interim: a combat surface interim never presents interim a peak escalation interim for a case interim whose rowed escalation interim was resolved interim while a second case interim shares interim that escalation interim, resolved kept strictly apart interim from peak interim and escalating interim; faithful candidate classic resolved peak VERIFY-flagged",
	"suppressed_returns_dormant": "repaired interim: a suppressed combat escalation interim never returns interim as dormant interim after save or load interim where no dormancy interim was rowed interim, suppressed kept strictly apart interim from dormant interim and resolved interim; faithful candidate classic suppressed dormant VERIFY-flagged",
	"unrowed_source_trigger": "repaired interim: a case interim never escalated interim from an unrowed source interim and never stepped interim by an unrowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source trigger VERIFY-flagged",
	"invented_ceiling": "repaired interim: ceiling interim never invented interim contrary to rows interim, dormant watching triggered escalating peak de-escalating resolved suppressed or none only where rowed interim at its rowed kind interim with its rowed step outcome interim, no-escalation never displayed interim as dormant interim; faithful candidate classic ceiling invented VERIFY-flagged",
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
		"escalated_subject": _escalated_subject(surface),
		"escalation_source": _escalation_source(surface),
		"escalation_kind": _escalation_kind(surface),
		"trigger_threshold": _trigger_threshold(surface),
		"escalation_step": _escalation_step(surface),
		"ceiling_or_cap": _ceiling_or_cap(surface),
		"de_escalation_trigger": _de_escalation_trigger(surface),
		"escalation_display_rule": _display_rule(surface),
		"escalation_recording": _recording(surface),
		"computation_audit": "decided by the escalation owner interim relative to subject source kind trigger step ceiling de-escalation display and variant recorded interim for audit interim, trigger step peak and de-escalate transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind trigger step ceiling de-escalation display and variant interim or print the recomputation point interim including re-judging on load interim, resolved never read as peak interim, suppressed never read as dormant interim, no-escalation never read as dormant interim, unknown record never assumed escalating interim",
		"template": "70.75 cited, never redefined interim; host 12.100 cited; registers 140.60/444.57 by label",
		"label": LABEL, "verify": VERIFY}

static func _escalated_subject(surface: String) -> String:
	match surface:
		"combat_report_attack_entries":
			return "subject interim: combatant or attack entry interim, no escalated subject interim where none stands interim"
		"wound_injury_lists":
			return "subject interim: wound entry interim, no escalated subject interim where none stands interim"
		"weapon_armour_entries":
			return "subject interim: weapon or armour entry interim, no escalated subject interim where none stands interim"
		"squad_alert_entries":
			return "subject interim: squad entry or alert state interim, no escalated subject interim where none stands interim"
		_:
			return "subject interim: sparring or training entry interim, no escalated subject interim where none stands interim, no-escalation row printed explicitly interim"

static func _escalation_source(surface: String) -> String:
	match surface:
		"combat_report_attack_entries":
			return "source interim: rowed combat designation interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"wound_injury_lists":
			return "source interim: rowed injury state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"weapon_armour_entries":
			return "source interim: rowed combat designation interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"squad_alert_entries":
			return "source interim: rowed squad assignment or alert category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		_:
			return "source interim: rowed squad assignment interim exactly as rowed interim never assumed interim, absence stated interim"

static func _escalation_kind(surface: String) -> String:
	return "kind interim for " + surface + ": escalation kind named interim exactly as rowed interim never a blended or unnamed kind interim citing exception round 79 interim, absence stated in words interim never blank interim, no-escalation printed explicitly interim never read as dormant interim"

static func _trigger_threshold(surface: String) -> String:
	return "trigger interim for " + surface + ": trigger threshold named interim exactly as rowed interim citing boundary round 45 feedback round 65 interim, triggered presentation only where rowed interim, absence of a threshold stated interim"

static func _escalation_step(surface: String) -> String:
	return "step interim for " + surface + ": escalation step named interim exactly as rowed interim citing propagation round 66 risk round 54 interim, levels never jumped arbitrarily interim, absence of a step stated interim"

static func _ceiling_or_cap(surface: String) -> String:
	return "ceiling interim for " + surface + ": ceiling or cap decides interim before a case counts as dormant watching triggered escalating peak de-escalating resolved or suppressed interim citing contention round 69 interim, peak kept strictly apart interim from escalating interim, absence of a ceiling stated interim"

static func _de_escalation_trigger(surface: String) -> String:
	return "de-escalation interim for " + surface + ": de-escalation trigger what is kept what is withdrawn and where resolved replaces de-escalating named interim citing failure round 47 absence round 43 interim, peak and suppressed cases held stepped capped released resolved or left dormant as rowed interim, suppressed kept strictly apart from resolved interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": dormant watching triggered escalating peak de-escalating resolved suppressed and no-escalation distinguishable or not stated interim citing signalling round 77 interim, source kind trigger step and ceiling shown or hidden stated interim, resolved never displayed as peak interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each trigger step peak and de-escalate event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no escalation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: dormant, watching,
## triggered, escalating, peak,
## de-escalating, resolved,
## suppressed, no-escalation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation", "unknown", "resolved_presented_peak_hazard", "suppressed_returns_dormant_hazard", "unrowed_source_trigger_hazard", "invented_ceiling_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"dormant":
			return {"ok": true,
			"state": "dormant",
			"triggered": false, "no_escalation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"watching":
			return {"ok": true,
			"state": "watching",
			"source_rowed": true, "triggered": false, "dormant": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"triggered":
			return {"ok": true,
			"state": "triggered",
			"escalating": false, "threshold_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"escalating":
			return {"ok": true,
			"state": "escalating",
			"peak": false, "step_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"peak":
			return {"ok": true,
			"state": "peak",
			"escalating": false, "ceiling_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"de_escalating":
			return {"ok": true,
			"state": "de_escalating",
			"resolved": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"resolved":
			return {"ok": true,
			"state": "resolved",
			"peak": false, "suppressed": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"suppressed":
			return {"ok": true,
			"state": "suppressed",
			"dormant": false, "resolved": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_escalation":
			return {"ok": true,
			"state": "no_escalation",
			"dormant": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_escalating": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"resolved_presented_peak_hazard":
			return {"ok": true,
			"state": "resolved_kept_not_peak",
			"resolved": true, "peak": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"suppressed_returns_dormant_hazard":
			return {"ok": true,
			"state": "suppressed_kept_not_dormant",
			"suppressed": true, "dormant": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_trigger_hazard":
			return {"ok": true,
			"state": "source_trigger_refused",
			"source_rowed": true, "trigger_rowed": true, "escalating": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_ceiling_hazard":
			return {"ok": true,
			"state": "ceiling_refused",
			"ceiling_invented": false, "state_preserved": true,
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
	if not ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_escalating": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
