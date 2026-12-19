class_name GeometryTextureControl
extends RefCounted
## Prompt 6.15 sole owner: geometry-Check
## texture control, successor to 6.13.
## Genuine evidence (audit-b-4-6): varied
## ground exists, defaults on, glyphs ,.`'
## and off-state periods only are pinned by
## genuine d_init.txt [VARIED_GROUND_TILES:YES].
## Seed, distribution and re-roll behaviour
## are unevidenced; this prompt makes no
## classic texture claim. Fixture discipline
## only, interim project-chosen non-classic
## behind VRF-6.15-geometry-texture-control.
## No live consumer rewired; geometry Checks
## citing 6.13 cite this owner. PARTIAL.
const VERIFY_ROW := "VRF-6.15-geometry-texture-control"
const INTERIM := "interim project-chosen non-classic PARTIAL"
## The one ruled control. The alternative is
## forbidden for geometry verdicts, not an
## implementation option.
const CONTROL := "mask_texture_cells_by_class"
const FORBIDDEN_CONTROL := "pin_texture_seed_only"
const TEXTURE_CLASSES := [
	"varied_ground", "unrevealed_noise",
	"flora_density_texture",
]
const GEOMETRY_CLASSES := [
	"frame", "menu", "map_boundary", "minimap_frame",
	"elevation_strip", "title", "footer",
]
## Knowledge-bearing cells are never maskable
## as texture, even if also textured.
const EXCLUDED_CLASSES := [
	"revealed_state", "announcement",
	"alert_indicator", "cursor",
]
## Printed interim thresholds. Below/above
## them a seed-swap control reports PARTIAL,
## never pass; empty geometry is a Reject.
const MIN_DIFFERING_TEXTURE_CELLS := 16
const MAX_MASKED_FRACTION := 0.60
const HAZARDS := [
	["one_differing_cell_passes_huge_capture",
		"repaired-interim"],
	["mask_swallows_nearly_every_cell",
		"repaired-interim"],
	["mask_hides_knowledge_bearing_cells",
		"repaired-interim"],
	["elapsed_ticks_diff_animated_cells",
		"repaired-interim"],
	["renamed_or_reided_fixture_passes_as_same",
		"repaired-interim"],
	["texture_seed_changes_geometry_verdict",
		"repaired-interim"],
]

static func classify(cell: Dictionary) -> String:
	var classes: Array = cell.get("classes", [])
	var has_texture := false
	var has_geometry := false
	for c in classes:
		if EXCLUDED_CLASSES.has(c):
			return "excluded_geometry"
		if TEXTURE_CLASSES.has(c):
			has_texture = true
		elif GEOMETRY_CLASSES.has(c):
			has_geometry = true
		else:
			return "unknown"
	if has_geometry:
		return "geometry"
	if has_texture:
		return "texture"
	return "unknown"

static func counts(cells: Array) -> Dictionary:
	var out := {"total": cells.size(), "texture": 0,
		"masked": 0, "geometry": 0, "excluded": 0,
		"unknown": 0, "masked_excluded": 0}
	for cell in cells:
		var kind := classify(cell)
		if kind == "texture":
			out["texture"] += 1
			out["masked"] += 1
		elif kind == "geometry":
			out["geometry"] += 1
		elif kind == "excluded_geometry":
			out["geometry"] += 1
			out["excluded"] += 1
			if bool(cell.get("masked", false)):
				out["masked_excluded"] += 1
		else:
			out["unknown"] += 1
	out["masked_fraction"] = 0.0 if cells.is_empty() \
		else float(out["masked"]) / float(cells.size())
	return out

static func _cell_key(cell: Dictionary) -> String:
	return str(int(cell.get("x", -1))) + "," \
		+ str(int(cell.get("y", -1)))

static func _cell_form(cell: Dictionary) -> String:
	return str(cell.get("glyph", "")) + "|" \
		+ str(cell.get("fg", "")) + "|" \
		+ str(cell.get("bg", ""))

## Anchor/geometry verdict: pure function of
## geometry and excluded cells only. Texture
## glyphs are deliberately never read here.
static func geometry_verdict(cells: Array) -> String:
	var parts: Array[String] = []
	for cell in cells:
		var kind := classify(cell)
		if kind == "geometry" \
				or kind == "excluded_geometry":
			parts.append(_cell_key(cell) + "=" \
				+ _cell_form(cell))
	parts.sort()
	return "|".join(parts)

static func _texture_map(cells: Array) -> Dictionary:
	var out := {}
	for cell in cells:
		if classify(cell) == "texture":
			out[_cell_key(cell)] = _cell_form(cell)
	return out

static func _identity(capture: Dictionary) -> Dictionary:
	var out := {}
	for e in capture.get("entities", []):
		out[str(e.get("stable_id", ""))] = \
			str(e.get("name", ""))
	return out

