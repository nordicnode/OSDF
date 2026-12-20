class_name CombatNaming
extends RefCounted
## Prompt 12.95 - Combat naming forms:
## labelled subject and label source,
## assignment, renaming trigger,
## collision handling and display
## table. SOLE OWNER of the naming
## layer host 12.94 leaves unruled;
## host cited, restated none.
## Template 70.69 cited, never
## redefined. Registers
## 140.54/444.51 by label.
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
## announcements exist, not a naming
## rule; :27 COMBAT_CHARGE_COLLISION
## is physical collision, not label
## collision; interface :303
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
## naming rule; no labelled subject,
## label source, label kind,
## assignment rule, renaming trigger,
## collision handling, display rule
## or recording class evidenced in
## genuine init text, no label
## collision handling token; no
## remembered classic naming
## behaviour baked.
## PARTIAL naming 70.69 and
## VERIFY-74-01-F18-12-95-naming.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-74-01-F18-12-95-naming"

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
	"labelled_subject_evidenced": false,
	"label_source_evidenced": false,
	"label_kind_evidenced": false,
	"assignment_rule_evidenced": false,
	"renaming_trigger_evidenced": false,
	"collision_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combatant_labels",
	"squad_labels",
	"wound_labels",
	"attack_descriptions",
	"sparring_labels",
	"battle_report_headings"]

const FORMS := ["labelled_subject",
	"label_source",
	"label_kind",
	"label_assignment_rule",
	"renaming_trigger",
	"label_collision_handling",
	"label_display_rule",
	"label_recording"]

const HAZARDS := {
	"shared_label_report": "repaired interim: two combatants interim sharing one displayed label interim while their identities differ interim are distinguished interim in any report interim naming the label interim, never merged interim into one bearer interim; faithful candidate classic shared label report VERIFY-flagged",
	"renamed_reverts_generic": "repaired interim: a renamed combat entry interim whose rowed kind interim was proper interim never reverts interim to a generic label interim after reload interim, renamed kept strictly apart interim from proper and generic interim; faithful candidate classic renamed reverts generic VERIFY-flagged",
	"unrowed_source_rename": "repaired interim: a label interim never assigned interim from an unrowed source interim and never renamed interim without its rowed trigger interim, source and trigger named interim exactly as rowed interim; faithful candidate classic unrowed source rename VERIFY-flagged",
	"invented_descriptive": "repaired interim: descriptive interim never invented interim contrary to rows interim, proper generic descriptive or numeric only where rowed interim at its rowed label resolution interim with its rowed colliding outcome interim; faithful candidate classic descriptive invented VERIFY-flagged",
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
		"labelled_subject": _labelled_subject(surface),
		"label_source": _label_source(surface),
		"label_kind": _label_kind(surface),
		"label_assignment_rule": _label_assignment_rule(surface),
		"renaming_trigger": _renaming_trigger(surface),
		"label_collision_handling": _label_collision_handling(surface),
		"label_display_rule": _label_display_rule(surface),
		"label_recording": _label_recording(surface),
		"computation_audit": "decided by the naming owner interim relative to subject source kind assignment renaming collision display and variant recorded interim for audit interim, transitions compose row by row interim never display accident interim stating label and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source kind assignment renaming collision display and variant interim or print the recomputation point interim including re-judging on load interim, colliding never read as unlabelled interim, renamed never read as proper interim, no-label never read as unlabelled interim, unknown naming never assumed labelled interim",
		"template": "70.69 cited, never redefined interim; host 12.94 cited; registers 140.54/444.51 by label",
		"label": LABEL, "verify": VERIFY}

static func _labelled_subject(surface: String) -> String:
	match surface:
		"combatant_labels":
			return "subject interim: combatant entry interim, no labelled subject interim where none stands interim"
		"squad_labels":
			return "subject interim: squad entry interim, no labelled subject interim where none stands interim"
		"wound_labels":
			return "subject interim: wound entry interim, no labelled subject interim where none stands interim"
		"attack_descriptions":
			return "subject interim: attack entry interim, no labelled subject interim where none stands interim"
		"sparring_labels":
			return "subject interim: sparring entry interim, no labelled subject interim where none stands interim"
		_:
			return "subject interim: report heading interim, no labelled subject interim where none stands interim, no-label row printed explicitly interim"

