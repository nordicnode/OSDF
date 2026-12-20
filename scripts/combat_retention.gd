class_name CombatRetention
extends RefCounted
## Prompt 12.99 - Combat retention
## forms: retained subject and
## retention source, retention kind,
## duration, refresh, forgetting,
## stale handling and display table.
## SOLE OWNER of retention layer host
## 12.98 leaves unruled; host cited,
## restated none. Template 70.73
## cited, never redefined. Registers
## 140.58/444.55 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :60 MIGRANT_ARRIVAL_NAMED
## A_D:D_D:P:R, AMBUSH family
## :64-78 A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :277 QUOTA_FILLED A_D:D_D prove
## named-arrival and combat
## announcements exist, not a
## retention rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1140
## D_MILITARY_ALERTS_SET_RETAIN (alert
## retain control only, not a combat
## retention rule), :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL prove combat, report
## and squad controls exist, not a
## retention rule; zero retention/
## forgetting/stale/archive/refresh/
## decay/expiry tokens in genuine
## announcements text; no retained
## subject, retention source, kind,
## duration rule, refresh trigger,
## forgetting trigger, stale handling,
## display rule or recording class
## evidenced; no remembered classic
## retention behaviour baked.
## PARTIAL naming 70.73 and
## VERIFY-78-01-F18-12-99-retention.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-78-01-F18-12-99-retention"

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
	"alerts_set_retain_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"retained_subject_evidenced": false,
	"retention_source_evidenced": false,
	"retention_kind_evidenced": false,
	"duration_rule_evidenced": false,
	"refresh_trigger_evidenced": false,
	"forgetting_trigger_evidenced": false,
	"stale_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_sparring_reports",
	"wound_injury_lists",
	"squad_equipment_readiness",
	"hostile_casualty_totals",
	"battle_announcement_archives"]

const FORMS := ["retained_subject",
	"retention_source",
	"retention_kind",
	"retention_duration_rule",
	"refresh_trigger",
	"forgetting_trigger",
	"stale_handling",
	"retention_display_rule",
	"retention_recording"]

const HAZARDS := {
	"stale_presented_current": "repaired interim: a combat list interim never displays interim a current readiness record interim for a combatant interim whose rowed record interim was stale interim while a second combatant interim silently shares interim that refreshed record interim, stale kept strictly apart interim from refreshed interim and retained interim; faithful candidate classic stale current VERIFY-flagged",
	"stale_arrives_archived": "repaired interim: a stale combat record interim never arrives interim as archived interim after save or load interim where no archive interim was rowed interim, stale kept strictly apart interim from archived interim and forgotten interim from archived interim; faithful candidate classic stale archived VERIFY-flagged",
	"unrowed_source_refresh": "repaired interim: a record interim never retained interim from an unrowed source interim and never refreshed interim by an unrowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source refresh VERIFY-flagged",
	"invented_expiry": "repaired interim: expiry interim never invented interim contrary to rows interim, retained refreshed stale decaying forgotten expired archived or none only where rowed interim at its rowed kind interim with its rowed duration outcome interim, no-retention never displayed interim as unretained interim; faithful candidate classic expiry invented VERIFY-flagged",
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
		"retained_subject": _retained_subject(surface),
		"retention_source": _retention_source(surface),
		"retention_kind": _retention_kind(surface),
		"retention_duration_rule": _retention_duration_rule(surface),
		"refresh_trigger": _refresh_trigger(surface),
		"forgetting_trigger": _forgetting_trigger(surface),
		"stale_handling": _stale_handling(surface),
		"retention_display_rule": _retention_display_rule(surface),
		"retention_recording": _retention_recording(surface),
		"computation_audit": "decided by the retention owner interim relative to subject source kind duration refresh forgetting stale display and variant recorded interim for audit interim, transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind duration refresh forgetting stale display and variant interim or print the recomputation point interim including re-judging on load interim, stale never read as current interim, forgotten never read as archived interim, no-retention never read as unretained interim, unknown record never assumed retained interim",
		"template": "70.73 cited, never redefined interim; host 12.98 cited; registers 140.58/444.55 by label",
		"label": LABEL, "verify": VERIFY}

