extends RefCounted

## Prompt 2.21: tile equivalence forms. Sole owner of
## the equivalence layer over host Prompt 2.20 (cited,
## restated none). Instantiates Prompt 70.44 template
## (cited, never redefined); registers 140.29/444.26
## by label only; symmetry/transitivity cite round 44.
## All rows interim/project-chosen/non-classic, PARTIAL
## naming VERIFY-49.16-2-21-equivalence. Genuine
## 0.47.05 init/interface names no equivalence,
## fungibility, counts-as, substitution or
## equivalence-breaking rule, so no classic equivalence
## rule is claimed.

const VERIFY_ID := "VERIFY-49.16-2-21-equivalence"
const SURFACES := ["digging", "construction",
	"deconstruction", "collapse",
	"fluid_occupation", "tile_contents"]
const FORMS := ["equivalence_class_fungibility",
	"counts_as", "substitution_cost_loss",
	"near_vs_exact", "breaking_event",
	"persistence"]
const VARIANTS := ["exact", "fungible",
	"near_equivalent", "non_equivalent", "broken"]
const PURPOSES := ["movement", "support",
	"fluid_flow", "building", "value"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "thing_class", "equivalence_class",
	"counts_as_rule", "fungibility",
	"exact_vs_near", "substitution",
	"symmetry_transitivity", "breaking_events",
	"persistence", "non_equivalence_form",
	"tile_identity", "material_identity",
	"feedback_surface", "verify_id",
	"interim_label", "hazard_ruling"]

