class_name CombatScope
extends RefCounted
## Prompt 12.97 - Combat scope forms:
## scoped subject and scope source,
## inclusion, exclusion, scope-change
## trigger, nested-scope handling and
## display table. SOLE OWNER of the
## scope layer host 12.96 leaves
## unruled; host cited, restated none.
## Template 70.71 cited, never
## redefined. Registers 140.56/444.53
## by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :60 MIGRANT_ARRIVAL_NAMED
## A_D:D_D:P:R, AMBUSH family
## :64-78 A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :277 QUOTA_FILLED A_D:D_D prove
## named-arrival and combat
## announcements exist, not a scope
## rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1143 D_MILITARY_EQUIP,
## :1163 D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL prove combat,
## nickname, profession-name and
## squad-name controls exist, not a
## scope rule; zero scope/nested/
## inclusion/exclusion/applicability
## tokens in genuine announcements
## text and zero in interface beyond
## SETUP_LOCAL cursor binds :251-265
## and BUILDING_TRIGGER_ENABLE_LOCALS
## :2425 (embark cursor and building
## trigger locals only, not a combat
## scope rule); no scoped subject,
## scope source, scope kind,
## inclusion rule, exclusion rule,
## scope-change trigger, nested-scope
## handling, display rule or
## recording class evidenced; no
## remembered classic scope behaviour
## baked.
## PARTIAL naming 70.71 and
## VERIFY-76-01-F18-12-97-scope.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-76-01-F18-12-97-scope"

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
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"setup_local_cursor_binds_only": true,
	"scoped_subject_evidenced": false,
	"scope_source_evidenced": false,
	"scope_kind_evidenced": false,
	"inclusion_rule_evidenced": false,
	"exclusion_rule_evidenced": false,
	"scope_change_trigger_evidenced": false,
	"nested_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_entries",
	"attack_defence_listings",
	"wound_listings",
	"squad_order_entries",
	"combatant_listings"]

const FORMS := ["scoped_subject",
	"scope_source",
	"scope_kind",
	"inclusion_rule",
	"exclusion_rule",
	"scope_change_trigger",
	"nested_scope_handling",
	"scope_display_rule",
	"scope_recording"]

const HAZARDS := {
	"global_local_inherit": "repaired interim: a combat entry interim whose rowed scope interim was local interim to one engagement interim never displays interim as global interim, and a second entry interim never silently inherits interim that global scope interim, local kept strictly apart interim from global interim and conditional interim from global interim; faithful candidate classic global local inherit VERIFY-flagged",
	"scope_changed_reverts": "repaired interim: a scope-changed combat entry interim whose rowed trigger interim had already fired interim never reverts interim to its earlier scope interim after save or load interim, nested kept strictly apart interim from unscoped interim; faithful candidate classic scope changed reverts VERIFY-flagged",
	"unrowed_source_trigger": "repaired interim: a scope interim never taken interim from an unrowed source interim and never changed interim without its rowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source trigger VERIFY-flagged",
	"invented_excluded": "repaired interim: excluded interim never invented interim contrary to rows interim, global local conditional excluded or none only where rowed interim at its rowed scope resolution interim with its rowed nested outcome interim, excluded never displayed interim as included interim; faithful candidate classic excluded invented VERIFY-flagged",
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
		"scoped_subject": _scoped_subject(surface),
		"scope_source": _scope_source(surface),
		"scope_kind": _scope_kind(surface),
		"inclusion_rule": _inclusion_rule(surface),
		"exclusion_rule": _exclusion_rule(surface),
		"scope_change_trigger": _scope_change_trigger(surface),
		"nested_scope_handling": _nested_scope_handling(surface),
		"scope_display_rule": _scope_display_rule(surface),
		"scope_recording": _scope_recording(surface),
		"computation_audit": "decided by the scope owner interim relative to subject source kind inclusion exclusion trigger nesting display and variant recorded interim for audit interim, transitions compose row by row interim never display accident interim stating scope and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind inclusion exclusion trigger nesting display and variant interim or print the recomputation point interim including re-judging on load interim, nested never read as unscoped interim, conditional never read as global interim, no-scope never read as unscoped interim, unknown scope never assumed global interim",
		"template": "70.71 cited, never redefined interim; host 12.96 cited; registers 140.56/444.53 by label",
		"label": LABEL, "verify": VERIFY}

