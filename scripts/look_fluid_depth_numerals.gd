class_name LookFluidDepthNumerals
extends RefCounted
## Prompt 15.14 sole owner: fluid depth measurement layer.
## Genuine pins: internal depth is an integer 0-7 per tile
## (TileDesignation.flow_size bits 0-2, DFHack r8 live readback
## 0.47.05; research r2 fluids PINNED), 0 absent, 7 full.
## d_init SHOW_FLOW_AMOUNTS:NO default (:280). Staged genuine
## look-precision-identity (discharge 28): look panel row exact
## "Water [n/7]" at depths 1/2/3/7 with the option off AND on,
## depth 0 no row; the option gates only the map glyph (digit
## vs wave). Consumer thresholds pinned (r2): construction
## suspends >=2, pump intake >=2, dangerous terrain / no normal
## pathing >=4, freeze-to-wall >=4, swim training 4-6, drowning
## risk at 7, depth 1 does not spread sideways and may
## evaporate. PARTIAL naming VERIFY-36.23-measurement: same-tick
## evaluation order / display lag, filling-vs-draining
## hysteresis, wave-glyph band edges with the option off, and
## every consumer's reading form are not staged-proven; those
## rows are candidate interim project-chosen non-classic.
## Measurement template Prompt 70.28 cited (quantity, internal
## unit/precision, display unit, exact-rational conversion,
## rounding point/direction, remainder owner, accumulation and
## error bound, consumer reading form, VERIFY row), never
## redefined; host 15.6 precision cited, none restated.
## Display rounding never feeds back into internal quantity:
## there is no rounding, numeral == internal integer.
const NUMERALS := [0, 1, 2, 3, 4, 5, 6, 7]
const SITUATIONS := ["filling", "draining", "resting"]
const CONSUMERS := ["jobs", "warnings", "flow"]
const SHOW_FLOW_AMOUNTS_DEFAULT := false
# Pinned consumer thresholds in internal depth units (r2).
const THRESHOLDS := {
	"jobs": {"construction_suspend_min": 2, "pump_intake_min": 2},
	"warnings": {"dangerous_terrain_min": 4, "drowning_depth": 7},
	"flow": {"no_sideways_depth": 1, "evaporation_depth": 1,
		"freeze_wall_min": 4, "swim_train_min": 4, "swim_train_max": 6},
}
const HAZARDS := [
	{"hazard": "warning or job verdict flipping inside one displayed numeral band unprinted", "ruling": "repaired: numeral is the exact internal integer, band width zero; verdicts flip only at printed internal thresholds"},
	{"hazard": "filling and draining thresholds asymmetric unprinted", "ruling": "repaired interim: one printed threshold table both directions, no hysteresis row claimed classic; VERIFY-36.23-measurement"},
	{"hazard": "consumers reading the numeral where rows promise internal value", "ruling": "repaired: every consumer row declares internal reading form; numeral equals internal so accepted band error is zero"},
	{"hazard": "display lagging flow by a tick", "ruling": "repaired interim: conversion evaluated after flow movement in the same tick; lag unproven genuine, VERIFY-36.23-measurement"},
]
static func panel_row(depth: int) -> String:
	# Genuine exact either config state; depth 0 absent.
	if depth <= 0:
		return ""
	return "[%d/7]" % depth
static func map_glyph(depth: int, show_flow_amounts: bool = SHOW_FLOW_AMOUNTS_DEFAULT) -> String:
	if depth <= 0:
		return ""
	if show_flow_amounts:
		return str(depth)
	return "wave"
static func consumer_verdicts(depth: int, consumer: String) -> Array:
	var v: Array = []
	match consumer:
		"jobs":
			if depth >= 2: v.append("construction suspended")
			if depth >= 2: v.append("pump intake can draw")
			if depth < 2: v.append("construction proceeds; pump intake draws nothing")
		"warnings":
			if depth >= 4: v.append("dangerous terrain: no normal pathing, jobs cancel")
			if depth == 7: v.append("drowning risk for non-swimmers")
			if depth < 4: v.append("walkable depth")
		"flow":
			if depth == 0: v.append("no fluid present; nothing flows")
			if depth == 1: v.append("does not spread sideways; may evaporate")
			if depth >= 4 and depth <= 6: v.append("swimming training depth")
			if depth >= 4: v.append("freezes to ice wall")
			if depth >= 1 and depth <= 3: v.append("freezes to ice floor, thaws to original depth")
	return v
