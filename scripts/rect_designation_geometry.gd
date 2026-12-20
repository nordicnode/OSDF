extends RefCounted
## Prompt 9.4 sole owner: rectangle designation geometry — inclusive
## corners, drag normalisation, embark-edge clamping. ADMT-rect
## (2.4), 9.3 ignorance, 6.12 viewport, 6.14 fixture cited, never
## restated. Genuine pins: interface.txt D_DESIGNATE KEY:d;
## designations capture "d: Mine", "x: Remove Designation",
## "Enter: Designate", "ESC: Done", no rectangle/count/readout
## visible. Geometry itself unevidenced. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VRF-9.4-rect-geometry"]
const GENUINE := {
	"designate_key_d": true,
	"menu_mine_remove_enter_esc": true,
	"rectangle_geometry_evidenced": false,
	"dimension_readout_evidenced": false,
	"cancel_fate_evidenced": false,
}
## Interim rulings, verbatim: corners inclusive both axes; four
## drag directions identical set; per-axis clamp to embark bounds,
## never wrap/mirror/padding; entirely-outside = empty set, empty
## form; release outside map designates clamped rectangle; cancel
## mid-drag designates nothing; shown count excludes unrevealed
## (9.3 entitled-only cited); maximum size none, whole embark
## allowed; removal designations identical geometry; z fixed,
## no multi-z mode printed.
const CASES := ["down_right", "down_left", "up_right", "up_left",
	"single_tile", "past_east", "past_west", "past_north",
	"past_south", "past_corner", "entirely_outside",
	"release_outside", "cancel_mid_drag", "over_unrevealed",
	"whole_embark", "removal"]

static func census() -> Array:
	var rows := []
	for c in CASES:
		rows.append(table_row(c))
	return rows

static func table_row(case_name: String) -> Dictionary:
	if case_name not in CASES:
		return {"ok": false, "reason": "unknown case"}
	return {
		"ok": true, "case": case_name,
		"tuple": "ADMT-rect 2.4 cited; 9.3 ignorance cited; " +
			"6.12 viewport cited; 6.14 fixture cited",
		"geometry": "corners inclusive both axes, count " +
			"(|dx|+1) by (|dy|+1) before clamp/validity, " +
			"z fixed, interim",
		"normalisation": "four drag directions identical set, " +
			"preview/readout/final normalised alike, interim",
		"clamp": "per-axis clamp to embark bounds, never wrap, " +
			"mirror or padding; clamped tiles uncounted and " +
			"unremembered, interim",
		"fate": "release outside designates clamped rectangle; " +
			"cancel designates nothing; entirely outside is " +
			"the empty set with empty form, interim",
		"count": "shown count excludes unrevealed, identical in " +
			"readout, tile count and confirmation (9.3 cited), " +
			"interim; maximum size none, interim",
		"hazards": "repaired-interim: exclusive corner, " +
			"direction-dependent set, wrap past edge, silent " +
			"size cap, count leaking unrevealed contents are " +
			"all repaired, labelled interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Pure geometry. bounds = [min_x, min_y, max_x, max_y] inclusive.
## Returns normalised clamped rectangle or empty.
static func rect(x1: int, y1: int, x2: int, y2: int,
		bounds: Array, z: int) -> Dictionary:
	if bounds.size() != 4:
		return {"ok": false, "reason": "bounds must be 4 values"}
	var lo_x := maxi(mini(x1, x2), int(bounds[0]))
	var hi_x := mini(maxi(x1, x2), int(bounds[2]))
	var lo_y := maxi(mini(y1, y2), int(bounds[1]))
	var hi_y := mini(maxi(y1, y2), int(bounds[3]))
	if lo_x > hi_x or lo_y > hi_y:
		return {"ok": true, "empty": true, "tiles": [],
			"width": 0, "height": 0, "count": 0, "z": z,
			"form": "empty"}
	var tiles := []
	for y in range(lo_y, hi_y + 1):
		for x in range(lo_x, hi_x + 1):
			tiles.append([x, y, z])
	return {"ok": true, "empty": false, "tiles": tiles,
		"width": hi_x - lo_x + 1, "height": hi_y - lo_y + 1,
		"count": tiles.size(), "z": z, "form": "rectangle"}

## Shown count: entitled tiles only (9.3 cited), hidden ignored.
static func shown_count(entitled_tiles: int,
		_unrevealed_tiles: int) -> int:
	return entitled_tiles

## Drag fate: release designates clamped rect, cancel nothing.
static func fate(action: String) -> Dictionary:
	match action:
		"release", "release_outside":
			return {"ok": true, "designate": "clamped_rectangle"}
		"cancel":
			return {"ok": true, "designate": "nothing"}
		_:
			return {"ok": false, "reason": "unknown action"}
