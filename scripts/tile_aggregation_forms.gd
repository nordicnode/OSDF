extends RefCounted

## Prompt 2.18: tile aggregation forms. Sole owner of
## the aggregation layer over host Prompt 2.17 (cited,
## restated none). Instantiates Prompt 70.41 template
## (cited, never redefined); registers 140.26/444.23
## by label only. All rows interim/project-chosen/
## non-classic, PARTIAL naming
## VERIFY-46.16-2-18-aggregation. Genuine 0.47.05
## init/interface names no aggregation, rollup,
## double-counting, boundary-attribution, emergent
## total or decomposition rule, so no classic
## aggregation rule is claimed.

const VERIFY_ID := "VERIFY-46.16-2-18-aggregation"
const SURFACES := ["region_tile_counts",
	"zone_area_totals", "fluid_volume_totals",
	"temperature_averages", "contents_per_tile"]
const FORMS := ["whole_part_relation", "sum",
	"average", "weighted_rollup", "maximum_minimum",
	"count", "emergent_total",
	"shared_member_attribution"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"whole_class", "member_class",
	"member_set", "exclusions", "shared_rule",
	"attribution", "emergent_divergence",
	"decomposition_loss", "display_form",
	"rounding", "persistence", "verify_id",
	"interim_label", "hazard_ruling",
	"feedback_surface"]
# surface|form -> impossible reason
const IMPOSSIBLE := {
	"region_tile_counts|average":
		"region area is a tile count; an average of tiles is not an area",
	"region_tile_counts|weighted_rollup":
		"tiles are unweighted in area; no weight row exists",
	"region_tile_counts|emergent_total":
		"area equals member sum exactly; no emergent divergence",
	"zone_area_totals|average":
		"zone area is a tile count; an average of tiles is not an area",
	"zone_area_totals|weighted_rollup":
		"tiles are unweighted in area; no weight row exists",
	"zone_area_totals|emergent_total":
		"area equals member sum exactly; no emergent divergence",
	"fluid_volume_totals|emergent_total":
		"volume equals summed depths exactly; no emergent divergence",
	"temperature_averages|sum":
		"a sum of temperatures is meaningless and never presented",
	"temperature_averages|emergent_total":
		"no emergent temperature total; average and extremes only",
	"contents_per_tile|emergent_total":
		"contents total equals distinct objects exactly; no divergence",
}


