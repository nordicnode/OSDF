class_name DeadFigureIdentity
extends RefCounted
## Prompt 12.58 — Ghost, corpse,
## memorial and undead identity of
## one figure coexisting and
## succeeding each other. SOLE
## OWNER of the identity/continuity
## layer Prompt 12.27 leaves
## unruled; host 12.27 cited,
## restated none of it. Template
## 70.29 cited, never redefined;
## ghost creation/remedy 12.49 and
## estate 12.53 cited neighbours,
## never re-ruled. Registers
## 140.17/444.14 cited by label
## only.
## Genuine evidence first:
## announcements.txt:148
## [GHOST_ATTACK:A_D:D_D:UCR_A],
## :293
## [BUILDING_TOPPLED_BY_GHOST:A_D:
## D_D], :159
## [UNDEAD_ATTACK:A_D:D_D:BOX:P:R]
## are the whole evidenced ghost/
## undead surface; interface.txt
## slab binds :831/:923/:1716,
## coffin binds :859/:1822/:1824/
## :1828, :2349 DESIGNATE_ENGRAVE.
## No resurrection, reincarnation
## or returned-living successor in
## 0.47.05 raws/init;
## interaction_standard.txt has no
## animate/raise effect;
## entity_default SUCCESSION
## BY_HEIR/BY_POSITION is entity-
## position succession only, no
## possession inheritance evidenced.
## Identity, heir, successor and
## stale-reference behaviour
## unevidenced.
## PARTIAL VERIFY-37.19-identity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-37.19-identity"
const GENUINE := {
	"ghost_attack_token": true,
	"building_toppled_by_ghost_token": true,
	"undead_attack_token": true,
	"slab_binds": true,
	"coffin_binds": true,
	"engrave_bind": true,
	"resurrection_evidenced": false,
	"reincarnation_evidenced": false,
	"returned_living_evidenced": false,
	"raised_undead_identity_evidenced": false,
	"possession_inheritance_evidenced": false,
	"memorial_function_evidenced": false,
	"identity_heir_rule_evidenced": false,
	"stale_reference_evidenced": false,
}
const SUCCESSORS := ["corpse",
	"severed_parts", "ghost",
	"memorial_slab", "raised_undead",
	"returned_living"]
const REFERENCES := ["burial_job",
	"slab_engraving",
	"haunting_grievance",
	"kill_credit", "relationship",
	"inheritance"]
const ABSENT_SUCCESSORS := ["returned_living"]
const ABSENT_REFERENCES := ["inheritance"]
const BEARER := {
	"burial_job": "corpse",
	"slab_engraving": "memorial_slab",
	"haunting_grievance": "ghost",
	"kill_credit": "tombstone",
	"relationship": "tombstone",
	"inheritance": "absent",
}
const HEIR := {
	"burial_job": "interim heir corpse sole bearer of burial job interim; severed parts never bear it, ghost slab and undead never inherit it by resembling the figure interim; laying ghost to rest leaves burial reference following corpse unchanged interim",
	"slab_engraving": "interim heir memorial_slab sole bearer of slab engraving interim; second slab shares memorial subject with first-slab precedence, engraving re-points to first slab interim, never two exclusive bearers interim; corpse and ghost never bear engraving interim",
	"haunting_grievance": "interim heir ghost sole bearer of haunting grievance interim; second ghost refused, grievance never duplicated interim, creation and remedy 12.49 cited never re-ruled interim; laying to rest tombstones grievance interim",
	"kill_credit": "interim heir tombstone: kill credit follows no successor, historical record only interim; corpse ghost slab and undead never re-bear or duplicate credit interim; second raising refused interim",
	"relationship": "interim heir tombstone: relationship references tombstone in former-kin form interim; no successor becomes spouse or kin interim, estate 12.53 cited never re-ruled interim; namesake living dwarf never inherits interim",
	"inheritance": "absent interim: inheritance not an evidenced reference class, absence printed, no heir inherited; evidenced succession entity-position only interim",
}
const REPEAT := "interim repeat-event rule: second ghost refused, one ghost per figure, grievance never duplicated interim; second raising of same corpse refused, credit and grievance never fork interim; second severed part and second slab are negative controls bearing no exclusive reference interim; repeat never replaces a live bearer silently interim"
const LAID_TO_REST := "interim laid-to-rest fate: haunting grievance tombstones interim; burial job keeps following corpse and slab engraving keeps following slab interim; no burial or slab reference stranded without a row interim; corpse and slab references unchanged by ghost exit interim"
const ID_RULE := "interim identity key stable figure identifier plus successor kind and epoch interim; ID never reused interim; epoch increments on each successor transition interim; name position or index alone never rebinds interim; stale reference presents successor kind with figure name, tombstoned references present former form interim; no surface counts one figure twice in a per-figure total interim"
const FEEDBACK := "interim feedback surface: corpse ghost slab and undead present as distinct successors of one figure interim; each reference surface names its sole bearer interim; tombstoned credit and relationship present as historical record interim; absent returned-living and inheritance surfaces printed absent interim; zoom target is the bearer successor, never a namesake interim"
const HAZARDS := {
	"two_successors_one_exclusive_reference": "repaired interim: exactly one bearer per exclusive reference at any moment, others re-point or tombstone; faithful candidate ghost plus zombie plus memorial double-count VERIFY-flagged",
	"second_ghost_duplicates_grievance": "repaired interim: second ghost and second raising refused, grievance and credit never duplicated; faithful candidate duplicate grievance VERIFY-flagged",
	"laid_to_rest_strands_references": "repaired interim: laying to rest tombstones grievance only, burial and slab references keep their bearers; faithful candidate stranded burial or slab reference VERIFY-flagged",
}

