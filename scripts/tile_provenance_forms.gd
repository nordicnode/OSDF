extends RefCounted

## Prompt 2.20: tile provenance forms. Sole owner of
## the provenance layer over host Prompt 2.19 (cited,
## restated none). Instantiates Prompt 70.43 template
## (cited, never redefined); registers 140.28/444.25
## by label only. All rows interim/project-chosen/
## non-classic, PARTIAL naming
## VERIFY-48.16-2-20-provenance. Genuine 0.47.05
## init/interface names only construction binds and
## cavern-layer world-gen tokens, and no provenance,
## origin, derivation, lineage, inheritance or forgery
## rule, so no classic provenance rule is claimed.

const VERIFY_ID := "VERIFY-48.16-2-20-provenance"
const SURFACES := ["digging", "construction",
	"deconstruction", "collapse",
	"fluid_occupation", "tile_contents"]
const FORMS := ["origin_derivation",
	"source_attribution", "copied_vs_original",
	"inherited_vs_acquired", "loss_forgery",
	"lineage_persistence"]
const VARIANTS := ["original", "copied",
	"inherited", "acquired", "forged", "lost"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "thing_class", "provenance_class",
	"origin_event", "originator_source",
	"derivation_chain", "copy_status",
	"inherited_vs_acquired", "loss_forgery",
	"lineage_persistence", "unknown_form",
	"tile_identity", "material_identity",
	"feedback_surface", "verify_id",
	"interim_label", "hazard_ruling"]

# surface|form|variant -> impossible reason
const IMPOSSIBLE := {
	"construction|origin_derivation|original":
		"a constructed tile has constructed origin; natural original origin for it is the forged row, never genuine descent",
	"deconstruction|origin_derivation|original":
		"recovered material carries material and construction lineage; it never returns as a fresh original",
	"collapse|origin_derivation|original":
		"rubble derives from the collapsed structure; it is never original natural tile",
	"digging|copied_vs_original|copied":
		"digging yields original derived material from the tile; the dug product is not a copy of the tile",
	"fluid_occupation|copied_vs_original|copied":
		"occupying fluid derives by flow from its source; occupation mints no copy generation of the tile",
	"fluid_occupation|inherited_vs_acquired|inherited":
		"occupying fluid inherits nothing from the tile it occupies; its state is acquired by flow and occupation only",
}


static func census() -> Dictionary:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key: String = surface + "|" + form \
					+ "|" + variant
				rows.append({
					"id": key,
					"surface": surface,
					"form": form,
					"variant": variant,
					"impossible": IMPOSSIBLE.has(key),
					"reason": IMPOSSIBLE.get(key, ""),
					"thing_class":
						"tile, dug material, constructed tile, recovered material, rubble, occupying fluid or contained thing, each its own record",
					"provenance_class": form,
					"origin_event":
						"natural layer or vein formation, digging, construction, deconstruction, collapse, fluid flow or placement, rowed per surface; no origin recorded only where lineage is lost or unknown, stated in words",
					"originator_source":
						"layer and vein for natural material, digger and tile for dug material, material inputs builder and construction event for built tiles, collapsed structure for rubble, fluid source and flow path for occupying fluid, contained thing itself for contents",
					"derivation_chain":
						"ordered steps each naming its source: natural to dug to built to deconstructed or collapsed, copy steps appended; no derivation chain only for explicit lost or unknown provenance",
					"copy_status":
						"original generation 0 or copied with generation incremented per copy step, copied never presented original; no copy distinction only where the surface mints no copy, stated in words",
					"inherited_vs_acquired":
						"material layer and vein lineage and inherited damage kept distinct from acquired dug built deconstructed collapsed or occupying state; no inherited source only for a genuinely new thing, stated in words",
					"loss_forgery":
						"provenance loss is an explicit lost marker distinct from unknown provenance; forged natural origin on a constructed rebuilt or collapsed tile is detected against its chain; no loss or forgery surface only where rowed, stated in words",
					"lineage_persistence":
						"rowed lineage persists verbatim across save load retire transform transfer and mode-transfer; rowed loss persists as loss, never unknown or silent continuity",
					"unknown_form":
						"unknown or unattributable provenance is its own representation carrying no origin, distinct from lost provenance which records that lineage existed and was lost",
					"tile_identity":
						"tile coordinate layer vein material construction fluid and contents identities rowed separately; contents lineage never merges into tile lineage",
					"material_identity":
						"material identity follows derivation: dug stone keeps layer and vein, built tile keeps material inputs, recovered material keeps both, rubble keeps structure materials",
					"feedback_surface":
						"natural dug built deconstructed or collapsed origin, material derivation, and separate contents and occupying-fluid provenance where rowed; unrowed provenance shows no invented attribution, interim never presented classic",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen non-classic",
					"hazard_ruling":
						"repaired labelled interim: constructed or rebuilt tiles forging natural origin, dug material losing layer or vein attribution, deconstructed materials returning as fresh originals and contents lineage merging into tile lineage all refused",
				})
	return {"rows": rows}