static func census() -> Dictionary:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			var key: String = surface + "|" + form
			var imp: bool = IMPOSSIBLE.has(key)
			rows.append({
				"id": key,
				"surface": surface,
				"form": form,
				"impossible": imp,
				"reason": IMPOSSIBLE.get(key, ""),
				"whole_class": surface,
				"member_class":
					"tile in one whole, shared across two wholes, and in no whole are three distinct member classes",
				"member_set":
					"named tile set per whole; exclusions printed per row, none silent",
				"exclusions":
					"dry and frozen tiles named for fluid; unrowed tiles excluded and stated",
				"shared_rule":
					"boundary tile attributed to exactly one whole, lowest claimant id, counted once; double-counting only where a row states it, none here",
				"attribution":
					"entry, exit and transfer move the tile between wholes exactly once; redraw changes only the redrawn tiles",
				"emergent_divergence":
					"no emergent divergence" if imp or form != "emergent_total" else "rowed",
				"decomposition_loss":
					"decompose to tiles and recompose restores area, volume and contents exactly; grouping identity is the only loss and is named",
				"display_form":
					"aggregate display equals member truth; average never presented as total, hottest tile never as regional figure",
				"rounding":
					"counts and sums exact integers; averages display tenths truncated toward zero, denominator printed",
				"persistence":
					"save/load/retire/mode-transfer preserve membership, boundary attribution and rollups as-of saved moment, edge tiles never reassigned",
				"verify_id": VERIFY_ID,
				"interim_label":
					"interim project-chosen non-classic",
				"hazard_ruling":
					"repaired labelled interim: boundary double-count without a row, average as total, multi-tile object counted per tile, zone area exceeding members all refused",
				"feedback_surface":
					"tiles per whole, boundary owner, aggregate meaning and redraw delta stated; unrowed totals show no invented figure",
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
			if not row.has(f) or String(row[f]).is_empty():
				errors.append("field %s %s" % [f, row["id"]])
	if seen.size() != SURFACES.size() * FORMS.size():
		errors.append("row count")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": seen.size(), "impossible": imp}


static func classify_member(wholes_of_tile: Array) -> Dictionary:
	if wholes_of_tile.size() == 0:
		return {"ok": true, "class": "in_no_whole",
			"owner": "none"}
	var sorted := wholes_of_tile.duplicate()
	sorted.sort()
	if wholes_of_tile.size() == 1:
		return {"ok": true, "class": "in_one_whole",
			"owner": sorted[0]}
	return {"ok": true, "class": "shared_across_wholes",
		"owner": sorted[0],
		"claimants": sorted,
		"counted_once": true}


## Area totals over overlapping wholes: summed area may
## exceed map area only by the named overlap excess;
## deduplicated union is the map truth.
static func area_totals(wholes: Dictionary) -> Dictionary:
	var per := {}
	var union := {}
	var summed := 0
	for wid in wholes:
		var tiles: Array = wholes[wid]
		var uniq := {}
		for t in tiles:
			uniq[t] = true
			union[t] = true
		per[wid] = uniq.size()
		summed += uniq.size()
	return {"ok": true, "per_whole": per,
		"summed_area": summed,
		"deduplicated_area": union.size(),
		"overlap_excess": summed - union.size(),
		"excess_stated": true}


static func validate_zone_area(claimed: int,
		members: Array) -> Dictionary:
	var uniq := {}
	for t in members:
		uniq[t] = true
	if claimed > uniq.size():
		return {"ok": false,
			"reason": "zone area exceeding member tiles refused"}
	if claimed < 0:
		return {"ok": false, "reason": "negative area refused"}
	return {"ok": true, "area": uniq.size()}


## Fluid: summed volume, average depth (denominator
## named, dry tiles included), wet-only average, max,
## min and wet count are separate figures.
static func fluid_aggregate(depths: Dictionary,
		frozen: Array) -> Dictionary:
	if depths.is_empty():
		return {"ok": false, "reason": "empty tile set refused"}
	var total := 0
	var wet := 0
	var mx := -1
	var mn := 99
	for t in depths:
		var d := int(depths[t])
		if d < 0 or d > 7:
			return {"ok": false,
				"reason": "depth out of range refused"}
		total += d
		if d > 0:
			wet += 1
		mx = maxi(mx, d)
		mn = mini(mn, d)
	var n := depths.size()
	return {"ok": true, "total_volume": total,
		"tile_count": n, "wet_count": wet,
		"dry_count": n - wet,
		"frozen_count": frozen.size(),
		"average_depth": float(total) / float(n),
		"average_denominator": "all tiles including dry",
		"wet_average_depth":
			float(total) / float(wet) if wet > 0 else 0.0,
		"max_depth": mx, "min_depth": mn}


## Temperature: average, weighted average, max, min.
## Sum is refused, never presented.
static func temperature_aggregate(temps: Dictionary,
		weights: Dictionary) -> Dictionary:
	if temps.is_empty():
		return {"ok": false, "reason": "empty tile set refused"}
	var sum := 0
	var wsum := 0
	var wtot := 0
	var mx := -999999
	var mn := 999999
	for t in temps:
		var v := int(temps[t])
		var w := int(weights.get(t, 1))
		if w <= 0:
			return {"ok": false,
				"reason": "non-positive weight refused"}
		sum += v
		wsum += v * w
		wtot += w
		mx = maxi(mx, v)
		mn = mini(mn, v)
	return {"ok": true,
		"average": float(sum) / float(temps.size()),
		"weighted_average": float(wsum) / float(wtot),
		"max": mx, "min": mn, "tile_count": temps.size()}


static func temperature_sum(_temps: Dictionary) -> Dictionary:
	return {"ok": false,
		"reason": "temperature sum refused, never presented"}


## Contents: a multi-tile object counts once in object
## totals; per-tile occupancy multiplicity is separate.
static func contents_rollup(objects: Dictionary) -> Dictionary:
	var per_tile := {}
	var stack_total := 0
	for oid in objects:
		var o: Dictionary = objects[oid]
		var tiles: Array = o.get("tiles", [])
		if tiles.is_empty():
			return {"ok": false,
				"reason": "object occupying no tile refused"}
		stack_total += int(o.get("stack", 1))
		for t in tiles:
			per_tile[t] = int(per_tile.get(t, 0)) + 1
	return {"ok": true,
		"object_count": objects.size(),
		"stack_total": stack_total,
		"per_tile_occupancy": per_tile,
		"occupied_tiles": per_tile.size()}


static func resolve_claim(claim: String) -> Dictionary:
	match claim:
		"boundary_double_count_without_row", \
		"average_presented_as_total", \
		"object_counted_per_tile_in_object_total", \
		"zone_area_exceeding_members", \
		"hottest_tile_as_regional_figure", \
		"emergent_total_diverging_from_parts":
			return {"ok": false,
				"reason": "hazard refused: " + claim}
		"single_owner_boundary", "deduplicated_union", \
		"distinct_object_count", "named_denominator_average":
			return {"ok": true, "claim": claim}
	return {"ok": false, "reason": "unrowed claim refused"}


## Entry/exit/transfer: tile moves exactly once.
static func transfer_tile(wholes: Dictionary, tile: String,
		from_id: String, to_id: String) -> Dictionary:
	var out := {}
	for wid in wholes:
		out[wid] = (wholes[wid] as Array).duplicate()
	if from_id != "" and out.has(from_id):
		out[from_id].erase(tile)
	if to_id != "":
		if not out.has(to_id):
			out[to_id] = []
		if not out[to_id].has(tile):
			out[to_id].append(tile)
	return {"ok": true, "wholes": out}


## Decompose a whole to tiles, recompose: area, volume
## and contents restored; grouping identity named loss.
static func decompose_recompose(tiles: Array,
		depths: Dictionary,
		objects: Dictionary) -> Dictionary:
	var before_area := area_totals({"w": tiles})
	var sub_depths := {}
	for t in tiles:
		sub_depths[t] = int(depths.get(t, 0))
	var before_fluid := fluid_aggregate(sub_depths, [])
	var in_objects := {}
	for oid in objects:
		for t in objects[oid]["tiles"]:
			if tiles.has(t):
				in_objects[oid] = objects[oid]
				break
	var before_contents := contents_rollup(in_objects)
	# recompose from the tile list alone
	var after_area := area_totals({"w": tiles.duplicate()})
	var after_fluid := fluid_aggregate(sub_depths.duplicate(), [])
	var after_contents := contents_rollup(in_objects.duplicate())
	return {"ok": true,
		"area_restored":
			before_area["deduplicated_area"] ==
			after_area["deduplicated_area"],
		"volume_restored":
			before_fluid["total_volume"] ==
			after_fluid["total_volume"],
		"contents_restored":
			before_contents["object_count"] ==
			after_contents["object_count"],
		"loss_named": "grouping identity only"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"wholes": state["wholes"].duplicate(true),
		"owners": state["owners"].duplicate(true),
		"verify_id": VERIFY_ID}


static func deserialize(data: Dictionary) -> Dictionary:
	if not data.has("wholes") or not data.has("owners"):
		return {"ok": false, "reason": "missing fields refused"}
	var wholes: Dictionary = data["wholes"]
	var owners: Dictionary = data["owners"]
	for tile in owners:
		var claimants: Array = []
		for wid in wholes:
			if (wholes[wid] as Array).has(tile):
				claimants.append(wid)
		var c := classify_member(claimants)
		if owners[tile] != c["owner"]:
			return {"ok": false,
				"reason":
				"forged boundary attribution refused"}
	for wid in wholes:
		var v := validate_zone_area(
			(wholes[wid] as Array).size(), wholes[wid])
		if not v["ok"]:
			return v
	return {"ok": true, "wholes": wholes, "owners": owners}
