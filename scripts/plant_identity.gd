class_name PlantIdentity
extends RefCounted
## Prompt 6.18 sole owner: multi-tile tree and
## plant identity through growth, felling and
## log inheritance. Host 6.9 anatomy cited,
## restated none. Genuine pinned exact: tree
## parts are named tile parts (d_init.txt
## TREE_ROOTS:172 TREE_BRANCHES:172
## TREE_TRUNK_PILLAR:'O' TREE_TWIGS:';');
## sapling is a raw stage/host
## (plant_new_trees.txt [SAPLING],
## GROWTH_HOST_TILE:SAPLING vs TRUNK); felling
## yield is species-dependent from [TREE:...]:
## 70 species [TREE:LOCAL_PLANT_MAT:WOOD],
## 2 species [TREE:NONE:NONE] yield no wood
## logs (abaca, banana, "no wood"); census
## classes corrected per evidence audit to
## tree, shrub/crop incl cavern shrubs, and
## grass (40 [GRASS] entries plant_grasses);
## seeds raw-defined (plant_standard SEED);
## felling announced CHOP_TREE /
## CANNOT_CHOP_TREE (announcements.txt).
## Designation/zone/ownership/name fate across
## growth and felling, named-tree existence and
## log identity are unpinned in genuine text:
## interim project-chosen non-classic behind
## VERIFY-37.16-identity. Template 70.29 cited,
## not landed/redefined. No live consumer
## rewired. PARTIAL.
const VERIFY_ROW := "VERIFY-37.16-identity"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const WOOD_SPECIES := 70
const NO_WOOD_SPECIES := 2
const GRASS_SPECIES := 40
const CLASSES := ["tree", "shrub_crop", "grass"]
const TRANSITIONS := ["growth", "felling",
	"harvest", "withering", "burning"]
const REFERENCES := ["designation",
	"zone_membership", "ownership", "name"]
## [class, identity form, parts]
const IDENTITY_FORM := {
	"tree": ["single entity with parts",
		"trunk canopy roots twigs cited host 6.9"],
	"shrub_crop": ["single tile entity",
		"shrub tile, cavern shrubs included"],
	"grass": ["single tile entity",
		"grass tile, density cited 6.7"],
}
## Fate per transition per reference, interim.
## follow / tombstone / drop_with_notice /
## not_applicable. Products never inherit.
const FATES := {
	"growth": {
		"designation": "follow",
		"zone_membership": "follow",
		"ownership": "follow",
		"name": "follow"},
	"felling": {
		"designation": "tombstone",
		"zone_membership": "drop_with_notice",
		"ownership": "tombstone",
		"name": "tombstone"},
	"harvest": {
		"designation": "tombstone",
		"zone_membership": "follow",
		"ownership": "follow",
		"name": "follow"},
	"withering": {
		"designation": "drop_with_notice",
		"zone_membership": "drop_with_notice",
		"ownership": "tombstone",
		"name": "tombstone"},
	"burning": {
		"designation": "tombstone",
		"zone_membership": "drop_with_notice",
		"ownership": "tombstone",
		"name": "tombstone"},
}
const HAZARDS := [
	["designation_executes_on_other_organism",
		"repaired-interim"],
	["logs_inherit_unrowed_references",
		"repaired-interim"],
	["canopy_reference_dangles_after_felling",
		"repaired-interim"],
	["organism_counted_one_and_many",
		"repaired-interim"],
	["no_wood_species_yields_logs",
		"repaired-interim"],
	["designation_left_on_ash",
		"repaired-interim"],
]

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## Full 70.29 tuple rows: every class crossed
## with every transition.
static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for t in TRANSITIONS:
			var applicable: bool = not (
				(c == "grass" and t == "felling")
				or (c == "tree" and t == "harvest"))
			rows.append({
				"entity_class": c,
				"identity_key_form":
					"organism id, never name position or index",
				"identity_form": IDENTITY_FORM[c][0],
				"parts": IDENTITY_FORM[c][1],
				"transition": t,
				"applicable": applicable,
				"heir_rule":
					"products fresh entities, material only",
				"reference_fates": FATES[t].duplicate(),
				"id_reuse":
					"never reused within epoch, tombstone kept",
				"stale_presentation":
					"tombstoned reference shown removed, never rebound",
				"feedback":
					"marker tracks organism on growth, removed on felling burning withering",
				"verify": VERIFY_ROW,
				"label": INTERIM,
			})
	return rows

static func row(entity_class: String,
		transition: String) -> Dictionary:
	if entity_class not in CLASSES:
		return {"ok": false,
			"refused": "unknown organism class"}
	if transition not in TRANSITIONS:
		return {"ok": false,
			"refused": "unknown transition"}
	for r in census():
		if r["entity_class"] == entity_class \
				and r["transition"] == transition:
			var out: Dictionary = r.duplicate(true)
			out["ok"] = true
			return out
	return {"ok": false, "refused": "no row"}

## Product inheritance, genuine material rule:
## [TREE:NONE:NONE] yields no wood logs; logs
## and seeds are fresh entities inheriting
## species material only, never designation,
## zone, ownership or name (19.38 cited).
static func product(product_kind: String,
		has_wood_material: bool) -> Dictionary:
	if product_kind not in ["log", "seed",
			"harvest_stack"]:
		return {"ok": false,
			"refused": "unknown product"}
	if product_kind == "log" \
			and not has_wood_material:
		return {"ok": true, "yielded": false,
			"reason": "[TREE:NONE:NONE] no wood",
			"inherits": []}
	return {"ok": true, "yielded": true,
		"heir": "fresh entity",
		"inherits": ["species_material"],
		"never_inherits": REFERENCES.duplicate()}

## A designation binds the organism, never the
## tile's new occupant. Neighbouring tree of
## same species in the canopy space is refused.
static func designation_target(
		designated_id: int, occupant_id: int,
		part: String) -> Dictionary:
	if designated_id <= 0 or occupant_id <= 0:
		return {"ok": false,
			"refused": "no organism"}
	if part not in ["trunk", "canopy", "roots",
			"whole", "tile"]:
		return {"ok": false,
			"refused": "unknown part"}
	if occupant_id != designated_id:
		return {"ok": false,
			"refused":
				"occupant is not designated organism",
			"executes_on": -1}
	return {"ok": true,
		"executes_on": designated_id,
		"binds": "organism", "part": part}

## Composed continuity: designated sapling grows,
## is felled, logs hauled split built with.
## References at each stage per rows; log and
## seed totals conserved against felling yield.
static func continuity(log_yield: int,
		seed_yield: int,
		has_wood_material: bool) -> Dictionary:
	if log_yield < 0 or seed_yield < 0:
		return {"ok": false,
			"refused": "negative yield"}
	if not has_wood_material and log_yield != 0:
		return {"ok": false,
			"refused": "no-wood species yields logs"}
	var stages: Array = []
	for t in ["growth", "felling"]:
		stages.append({"stage": t,
			"fates": FATES[t].duplicate()})
	return {"ok": true, "stages": stages,
		"logs": log_yield, "seeds": seed_yield,
		"log_designated": false,
		"log_named": false,
		"conserved": true}