static func manifest_tuple(fixture_id: String,
		seed_a: int, seed_b: int, tick: int,
		entities: Array, negative_surface: String,
		negative_absent: String) -> Dictionary:
	return {
		"fixture_contract": "Prompt 6.14",
		"fixture_id": fixture_id,
		"control": CONTROL,
		"forbidden_control": FORBIDDEN_CONTROL,
		"texture_seeds": [seed_a, seed_b],
		"capture_tick": tick,
		"capture_paused": true,
		"elapsed_ticks_between_captures": 0,
		"identity_column": entities.duplicate(true),
		"negative_assertion": {
			"surface": negative_surface,
			"must_not_appear": negative_absent,
		},
		"process": {
			"stream": "cited Prompt 14.5, not restated",
			"unit": "per tile",
			"draw_count": "one texture form per tile",
			"draw_order": "tile identity, no sequential "
				+ "shared draw position (interim)",
			"distribution": "cited Prompts 6.7 and 6.9, "
				+ "not restated",
			"commitment": "fixture manifest before capture",
			"no_reroll": "texture is a function of pinned "
				+ "seed and tile identity; never re-rolled "
				+ "per frame, Tab toggle, resize or reload",
		},
		"min_differing_texture_cells":
			MIN_DIFFERING_TEXTURE_CELLS,
		"max_masked_fraction": MAX_MASKED_FRACTION,
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

## Compare two fixture captures. mode is
## "seed_swap" or "same_seed". Status is
## PASS_PARTIAL only when the control itself
## holds; the prompt stays PARTIAL while the
## VERIFY row is open.
static func compare(a: Dictionary, b: Dictionary,
		mode: String) -> Dictionary:
	var reasons: Array[String] = []
	var ca := counts(a.get("cells", []))
	var cb := counts(b.get("cells", []))
	if not a.has("tick") or not b.has("tick"):
		reasons.append("REJECT unrecorded capture tick")
	elif int(a["tick"]) != int(b["tick"]):
		reasons.append("REJECT nonzero elapsed ticks "
			+ str(int(b["tick"]) - int(a["tick"])))
	if not bool(a.get("paused", false)) \
			or not bool(b.get("paused", false)):
		reasons.append("REJECT capture not paused")
	if int(ca["geometry"]) == 0 \
			or int(cb["geometry"]) == 0:
		reasons.append("REJECT empty geometry residue")
	if int(ca["unknown"]) > 0 or int(cb["unknown"]) > 0:
		reasons.append("PARTIAL unknown cell class")
	if int(ca["masked_excluded"]) > 0 \
			or int(cb["masked_excluded"]) > 0:
		reasons.append("PARTIAL mask intersects "
			+ "excluded knowledge-bearing class")
	if float(ca["masked_fraction"]) \
			> MAX_MASKED_FRACTION \
			or float(cb["masked_fraction"]) \
			> MAX_MASKED_FRACTION:
		reasons.append("PARTIAL masked fraction above "
			+ str(MAX_MASKED_FRACTION))
	if _identity(a) != _identity(b):
		reasons.append("PARTIAL fixture identity mismatch "
			+ "(stable ID set or name form differs)")
	var ta := _texture_map(a.get("cells", []))
	var tb := _texture_map(b.get("cells", []))
	var differing := 0
	for k in ta:
		if not tb.has(k) or tb[k] != ta[k]:
			differing += 1
	for k in tb:
		if not ta.has(k):
			differing += 1
	if mode == "seed_swap":
		if int(a.get("seed", 0)) == int(b.get("seed", 0)):
			reasons.append("PARTIAL seed-swap seeds equal")
		if differing < MIN_DIFFERING_TEXTURE_CELLS:
			reasons.append("PARTIAL differing texture cells "
				+ str(differing) + " below minimum "
				+ str(MIN_DIFFERING_TEXTURE_CELLS))
	elif mode == "same_seed":
		if int(a.get("seed", 0)) != int(b.get("seed", 0)):
			reasons.append("PARTIAL same-seed seeds differ")
		if differing != 0:
			reasons.append("PARTIAL texture re-rolled at "
				+ "same seed, differing=" + str(differing))
	else:
		reasons.append("REJECT unknown compare mode " + mode)
	var va := geometry_verdict(a.get("cells", []))
	var vb := geometry_verdict(b.get("cells", []))
	if va != vb:
		reasons.append("PARTIAL geometry verdict differs "
			+ "(diff caught, not masked)")
	var status := "PASS_PARTIAL"
	for r in reasons:
		if r.begins_with("REJECT"):
			status = "REJECT"
			break
		status = "PARTIAL"
	return {
		"status": status,
		"reasons": reasons,
		"counts_a": ca,
		"counts_b": cb,
		"differing_texture_cells": differing,
		"geometry_equal": va == vb,
		"verdict_a": va,
		"verdict_b": vb,
		"seeds": [a.get("seed"), b.get("seed")],
		"tick": a.get("tick"),
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)
