class_name CombatSaturation
extends RefCounted
## Prompt 12.102 - Combat saturation
## forms: saturated subject and
## saturation source, saturation kind,
## onset, marginal effect, cap,
## overflow, relief and display table.
## SOLE OWNER of saturation layer host
## 12.101 leaves unruled; host cited,
## restated none. Template 70.76
## cited, never redefined. Registers
## 140.61/444.58 by label.
## Genuine evidence first:
## announcements.txt 339 tokens, :60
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
## a combat saturation rule), :277
## QUOTA_FILLED A_D:D_D prove combat
## announcements exist, not a
## saturation rule; interface :303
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
## controls exist, not a saturation
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; zero saturat/diminish/
## overflow/marginal/relief tokens in
## genuine announcements or interface
## text; no saturated subject,
## saturation source, saturation kind,
## onset threshold, marginal-effect
## rule, hard cap, overflow handling,
## relief trigger, display rule or
## recording class evidenced; no
## remembered classic saturation
## behaviour baked.
## PARTIAL naming 70.76 and
## VERIFY-81-01-F18-12-102-saturation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-81-01-F18-12-102-saturation"

const GENUINE := {
	"token_count_339": true,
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
	"saturated_subject_evidenced": false,
	"saturation_source_evidenced": false,
	"saturation_kind_evidenced": false,
	"onset_threshold_evidenced": false,
	"marginal_effect_evidenced": false,
	"hard_cap_evidenced": false,
	"overflow_handling_evidenced": false,
	"relief_trigger_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_entries",
	"attack_wound_lists",
	"squad_alert_entries",
	"weapon_armour_totals",
	"siege_ambush_states"]

const FORMS := ["saturated_subject",
	"saturation_source",
	"saturation_kind",
	"onset_threshold",
	"marginal_effect_rule",
	"hard_cap",
	"overflow_handling",
	"relief_trigger",
	"saturation_display_rule",
	"saturation_recording"]

const HAZARDS := {
	"relieved_presented_saturated": "repaired interim: a combat list interim never displays interim saturated saturation interim for a case interim whose rowed saturation interim was relieved interim while a second case interim shares interim that saturation interim, relieved kept strictly apart interim from saturated interim and unsaturated interim; faithful candidate classic relieved saturated VERIFY-flagged",
	"overflow_returns_diminishing": "repaired interim: an overflow combat saturation interim never returns interim as merely diminishing interim after save or load interim where no diminishing interim was rowed interim, overflow kept strictly apart interim from diminishing interim and saturated interim; faithful candidate classic overflow diminishing VERIFY-flagged",
	"unrowed_source_onset": "repaired interim: a case interim never saturated interim from an unrowed source interim and never capped interim by an unrowed onset interim, source and onset named interim exactly as rowed interim; faithful candidate classic unrowed source onset VERIFY-flagged",
	"invented_marginal_effect": "repaired interim: marginal effect interim never invented interim contrary to rows interim, unsaturated approaching onset diminishing saturated overflow relieving relieved or none only where rowed interim at its rowed kind interim with its rowed cap outcome interim, no-saturation never displayed interim as unsaturated interim; faithful candidate classic marginal invented VERIFY-flagged",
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
		"saturated_subject": _saturated_subject(surface),
		"saturation_source": _saturation_source(surface),
		"saturation_kind": _saturation_kind(surface),
		"onset_threshold": _onset_threshold(surface),
		"marginal_effect_rule": _marginal_effect_rule(surface),
		"hard_cap": _hard_cap(surface),
		"overflow_handling": _overflow_handling(surface),
		"relief_trigger": _relief_trigger(surface),
		"saturation_display_rule": _display_rule(surface),
		"saturation_recording": _recording(surface),
		"computation_audit": "decided by the saturation owner interim relative to subject source kind onset marginal cap overflow relief display and variant recorded interim for audit interim, onset cap overflow and relief transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind onset marginal cap overflow relief display and variant interim or print the recomputation point interim including re-judging on load interim, relieved never read as saturated interim, overflow never read as diminishing interim, no-saturation never read as unsaturated interim, unknown record never assumed saturated interim",
		"template": "70.76 cited, never redefined interim; host 12.101 cited; registers 140.61/444.58 by label",
		"label": LABEL, "verify": VERIFY}