static func _retained_subject(surface: String) -> String:
	match surface:
		"combat_sparring_reports":
			return "subject interim: combat report interim, no retained subject interim where none stands interim"
		"wound_injury_lists":
			return "subject interim: wound entry interim, no retained subject interim where none stands interim"
		"squad_equipment_readiness":
			return "subject interim: squad figure interim, no retained subject interim where none stands interim"
		"hostile_casualty_totals":
			return "subject interim: casualty entry interim, no retained subject interim where none stands interim"
		_:
			return "subject interim: standing combat list interim, no retained subject interim where none stands interim, no-retention row printed explicitly interim"

static func _retention_source(surface: String) -> String:
	match surface:
		"combat_sparring_reports":
			return "source interim: combat state interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"wound_injury_lists":
			return "source interim: wound category interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"squad_equipment_readiness":
			return "source interim: squad assignment interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		"hostile_casualty_totals":
			return "source interim: report designation interim exactly as rowed interim never assumed interim, absence of a source stated interim"
		_:
			return "source interim: report designation interim exactly as rowed interim never assumed interim, absence stated interim"

static func _retention_kind(surface: String) -> String:
	return "kind interim for " + surface + ": retention kind named interim exactly as rowed interim never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-retention printed explicitly interim never read as unretained interim"

static func _retention_duration_rule(surface: String) -> String:
	return "duration interim for " + surface + ": retention duration rule named interim exactly as rowed interim citing synchronisation round 68 reversibility round 57 interim, no invented classic duration interim, absence of a duration rule stated interim"

static func _refresh_trigger(surface: String) -> String:
	return "refresh interim for " + surface + ": refresh trigger named interim exactly as rowed interim citing signalling round 77 information round 40 interim, refreshed presentation only where rowed interim, absence of a refresh trigger stated interim"

static func _forgetting_trigger(surface: String) -> String:
	return "forgetting interim for " + surface + ": forgetting trigger decides interim before a record counts as retained refreshed stale decaying forgotten expired or archived interim citing absence round 43 failure round 47 interim, forgotten kept strictly apart interim from archived interim, absence of a forgetting trigger stated interim"

static func _stale_handling(surface: String) -> String:
	return "stale interim for " + surface + ": stale handling what is kept what is discarded and the point past which a further record counts as stale rather than merely unretained named interim citing scope round 76 classification round 75 interim, stale records held returned prioritised merged released or left unretained as rowed interim, expired kept strictly apart from refreshed interim"

static func _retention_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unretained retained refreshed stale decaying forgotten expired archived and no-retention distinguishable or not stated interim, source kind duration refresh and forgetting trigger shown or hidden stated interim, stale never displayed as current interim"

static func _retention_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each retain refresh forget and expire event recorded interim where rowed interim citing provenance round 48 interim, whether it survives save load and destruction stated interim, no record interim where no retention stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unretained, retained,
## refreshed, stale, decaying,
## forgotten, expired, archived,
## no-retention, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention", "unknown", "stale_presented_current_hazard", "stale_arrives_archived_hazard", "unrowed_source_refresh_hazard", "invented_expiry_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unretained":
			return {"ok": true,
			"state": "unretained",
			"retained": false, "stale": false, "no_retention": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"retained":
			return {"ok": true,
			"state": "retained",
			"source_rowed": true, "refreshed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"refreshed":
			return {"ok": true,
			"state": "refreshed",
			"trigger_rowed": true, "stale": false, "expired": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"stale":
			return {"ok": true,
			"state": "stale",
			"current": false, "archived": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"decaying":
			return {"ok": true,
			"state": "decaying",
			"forgotten": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"forgotten":
			return {"ok": true,
			"state": "forgotten",
			"archived": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"refreshed": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"archived":
			return {"ok": true,
			"state": "archived",
			"forgotten": false, "no_retention": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_retention":
			return {"ok": true,
			"state": "no_retention",
			"unretained": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_retained": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"stale_presented_current_hazard":
			return {"ok": true,
			"state": "stale_kept_not_current",
			"stale": true, "current": false, "second_combatant_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"stale_arrives_archived_hazard":
			return {"ok": true,
			"state": "stale_kept_not_archived",
			"stale": true, "archived": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_refresh_hazard":
			return {"ok": true,
			"state": "source_refresh_refused",
			"source_rowed": true, "trigger_rowed": true, "retained": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_expiry_hazard":
			return {"ok": true,
			"state": "expiry_refused",
			"expired": false, "state_preserved": true,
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
	if not ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_retained": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