static func validate_census() -> Dictionary:
	var errors: Array = []
	var seen := {}
	var imp := 0
	for row in census()["rows"]:
		if seen.has(row["id"]):
			errors.append("dup " + row["id"])
		seen[row["id"]] = true
		if row["impossible"]:
			imp += 1
			if String(row["reason"]).is_empty():
				errors.append("no reason " + row["id"])
		for f in REQUIRED_FIELDS:
			if not row.has(f) \
					or String(row[f]).is_empty():
				errors.append(
					"field %s %s" % [f, row["id"]])
	if seen.size() != SURFACES.size() * FORMS.size() \
			* VARIANTS.size():
		errors.append("row count")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": seen.size(), "impossible": imp}


## A provenance record. origin_kind is one of natural,
## dug, constructed, deconstructed, collapsed,
## fluid, contents, lost, unknown. lineage_status is
## genuine, lost or unknown, three distinct states.
static func make_record(thing_id: String,
		origin_kind: String, material: String,
		layer: String, vein: String,
		source: String) -> Dictionary:
	if thing_id.is_empty() or material.is_empty():
		return {"ok": false,
			"reason": "thing and material required refused"}
	if not ["natural", "dug", "constructed",
			"deconstructed", "collapsed", "fluid",
			"contents"].has(origin_kind):
		return {"ok": false,
			"reason": "unrowed origin kind refused"}
	return {"ok": true, "record": {
		"thing_id": thing_id,
		"origin_kind": origin_kind,
		"material": material,
		"layer": layer,
		"vein": vein,
		"source": source,
		"chain": [{"step": origin_kind,
			"source": source}],
		"copy_status": "original",
		"copy_generation": 0,
		"inherited": ["material", "layer", "vein"],
		"acquired": [origin_kind],
		"lineage_status": "genuine",
		"verify_id": VERIFY_ID,
	}}


## Derive a new thing from a parent record. Material,
## layer and vein lineage is inherited; the new state
## is acquired. Deconstruction never yields a fresh
## original and collapse rubble keeps structure lineage.
static func derive(parent: Dictionary,
		surface: String, new_id: String,
		actor: String) -> Dictionary:
	if String(parent.get("lineage_status", "")) != "genuine":
		return {"ok": false,
			"reason":
			"deriving genuine lineage from lost or unknown provenance refused"}
	var acquired := ""
	match surface:
		"digging":
			acquired = "dug"
		"construction":
			acquired = "constructed"
		"deconstruction":
			acquired = "deconstructed"
		"collapse":
			acquired = "collapsed"
		"fluid_occupation":
			acquired = "fluid"
		"tile_contents":
			acquired = "contents"
		_:
			return {"ok": false,
				"reason": "unrowed surface refused"}
	var rec: Dictionary = parent.duplicate(true)
	rec["thing_id"] = new_id
	rec["origin_kind"] = acquired
	rec["source"] = actor
	var chain: Array = rec["chain"]
	chain.append({"step": acquired, "source": actor,
		"from": parent["thing_id"]})
	rec["chain"] = chain
	var acq: Array = rec["acquired"]
	if not acq.has(acquired):
		acq.append(acquired)
	rec["acquired"] = acq
	# A derived thing is a new original of its own
	# derivation, never a copy of its parent, and
	# never natural unless the parent chain is natural
	# and no build or collapse step intervenes.
	rec["copy_status"] = "original"
	rec["copy_generation"] = 0
	return {"ok": true, "record": rec}


static func copy_record(record: Dictionary,
		new_id: String) -> Dictionary:
	if String(record.get("lineage_status", "")) != "genuine":
		return {"ok": false,
			"reason":
			"copying lost or unknown provenance as genuine refused"}
	var rec: Dictionary = record.duplicate(true)
	rec["thing_id"] = new_id
	rec["copy_status"] = "copied"
	rec["copy_generation"] = \
		int(record["copy_generation"]) + 1
	var chain: Array = rec["chain"]
	chain.append({"step": "copy",
		"source": record["thing_id"]})
	rec["chain"] = chain
	return {"ok": true, "record": rec}