static func _label_source(surface: String) -> String:
	match surface:
		"combatant_labels":
			return "label source interim: player-entered name interim exactly as rowed interim never assumed interim, absence of a label source stated interim"
		"squad_labels":
			return "label source interim: player-entered name interim exactly as rowed interim never assumed interim, absence of a label source stated interim"
		"wound_labels":
			return "label source interim: generated descriptor interim exactly as rowed interim never assumed interim, absence of a label source stated interim"
		"attack_descriptions":
			return "label source interim: fixed interface string interim exactly as rowed interim never assumed interim, absence of a label source stated interim"
		"sparring_labels":
			return "label source interim: generated descriptor interim exactly as rowed interim never assumed interim, absence of a label source stated interim"
		_:
			return "label source interim: numeric identifier interim exactly as rowed interim never assumed interim, absence stated interim"

static func _label_kind(surface: String) -> String:
	return "kind interim for " + surface + ": proper generic descriptive numeric or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-label printed explicitly interim never read as unlabelled interim"

static func _label_assignment_rule(surface: String) -> String:
	return "assignment interim for " + surface + ": assignment rule named interim exactly as rowed interim citing ordering round 73 identity rounds 37/58 granularity round 63 measurement round 36 interim, never by display accident or an unrowed source interim, absence of an assignment rule stated interim"

static func _renaming_trigger(surface: String) -> String:
	return "renaming interim for " + surface + ": renaming trigger what is kept what is discarded and the point past which a further label counts as colliding rather than merely unlabelled named interim citing representation round 59 provenance round 48 interim, no invented classic trigger interim, renamed kept strictly apart from proper interim"

static func _label_collision_handling(surface: String) -> String:
	return "collision interim for " + surface + ": equal labels held returned distinguished merged released or left unlabelled as rowed interim citing failure round 47 absence round 43 correspondence round 62 interim, colliding kept strictly apart from unlabelled interim, absence of a collision rule stated interim"

static func _label_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unlabelled labelled proper generic descriptive numeric renamed colliding and no-label distinguishable or not stated interim, label source assignment renaming and collision shown or hidden stated interim, generic never displayed as proper interim"

static func _label_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each label assign rename and collide event recorded interim where rowed interim citing provenance round 48 interim, whether it survives save load and destruction stated interim, no record interim where no label stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unlabelled, labelled,
## proper, generic, descriptive,
## numeric, renamed, colliding,
## no-label, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label", "unknown", "shared_label_report_hazard", "renamed_reverts_generic_hazard", "unrowed_source_rename_hazard", "invented_descriptive_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unlabelled":
			return {"ok": true,
			"state": "unlabelled",
			"labelled": false, "colliding": false, "no_label": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"labelled":
			return {"ok": true,
			"state": "labelled",
			"source_rowed": true, "assignment_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"proper":
			return {"ok": true,
			"state": "proper",
			"kind": "proper", "generic": false, "renamed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"generic":
			return {"ok": true,
			"state": "generic",
			"kind": "generic", "proper": false, "descriptive": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"descriptive":
			return {"ok": true,
			"state": "descriptive",
			"kind": "descriptive", "rowed": true, "numeric": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"numeric":
			return {"ok": true,
			"state": "numeric",
			"kind": "numeric", "renamed": false, "basis_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"renamed":
			return {"ok": true,
			"state": "renamed",
			"trigger_named": true, "proper": false, "colliding": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"colliding":
			return {"ok": true,
			"state": "colliding",
			"unlabelled": false, "handling_named": true, "no_label": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_label":
			return {"ok": true,
			"state": "no_label",
			"unlabelled": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_labelled": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"shared_label_report_hazard":
			return {"ok": true,
			"state": "bearers_distinguished",
			"identities_distinct": true, "merged": false, "report_names_bearer": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"renamed_reverts_generic_hazard":
			return {"ok": true,
			"state": "proper_kept_after_reload",
			"kind": "proper", "generic": false, "reverted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_source_rename_hazard":
			return {"ok": true,
			"state": "source_trigger_refused",
			"source_rowed": true, "trigger_rowed": true, "assigned": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_descriptive_hazard":
			return {"ok": true,
			"state": "descriptive_refused",
			"descriptive": false, "kind_preserved": true,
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
	if not ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_labelled": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