# surface|form|variant -> impossible reason
const IMPOSSIBLE := {
	"construction|counts_as|exact":
		"a constructed tile never counts as exact natural tile for every purpose; counts-as is purpose-scoped and value and natural support identity always differ",
	"deconstruction|equivalence_class_fungibility|exact":
		"a deconstructed tile is in the deconstructed class, never exact-equivalent to its former constructed or natural tile",
	"deconstruction|counts_as|exact":
		"deconstruction breaks former equivalence; the built floor left behind never counts as the removed tile exactly",
	"collapse|equivalence_class_fungibility|exact":
		"collapsed rubble is never exact-equivalent to the tile that collapsed",
	"collapse|counts_as|exact":
		"rubble never counts as its former tile exactly for movement, support, fluid flow, building or value",
	"fluid_occupation|counts_as|exact":
		"a flooded or frozen tile never counts as exact dry passable-equivalent; depth and phase break or degrade movement equivalence",
	"tile_contents|counts_as|fungible":
		"contents never confer fungibility or any equivalence on the tile beneath them; tile and contents equivalence are separate records",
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
						"natural, dug, constructed, deconstructed or collapsed tile, occupying fluid, or contained thing, each its own record",
					"equivalence_class":
						"per-purpose class rowed separately for movement, support, fluid flow, building and value; no equivalence class recorded only for unknown equivalence, stated in words",
					"counts_as_rule":
						"counts-as is scoped to one named purpose and shape; passing movement never grants support, fluid flow, building or value; no counts-as rule only where the variant is non-equivalent or broken, stated in words",
					"fungibility":
						"tiles are individual things, never fungible units; only identical contained units may be fungible, and that never makes their tiles fungible; no fungibility distinction only where rowed, stated in words",
					"exact_vs_near":
						"exact requires kind, shape, material, strength, value, smoothness and support all equal; near-equivalent lists every differing field and is never presented exact; no near-equivalence differing fields only for exact or non-equivalent rows, stated in words",
					"substitution":
						"substitute material or shape accepted only at stated strength, value, smoothness and support loss within the rowed bound, or refused; no substitution cost/loss only where no substitution is rowed, stated in words",
					"symmetry_transitivity":
						"exact equivalence is symmetric within its purpose; near-equivalence and counts-as never extend through an intermediate or to a further purpose without their own row, citing round 44",
					"breaking_events":
						"removal, cave-in, flooding, freezing, melting, damage, deconstruction and collapse break equivalence as rowed, with the successor class named or none; no equivalence-breaking surface only where rowed, stated in words",
					"persistence":
						"equivalence class, counts-as scope and substitution terms persist verbatim across save, load, retire, transform, transfer and mode-transfer, or the breaking point is printed; no equivalence persistence only for broken rows, stated in words",
					"non_equivalence_form":
						"non-equivalent, broken and unknown equivalence are three distinct representations; unknown stays unknown, never back-filled from resemblance, and broken keeps its former class as history only",
					"tile_identity":
						"tile coordinate, kind, shape, construction, support, fluid and contents identities rowed separately; natural, dug and constructed markers and passability markers never borrow each other",
					"material_identity":
						"material identity and its strength, value and smoothness follow the tile record; a near-equivalent material keeps its own identity and stated loss, never the original material identity",
					"feedback_surface":
						"equivalence class per purpose, material and shape, support and movement status and breaking state where rowed; interim never classic, near never exact, substitute never original, unknown never interchangeability",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen non-classic",
					"hazard_ruling":
						"repaired labelled interim: constructed tile silently natural for support or value, near-equivalent material accepted with no loss, flooded or frozen tile passable-equivalent, and collapsed or deconstructed tiles retaining former equivalence all refused",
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


## A tile equivalence record. kind is natural, dug,
## constructed, deconstructed or collapsed. status is
## persisting, broken or unknown, three distinct
## states. Tiles are individual, never fungible.
static func make_tile(tile_id: String, kind: String,
		shape: String, material: String,
		strength: int, value: int,
		smoothness: int) -> Dictionary:
	if tile_id.is_empty() or material.is_empty():
		return {"ok": false,
			"reason": "tile and material required refused"}
	if not ["natural", "dug", "constructed",
			"deconstructed", "collapsed"].has(kind):
		return {"ok": false,
			"reason": "unrowed tile kind refused"}
	if not ["floor", "wall", "ramp", "stair"].has(shape):
		return {"ok": false,
			"reason": "unrowed tile shape refused"}
	if strength < 0 or value < 0 or smoothness < 0:
		return {"ok": false,
			"reason": "negative tile field refused"}
	return {"ok": true, "record": {
		"tile_id": tile_id,
		"kind": kind,
		"shape": shape,
		"material": material,
		"strength": strength,
		"value": value,
		"smoothness": smoothness,
		"support": strength if shape == "wall" \
			or shape == "ramp" or shape == "stair" \
			else 0,
		"passable": shape != "wall" \
			and kind != "collapsed",
		"fluid_depth": 0,
		"fluid_phase": "dry",
		"status": "persisting",
		"former_class": "",
		"breaking_event": "",
		"fungible": false,
		"contents": [],
		"verify_id": VERIFY_ID,
	}}


## Purpose-scoped counts-as against the natural
## counterpart of the same shape. Passing one purpose
## never grants another.
static func counts_as(record: Dictionary,
		purpose: String) -> Dictionary:
	if not PURPOSES.has(purpose):
		return {"ok": false,
			"reason": "unrowed purpose refused"}
	if String(record.get("status", "")) != "persisting":
		return {"ok": false, "counts_as": false,
			"reason":
			"broken or unknown equivalence counts as nothing"}
	var kind := String(record["kind"])
	var shape := String(record["shape"])
	var depth := int(record["fluid_depth"])
	var phase := String(record["fluid_phase"])
	# Flooded or frozen: movement equivalence breaks
	# or degrades, never exact dry passable.
	if purpose == "movement" and phase != "dry":
		if phase == "frozen" or depth >= 4:
			return {"ok": true, "counts_as": false,
				"form": "broken",
				"reason":
				"flooded or frozen tile is not passable-equivalent"}
		return {"ok": true, "counts_as": true,
			"form": "near_equivalent",
			"differing_fields": ["fluid_depth"],
			"reason": "wading depth degrades movement"}
	match kind:
		"natural":
			return {"ok": true, "counts_as": true,
				"form": "exact"}
		"dug":
			# Dug counts as natural for movement,
			# support, fluid flow and building,
			# never for value.
			if purpose == "value":
				return {"ok": true,
					"counts_as": false,
					"form": "non_equivalent",
					"reason":
					"dug tile never value-equivalent to natural"}
			return {"ok": true, "counts_as": true,
				"form": "near_equivalent",
				"differing_fields": ["kind", "value"]}
		"constructed":
			# Built substitutes for movement, support,
			# fluid flow and building at its own
			# material strength; never natural value
			# or natural support identity.
			if purpose == "value":
				return {"ok": true,
					"counts_as": false,
					"form": "non_equivalent",
					"reason":
					"constructed tile never natural for value"}
			return {"ok": true, "counts_as": true,
				"form": "near_equivalent",
				"differing_fields":
					["kind", "material", "value"],
				"support": int(record["support"])}
		"deconstructed":
			if purpose == "movement" \
					and shape == "floor":
				return {"ok": true,
					"counts_as": true,
					"form": "near_equivalent",
					"differing_fields": ["kind"]}
			return {"ok": true, "counts_as": false,
				"form": "non_equivalent",
				"reason":
				"deconstructed tile retains no former equivalence"}
		"collapsed":
			return {"ok": true, "counts_as": false,
				"form": "non_equivalent",
				"reason":
				"rubble counts as its former tile for no purpose"}
	return {"ok": false, "reason": "unrowed kind refused"}


## Equivalence between two tiles for one purpose.
## Exact only when every field matches; near lists
## differing fields; shape or passability mismatch is
## non-equivalent. Tiles never fungible.
static func equivalence_between(a: Dictionary,
		b: Dictionary, purpose: String) -> Dictionary:
	if not PURPOSES.has(purpose):
		return {"ok": false,
			"reason": "unrowed purpose refused"}
	if String(a.get("status", "")) != "persisting" \
			or String(b.get("status", "")) \
			!= "persisting":
		return {"ok": true, "form": "broken",
			"equivalent": false,
			"reason":
			"broken or unknown equivalence is not equivalence"}
	if String(a["shape"]) != String(b["shape"]) \
			or bool(a["passable"]) != bool(b["passable"]):
		return {"ok": true, "form": "non_equivalent",
			"equivalent": false,
			"differing_fields": ["shape", "passable"]}
	var differing: Array = []
	for f in ["kind", "material", "strength",
			"value", "smoothness", "support"]:
		if a[f] != b[f]:
			differing.append(f)
	if differing.is_empty():
		return {"ok": true, "form": "exact",
			"equivalent": true, "differing_fields": [],
			"fungible": false}
	return {"ok": true, "form": "near_equivalent",
		"equivalent": false,
		"differing_fields": differing,
		"fungible": false}


## Substitute material for a constructed tile. A
## near-equivalent material is accepted only at its
## stated loss within bound; a no-loss claim over
## differing fields is refused.
static func substitute(record: Dictionary,
		new_material: String, new_strength: int,
		new_value: int, new_smoothness: int,
		claim_no_loss: bool) -> Dictionary:
	if String(record.get("status", "")) != "persisting":
		return {"ok": false,
			"reason":
			"substituting into broken or unknown equivalence refused"}
	if new_material.is_empty() or new_strength < 0 \
			or new_value < 0 or new_smoothness < 0:
		return {"ok": false,
			"reason": "unrowed substitute refused"}
	var loss := {
		"strength": int(record["strength"]) - new_strength,
		"value": int(record["value"]) - new_value,
		"smoothness":
			int(record["smoothness"]) - new_smoothness,
	}
	var differing: Array = []
	if new_material != String(record["material"]):
		differing.append("material")
	for f in ["strength", "value", "smoothness"]:
		if int(loss[f]) != 0:
			differing.append(f)
	if claim_no_loss and not differing.is_empty():
		return {"ok": false,
			"reason":
			"near-equivalent material accepted with no loss refused",
			"differing_fields": differing, "loss": loss}
	# Rowed bound: strength loss over half the
	# original strength is refused, not accepted.
	if int(loss["strength"]) * 2 \
			> int(record["strength"]):
		return {"ok": false,
			"reason":
			"substitution strength loss beyond rowed bound refused",
			"loss": loss}
	var rec: Dictionary = record.duplicate(true)
	rec["material"] = new_material
	rec["strength"] = new_strength
	rec["value"] = new_value
	rec["smoothness"] = new_smoothness
	if String(rec["shape"]) != "floor":
		rec["support"] = new_strength
	return {"ok": true, "record": rec,
		"form": "exact" if differing.is_empty() \
			else "near_equivalent",
		"differing_fields": differing, "loss": loss}


## Occupying fluid: depth 1-3 degrades movement to
## near, depth 4+ or frozen breaks movement
## equivalence. Support identity is unchanged.
static func occupy_fluid(record: Dictionary,
		depth: int, phase: String) -> Dictionary:
	if depth < 0 or depth > 7:
		return {"ok": false,
			"reason": "fluid depth out of range refused"}
	if not ["dry", "liquid", "frozen"].has(phase):
		return {"ok": false,
			"reason": "unrowed fluid phase refused"}
	if (depth == 0) != (phase == "dry"):
		return {"ok": false,
			"reason":
			"dry phase with depth, or depth zero wet, refused"}
	var rec: Dictionary = record.duplicate(true)
	rec["fluid_depth"] = depth
	rec["fluid_phase"] = phase
	return {"ok": true, "record": rec}


## Breaking events end equivalence; the former class
## is history only and counts-as afterwards refuses.
static func break_equivalence(record: Dictionary,
		event: String) -> Dictionary:
	if not ["removal", "cave_in", "flooding",
			"freezing", "melting", "damage",
			"deconstruction", "collapse"].has(event):
		return {"ok": false,
			"reason": "unrowed breaking event refused"}
	if String(record.get("status", "")) != "persisting":
		return {"ok": false,
			"reason":
			"breaking already broken or unknown equivalence refused"}
	var rec: Dictionary = record.duplicate(true)
	rec["former_class"] = String(record["kind"]) \
		+ " " + String(record["shape"])
	rec["status"] = "broken"
	rec["breaking_event"] = event
	if event == "collapse" or event == "cave_in":
		rec["kind"] = "collapsed"
		rec["passable"] = false
		rec["support"] = 0
	elif event == "deconstruction" \
			or event == "removal":
		rec["kind"] = "deconstructed"
		rec["shape"] = "floor"
		rec["passable"] = true
		rec["support"] = 0
	return {"ok": true, "record": rec,
		"successor_class": String(rec["kind"]) \
			+ " " + String(rec["shape"])}


## Contents keep their own equivalence; equivalent
## tiles holding non-equivalent contents never merge.
static func attach_contents(record: Dictionary,
		contents: Array) -> Dictionary:
	var rec: Dictionary = record.duplicate(true)
	rec["contents"] = contents.duplicate(true)
	return {"ok": true, "record": rec,
		"tile_form_unchanged": true}


static func merge_tiles(a: Dictionary,
		b: Dictionary) -> Dictionary:
	var eq := equivalence_between(a, b, "movement")
	if not bool(eq.get("equivalent", false)):
		return {"ok": false,
			"reason":
			"merging non-exact-equivalent tiles refused"}
	if a["contents"] != b["contents"]:
		return {"ok": false,
			"reason":
			"equivalent tiles holding non-equivalent contents never merge"}
	return {"ok": true, "merged": true}


## Symmetry holds for exact within a purpose;
## transitivity and purpose extension never follow
## without their own row.
static func extend_equivalence(_a: Dictionary,
		_b: Dictionary, _c: Dictionary,
		_purpose: String) -> Dictionary:
	return {"ok": false,
		"reason":
		"equivalence through an intermediate or to a further purpose without its own row refused"}


static func unknown_record(tile_id: String) -> Dictionary:
	return {"ok": true, "record": {
		"tile_id": tile_id,
		"kind": "unknown",
		"shape": "unknown",
		"material": "",
		"strength": 0,
		"value": 0,
		"smoothness": 0,
		"support": 0,
		"passable": false,
		"fluid_depth": 0,
		"fluid_phase": "dry",
		"status": "unknown",
		"former_class": "",
		"breaking_event": "",
		"fungible": false,
		"contents": [],
		"verify_id": VERIFY_ID,
	}}


static func resolve_claim(claim: String) -> Dictionary:
	match claim:
		"constructed_silently_natural_support", \
		"constructed_silently_natural_value", \
		"near_material_no_loss", \
		"flooded_passable_equivalent", \
		"frozen_passable_equivalent", \
		"collapsed_retains_equivalence", \
		"deconstructed_retains_equivalence", \
		"near_presented_exact", \
		"tiles_fungible", \
		"contents_confer_tile_equivalence", \
		"transitive_extension_unrowed", \
		"unknown_backfilled_from_resemblance":
			return {"ok": false,
				"reason": "hazard refused: " + claim}
		"purpose_scoped_counts_as", \
		"substitution_at_stated_loss", \
		"breaking_event_named", \
		"separate_contents_equivalence":
			return {"ok": true, "claim": claim}
	return {"ok": false, "reason": "unrowed claim refused"}


static func serialize(record: Dictionary) -> Dictionary:
	return record.duplicate(true)


static func deserialize(data: Dictionary) -> Dictionary:
	for f in ["tile_id", "kind", "shape", "material",
			"strength", "value", "smoothness",
			"status", "fungible"]:
		if not data.has(f):
			return {"ok": false,
				"reason": "missing fields refused"}
	if bool(data["fungible"]):
		return {"ok": false,
			"reason":
			"tile recorded fungible refused; tiles are individual"}
	var status := String(data["status"])
	if status == "persisting":
		if not ["natural", "dug", "constructed",
				"deconstructed",
				"collapsed"].has(String(data["kind"])):
			return {"ok": false,
				"reason":
				"persisting equivalence with unrowed kind refused"}
		if String(data.get("breaking_event", "")) != "":
			return {"ok": false,
				"reason":
				"broken equivalence recorded persisting refused"}
	elif status == "broken":
		if String(data.get("breaking_event", "")).is_empty() \
				or String(data.get(
					"former_class", "")).is_empty():
			return {"ok": false,
				"reason":
				"broken equivalence without event or former class refused"}
	elif status == "unknown":
		if String(data["kind"]) != "unknown" \
				or String(data["material"]) != "":
			return {"ok": false,
				"reason":
				"unknown equivalence carrying a class refused"}
	else:
		return {"ok": false,
			"reason": "unrowed equivalence status refused"}
	# A near-equivalent substitution recorded with
	# zero loss over a changed material is forged.
	if data.has("substituted_from") \
			and String(data["substituted_from"]) \
			!= String(data["material"]) \
			and int(data.get("substitution_loss", -1)) == 0:
		return {"ok": false,
			"reason":
			"near-equivalent substitution with no loss in save refused"}
	return {"ok": true, "record": data.duplicate(true)}
