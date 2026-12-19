class_name EmbarkEdgeRounding
extends RefCounted
## Prompt 3.6 sole owner: measurement layer of the embark
## 48x48 transform — region/world coordinate conversion,
## fractional-overlap ownership, inverse transform and
## round-trip guarantee at edges and corners. Host geometry
## cited Prompt 3.2, scale-ratio contract cited Prompt 3.5,
## geometry ratios cited Prompt 42.13, measurement template
## cited Prompt 70.28 (not yet landed; rows print as labelled
## interim citing it); none restated or re-derived, no rival
## unit/rounding vocabulary minted, no private ratio baked in.
## Genuine evidence (audit-a-3-4): no genuine 0.47.05 text
## states fractional-overlap ownership, rounding direction or
## round-trip behaviour. Every row is candidate, interim,
## project-chosen, non-classic behind
## VERIFY-36.18-measurement; PARTIAL naming it and 70.28.
## Display rounding never feeds back into internal quantity.
## No live consumer rewired; consumers cite this owner.
const VERIFY_ROW := "VERIFY-36.18-measurement"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const TEMPLATE_CITATION := "measurement tuple cited Prompt 70.28 template, interim until it lands"
const HOST_CITATION := "host geometry cited Prompt 3.2, scale contract cited Prompt 3.5, ratios cited Prompt 42.13"
# One rounding rule for every consumer, interim: floor toward
# negative infinity on exact integer arithmetic, half-open
# [0,ratio) ownership; boundary tile owned by the floor side,
# never by iteration order.
const ROUNDING := "floor, half-open [0,ratio), boundary owned by floor side (interim)"
const FORMS := ["world", "region", "embark_local"]
const SITUATIONS := ["interior_tile", "edge_tile", "corner_tile",
	"straddling_region_boundary", "feature_crossing_boundary"]
const SURFACES := ["embark", "export", "legends"]
const HAZARDS := [
	["edge_tile_round_trips_to_different_local_tile", "repaired-interim"],
	["feature_crossing_boundary_shifts_one_tile_between_views", "repaired-interim"],
	["ownership_decided_by_iteration_order", "repaired-interim"],
	["exports_disagree_with_legends_coordinates", "repaired-interim"],
]

# Exact floor division for possibly negative numerators;
# ratio must be positive, refused otherwise (returns empty).
static func floor_div(n: int, ratio: int) -> Dictionary:
	if ratio <= 0:
		return {}
	var q := n / ratio
	if n % ratio != 0 and n < 0:
		q -= 1
	return {"quotient": q, "remainder": n - q * ratio}

# Fine -> coarse: coarse index plus remainder owned by the
# floor-side coarse tile. Remainder in [0,ratio).
static func to_coarse(fine: int, ratio: int) -> Dictionary:
	var d := floor_div(fine, ratio)
	if d.is_empty():
		return {}
	return {"coarse": d["quotient"], "remainder": d["remainder"],
		"remainder_owner": "floor-side coarse tile (interim)",
		"rounding": ROUNDING, "verify": VERIFY_ROW, "label": INTERIM}

# Coarse + remainder -> fine. Remainder outside [0,ratio)
# refused, never clamped or wrapped.
static func to_fine(coarse: int, remainder: int, ratio: int) -> Dictionary:
	if ratio <= 0 or remainder < 0 or remainder >= ratio:
		return {}
	return {"fine": coarse * ratio + remainder,
		"rounding": ROUNDING, "verify": VERIFY_ROW, "label": INTERIM}

# Round trip fine->coarse->fine is identity for every fine
# coordinate when remainder is carried; coarse-only inverse
# (remainder dropped) displaces by at most ratio-1, printed.
static func round_trip(fine: int, ratio: int) -> Dictionary:
	var c := to_coarse(fine, ratio)
	if c.is_empty():
		return {}
	var back := to_fine(c["coarse"], c["remainder"], ratio)
	var coarse_only := to_fine(c["coarse"], 0, ratio)
	return {"identity": back["fine"] == fine,
		"max_displacement_coarse_only": ratio - 1,
		"displacement_coarse_only": fine - coarse_only["fine"]}

# Repeated cycles idempotent: state after cycle 1 is fixed.
static func cycles(fine: int, ratio: int, count: int) -> Dictionary:
	if ratio <= 0 or count < 1:
		return {}
	var cur := fine
	for i in count:
		var c := to_coarse(cur, ratio)
		cur = to_fine(c["coarse"], c["remainder"], ratio)["fine"]
	return {"result": cur, "identity": cur == fine, "cycles": count}

# Full census: 3 coordinate forms x 5 situations, impossible
# combinations printed impossible, none omitted, no form
# inherits another's origin/rounding/ownership.
static func census() -> Array:
	var rows: Array = []
	for form in FORMS:
		for sit in SITUATIONS:
			# Interim: a world tile cannot straddle a region
			# boundary from inside itself; printed impossible.
			var impossible: bool = form == "world" and sit == "straddling_region_boundary"
			var surfaces := {}
			for s in SURFACES:
				surfaces[s] = "same coordinate, no one-tile displacement (interim)"
			rows.append({
				"form": form, "situation": sit,
				"verdict": "impossible" if impossible else "ruled",
				"quantity": form + " coordinate",
				"internal_unit": "whole tile, exact integer (interim)",
				"display_unit": "whole tile (interim)",
				"conversion_factor": "exact rational, ratio cited Prompt 42.13, not minted here",
				"origin": "cited Prompt 3.2 host origin, not restated",
				"orientation_effect": "none on rounding; floor is axis-symmetric (interim)",
				"rounding_point": "once, at conversion; intermediate region coordinate recomputed, never stored rounded (interim)",
				"rounding_direction": ROUNDING,
				"remainder_owner": "floor-side tile (interim)",
				"accumulation": "none; exact integer arithmetic, cycles idempotent",
				"error_bound": "0 with remainder carried; at most ratio-1 coarse-only, printed",
				"inverse": "coarse*ratio+remainder, remainder outside [0,ratio) refused",
				"round_trip": "identity every tile class with remainder carried",
				"consumer_reading_form": surfaces,
				"template": TEMPLATE_CITATION, "host": HOST_CITATION,
				"verify": VERIFY_ROW, "label": INTERIM,
			})
	return rows

static func hazards() -> Array:
	var out: Array = []
	for h in HAZARDS:
		out.append({"hazard": h[0], "ruling": h[1],
			"verify": VERIFY_ROW, "label": INTERIM})
	return out
