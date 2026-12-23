class_name EmbarkTotalBound
extends RefCounted
## Prompt 3.3 sole owner: embark total-tile / allocation bound.
## Genuine evidence: d_init.txt "Numbers may run from 2 to 16",
## [EMBARK_RECTANGLE:4:4] (starting rectangle; in-screen resizing
## bound unevidenced). Tile ratio 48 cited Prompt 3.2; z extent cited
## Prompt 3.1/38.2 interim rows. No classic z maximum asserted.
## Coordinate/index widths, allocation-failure form and over-bound
## preset fate are interim, project-chosen, non-classic behind
## VRF-3.3-embark-total-tiles (owner 3.3, deadline before 3.1 embark
## consumers and 38.2/42.4 final form). PARTIAL while open.
const EG = preload("res://scripts/embark_geometry.gd")
const ET = preload("res://scripts/embark_transform.gd")
const AXIS_MIN := EG.CONFIG_AXIS_MIN # genuine d_init starting rectangle
const AXIS_MAX := EG.CONFIG_AXIS_MAX # genuine d_init starting rectangle
const VERIFY_ROW := "VRF-3.3-embark-total-tiles"
const INTERIM := "interim project-chosen non-classic PARTIAL"
# Interim bytes-per-tile estimate for allocation refusal only; never
# a classic constant, never used to shrink a chosen embark.
const BYTES_PER_TILE := 64

# Derived total: arithmetic from cited inputs only, never a free
# constant. Shape tuple disambiguates equal totals, different shapes.
static func derived_total(ew: int, eh: int, ext: Dictionary) -> Dictionary:
	var tw := ET.TILES * ew
	var th := ET.TILES * eh
	var zt := int(ext["total"])
	return {"embark_w": ew, "embark_h": eh, "tile_w": tw, "tile_h": th,
		"z_sky": int(ext["sky"]), "z_surface": int(ext["surface"]),
		"z_underground": int(ext["underground"]), "z_total": zt,
		"total_tiles": tw * th * zt,
		"shape": "%dx%d embark, %dx%dx%d tiles" % [ew, eh, tw, th, zt]}

static func largest_legal() -> Dictionary:
	# Max area (genuine axis max) x max interim z extent (3.1/38.2:
	# caverns 3, bottom 2, layer-1 roll +5). Changes only via inputs.
	return derived_total(AXIS_MAX, AXIS_MAX, EG.z_extent(3, 2, 5))

static func bits_needed(max_value: int) -> int:
	var bits := 0
	var v := max_value
	while v > 0:
		bits += 1
		v >>= 1
	return maxi(bits, 1)

# Width rows: GDScript int is signed 64-bit; required widths printed
# against derived maxima. One past max is refused, never wrapped,
# sign-flipped or truncated.
static func width_rows() -> Dictionary:
	var big := largest_legal()
	var rows := {}
	for axis in ["x", "y"]:
		var mx: int = int(big["tile_w"]) - 1
		rows[axis] = {"max": mx, "unsigned_bits": bits_needed(mx),
			"signed_bits": bits_needed(mx) + 1, "storage": "signed 64",
			"one_past": "refused at configuration time"}
	var zmax: int = int(big["z_total"]) - 1
	rows["z"] = {"max": zmax, "unsigned_bits": bits_needed(zmax),
		"signed_bits": bits_needed(zmax) + 1, "storage": "signed 64",
		"one_past": "refused at configuration time"}
	var imax: int = int(big["total_tiles"]) - 1
	rows["tile_index"] = {"max": imax, "unsigned_bits": bits_needed(imax),
		"signed_bits": bits_needed(imax) + 1, "storage": "signed 64",
		"one_past": "refused at configuration time"}
	return rows

static func tile_index(fx: int, fy: int, fz: int, ew: int, eh: int, ext: Dictionary) -> int:
	# -1 refusal sentinel; never wraps into a valid index.
	if not ET.in_domain(fx, fy, ew, eh): return -1
	if not EG.is_addressable(fz, ext): return -1
	var tw := ET.TILES * ew
	var th := ET.TILES * eh
	return (fz * th + fy) * tw + fx

static func refusal_message(ew: int, eh: int, ext: Dictionary, reason: String) -> String:
	# Interim printed form, project-chosen non-classic: names the
	# configuration; no partial world, no silent shrink.
	var d := derived_total(ew, eh, ext)
	return "Embark refused: %s (%s, %d tiles). No world created." % [
		reason, d["shape"], int(d["total_tiles"])]

# Configuration-time check, before any generation work. Over-bound
# presets get the same refusal, never clamped (interim ruling).
static func check_configuration(ew: int, eh: int, ext: Dictionary,
		alloc_budget_bytes: int = -1) -> Dictionary:
	if ew < AXIS_MIN or ew > AXIS_MAX or eh < AXIS_MIN or eh > AXIS_MAX:
		return {"ok": false, "stage": "configuration",
			"message": refusal_message(ew, eh, ext,
				"embark axis outside %d to %d" % [AXIS_MIN, AXIS_MAX]),
			"partial_world": false, "shrunk": false}
	var d := derived_total(ew, eh, ext)
	if alloc_budget_bytes >= 0 and int(d["total_tiles"]) * BYTES_PER_TILE > alloc_budget_bytes:
		return {"ok": false, "stage": "configuration",
			"message": refusal_message(ew, eh, ext,
				"configuration cannot be allocated"),
			"partial_world": false, "shrunk": false}
	return {"ok": true, "stage": "configuration", "derived": d,
		"partial_world": false, "shrunk": false}