static func row(successor: String,
		reference: String) -> Dictionary:
	if not SUCCESSORS.has(successor) \
			or not REFERENCES.has(reference):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT_SUCCESSORS.has(successor) \
		or ABSENT_REFERENCES.has(reference)
	var bearer: String = BEARER[reference]
	var heir: String = HEIR[reference]
	var fate := "re-point interim: reference held by " \
		+ bearer + ", this successor does not bear it interim"
	if successor == bearer:
		fate = "follow interim: this successor sole bearer interim"
	elif bearer == "tombstone":
		fate = "tombstone interim: historical record only, no successor bears it interim"
	if absent:
		heir = "impossible interim: absent successor or reference class, absence printed, row not omitted, no identity inherited"
		fate = "impossible interim, class absent"
	return {"ok": true,
		"key": successor + "_" + reference,
		"successor": successor,
		"reference": reference,
		"impossible": absent,
		"entity_class": successor,
		"identity_key_form": ID_RULE,
		"transition": "interim transition death to corpse, ghost, slab, raised undead coexistence ruled per row interim; returned living absent interim; host 12.27 cited interim",
		"heir_successor_rule": heir,
		"reference_class": reference,
		"fate": fate,
		"bearer": bearer,
		"id_reuse_epoch_rule": ID_RULE,
		"stale_reference_presentation": FEEDBACK,
		"repeat_event_rule": REPEAT,
		"laid_to_rest_fate": LAID_TO_REST,
		"template": "70.29 cited, never redefined interim; host 12.27 cited, restated none of it; 12.49/12.53 cited neighbours; registers 140.17/444.14 by label",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	var impossible := 0
	for s in SUCCESSORS:
		for r in REFERENCES:
			if ABSENT_SUCCESSORS.has(s) \
					or ABSENT_REFERENCES.has(r):
				impossible += 1
	return {"rows": SUCCESSORS.size() \
			* REFERENCES.size(),
		"impossible": impossible,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(successor: String,
		reference: String) -> Dictionary:
	var r := row(successor, reference)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"bearer": r["bearer"],
		"is_bearer": successor == r["bearer"] \
			and not r["impossible"],
		"exclusive_single_bearer": true,
		"double_counted": false,
		"second_ghost_duplicates": false,
		"second_raising_duplicates": false,
		"laid_to_rest_strands": false,
		"id_reused": false,
		"namesake_inherits": false,
		"label": LABEL, "verify": VERIFY}

static func sequence() -> Array:
	# Afterlife continuity stages interim:
	# killed, unburied to ghost, corpse
	# raised, slab engraved, laid to rest,
	# returned living absent.
	return [
		{"stage": "killed", "burial_job": "corpse",
			"kill_credit": "tombstone",
			"relationship": "tombstone"},
		{"stage": "ghost", "burial_job": "corpse",
			"haunting_grievance": "ghost",
			"kill_credit": "tombstone"},
		{"stage": "raised", "burial_job": "corpse",
			"haunting_grievance": "ghost",
			"kill_credit": "tombstone"},
		{"stage": "slab", "burial_job": "corpse",
			"slab_engraving": "memorial_slab",
			"haunting_grievance": "ghost"},
		{"stage": "laid_to_rest",
			"burial_job": "corpse",
			"slab_engraving": "memorial_slab",
			"haunting_grievance": "tombstone"},
		{"stage": "returned_living",
			"impossible": true},
	]

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
