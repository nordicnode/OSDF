class_name EmbarkTransform
extends RefCounted
## Prompt 3.2 sole owner: embark-to-fortress transform.
## Genuine evidence: d_init.txt [EMBARK_RECTANGLE:4:4], numbers 2 to 16;
## staged genuine fort map 192x192 (4x4 embark tiles), DFHack census
## batch 0/8. Ratio 48, local (0,0) north-west, +x east/+y south, no
## y-flip, half-open edge ownership and surface-z rule are interim,
## candidate, project-chosen, non-classic behind
## VRF-3.2-embark-transform (owner 3.2, deadline before 42.13).
## Consumers cite these equations, never re-derive. PARTIAL while open.
const EG = preload("res://scripts/embark_geometry.gd")
const TILES := EmbarkGeometry.TILES_PER_EMBARK_TILE
const VERIFY_ROW := "VRF-3.2-embark-transform"
const INTERIM := "interim candidate project-chosen non-classic PARTIAL"

static func in_domain(fx: int, fy: int, ew: int, eh: int) -> bool:
	return fx >= 0 and fy >= 0 and fx < TILES * ew and fy < TILES * eh

# Fortress -> embark + local. Out of domain returns {}: never clamped,
# wrapped or mirrored; caller handles by its own printed rule.
static func fortress_to_embark(fx: int, fy: int, ew: int, eh: int) -> Dictionary:
	if not in_domain(fx, fy, ew, eh): return {}
	return {"ex": fx / TILES, "ey": fy / TILES,
		"lx": fx % TILES, "ly": fy % TILES, "fx": fx, "fy": fy}

static func embark_to_fortress(ex: int, ey: int, lx: int, ly: int, ew: int, eh: int) -> Dictionary:
	if ex < 0 or ey < 0 or ex >= ew or ey >= eh: return {}
	if lx < 0 or ly < 0 or lx >= TILES or ly >= TILES: return {}
	return {"fx": ex * TILES + lx, "fy": ey * TILES + ly,
		"ex": ex, "ey": ey, "lx": lx, "ly": ly}

# Non-square / world-edge: equations unchanged, domain shrinks, embark
# north-west fortress tile is (0,0), never offset to centre (interim).
static func origin_offset() -> Vector2i:
	return Vector2i.ZERO

# Z: x/y identical every level, no per-level offset/rotation/mirror.
# Surface index from Prompt 3.1/38.2 extent; elevation changes which z
# is surface at an x/y, never the x/y mapping. Worked example: embark
# tiles (0,0) surface index s and (1,0) surface s+2 (two levels higher
# ground): fortress (47,0) and (48,0) are adjacent, owners (0,0)/(1,0),
# surface z differs by 2, x/y continuity unbroken.
static func surface_index(ext: Dictionary) -> int:
	return EG.surface_index(ext)

static func convert_location(fx: int, fy: int, fz: int, ew: int, eh: int, ext: Dictionary) -> Dictionary:
	# x/y and z convert together; keeping a foreign-frame z is a defect,
	# so z must be addressable in this frame or the whole convert fails.
	var xy := fortress_to_embark(fx, fy, ew, eh)
	if xy.is_empty() or not EG.is_addressable(fz, ext): return {}
	xy["fz"] = fz
	xy["z_class"] = EG.level_class(fz, ext)
	xy["surface_offset"] = fz - surface_index(ext)
	return xy

static func worked_example() -> Dictionary:
	return {"west_edge": fortress_to_embark(47, 0, 4, 4),
		"east_edge": fortress_to_embark(48, 0, 4, 4),
		"corner_se": fortress_to_embark(191, 191, 4, 4),
		"inverse_se": embark_to_fortress(3, 3, 47, 47, 4, 4)}