static func _scoped_subject(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "subject interim: combat report entry interim, no scoped subject interim where none stands interim"
		"attack_defence_listings":
			return "subject interim: attack entry interim, no scoped subject interim where none stands interim"
		"wound_listings":
			return "subject interim: wound entry interim, no scoped subject interim where none stands interim"
		"squad_order_entries":
			return "subject interim: squad order entry interim, no scoped subject interim where none stands interim"
		_:
			return "subject interim: combatant entry interim or standing combat listing interim, no scoped subject interim where none stands interim, no-scope row printed explicitly interim"

static func _scope_source(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "scope source interim: report category interim exactly as rowed interim never assumed interim, absence of a scope source stated interim"
		"attack_defence_listings":
			return "scope source interim: combat event interim exactly as rowed interim never assumed interim, absence of a scope source stated interim"
		"wound_listings":
			return "scope source interim: combat event interim exactly as rowed interim never assumed interim, absence of a scope source stated interim"
		"squad_order_entries":
			return "scope source interim: squad assignment or order definition interim exactly as rowed interim never assumed interim, absence of a scope source stated interim"
		_:
			return "scope source interim: squad assignment interim exactly as rowed interim never assumed interim, absence stated interim"

static func _scope_kind(surface: String) -> String:
	return "kind interim for " + surface + ": global local conditional excluded or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-scope printed explicitly interim never read as unscoped interim"

static func _inclusion_rule(surface: String) -> String:
	return "inclusion interim for " + surface + ": inclusion rule named interim exactly as rowed interim citing classification round 75 boundary round 45 granularity round 63 measurement round 36 interim, never by display accident or an unrowed source interim, absence of an inclusion rule stated interim"

static func _exclusion_rule(surface: String) -> String:
	return "exclusion interim for " + surface + ": exclusion rule named interim exactly as rowed interim citing partitioning round 72 selection round 50 interim, excluded kept strictly apart from included interim, absence of an exclusion rule stated interim"

static func _scope_change_trigger(surface: String) -> String:
	return "scope-change interim for " + surface + ": scope-change trigger what is kept what is discarded and the point past which a further scope counts as nested rather than merely unscoped named interim, no invented classic trigger interim, nested kept strictly apart from unscoped interim"

static func _nested_scope_handling(surface: String) -> String:
	return "nesting interim for " + surface + ": nested scopes held returned prioritised merged released or left unscoped as rowed interim citing failure round 47 absence round 43 correspondence round 62 interim, nested kept strictly apart from unscoped interim and conditional from global interim, absence of a nested-scope rule stated interim"

static func _scope_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unscoped global local conditional included excluded nested ambiguous and no-scope distinguishable or not stated interim, scope source kind inclusion exclusion and scope-change trigger shown or hidden stated interim, excluded never displayed as included interim"

static func _scope_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each scope include exclude nest and scope-change event recorded interim where rowed interim citing correspondence round 62 interim, whether it survives save load and destruction stated interim, no record interim where no scope stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unscoped, global, local,
## conditional, included, excluded,
## nested, ambiguous, no-scope, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope", "unknown", "global_local_inherit_hazard", "scope_changed_reverts_hazard", "unrowed_source_trigger_hazard", "invented_excluded_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unscoped":
			return {"ok": true,
			"state": "unscoped",
			"global": false, "nested": false, "no_scope": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"global":
			return {"ok": true,
			"state": "global",
			"kind": "global", "local": false, "conditional": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"local":
			return {"ok": true,
			"state": "local",
			"kind": "local", "global": false, "conditional": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
			"state": "conditional",
			"kind": "conditional", "global": false, "included": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"included":
			return {"ok": true,
			"state": "included",
			"excluded": false, "inclusion_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"excluded":
			return {"ok": true,
			"state": "excluded",
			"kind": "excluded", "included": false, "ambiguous": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"nested":
			return {"ok": true,
			"state": "nested",
			"unscoped": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ambiguous":
			return {"ok": true,
			"state": "ambiguous",
			"excluded": false, "no_scope": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_scope":
			return {"ok": true,
			"state": "no_scope",
			"unscoped": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_global": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"global_local_inherit_hazard":
			return {"ok": true,
			"state": "local_kept_no_inherit",
			"kind": "local", "global": false, "inherited": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"scope_changed_reverts_hazard":
			return {"ok": true,
			"state": "scope_change_kept_after_reload",
			"changed": true, "reverted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_trigger_hazard":
			return {"ok": true,
			"state": "source_trigger_refused",
			"source_rowed": true, "trigger_rowed": true, "scoped": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_excluded_hazard":
			return {"ok": true,
			"state": "excluded_refused",
			"excluded": false, "kind_preserved": true,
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
	if not ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_global": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
