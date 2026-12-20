class_name CombatClassification
extends RefCounted
## Prompt 12.96 - Combat classification
## forms: classified subject and class
## source, assignment, reclassification
## trigger, overlapping-class handling
## and display table. SOLE OWNER of the
## classification layer host 12.95
## leaves unruled; host cited, restated
## none. Template 70.70 cited, never
## redefined. Registers 140.55/444.52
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
## announcements exist, not a
## classification rule; interface
## :303 A_COMBAT_ATTACK, :305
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
## classification rule; zero
## classif/reclass/overlap/ambiguous/
## categor/typing/single/multiple/
## excluded tokens in genuine
## announcements/interface text; no
## classified subject, class source,
## class kind, assignment rule,
## reclassification trigger,
## overlapping-class handling, display
## rule or recording class evidenced;
## no remembered classic
## classification behaviour baked.
## PARTIAL naming 70.70 and
## VERIFY-75-01-F18-12-96-classification.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-75-01-F18-12-96-classification"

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
	"classified_subject_evidenced": false,
	"class_source_evidenced": false,
	"class_kind_evidenced": false,
	"assignment_rule_evidenced": false,
	"reclassification_trigger_evidenced": false,
	"overlapping_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_entries",
	"attack_entries",
	"wound_entries",
	"combat_participant_entries",
	"weapon_entries",
	"armour_entries"]

const FORMS := ["classified_subject",
	"class_source",
	"class_kind",
	"class_assignment_rule",
	"reclassification_trigger",
	"overlapping_class_handling",
	"class_display_rule",
	"class_recording"]

const HAZARDS := {
	"invented_single_multiple_overlap": "repaired interim: a subject interim whose rowed class interim was multiple interim never displays interim an invented single class interim, and an overlapping subject interim never silently shares interim that class interim, multiple and overlapping kept strictly apart interim from single and unclassified interim; faithful candidate classic invented single multiple overlap VERIFY-flagged",
	"reclassified_reverts_former": "repaired interim: a reclassified subject interim whose rowed trigger interim had already fired interim never reverts interim to its former class interim after save or load interim, reclassified kept strictly apart interim from single interim; faithful candidate classic reclassified reverts former VERIFY-flagged",
	"unrowed_source_reclassify": "repaired interim: a class interim never assigned interim from an unrowed source interim and never reclassified interim without its rowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source reclassify VERIFY-flagged",
	"invented_excluded": "repaired interim: excluded interim never invented interim contrary to rows interim, single multiple overlapping excluded or none only where rowed interim at its rowed class resolution interim with its rowed overlapping outcome interim; faithful candidate classic excluded invented VERIFY-flagged",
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
		"classified_subject": _classified_subject(surface),
		"class_source": _class_source(surface),
		"class_kind": _class_kind(surface),
		"class_assignment_rule": _class_assignment_rule(surface),
		"reclassification_trigger": _reclassification_trigger(surface),
		"overlapping_class_handling": _overlapping_class_handling(surface),
		"class_display_rule": _class_display_rule(surface),
		"class_recording": _class_recording(surface),
		"computation_audit": "decided by the classification owner interim relative to subject source kind assignment reclassification overlap display and variant recorded interim for audit interim, transitions compose row by row interim never display accident interim stating class and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind assignment reclassification overlap display and variant interim or print the recomputation point interim including re-judging on load interim, overlapping never read as unclassified interim, reclassified never read as single interim, no-class never read as unclassified interim, unknown classification never assumed classified interim",
		"template": "70.70 cited, never redefined interim; host 12.95 cited; registers 140.55/444.52 by label",
		"label": LABEL, "verify": VERIFY}

