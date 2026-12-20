class_name MoodDemandExactness
extends RefCounted
## Prompt 12.41 — Mood demand material exactness: what
## satisfies a demand, and delivered-material fate. SOLE
## OWNER of demand-class exactness, eligible material
## states, substitution verdicts and delivered-material
## fate. 12.26 keeps demand surface, failure clock and
## outcomes; 12.36 keeps conveyance; 12.43 will keep
## cancellation-time substitution; post-70 mood engine
## cited by label only. All cited, never restated.
## Genuine evidence first: announcements.txt:98
## [STRANGE_MOOD:A_D:D_D:P:R], :99 [MADE_ARTIFACT:
## A_D:D_D:BOX:P:R], :100 [NAMED_ARTIFACT:A_D:D_D:BOX:P:R],
## :104 [MOOD_BUILDING_CLAIMED:A_D:D_D:P:R], :105
## [ARTIFACT_BEGUN:A_D:D_D:P:R] pin labels/flags only;
## creature_standard.txt:16 [STRANGE_MOODS] is the only
## mood raw tag. No demand list, exactness level,
## eligible state, substitution verdict or delivered
## fate is evidenced in genuine 0.47.05 files; no
## remembered classic demand list is baked as fact.
## PARTIAL under VERIFY-30.1-mood-material-exactness.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-30.1-mood-material-exactness"
const CLASSES := ["metal", "wood", "stone", "gem",
	"cloth", "leather", "bone_shell", "glass"]
const STATES := ["plain", "forbidden", "owned",
	"worn_or_wielded", "containerised", "decorated",
	"already_worked", "artifact"]
const OUTCOMES := ["success", "failure", "dwarf_death",
	"workshop_destruction", "partial_then_failure"]
const GENUINE := {
	"strange_mood_token": true, "strange_mood_pause": true,
	"strange_mood_box": false,
	"made_artifact_box": true, "named_artifact_box": true,
	"mood_building_claimed_token": true,
	"artifact_begun_token": true,
	"strange_moods_raw_tag": true,
	"demand_list_evidenced": false,
	"exactness_evidenced": false,
	"eligible_states_evidenced": false,
	"substitution_evidenced": false,
	"delivered_fate_evidenced": false,
	"decorated_counts_as_base_evidenced": false,
}
# Interim exactness per class: a demand is category-level
# unless it names an exact definition, in which case that
# dimension is exact and a category substitute never
# satisfies it. Faithful candidate printed in every row:
# classic may quietly accept a category substitute for a
# specific demand; that hazard is ruled, never assumed.
const EXACTNESS := {
	"metal": "category interim; exact metal definition only when demand names it interim",
	"wood": "category interim; exact species only when demand names it interim",
	"stone": "category interim; exact stone definition only when demand names it interim",
	"gem": "category interim; exact gem definition/cut only when demand names it interim",
	"cloth": "category interim; exact fibre only when demand names it interim",
	"leather": "category interim; exact species only when demand names it interim",
	"bone_shell": "category interim; exact source only when demand names it interim",
	"glass": "category interim; exact glass kind only when demand names it interim",
}
# Interim eligibility per material state, uniform across
# classes. Protected states are never consumed; a
# decorated item counts as base material and is consumed
# whole, decoration destroyed, provenance printed.
const ELIGIBLE := {
	"plain": "eligible interim",
	"forbidden": "ineligible interim, protected player state",
	"owned": "ineligible interim, protected personal property",
	"worn_or_wielded": "ineligible interim, never stripped for a mood",
	"containerised": "eligible interim once hauled out of container",
	"decorated": "eligible interim, consumed whole, decoration destroyed, provenance printed",
	"already_worked": "ineligible interim, not base material",
	"artifact": "ineligible interim, never consumed",
}
# Interim delivered-material fate per outcome. Partial
# delivery is first-class; no outcome strands material in
# a reservation nobody can clear. Faithful candidate:
# classic may strand delivered material in the workshop
# on failure; ruled here, never silently preserved.
const FATE := {
	"success": "consumed into the artifact interim; provenance carried forward printed",
	"failure": "dropped in place in workshop, unclaimed and unforbidden interim; haulable by ordinary jobs",
	"dwarf_death": "dropped in place in workshop, unclaimed interim; no reservation survives the dwarf",
	"workshop_destruction": "dropped in place at the site, unclaimed interim; cleanup by ordinary hauling",
	"partial_then_failure": "delivered part dropped in place unclaimed interim; undelivered part never reserved",
}

static func row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown demand class"}
	return {"ok": true, "class": cls,
		"input": cls + " material in a stated state interim",
		"consumer": "strange-mood gathering, 12.26 cited",
		"exactness": EXACTNESS[cls] + "; faithful candidate category substitute quietly satisfies a specific demand, VERIFY-flagged",
		"retained": "material identity and provenance of consumed items printed interim; decoration destroyed where decorated row applies",
		"waste": "no byproduct interim; unconsumed delivered material fate rows in fate()",
		"provenance": "consumed material provenance carried into artifact record interim, never laundered",
		"demand_text": "precision never exceeds exactness row plus 12.36 conveyance interim; past that labelled player-omniscient ruling only",
		"label": LABEL, "verify": VERIFY}

# One offered item against one demand. exact_named: the
# demand names an exact definition; exact_match: offered
# item is that definition; category_match: same class.
static func offer(cls: String, state: String,
		exact_named: bool, exact_match: bool,
		category_match: bool) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown demand class"}
	if state not in STATES:
		return {"ok": false, "reason": "unknown material state"}
	var verdict := "satisfies"
	if state in ["forbidden", "owned", "worn_or_wielded",
			"already_worked", "artifact"]:
		verdict = "refused_protected_state"
	elif exact_named and not exact_match:
		verdict = "refused_category_substitute_for_exact_demand"
	elif not category_match and not exact_match:
		verdict = "refused_wrong_category"
	return {"ok": true, "class": cls, "state": state,
		"verdict": verdict,
		"input": cls + " item, state " + state + " interim",
		"consumer": "strange-mood gathering, 12.26 cited; cancellation-time substitution 12.43 cited",
		"exactness": EXACTNESS[cls],
		"eligibility": ELIGIBLE[state],
		"retained": "identity/provenance printed if consumed interim",
		"waste": "refused item untouched interim; no silent consumption",
		"provenance": "never laundered through substitution interim",
		"label": LABEL, "verify": VERIFY}

static func fate(outcome: String) -> Dictionary:
	if outcome not in OUTCOMES:
		return {"ok": false, "reason": "unknown outcome"}
	return {"ok": true, "outcome": outcome,
		"verdict": FATE[outcome],
		"input": "delivered material, full or partial interim",
		"consumer": "mood outcome, 12.26 cited",
		"exactness": "fate uniform across demand classes interim",
		"retained": "item identity, decoration and ownership retained unless consumed interim",
		"waste": "no stranded reservation interim; faithful candidate stranded in workshop, VERIFY-flagged",
		"provenance": "printed per item interim",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		var r := row(c)
		rows.append({"ok": true, "class": "row:" + c,
			"verdict": r["exactness"], "label": LABEL,
			"verify": VERIFY})
	for s in STATES:
		var o := offer("metal", s, false, false, true)
		rows.append({"ok": true, "class": "state:" + s,
			"verdict": o["verdict"], "label": LABEL,
			"verify": VERIFY})
	for k in OUTCOMES:
		var f := fate(k)
		rows.append({"ok": true, "class": "fate:" + k,
			"verdict": f["verdict"], "label": LABEL,
			"verify": VERIFY})
	return rows
