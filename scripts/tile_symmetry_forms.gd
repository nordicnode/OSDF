extends RefCounted

## Prompt 2.16: tile symmetry forms. Orthogonal
## adjacency is reciprocal; ramps, stairs, doors,
## fortifications and diagonal corner-cutting may
## permit, cost or show differently by direction and
## height sign. Instantiates Prompt 70.39 symmetry
## template (cited, never redefined); registers
## 140.24/444.21 by label only. Host 2.15 cited,
## restated none; neighbours 2.7/2.8/2.9 cited, not
## re-audited.
## PARTIAL naming VERIFY-44.16-2-16-symmetry: genuine
## 0.47.05 init/interface names only ramp/stair/door/
## fortification construction and designation binds,
## track-ramp glyph tokens and [PATH_COST:1:2:5:25],
## no symmetry, reciprocity, one-way, corner-cut,
## mirrored-map or height-sign rule; all rows
## interim/project-chosen/non-classic.

const VERIFY_ROW := "VERIFY-44.16-2-16-symmetry"
const SURFACES := ["orthogonal_pair", "ramp_pair",
	"stair_pair", "door_pair", "fortification_pair",
	"diagonal_corner_pair"]
const DIRECTION_FORMS := ["reciprocal", "one_way",
	"asymmetric_cost", "asymmetric_visibility",
	"mirrored_map_equivalent", "height_sign_convention"]
# Height sign rowed once: +z is up. A ramp/stair high
# side sits exactly one z above its low side.
const Z_UP := 1
const REQUIRED_FIELDS := ["id", "surface",
	"direction_form", "subject_class", "applicability",
	"side_a", "side_b", "forward_rule", "reverse_rule",
	"back_reference", "reciprocal_obligation",
	"rendering_side_a", "rendering_side_b",
	"forward_permission", "reverse_permission",
	"forward_cost", "reverse_cost",
	"forward_visibility", "reverse_visibility",
	"height_sign", "mirror_rule", "persistence",
	"verify_id", "interim_label", "hazard_ruling"]

# Applicability per surface/form; impossible rows
# print their reason and are never merged with a
# neighbouring form.
const APPLICABILITY := {
	"orthogonal_pair": {
		"reciprocal": "applicable",
		"one_way": "impossible: open floor pair carries no directional feature",
		"asymmetric_cost": "applicable: entered-tile traffic cost differs by direction",
		"asymmetric_visibility": "impossible: open floor sight is reciprocal",
		"mirrored_map_equivalent": "applicable",
		"height_sign_convention": "impossible: same z, no height sign"},
	"ramp_pair": {
		"reciprocal": "applicable: complete ramp with landing",
		"one_way": "applicable: drop ramp, descend only",
		"asymmetric_cost": "applicable: ascend costs more than descend",
		"asymmetric_visibility": "impossible: sight over ramp is reciprocal",
		"mirrored_map_equivalent": "applicable: mirror swaps high/low sides",
		"height_sign_convention": "applicable: high side is z+1"},
	"stair_pair": {
		"reciprocal": "applicable: up/down stair pair",
		"one_way": "applicable: up-only or down-only stair",
		"asymmetric_cost": "applicable",
		"asymmetric_visibility": "impossible: stair sight is reciprocal",
		"mirrored_map_equivalent": "applicable",
		"height_sign_convention": "applicable: high side is z+1"},
	"door_pair": {
		"reciprocal": "applicable: unlocked door",
		"one_way": "applicable: locked one-way door",
		"asymmetric_cost": "impossible: door cost equal both ways; only permission is asymmetric",
		"asymmetric_visibility": "impossible: door sight is reciprocal even when movement is one-way",
		"mirrored_map_equivalent": "applicable",
		"height_sign_convention": "impossible: same z, no height sign"},
	"fortification_pair": {
		"reciprocal": "impossible: fortification passes neither way",
		"one_way": "impossible: fortification passes neither way, not one way",
		"asymmetric_cost": "impossible: no passage, no passage cost",
		"asymmetric_visibility": "applicable: sight through fortification rowed apart from movement",
		"mirrored_map_equivalent": "applicable",
		"height_sign_convention": "impossible: same z, no height sign"},
	"diagonal_corner_pair": {
		"reciprocal": "applicable: both flanks open",
		"one_way": "impossible: corner judged by same flanks both ways",
		"asymmetric_cost": "applicable: entered-tile cost differs by direction",
		"asymmetric_visibility": "applicable: corner sight rowed apart from movement",
		"mirrored_map_equivalent": "applicable: flanks swap under mirror",
		"height_sign_convention": "impossible: same z, no height sign"},
}

