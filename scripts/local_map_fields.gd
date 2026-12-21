class_name LocalMapFields
extends RefCounted

## Vertical slice Step 7 (final): embark local map from world fields.
## PARTIAL. Genuine pins (DF2014 Embark/Site finder/Fortress
## Location + shipped world_gen.txt): 48x48 local tiles, readout
## layer vocabulary describes the actual column (soil thickness,
## clay, shallow metals in first two stone layers, deep metals,
## flux anywhere in column, aquifer), finder facts (river, aquifer
## light/heavy, flux, metals, soil, clay) must be honoured by the
## embarked map, surroundings = savagery x alignment, depth tokens
## LEVELS_ABOVE_GROUND/CAVERN_LAYER_COUNT/HAVE_BOTTOM_LAYER_1/2
## (0 caverns / bottom off are genuine and honoured).
## Interim (VERIFY-222): field->Celsius scale, elevation->hill
## fraction, rain->flora scale, river/brook split, aquifer layer
## placement, vein counts, flux position, evil/good flora rates,
## fauna pools, cavern thickness.

const SiteSel = preload("res://scripts/site_selection.gd")

const GENUINE: Dictionary = {
	"local_48x48_evidenced": true,
	"readout_column_evidenced": true,
	"finder_facts_honoured_evidenced": true,
	"surroundings_axes_evidenced": true,
	"depth_tokens_evidenced": true,
	"temp_scale_evidenced": false,
	"hill_fraction_evidenced": false,
	"relief_range_evidenced": false,
	"vein_counts_evidenced": false,
	"fauna_pools_evidenced": false,
}

# World biome key -> [primary SimWorld biome id, secondary id].
# Ids: 1 grassland 2 riverbank 3 highland 9 forest 10 savanna
# 11 desert 12 badlands 13 tundra 14 glacier.
const BIOME_IDS: Dictionary = {
	"temperate_grassland": [1, 10], "riverbank": [1, 2],
	"dense_forest": [9, 1], "savanna": [10, 1],
	"desert": [11, 12], "badlands": [12, 11],
	"tundra": [13, 14], "glacier": [14, 13],
	"highland_ridge": [3, 1], "mountain": [3, 13],
	"swamp": [9, 2], "ocean": [2, 1],
}