## Forgery detection: a tile whose chain contains a
## construction, deconstruction or collapse step can
## never claim natural origin, however its glyph or
## material matches a natural tile.
static func claim_origin(record: Dictionary,
		claimed: String) -> Dictionary:
	if String(record.get("lineage_status", "")) != "genuine":
		return {"ok": false,
			"reason":
			"origin claim on lost or unknown provenance refused"}
	if claimed == "natural":
		for step in record["chain"]:
			if ["constructed", "deconstructed",
					"collapsed"].has(step["step"]):
				return {"ok": false,
					"forged": true,
					"reason":
					"forged natural origin detected against derivation chain"}
		if String(record["origin_kind"]) != "natural":
			return {"ok": false, "forged": true,
				"reason":
				"forged natural origin: origin kind is not natural"}
	return {"ok": claimed == String(record["origin_kind"])
			or claimed == "natural",
		"claimed": claimed,
		"origin_kind": record["origin_kind"]}


static func lose_provenance(record: Dictionary,
		reason: String) -> Dictionary:
	if reason.is_empty():
		return {"ok": false,
			"reason": "loss without named reason refused"}
	return {"ok": true, "record": {
		"thing_id": record["thing_id"],
		"origin_kind": "lost",
		"material": record["material"],
		"layer": "",
		"vein": "",
		"source": "",
		"chain": [],
		"copy_status": "unknown",
		"copy_generation": -1,
		"inherited": [],
		"acquired": [],
		"lineage_status": "lost",
		"loss_reason": reason,
		"verify_id": VERIFY_ID,
	}}


static func unknown_record(thing_id: String,
		material: String) -> Dictionary:
	return {"ok": true, "record": {
		"thing_id": thing_id,
		"origin_kind": "unknown",
		"material": material,
		"layer": "",
		"vein": "",
		"source": "",
		"chain": [],
		"copy_status": "unknown",
		"copy_generation": -1,
		"inherited": [],
		"acquired": [],
		"lineage_status": "unknown",
		"verify_id": VERIFY_ID,
	}}


## Contents and occupying fluid keep their own records
## beside the tile record; merging lineage is refused.
static func attach_contents(tile: Dictionary,
		contents: Array) -> Dictionary:
	for c in contents:
		if String(c.get("thing_id", "")) \
				== String(tile.get("thing_id", "")):
			return {"ok": false,
				"reason":
				"contents lineage merging into tile lineage refused"}
	return {"ok": true, "tile": tile,
		"contents": contents,
		"merged": false}


static func resolve_claim(claim: String) -> Dictionary:
	match claim:
		"rebuilt_tile_natural_origin", \
		"constructed_tile_natural_origin", \
		"dug_material_unattributed", \
		"deconstructed_fresh_original", \
		"contents_lineage_merged_into_tile", \
		"fluid_lineage_merged_into_tile", \
		"copied_presented_original", \
		"lost_presented_unknown", \
		"unknown_presented_lost", \
		"inherited_collapsed_with_acquired":
			return {"ok": false,
				"reason": "hazard refused: " + claim}
		"derived_with_chain", \
		"copied_with_generation", \
		"explicit_loss_marker", \
		"separate_contents_provenance":
			return {"ok": true, "claim": claim}
	return {"ok": false, "reason": "unrowed claim refused"}


static func serialize(record: Dictionary) -> Dictionary:
	return record.duplicate(true)


static func deserialize(data: Dictionary) -> Dictionary:
	for f in ["thing_id", "origin_kind", "material",
			"chain", "copy_status",
			"copy_generation", "lineage_status"]:
		if not data.has(f):
			return {"ok": false,
				"reason": "missing fields refused"}
	var status := String(data["lineage_status"])
	if status == "genuine":
		if (data["chain"] as Array).is_empty():
			return {"ok": false,
				"reason":
				"genuine lineage with no derivation chain refused"}
		if String(data["copy_status"]) == "copied" \
				and int(data["copy_generation"]) < 1:
			return {"ok": false,
				"reason":
				"copied status with generation zero refused"}
		if String(data["copy_status"]) == "original" \
				and int(data["copy_generation"]) != 0:
			return {"ok": false,
				"reason":
				"original status with copy generation refused"}
		if String(data["origin_kind"]) == "natural":
			for step in data["chain"]:
				if ["constructed", "deconstructed",
						"collapsed"].has(step["step"]):
					return {"ok": false,
						"reason":
						"forged natural origin in save refused"}
	elif status == "lost":
		if String(data.get("loss_reason", "")).is_empty():
			return {"ok": false,
				"reason":
				"lost provenance without loss reason refused"}
		if String(data.get("source", "")) != "" \
				or not (data["chain"] as Array).is_empty():
			return {"ok": false,
				"reason":
				"lost provenance carrying attribution refused"}
	elif status == "unknown":
		if String(data.get("source", "")) != "" \
				or String(data["origin_kind"]) != "unknown":
			return {"ok": false,
				"reason":
				"unknown provenance carrying origin refused"}
	else:
		return {"ok": false,
			"reason": "unrowed lineage status refused"}
	return {"ok": true, "record": data.duplicate(true)}