# Pair variants. Forward is A->B, reverse is B->A.
# Costs are entered-tile costs; -1 means refused, no
# cost charged. high_side names the z+1 side or none.
const VARIANTS := {
	"orthogonal_pair/open": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 2, "reverse_cost": 2,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "none", "facing": "east"},
	"orthogonal_pair/traffic": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 1, "reverse_cost": 5,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "none", "facing": "east"},
	"ramp_pair/complete": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 3, "reverse_cost": 2,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "b", "facing": "east"},
	"ramp_pair/drop": {
		"forward_permission": false, "reverse_permission": true,
		"forward_cost": -1, "reverse_cost": 2,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "b", "facing": "east"},
	"stair_pair/updown": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 2, "reverse_cost": 2,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "b", "facing": "east"},
	"stair_pair/up_only": {
		"forward_permission": true, "reverse_permission": false,
		"forward_cost": 2, "reverse_cost": -1,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "b", "facing": "east"},
	"door_pair/unlocked": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 2, "reverse_cost": 2,
		"forward_visibility": false, "reverse_visibility": false,
		"high_side": "none", "facing": "east"},
	"door_pair/locked_one_way": {
		"forward_permission": true, "reverse_permission": false,
		"forward_cost": 2, "reverse_cost": -1,
		"forward_visibility": false, "reverse_visibility": false,
		"high_side": "none", "facing": "east"},
	"fortification_pair/standing": {
		"forward_permission": false, "reverse_permission": false,
		"forward_cost": -1, "reverse_cost": -1,
		"forward_visibility": true, "reverse_visibility": false,
		"high_side": "none", "facing": "east"},
	"diagonal_corner_pair/open": {
		"forward_permission": true, "reverse_permission": true,
		"forward_cost": 2, "reverse_cost": 2,
		"forward_visibility": true, "reverse_visibility": true,
		"high_side": "none", "facing": "southeast"},
	"diagonal_corner_pair/flank_blocked": {
		"forward_permission": false, "reverse_permission": false,
		"forward_cost": -1, "reverse_cost": -1,
		"forward_visibility": true, "reverse_visibility": false,
		"high_side": "none", "facing": "southeast"},
}


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in DIRECTION_FORMS:
			var app := String(APPLICABILITY[surface][form])
			var is_imp := app.begins_with("impossible")
			if is_imp:
				impossible += 1
			rows.append({
				"id": surface + "/" + form,
				"surface": surface, "direction_form": form,
				"subject_class": "tile pair",
				"applicability": app,
				"side_a": "tile A", "side_b": "tile B",
				"forward_rule": "refused: " + app if is_imp else "A->B permission/cost/visibility as variant rows",
				"reverse_rule": "refused: " + app if is_imp else "B->A permission/cost/visibility rowed separately, never assumed from forward",
				"back_reference": "each side names its pair and direction form",
				"reciprocal_obligation": "none beyond the rowed form; reciprocal never merged with one-way" if form != "reciprocal" else "A enters B iff B enters A",
				"rendering_side_a": "look text states forward permission/cost from A",
				"rendering_side_b": "look text states reverse permission/cost from B",
				"forward_permission": "rowed per variant",
				"reverse_permission": "rowed per variant",
				"forward_cost": "entered-tile cost, -1 refused",
				"reverse_cost": "entered-tile cost, -1 refused",
				"forward_visibility": "rowed apart from movement",
				"reverse_visibility": "rowed apart from movement",
				"height_sign": "+z is up; high side z+1" if form == "height_sign_convention" and not is_imp else "no height sign on this row",
				"mirror_rule": "mirror swaps sides and forward/reverse; paths identically" if form == "mirrored_map_equivalent" else "mirror swaps sides; see mirrored row",
				"persistence": "save/load/retire/mode-transfer verbatim, never symmetrised",
				"verify_id": VERIFY_ROW,
				"interim_label": "interim project-chosen non-classic",
				"hazard_ruling": "repaired interim: access reciprocating contrary to rows, corner rule differing by orientation unrowed, mirrored map pathing differently all refused"})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		for f in REQUIRED_FIELDS:
			if not row.has(f) or String(row[f]) == "":
				errors.append("missing " + f + " " + row["id"])
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		if row["verify_id"] != VERIFY_ROW:
			errors.append("verify " + row["id"])
	if c["rows"].size() != SURFACES.size() * DIRECTION_FORMS.size():
		errors.append("row count")
	# Reciprocal and one-way never collapse: at least
	# one surface rows each form applicable, and the
	# fortification rows neither.
	var forms_ok := {}
	for row in c["rows"]:
		if not String(row["applicability"]).begins_with("impossible"):
			forms_ok[row["direction_form"]] = true
	for form in DIRECTION_FORMS:
		if not forms_ok.has(form):
			errors.append("form never applicable " + form)
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func make_pair(surface: String,
		variant: String) -> Dictionary:
	var key := surface + "/" + variant
	if not VARIANTS.has(key):
		return {"ok": false, "error": "unrowed pair " + key}
	var p: Dictionary = VARIANTS[key].duplicate()
	p["surface"] = surface
	p["variant"] = variant
	return {"ok": true, "pair": p}


static func traverse(pair: Dictionary,
		direction: String) -> Dictionary:
	if direction not in ["forward", "reverse"]:
		return {"ok": false, "error": "unrowed direction"}
	var perm := bool(pair[direction + "_permission"])
	return {"ok": true, "permitted": perm,
		"cost": int(pair[direction + "_cost"]) if perm else -1,
		"reason": "none" if perm else "refused by rowed direction form"}