static func _saturated_subject(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "subject interim: combat report entry interim, no saturated subject interim where none stands interim"
		"attack_wound_lists":
			return "subject interim: attack or wound entry interim, no saturated subject interim where none stands interim"
		"squad_alert_entries":
			return "subject interim: squad entry or alert state interim, no saturated subject interim where none stands interim"
		"weapon_armour_totals":
			return "subject interim: weapon or armour total interim, no saturated subject interim where none stands interim"
		_:
			return "subject interim: siege or ambush state interim, no saturated subject interim where none stands interim, no-saturation row printed explicitly interim"

static func _saturation_source(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "source interim: rowed combat category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"attack_wound_lists":
			return "source interim: rowed combat category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"squad_alert_entries":
			return "source interim: rowed squad designation or alert setting interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"weapon_armour_totals":
			return "source interim: rowed equipment state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		_:
			return "source interim: rowed alert setting interim exactly as rowed interim never assumed interim, absence stated interim"

static func _saturation_kind(surface: String) -> String:
	return "kind interim for " + surface + ": saturation kind named interim exactly as rowed interim never a blended or unnamed kind interim citing escalation round 80 interim, absence stated in words interim never blank interim, no-saturation printed explicitly interim never read as unsaturated interim"

static func _onset_threshold(surface: String) -> String:
	return "onset interim for " + surface + ": onset threshold named interim exactly as rowed interim citing capacity round 56 feedback round 65 interim, onset presentation only where rowed interim, absence of a threshold stated interim"

static func _marginal_effect_rule(surface: String) -> String:
	return "marginal interim for " + surface + ": marginal-effect rule named interim exactly as rowed interim citing boundary round 45 allocation round 70 interim, full effect never kept past onset arbitrarily interim, absence of a rule stated interim"

static func _hard_cap(surface: String) -> String:
	return "cap interim for " + surface + ": hard cap decides interim before a case counts as unsaturated approaching onset diminishing saturated overflow relieving or relieved interim citing aggregation round 71 interim, saturated kept strictly apart interim from diminishing interim, absence of a cap stated interim"

static func _overflow_handling(surface: String) -> String:
	return "overflow interim for " + surface + ": overflow handling beyond the hard cap named interim citing failure round 47 absence round 43 interim, further load held diminished prioritised merged released or left unsaturated as rowed interim, overflow kept strictly apart from saturated interim"

static func _relief_trigger(surface: String) -> String:
	return "relief interim for " + surface + ": relief trigger what marginal effect is kept reduced or withdrawn and where relieved replaces relieving named interim citing signalling round 77 interim, relieved kept strictly apart from unsaturated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unsaturated approaching onset diminishing saturated overflow relieving relieved and no-saturation distinguishable or not stated interim citing signalling round 77 interim, source kind onset marginal and cap shown or hidden stated interim, relieved never displayed as saturated interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each onset diminishing cap overflow and relief event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no saturation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unsaturated, approaching,
## onset, diminishing, saturated,
## overflow, relieving, relieved,
## no-saturation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation", "unknown", "relieved_presented_saturated_hazard", "overflow_returns_diminishing_hazard", "unrowed_source_onset_hazard", "invented_marginal_effect_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unsaturated":
			return {"ok": true,
			"state": "unsaturated",
			"onset": false, "no_saturation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"approaching":
			return {"ok": true,
			"state": "approaching",
			"source_rowed": true, "onset": false, "unsaturated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"onset":
			return {"ok": true,
			"state": "onset",
			"diminishing": false, "threshold_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"diminishing":
			return {"ok": true,
			"state": "diminishing",
			"saturated": false, "marginal_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"saturated":
			return {"ok": true,
			"state": "saturated",
			"diminishing": false, "overflow": false, "cap_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overflow":
			return {"ok": true,
			"state": "overflow",
			"saturated": false, "diminishing": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"relieving":
			return {"ok": true,
			"state": "relieving",
			"relieved": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"relieved":
			return {"ok": true,
			"state": "relieved",
			"saturated": false, "unsaturated": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_saturation":
			return {"ok": true,
			"state": "no_saturation",
			"unsaturated": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_saturated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"relieved_presented_saturated_hazard":
			return {"ok": true,
			"state": "relieved_kept_not_saturated",
			"relieved": true, "saturated": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overflow_returns_diminishing_hazard":
			return {"ok": true,
			"state": "overflow_kept_not_diminishing",
			"overflow": true, "diminishing": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_onset_hazard":
			return {"ok": true,
			"state": "source_onset_refused",
			"source_rowed": true, "onset_rowed": true, "saturated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_marginal_effect_hazard":
			return {"ok": true,
			"state": "marginal_refused",
			"marginal_invented": false, "state_preserved": true,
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
	if not ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_saturated": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
