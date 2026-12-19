extends SceneTree
## Prompt 6.15 gate PASS PARTIAL: ruled mask
## control, counts/thresholds, excluded cells,
## paused same-tick captures, identity column,
## seed-swap negative control, same-seed
## reload/resize/Tab legs, verdict purity.
const Owner := preload(
	"res://scripts/geometry_texture_control.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)

func capture(seed: int, tick: int = 6150,
		paused: bool = true, name0: String = "Urist",
		boundary: String = "revealed",
		mask_excluded: bool = false,
		texture_only: bool = false) -> Dictionary:
	var cells: Array = []
	if not texture_only:
		# Geometry + excluded knowledge cells.
		for x in 20:
			cells.append({"x": x, "y": 0, "glyph": "-",
				"fg": 7, "bg": 0, "classes": ["frame"]})
			cells.append({"x": x, "y": 9, "glyph": " ",
				"fg": 7, "bg": 0,
				"classes": ["announcement"],
				"masked": mask_excluded})
		cells.append({"x": 0, "y": 1, "glyph": boundary,
			"fg": 7, "bg": 0,
			"classes": ["revealed_state", "varied_ground"],
			"masked": mask_excluded})
		cells.append({"x": 1, "y": 1, "glyph": "X",
			"fg": 14, "bg": 0, "classes": ["cursor"]})
		cells.append({"x": 2, "y": 1, "glyph": "S",
			"fg": 12, "bg": 0,
			"classes": ["alert_indicator"]})
	# Texture cells: deterministic seed+tile form.
	for y in range(2, 5):
		for x in 20:
			var v := posmod(seed * 31 + x * 17 + y * 13, 4)
			cells.append({"x": x, "y": y,
				"glyph": [".", ",", "'", "`"][v],
				"fg": 2, "bg": 0,
				"classes": ["varied_ground"]})
	return {"seed": seed, "tick": tick,
		"paused": paused, "cells": cells,
		"entities": [
			{"stable_id": 10, "name": name0},
			{"stable_id": 25, "name": "Bomrek"},
		]}

func _init() -> void:
	var a := capture(61501)
	var b := capture(61502)
	var swap: Dictionary = Owner.compare(a, b, "seed_swap")
	check(swap["status"] == "PASS_PARTIAL",
		"seed swap control holds " + str(swap["reasons"]))
	check(int(swap["differing_texture_cells"])
		>= Owner.MIN_DIFFERING_TEXTURE_CELLS,
		"differing above printed minimum")
	check(bool(swap["geometry_equal"]),
		"geometry verdict identical across seeds")
	for k in ["total", "texture", "masked",
			"geometry", "excluded", "masked_fraction"]:
		check(swap["counts_a"].has(k), "count printed " + k)
	check(float(swap["counts_a"]["masked_fraction"])
		<= Owner.MAX_MASKED_FRACTION, "masked fraction bound")
	# Verdict purity: texture change alone never
	# changes the geometry verdict.
	check(Owner.geometry_verdict(a["cells"])
		== Owner.geometry_verdict(b["cells"]),
		"verdict reads geometry only")
	# Same seed across reload / resize / Tab:
	# metadata differs, cells and tick do not.
	var reload := capture(61501)
	reload["window"] = "1600x900"
	reload["tab"] = "hidden"
	var same: Dictionary = Owner.compare(
		a, reload, "same_seed")
	check(same["status"] == "PASS_PARTIAL",
		"same-seed reload/resize/Tab identical")
	check(int(same["differing_texture_cells"]) == 0,
		"no re-roll at same seed")
	# One differing texture cell: PARTIAL, never pass.
	var one := capture(61501)
	var cells1: Array = one["cells"].duplicate(true)
	for c in cells1:
		if Owner.classify(c) == "texture":
			c["glyph"] = "?"
			break
	one["cells"] = cells1
	one["seed"] = 61502
	var one_res: Dictionary = Owner.compare(
		a, one, "seed_swap")
	check(one_res["status"] == "PARTIAL",
		"one-cell difference is PARTIAL")
	# Near-total mask: PARTIAL. Empty geometry: Reject.
	var masked := capture(61501, 6150, true, "Urist",
		"revealed", false, true)
	var mask_res: Dictionary = Owner.compare(
		masked, capture(61502, 6150, true, "Urist",
			"revealed", false, true), "seed_swap")
	check(mask_res["status"] == "REJECT",
		"empty geometry residue rejected")
	# Mask intersecting excluded class: PARTIAL named.
	var excl: Dictionary = Owner.compare(
		capture(61501, 6150, true, "Urist",
			"revealed", true),
		b, "seed_swap")
	check(excl["status"] == "PARTIAL"
		and "excluded" in str(excl["reasons"]),
		"excluded mask intersection named")
	# Boundary reveal inside masked region is
	# caught, not masked.
	var bound: Dictionary = Owner.compare(
		a, capture(61502, 6150, true, "Urist",
			"unrevealed"), "seed_swap")
	check(bound["status"] == "PARTIAL"
		and not bool(bound["geometry_equal"]),
		"boundary diff caught")
	# Tick discipline.
	check(Owner.compare(a, capture(61502, 6151),
		"seed_swap")["status"] == "REJECT",
		"nonzero elapsed ticks rejected")
	check(Owner.compare(a, capture(61502, 6150, false),
		"seed_swap")["status"] == "REJECT",
		"unpaused capture rejected")
	var no_tick := capture(61502)
	no_tick.erase("tick")
	check(Owner.compare(a, no_tick,
		"seed_swap")["status"] == "REJECT",
		"unrecorded tick rejected")
	# Renamed twin with identical geometry: PARTIAL.
	var renamed: Dictionary = Owner.compare(
		a, capture(61502, 6150, true, "Renamed"),
		"seed_swap")
	check(renamed["status"] == "PARTIAL"
		and "identity" in str(renamed["reasons"]),
		"renamed fixture not same scene")
	# Classification: both texture+excluded is
	# excluded geometry; unknown refused.
	check(Owner.classify({"classes":
		["varied_ground", "cursor"]})
		== "excluded_geometry", "both-class excluded")
	check(Owner.classify({"classes": ["bogus"]})
		== "unknown", "unknown class")
	# Manifest tuple completeness.
	var man: Dictionary = Owner.manifest_tuple(
		"geometry_6_15", 61501, 61502, 6150,
		a["entities"], "announcements", "hidden vampire")
	for k in ["fixture_contract", "control",
			"forbidden_control", "texture_seeds",
			"capture_tick", "identity_column",
			"negative_assertion", "process",
			"min_differing_texture_cells",
			"max_masked_fraction", "verify", "label"]:
		check(man.has(k) and str(man[k]) != "",
			"manifest " + k)
	check(man["control"] == Owner.CONTROL
		and man["forbidden_control"]
			== Owner.FORBIDDEN_CONTROL,
		"one ruled control, alternative forbidden")
	check("interim" in man["label"], "interim label")
	# Live texture functions: deterministic at
	# same seed+tile, differ across seeds.
	var diff_live := 0
	for y in 20:
		for x in 20:
			var g1 := BiomeTable.resolve_ground_glyph(
				x, y, 10, 61501, 2, true)
			var g1b := BiomeTable.resolve_ground_glyph(
				x, y, 10, 61501, 2, true)
			check(g1 == g1b, "ground no re-roll")
			if g1 != BiomeTable.resolve_ground_glyph(
					x, y, 10, 61502, 2, true):
				diff_live += 1
			check(VisibilityRules.sample_unrevealed_noise(
				x, y, 10, 61501)
				== VisibilityRules.sample_unrevealed_noise(
					x, y, 10, 61501), "noise no re-roll")
	check(diff_live >= Owner.MIN_DIFFERING_TEXTURE_CELLS,
		"live ground texture differs across seeds "
		+ str(diff_live))
	check(Owner.hazards().size() == 6, "hazards 6")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim", "hazard label")
	if fails == 0:
		print("verify_prompt_6_15_gate PASS PARTIAL ",
			Owner.VERIFY_ROW,
			" differing=", swap["differing_texture_cells"],
			" live_diff=", diff_live,
			" counts=", swap["counts_a"])
	else:
		print("verify_prompt_6_15_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