## Build the embark profile from a Step 2 world section + chosen
## region tile + Step 5 depth values. Deterministic: same section
## and tile always give the same profile.
static func profile(section: Dictionary, reg_x: int, reg_y: int,
		depth: Dictionary = {}) -> Dictionary:
	if not SiteSel.has_fields(section):
		return {}
	var b: Dictionary = SiteSel.bundle(section)
	var r: Dictionary = SiteSel.readout(b, reg_x, reg_y)
	var t: Dictionary = r["tile"]
	var g: Dictionary = r["geology"]
	var biome: String = str(t["biome"])
	var ids: Array = BIOME_IDS.get(biome, [1, 10])
	var temp_f: int = int(t["temperature"])
	var rain: int = int(t["rainfall"])
	var drain: int = int(t["drainage"])
	var elev: int = int(t["elevation"])
	var evil_f: int = int(t["evil"])
	var sav: int = int(t["savagery"])
	var alignment: String = "good" if evil_f < 33 else \
		("evil" if evil_f > 66 else "neutral")
	# Site-specific relief: gradient mapping REFUTED by staged
	# census (audit19-gradient-relief: 19 sites stratified by
	# 3x3 elevation gradient, r=-0.02 range / -0.01 pstdev;
	# interim formula worse than constant median). Relief is
	# sub-tile terrain at the rect: same tile, rect moved,
	# range 2->9. Draw range deterministically seeded by
	# (world seed, tile) from empirical distribution over 26
	# staged 4x4 sites {1:1,2:2,3:5,4:9,5:3,6:1,7:3,8:2},
	# pstdev per-range staged means, +2 when rect has river
	# (river-in-rect mean range 7.33 vs 3.75 without).
	# PARTIAL: exact genuine generator UNKNOWN,
	# relief_range_evidenced stays false.
	var elev_lo: int = elev
	var elev_hi: int = elev
	for oy in range(-1, 2):
		for ox in range(-1, 2):
			var nt: Dictionary = SiteSel.tile(b, reg_x + ox, reg_y + oy)
			elev_lo = mini(elev_lo, int(nt["elevation"]))
			elev_hi = maxi(elev_hi, int(nt["elevation"]))
	var elev_grad: int = elev_hi - elev_lo
	var seed_val: int = int(b.get("seed", 1337))
	# Rect position is a genuine relief input (staged controls:
	# same tile g13 rect (7,12)->(0,0)/(12,0)/(6,6) range
	# 2->6/5/9, pstdev 0.12->1.10/1.14/1.91; repeat at same
	# rect bit-identical). Rect defaults preserve legacy draw.
	var rect_x: int = int(depth.get("rect_x", 0))
	var rect_y: int = int(depth.get("rect_y", 0))
	var rect_w: int = int(depth.get("rect_w", 4))
	var rect_h: int = int(depth.get("rect_h", 4))
	var draw: int = absi((seed_val * 1442695041 + reg_x * 374761393 \
		+ reg_y * 668265263 + rect_x * 2246822519 \
		+ rect_y * 3266489917 + rect_w * 668265263 \
		+ rect_h * 374761393 + 2246822519) & 0x7FFFFFFF) % 26
	var relief_range: int = 8
	for pair in [[1, 1], [3, 2], [8, 3], [17, 4], [20, 5], [21, 6], [24, 7], [26, 8]]:
		if draw < int(pair[0]):
			relief_range = int(pair[1]); break
	# No river bump from the readout line alone: staged sites
	# all had a watercourse readout, flat ones included; the
	# named watercourse need not cross the rect (audit19
	# gradient-relief). River-in-rect bump only once rect
	# crossing is actually known.
	if biome in ["tundra", "glacier"]:
		relief_range = 1 # staged tundra flat single level
	var pstdev_by_range: Dictionary = {1: 0.0, 2: 0.216, 3: 0.383, 4: 0.602,
		5: 0.892, 6: 1.245, 7: 1.124, 8: 1.825} # pooled n=41 audit19h
	var relief_pstdev: float = float(pstdev_by_range.get(relief_range, 0.65))
	# River fact from geology; brook = small/high/dry watercourse.
	var river_kind: String = "none"
	if bool(g["river"]):
		river_kind = "brook" if (elev >= 180 or rain < 55) else "river"
	return {
		"biome": biome,
		"biome_label": str(r["biome_label"]),
		"primary_biome_id": int(ids[0]),
		"secondary_biome_id": int(ids[1]),
		"elevation": elev, "temperature_field": temp_f,
		# Interim scale: field 0..100 -> -20..45 C.
		"temp_c": -20.0 + float(temp_f) * 0.65,
		"rainfall": rain, "drainage": drain,
		"savagery": sav, "evil": evil_f, "alignment": alignment,
		"surroundings": str(r["surroundings_label"]),
		"trees": str(r["trees_label"]),
		"soil": int(g["soil"]), "clay": bool(g["clay"]),
		"shallow_clay": bool(g["shallow_clay"]),
		"flux": bool(g["flux"]),
		"shallow_metals": int(g["shallow_metals"]),
		"deep_metals": int(g["deep_metals"]),
		"aquifer": int(g["aquifer"]),
		"river_kind": river_kind,
		# Interim: elevation 100 (sea level) flat -> 300+ mostly hill.
		"hill_fraction": clampf(float(elev - 130) / 220.0, 0.0, 0.85),
		"elevation_gradient": elev_grad,
		"relief_range": relief_range,
		"relief_pstdev": relief_pstdev,
		"relief_rd_rect_pstdev": maxf((float(relief_range) - 2.0) / 2.56, 0.0),
		"rect_x": rect_x, "rect_y": rect_y,
		"rect_w": rect_w, "rect_h": rect_h,
		# Interim: rain scales flora; trees label caps it.
		"flora_scale": _flora_scale(rain, str(r["trees_label"])),
		"ponds": rain >= 55 and drain <= 45 and river_kind == "none",
		"fauna_pool": fauna_pool(biome, alignment, sav),
		"sky_levels": int(depth.get("sky_levels", 15)),
		"cavern_levels": int(depth.get("cavern_levels", 3)),
		"magma_levels": int(depth.get("magma_levels", 2)),
		"underworld_levels": int(depth.get("underworld_levels", 2)),
		"stone_levels": int(depth.get("stone_levels", 4)),
	}

static func _flora_scale(rain: int, trees: String) -> float:
	var s: float = clampf(0.35 + float(rain) / 90.0, 0.35, 1.45)
	match trees:
		"None": return 0.0
		"Scarce": return minf(s, 0.45)
		"Sparse": return minf(s, 0.8)
		"Heavily Forested": return maxf(s, 1.25)
	return s

## Wildlife pool by biome/alignment/savagery. Species ids must exist
## in CreatureTable; gate asserts that. Composition interim.
static func fauna_pool(biome: String, alignment: String,
		savagery: int) -> Array:
	var pool: Array = []
	match biome:
		"mountain", "highland_ridge":
			pool = ["mountain_kea", "mountain_goat"]
		"tundra", "glacier":
			pool = ["timber_wolf", "mountain_goat"]
		"desert", "badlands":
			pool = ["honey_badger"]
		_:
			pool = ["honey_badger", "timber_wolf"]
	if savagery > 66 and "timber_wolf" not in pool:
		pool.append("timber_wolf")
	if alignment == "evil" and "honey_badger" not in pool:
		pool.append("honey_badger")
	return pool