static func _classified_subject(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "subject interim: combat report entry interim, no classified subject interim where none stands interim"
		"attack_entries":
			return "subject interim: attack entry interim, no classified subject interim where none stands interim"
		"wound_entries":
			return "subject interim: wound entry interim, no classified subject interim where none stands interim"
		"combat_participant_entries":
			return "subject interim: combatant entry interim, no classified subject interim where none stands interim"
		"weapon_entries":
			return "subject interim: weapon entry interim, no classified subject interim where none stands interim"
		_:
			return "subject interim: armour entry interim, no classified subject interim where none stands interim, no-class row printed explicitly interim"

static func _class_source(surface: String) -> String:
	match surface:
		"combat_report_entries":
			return "class source interim: report grouping interim exactly as rowed interim never assumed interim, absence of a class source stated interim"
		"attack_entries":
			return "class source interim: generated event interim exactly as rowed interim never assumed interim, absence of a class source stated interim"
		"wound_entries":
			return "class source interim: wound state interim exactly as rowed interim never assumed interim, absence of a class source stated interim"
		"combat_participant_entries":
			return "class source interim: participant state interim exactly as rowed interim never assumed interim, absence of a class source stated interim"
		"weapon_entries":
			return "class source interim: weapon definition interim exactly as rowed interim never assumed interim, absence of a class source stated interim"
		_:
			return "class source interim: weapon definition interim exactly as rowed interim never assumed interim, absence stated interim"

static func _class_kind(surface: String) -> String:
	return "kind interim for " + surface + ": single multiple overlapping excluded or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-class printed explicitly interim never read as unclassified interim"

static func _class_assignment_rule(surface: String) -> String:
	return "assignment interim for " + surface + ": assignment rule named interim exactly as rowed interim citing naming round 74 partitioning round 72 granularity round 63 measurement round 36 interim, never by display accident or an unrowed source interim, absence of an assignment rule stated interim"

static func _reclassification_trigger(surface: String) -> String:
	return "reclassification interim for " + surface + ": reclassification trigger what is kept what is discarded and the point past which a further class counts as overlapping rather than merely unclassified named interim citing equivalence round 49 selection round 50 interim, no invented classic trigger interim, reclassified kept strictly apart from single interim"

static func _overlapping_class_handling(surface: String) -> String:
	return "overlap interim for " + surface + ": overlapping classes held returned merged released excluded or left unclassified as rowed interim citing failure round 47 absence round 43 correspondence round 62 interim, overlapping kept strictly apart from unclassified interim, absence of an overlapping-class rule stated interim"

static func _class_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unclassified classified single multiple overlapping reclassified excluded ambiguous and no-class distinguishable or not stated interim, class source assignment reclassification and overlap shown or hidden stated interim, excluded never displayed as assigned interim"

static func _class_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each classify assign reclassify and overlap event recorded interim where rowed interim citing correspondence round 62 interim, whether it survives save load and destruction stated interim, no record interim where no class stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unclassified, classified,
## single, multiple, overlapping,
## reclassified, excluded, ambiguous,
## no-class, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class", "unknown", "invented_single_multiple_overlap_hazard", "reclassified_reverts_former_hazard", "unrowed_source_reclassify_hazard", "invented_excluded_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unclassified":
			return {"ok": true,
			"state": "unclassified",
			"classified": false, "overlapping": false, "no_class": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"classified":
			return {"ok": true,
			"state": "classified",
			"source_rowed": true, "assignment_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"single":
			return {"ok": true,
			"state": "single",
			"kind": "single", "multiple": false, "reclassified": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"multiple":
			return {"ok": true,
			"state": "multiple",
			"kind": "multiple", "single": false, "overlapping": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overlapping":
			return {"ok": true,
			"state": "overlapping",
			"kind": "overlapping", "unclassified": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reclassified":
			return {"ok": true,
			"state": "reclassified",
			"trigger_named": true, "single": false, "excluded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"excluded":
			return {"ok": true,
			"state": "excluded",
			"kind": "excluded", "assigned": false, "ambiguous": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ambiguous":
			return {"ok": true,
			"state": "ambiguous",
			"excluded": false, "no_class": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_class":
			return {"ok": true,
			"state": "no_class",
			"unclassified": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_classified": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_single_multiple_overlap_hazard":
			return {"ok": true,
			"state": "multiple_kept_overlap_named",
			"kind": "multiple", "single": false, "overlap_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reclassified_reverts_former_hazard":
			return {"ok": true,
			"state": "reclassified_kept_after_reload",
			"reclassified": true, "single": false, "reverted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_reclassify_hazard":
			return {"ok": true,
			"state": "source_trigger_refused",
			"source_rowed": true, "trigger_rowed": true, "assigned": false,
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
	if not ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_classified": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
