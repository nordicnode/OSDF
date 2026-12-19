class_name OverlayExceptionPrecedence
extends RefCounted
## Prompt 4.14 sole owner: precedence layer Prompt 4.5
## leaves unruled — overlay exceptions vs ignorance
## masking. Cites 4.5 known-content stack, 4.11 hidden
## masking, 4.6 animated glyphs, 14.5 lawful tie-break,
## 70.27 precedence template, 140.15/444.12 registers by
## label; none restated, no rival vocabulary minted.
## Genuine evidence searched: data/init interface.txt
## binds D_DESIGNATE/D_STOCKPILES, d_init SHOW_FLOW_AMOUNTS
## and ADVENTURER_Z_VIEWS UNHIDDEN — surfaces exist, but
## no genuine text states pairwise winners, exemption
## scope, stacking ceiling or flash precedence. Every
## row candidate interim project-chosen non-classic
## behind VERIFY-35.16-precedence. PARTIAL.
## No live consumer rewired; consumers cite this owner.
const VERIFY_ROW := "VERIFY-35.16-precedence"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE_PINS := "interface.txt D_DESIGNATE/D_STOCKPILES binds; d_init SHOW_FLOW_AMOUNTS:NO, ADVENTURER_Z_VIEWS:UNHIDDEN:9; no precedence text found"
const CLASSES := ["terrain", "item", "creature", "construction",
	"designation", "overlay", "mask", "dimming", "animation"]
# Interim total order, revealed cell. Mask ranks only
# unrevealed and exempts nothing; dimming is a colour
# modifier, never a glyph winner on its own.
const RANK := {"mask": 100, "overlay": 80, "designation": 70,
	"animation": 60, "creature": 50, "construction": 40,
	"item": 30, "dimming": 20, "terrain": 10}
const HAZARDS := [
	["undiscovered_content_drawn_through_mask", "repaired-interim"],
	["designation_hidden_by_animation_no_row", "repaired-interim"],
	["stacked_entity_glyph_insertion_order", "repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for a in CLASSES:
		for b in CLASSES:
			for revealed in [true, false]:
				rows.append(row(a, b, revealed))
	return rows

static func row(a: String, b: String, revealed: bool) -> Dictionary:
	if not CLASSES.has(a) or not CLASSES.has(b):
		return {}
	var impossible := ""
	if a == b and a != "creature" and a != "item":
		impossible = "impossible: single %s claimant per cell" % a
	if not revealed and (a == "mask" or b == "mask"):
		impossible = ""  # mask vs anything is the core case
	var winner := _winner(a, b, revealed)
	return {
		"claimants": a + " vs " + b,
		"revealed": revealed,
		"resource": "one cell glyph/fg/bg/flash phase",
		"decided_when": "draw time, after 4.5 base stack (cited)",
		"rank_composition": "total order RANK, higher wins (interim)",
		"winner": winner,
		"exemption_scope": "none vs mask; overlay/designation exempt from animation only, this cell, while view active (interim)",
		"exemption_duration": "while overlay/designation view active; expires on view exit, breaks on mask",
		"stacking_ceiling": "1 exemption; second overlay suppressed recorded",
		"tie_break": "stacked creature/item ascending stable id cited 14.5/4.5; equal class otherwise impossible",
		"loser_fate": "suppressed for this frame, recorded with count, state unaltered",
		"evaluation_order": "mask first, then overlay/designation, then 4.5 stack cited",
		"colour_flash_inheritance": "winner glyph+fg+bg; loser flash never inherited; dimming modifies winner colour only",
		"feedback_surface": "drawn cell glyph/colours/flash; exemption visible wherever exempted state shown",
		"impossible": impossible,
		"verify": VERIFY_ROW, "label": INTERIM,
	}

static func _winner(a: String, b: String, revealed: bool) -> String:
	if not revealed:
		return "mask"  # ignorance masking exempts nothing
	if a == "mask":
		return b
	if b == "mask":
		return a
	return a if int(RANK[a]) >= int(RANK[b]) else b

# Resolve a stacked cell. claimants: Array of
# {class,id,glyph}. Invariant to insertion order:
# sorted by rank desc then stable id asc before picking.
static func resolve(claimants: Array, revealed: bool,
		flash_phase: int) -> Dictionary:
	if claimants.is_empty():
		return {}
	for c in claimants:
		if not CLASSES.has(str(c.get("class", ""))):
			return {}
	if not revealed:
		return {"winner_class": "mask", "winner_id": -1,
			"glyph": "", "flash_phase": flash_phase,
			"suppressed": claimants.size(),
			"exemption": "none", "verify": VERIFY_ROW,
			"label": INTERIM}
	var sorted := claimants.duplicate()
	sorted.sort_custom(func(x, y):
		var rx := int(RANK[str(x["class"])])
		var ry := int(RANK[str(y["class"])])
		if rx != ry:
			return rx > ry
		return int(x.get("id", 0)) < int(y.get("id", 0)))
	var w: Dictionary = sorted[0]
	return {"winner_class": str(w["class"]),
		"winner_id": int(w.get("id", 0)),
		"glyph": str(w.get("glyph", "")),
		"flash_phase": flash_phase,
		"suppressed": sorted.size() - 1,
		"exemption": "overlay/designation over animation" \
			if str(w["class"]) in ["overlay", "designation"] \
			else "none",
		"verify": VERIFY_ROW, "label": INTERIM}

static func hazards() -> Array:
	return HAZARDS.duplicate()