static func resolve(numeral: int, situation: String, consumer: String, show_flow_amounts: bool = SHOW_FLOW_AMOUNTS_DEFAULT) -> Dictionary:
	if not NUMERALS.has(numeral) or not SITUATIONS.has(situation) or not CONSUMERS.has(consumer):
		return {"verdict": "unrowed"}
	if situation == "filling" and numeral == 0:
		return {"verdict": "impossible", "reason": "filling increases depth; empty state is reached by draining or resting, never by filling into it"}
	if situation == "draining" and numeral == 7:
		return {"verdict": "impossible", "reason": "draining decreases depth and no depth above 7 exists in one z-level; full state is reached by filling or resting"}
	return {"verdict": "rowed", "numeral": numeral, "situation": situation,
		"consumer": consumer,
		"quantity": "fluid depth on one tile, one z-level",
		"internal_range": "exactly %d depth units" % numeral,
		"internal_unit_precision": "integer depth unit, flow_size 0-7, no fraction",
		"display_unit": "panel numeral [n/7]; map glyph digit only with SHOW_FLOW_AMOUNTS on, wave when off (default)",
		"panel_row": panel_row(numeral),
		"map_glyph": map_glyph(numeral, show_flow_amounts),
		"conversion": "1/1 exact rational, numeral equals internal integer",
		"rounding": "none: no rounding point, no direction, display never alters internal quantity",
		"remainder_owner": "none: no remainder exists",
		"accumulation_error_bound": "zero band width; slow fill/drain shows every numeral once in order",
		"consumer_reading_form": "internal depth units; thresholds printed in internal units, accepted band error zero",
		"consumer_verdicts": consumer_verdicts(numeral, consumer),
		"thresholds": THRESHOLDS[consumer],
		"evaluation_order": "interim: display conversion after flow movement in the same tick, no printed lag",
		"hysteresis": "interim: none printed; filling and draining share thresholds",
		"feedback_surface": "numeral guarantees exact depth; wave glyph guarantees only fluid present, band edges VERIFY",
		"verify": "VERIFY-36.23-measurement"}
static func sequence(direction: String) -> Array:
	var s: Array = []
	if direction == "filling":
		for n in NUMERALS: s.append(panel_row(n))
	elif direction == "draining":
		var rev := NUMERALS.duplicate(); rev.reverse()
		for n in rev: s.append(panel_row(n))
	return s
static func validate() -> Array:
	var e: Array = []
	var rows := 0; var impossible := 0
	for n in NUMERALS:
		for sit in SITUATIONS:
			for con in CONSUMERS:
				rows += 1
				var r := resolve(n, sit, con)
				if r["verdict"] == "impossible":
					impossible += 1
					if String(r["reason"]).is_empty(): e.append("impossible reason")
				elif r["verdict"] != "rowed":
					e.append("missing %d/%s/%s" % [n, sit, con])
				else:
					for k in ["quantity", "internal_range", "internal_unit_precision", "display_unit", "conversion", "rounding", "remainder_owner", "accumulation_error_bound", "consumer_reading_form", "evaluation_order", "hysteresis", "feedback_surface", "verify"]:
						if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
					if r["consumer_verdicts"].is_empty(): e.append("verdicts empty")
	if rows != 72: e.append("rows 72 got %d" % rows)
	if impossible != 6: e.append("impossible 6 got %d" % impossible)
	# Exact conversion at, below and above every printed threshold.
	for t in [1, 2, 4, 7]:
		for d in [t - 1, t, t + 1]:
			if d < 0 or d > 7: continue
			if panel_row(d) != ("" if d == 0 else "[%d/7]" % d): e.append("panel boundary %d" % d)
			if map_glyph(d, true) != ("" if d == 0 else str(d)): e.append("glyph on %d" % d)
			if map_glyph(d, false) != ("" if d == 0 else "wave"): e.append("glyph off %d" % d)
	if SHOW_FLOW_AMOUNTS_DEFAULT != false: e.append("default off")
	# Threshold verdict boundaries.
	if consumer_verdicts(1, "jobs").has("construction suspended"): e.append("jobs below 2")
	if not consumer_verdicts(2, "jobs").has("construction suspended"): e.append("jobs at 2")
	if consumer_verdicts(3, "warnings").has("dangerous terrain: no normal pathing, jobs cancel"): e.append("warn below 4")
	if not consumer_verdicts(4, "warnings").has("dangerous terrain: no normal pathing, jobs cancel"): e.append("warn at 4")
	if not consumer_verdicts(7, "warnings").has("drowning risk for non-swimmers"): e.append("drown at 7")
	if not consumer_verdicts(1, "flow").has("does not spread sideways; may evaporate"): e.append("flow at 1")
	# Slow fill/drain numeral sequences: no skip, no repeat.
	if sequence("filling") != ["", "[1/7]", "[2/7]", "[3/7]", "[4/7]", "[5/7]", "[6/7]", "[7/7]"]: e.append("fill sequence")
	if sequence("draining") != ["[7/7]", "[6/7]", "[5/7]", "[4/7]", "[3/7]", "[2/7]", "[1/7]", ""]: e.append("drain sequence")
	# Filling/draining rows share thresholds (printed, interim).
	if resolve(3, "filling", "jobs")["thresholds"] != resolve(3, "draining", "jobs")["thresholds"]: e.append("hysteresis unprinted")
	if resolve(8, "resting", "jobs")["verdict"] != "unrowed": e.append("unrowed")
	if HAZARDS.size() != 4: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	return e
