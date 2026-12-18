class_name EmbarkGeometry
extends RefCounted
## Prompt 3.1 sole owner: embark geometry + z-extent regression table.
## Geometry/table legs now; producer/surface legs deferred naming Prompts
## 71+ (embark flow) and 38.2 (formula pin). PARTIAL while rows open.
## Transform cited Prompt 3.2/a-N2 (1 embark tile = 48x48 fortress tiles,
## local (0,0) north-west, +x east/+y south, half-open edge ownership);
## revealed defaults cited Prompt 2.3/a-N1 census; ADMT Prompt 2.4 spatial
## words. No rival mapping/defaults table printed here.

const TILES_PER_EMBARK_TILE := 48
# Four denominator rows; non-square stated before run: 3x5 (W != H).
const SIZES: Array = [[1, 1], [4, 4], [16, 16], [3, 5]]
const NON_SQUARE := [3, 5]

# Z-extent interims cited by value from Prompt 38.2, unpinned leads behind
# VRF-38.2 rows, owner 38.2, deadline before Prompt 38.2 sends.
const LEVELS_ABOVE_GROUND := 15 # VRF-38.2-levels-above-ground
const LEVELS_ABOVE_LAYER_1 := 5 # VRF-38.2-levels-above-layer-1
const LEVELS_ABOVE_LAYER_2 := 1 # VRF-38.2-levels-above-layer-2
const LEVELS_ABOVE_LAYER_3 := 1 # VRF-38.2-levels-above-layer-3
const LEVELS_ABOVE_LAYER_4 := 1 # VRF-38.2-levels-above-layer-4
const LEVELS_ABOVE_LAYER_5 := 2 # VRF-38.2-levels-above-layer-5
const LEVELS_AT_BOTTOM := 1 # VRF-38.2-levels-at-bottom
const LAYER_1_INACCURACY := 5 # VRF-38.2-level-spacing-inaccuracy, this token only
# VRF-38.2-z-extent-composition: total = 15 + 1 surface + generated L1
# + 1 + 1 + 1 + 2 + 1 + present feature layers (caverns 0..3 + bottom 0..2)

const IDS: Array[String] = [
	"VRF-38.2-levels-above-ground", "VRF-38.2-levels-above-layer-1",
	"VRF-38.2-levels-above-layer-2", "VRF-38.2-levels-above-layer-3",
	"VRF-38.2-levels-above-layer-4", "VRF-38.2-levels-above-layer-5",
	"VRF-38.2-levels-at-bottom", "VRF-38.2-level-spacing-inaccuracy",
	"VRF-38.2-z-extent-composition", "VRF-3.2-embark-transform",
	"VRF-3.1-carried-verify-1", "VRF-3.1-deadline-self-1",
]

static func tile_dims(w: int, h: int) -> Vector2i:
	return Vector2i(TILES_PER_EMBARK_TILE * w, TILES_PER_EMBARK_TILE * h)

static func generated_layer_1(roll: int, requested: int = LEVELS_ABOVE_LAYER_1) -> int:
	# interim uniform integer -5..5, one roll per 16x16 region,
	# clamp minimum 0, maximum requested + 5
	return clampi(requested + clampi(roll, -LAYER_1_INACCURACY, LAYER_1_INACCURACY), 0, requested + LAYER_1_INACCURACY)

static func z_extent(caverns: int = 3, bottom_layers: int = 2, roll: int = 0) -> Dictionary:
	var gen := generated_layer_1(roll)
	var underground := gen + LEVELS_ABOVE_LAYER_2 + LEVELS_ABOVE_LAYER_3 \
		+ LEVELS_ABOVE_LAYER_4 + LEVELS_ABOVE_LAYER_5 + LEVELS_AT_BOTTOM \
		+ clampi(caverns, 0, 3) + clampi(bottom_layers, 0, 2)
	return {"sky": LEVELS_ABOVE_GROUND, "surface": 1, "underground": underground,
		"total": LEVELS_ABOVE_GROUND + 1 + underground, "generated_layer_1": gen}

# Cursor z: surface index = underground count (0 = bottommost allocated).
static func surface_index(ext: Dictionary) -> int:
	return int(ext["underground"])

static func clamp_z(z: int, ext: Dictionary) -> int:
	return clampi(z, 0, int(ext["total"]) - 1)

static func step_z(z: int, delta: int, ext: Dictionary) -> int:
	# clamps at both extremes: beyond-step changes nothing, never wraps
	return clamp_z(z + delta, ext)

static func is_addressable(z: int, ext: Dictionary) -> bool:
	return z >= 0 and z < int(ext["total"])

static func level_class(z: int, ext: Dictionary) -> String:
	var s := surface_index(ext)
	if z > s: return "sky"
	if z == s: return "surface"
	return "underground"

# Embark rectangle identity (r10-a-C4): serialised in site record at embark
# commit point, reloaded verbatim on reclaim/adventure entry, never
# re-derived from map bounds. Interim behind VRF-3.1-carried-verify-1.
static func make_site_record(world_x: int, world_y: int, w: int, h: int, ext: Dictionary) -> Dictionary:
	return {"world_x": world_x, "world_y": world_y, "embark_w": w, "embark_h": h,
		"tile_w": tile_dims(w, h).x, "tile_h": tile_dims(w, h).y,
		"z_total": int(ext["total"]), "z_sky": int(ext["sky"]),
		"z_underground": int(ext["underground"]),
		"edge_inflow": [], "entry_points": []}

static func serialize_site_record(r: Dictionary) -> Dictionary:
	return r.duplicate(true)

static func deserialize_site_record(d: Dictionary) -> Dictionary:
	# verbatim; missing identity fields fail closed (empty), never re-derive
	for k in ["world_x", "world_y", "embark_w", "embark_h", "z_total", "z_sky", "z_underground"]:
		if not d.has(k): return {}
	return d.duplicate(true)

static func rectangle_diff(a: Dictionary, b: Dictionary) -> Array[String]:
	var diffs: Array[String] = []
	for k in a.keys():
		if not b.has(k) or str(a[k]) != str(b[k]): diffs.append(k)
	for k in b.keys():
		if not a.has(k): diffs.append(k)
	return diffs
