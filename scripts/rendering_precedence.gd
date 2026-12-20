class_name RenderingPrecedence
extends RefCounted
## Prompt 6.16 sole owner: level-below, hidden
## and fluid rendering precedence, successor
## layer over implemented 6.8 (cited, not edited).
## Genuine evidence (audit-b-4-6): far-below
## tokens pinned d_init.txt [SKY:178:3:0:0]
## [CHASM:250:0:0:1]; fluid depth-number form
## [SHOW_FLOW_AMOUNTS:NO] default; dimming
## transform pinned exactly in genuine
## g_src/graphics.cpp dim_colors (dim 1..4).
## Which cells classic dims, and every pairwise
## winner vs noise/fluid/designation, is closed
## code / unstaged: interim project-chosen
## non-classic behind VERIFY-35.18-precedence.
## Template 70.27 cited, not landed/redefined.
## No live consumer rewired. PARTIAL.
const VERIFY_ROW := "VERIFY-35.18-precedence"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const SKY_TOKEN := [178, 3, 0, 0]
const CHASM_TOKEN := [250, 0, 0, 1]
const SHOW_FLOW_AMOUNTS_DEFAULT := false
## Interim total order, highest first. Hidden
## wins so nothing leaks; designation next so
## player orders stay visible; fluid over plain
## level-below so fluids are not hidden; dimming
## applies to the composed cell except noise,
## which is never dimmed or brightened by stack.
const RANK := {
	"unrevealed_noise": 40,
	"designation": 30,
	"fluid": 20,
	"level_below": 10,
}
const CLAIMANTS := [
	"level_below", "unrevealed_noise",
	"fluid", "designation",
]
const HAZARDS := [
	["combination_outside_printed_composition",
		"repaired-interim"],
	["fluid_or_designation_invisible_no_row",
		"repaired-interim"],
	["noise_colours_brightened_by_stacking",
		"repaired-interim"],
	["iteration_order_decides_winner",
		"repaired-interim"],
	["unbounded_or_over_ceiling_exemption",
		"repaired-interim"],
	["loser_vanishes_without_fate",
		"repaired-interim"],
]
## Stacking ceiling: at most one dim application
## per cell, never dim-then-noise, never twice.
const MAX_DIM_APPLICATIONS := 1

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## All 15 non-empty claimant combinations, each
## a full 70.27 tuple row (cited template).
static func census() -> Array:
	var rows: Array = []
	for mask in range(1, 16):
		var present: Array = []
		for i in CLAIMANTS.size():
			if mask & (1 << i):
				present.append(CLAIMANTS[i])
		rows.append(row_for(present))
	return rows

static func row_for(present: Array) -> Dictionary:
	var r := resolve(present)
	return {
		"claimants": present.duplicate(),
		"rank": RANK.duplicate(),
		"composition": r["composition"],
		"winner": r["winner"],
		"exemption_scope": r["exemption_scope"],
		"exemption_duration": "while claimant present on cell",
		"stacking_ceiling": MAX_DIM_APPLICATIONS,
		"tie_break": "rank only; equal rank impossible, distinct ranks; iteration order never decides",
		"loser_fate": r["loser_fate"],
		"evaluation_order": "hidden, designation, fluid, level-below; dim last except noise exempt",
		"feedback_surface": "rendered cell glyph fg bg bold; loser recorded recoverable",
		"designation_visible": r["designation_visible"],
		"fluid_visible": r["fluid_visible"],
		"dim_applied": r["dim_applied"],
		"noise_brightened": false,
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

static func resolve(present: Array) -> Dictionary:
	var known: Array = []
	for c in present:
		if RANK.has(c) and not known.has(c):
			known.append(c)
	if known.is_empty():
		return {"winner": "", "composition": "none",
			"exemption_scope": "none", "loser_fate": {},
			"designation_visible": false,
			"fluid_visible": false, "dim_applied": false,
			"unknown_refused": present.size() > 0}
	var winner := ""
	var best := -1
	for c in known:
		if int(RANK[c]) > best:
			best = int(RANK[c])
			winner = c
	var loser_fate := {}
	for c in known:
		if c != winner:
			loser_fate[c] = "suppressed-recorded, resurfaces when winner clears, underlying state unchanged"
	var comp := "winner_only"
	if winner == "unrevealed_noise":
		comp = "noise_only_no_dim_no_brighten"
	elif winner == "designation" and known.has("fluid"):
		comp = "designation_glyph_fluid_colour_preserved_dim_if_below"
	elif winner == "designation":
		comp = "designation_glyph_dim_if_below"
	elif winner == "fluid":
		comp = "fluid_glyph_colour_dim_if_below"
	elif winner == "level_below":
		comp = "level_below_dimmed"
	return {
		"winner": winner,
		"composition": comp,
		"exemption_scope": "noise exempt from dimming" if winner == "unrevealed_noise" else "none beyond printed composition",
		"loser_fate": loser_fate,
		"designation_visible": winner == "designation",
		"fluid_visible": winner == "fluid" or (winner == "designation" and known.has("fluid")),
		"dim_applied": known.has("level_below") and winner != "unrevealed_noise",
		"unknown_refused": known.size() != present.size(),
	}

## Genuine dim_colors transform, g_src/graphics.cpp
## dim 1..4, exact remaps. fg/bg are colour
## indices 0..7, bold 0/1. Returns [fg,bg,bold].
static func dim_cell(fg: int, bg: int, bold: int, dim: int) -> Array:
	var f := fg
	var b := bg
	var br := bold
	match dim:
		4:
			if b in [4, 5, 6]: b = 1
			elif b in [2, 7]: b = 3
			if f in [4, 5, 6]: f = 1
			elif f in [2, 7]: f = 3
			if f == b: f = 0
			br = 0
		3:
			if b in [4, 5]: b = 6
			elif b in [2, 7]: b = 3
			if f == 1: br = 0
			elif f in [4, 5]: f = 6
			elif f in [2, 7]: f = 3
			if f != 7: br = 0
			if f == b and br == 0: f = 0
		2:
			if b in [4, 5]: b = 6
			if f in [4, 5]: f = 6
			if f != 7: br = 0
			if f == b and br == 0: f = 0
		1:
			if f != 7: br = 0
			if f == b and br == 0: f = 0
		_:
			return [fg, bg, bold]
	if f == 0 and b == 0 and br == 0:
		br = 1
	return [f, b, br]