static func visibility(pair: Dictionary,
		direction: String) -> Dictionary:
	if direction not in ["forward", "reverse"]:
		return {"ok": false, "error": "unrowed direction"}
	return {"ok": true,
		"visible": bool(pair[direction + "_visibility"])}


static func is_reciprocal(pair: Dictionary) -> bool:
	return bool(pair["forward_permission"]) \
		== bool(pair["reverse_permission"]) \
		and bool(pair["forward_permission"])


static func is_one_way(pair: Dictionary) -> bool:
	return bool(pair["forward_permission"]) \
		!= bool(pair["reverse_permission"])


# An asymmetric inverse is not an exact undo: undo is
# exact only when both directions permit at equal cost.
static func exact_undo(pair: Dictionary) -> bool:
	return is_reciprocal(pair) \
		and int(pair["forward_cost"]) \
		== int(pair["reverse_cost"])


static func round_trip_cost(pair: Dictionary) -> int:
	if not is_reciprocal(pair):
		return -1
	return int(pair["forward_cost"]) \
		+ int(pair["reverse_cost"])


# Diagonal corner rule, interim: either flanking tile
# blocked refuses the cut; judged by the same flanks
# entering and leaving, and the flanks swap (mirror)
# with the diagonal orientation.
static func corner_cut(flank_a_blocked: bool,
		flank_b_blocked: bool,
		direction: String) -> Dictionary:
	if direction not in ["forward", "reverse"]:
		return {"ok": false, "error": "unrowed direction"}
	var permitted := not flank_a_blocked \
		and not flank_b_blocked
	return {"ok": true, "permitted": permitted,
		"cost": 2 if permitted else -1}


# Mirror swaps sides: forward/reverse exchange,
# high side flips, facing mirrors east<->west and
# southeast<->southwest. A mirrored map paths
# identically: mirrored reverse == original forward.
static func mirror(pair: Dictionary) -> Dictionary:
	var p := pair.duplicate()
	p["forward_permission"] = pair["reverse_permission"]
	p["reverse_permission"] = pair["forward_permission"]
	p["forward_cost"] = pair["reverse_cost"]
	p["reverse_cost"] = pair["forward_cost"]
	p["forward_visibility"] = pair["reverse_visibility"]
	p["reverse_visibility"] = pair["forward_visibility"]
	match String(pair["high_side"]):
		"a":
			p["high_side"] = "b"
		"b":
			p["high_side"] = "a"
	match String(pair["facing"]):
		"east":
			p["facing"] = "west"
		"west":
			p["facing"] = "east"
		"southeast":
			p["facing"] = "southwest"
		"southwest":
			p["facing"] = "southeast"
	return p


# Rotation changes facing only; permission, cost,
# visibility and height sign are rotation-invariant.
static func rotate90(pair: Dictionary) -> Dictionary:
	var p := pair.duplicate()
	var order := ["east", "south", "west", "north"]
	var diag := ["southeast", "southwest", "northwest",
		"northeast"]
	if String(pair["facing"]) in order:
		p["facing"] = order[(order.find(
			String(pair["facing"])) + 1) % 4]
	elif String(pair["facing"]) in diag:
		p["facing"] = diag[(diag.find(
			String(pair["facing"])) + 1) % 4]
	return p


static func surface_text(pair: Dictionary,
		side: String) -> Dictionary:
	if side not in ["a", "b"]:
		return {"ok": false, "error": "unrowed side"}
	var dir := "forward" if side == "a" else "reverse"
	var t := traverse(pair, dir)
	var look := "%s %s: %s, cost %s, sight %s" % [
		pair["surface"], pair["variant"],
		"passable" if t["permitted"] else "refused",
		str(t["cost"]) if t["permitted"] else "none",
		"through" if visibility(pair, dir)["visible"]
			else "blocked"]
	if String(pair["high_side"]) != "none":
		look += ", high side " + String(pair["high_side"])
	return {"ok": true, "look": look}


static func serialize(pair: Dictionary) -> Dictionary:
	return {"surface": pair["surface"],
		"variant": pair["variant"],
		"forward_permission": pair["forward_permission"],
		"reverse_permission": pair["reverse_permission"],
		"forward_cost": pair["forward_cost"],
		"reverse_cost": pair["reverse_cost"],
		"forward_visibility": pair["forward_visibility"],
		"reverse_visibility": pair["reverse_visibility"],
		"high_side": pair["high_side"],
		"facing": pair["facing"]}


static func deserialize(data: Dictionary) -> Dictionary:
	var made := make_pair(String(data.get("surface", "")),
		String(data.get("variant", "")))
	if not bool(made["ok"]):
		return {"ok": false, "error": "unrowed pair in save"}
	var want: Dictionary = serialize(made["pair"])
	# Verbatim: a one-way pair symmetrised in save, a
	# flipped height sign or an invented cost refuses.
	for k in want:
		if data.get(k, null) != want[k]:
			return {"ok": false,
				"error": "forged: " + k + " differs from rowed variant"}
	return {"ok": true, "pair": want}
