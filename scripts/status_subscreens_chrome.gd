extends RefCounted
## Prompt 19.10 sole owner: z sub-screen chrome I + key precedence.
## Exact evidence overrides the spec interim mocks where captures exist:
## ref47 kitchen, ref48 stone, ref46 animals (genuine 0.47.05 frames
## viewed decent-sized); interface.txt D_STATUS z,
## D_STATUS_OVERALL_HEALTH_RECENTER r. Spec mock headers/columns
## ("Kitchen"/Item/Count/Cook/Brew, "Animals: Individuals", M/F sex,
## S/G/T marks, On/Off cells, yellow key letters) are struck where
## refs show otherwise: green key letters, Cook/Brew/---- cells,
## Creatures/Overall Training, sex glyphs, D mark, Uninterested grey
## (sourced ref46, not an unsourced lead). Health chrome and every
## empty-list string remain interim candidate/project-chosen
## non-classic behind the VRF-19.10 rows. Selector/indicator/
## reservation/paging/truncation cite Prompt 8.7 CHR-LIST rows,
## never redefined here.
const CHR_CITATIONS := ["CHR-LIST-selector", "CHR-LIST-indicator",
	"CHR-LIST-reservation", "CHR-LIST-paging", "CHR-LIST-truncation"]
const SUBSCREENS := ["kitchen", "stone", "animals", "health", "stocks", "food"]
const KEYS := ["Tab", "Left", "Right", "Enter", "Esc"]
# Precedence: inside a z sub-screen the local meaning wins and the
# global (Tab arrangement 11.2, submenu switch 19.5) is inert for
# that press; no key acts twice, no press queues for replay, Esc
# leaves exactly one level. Food is cited, not a sub-screen: Food
# Stores sits on the z main screen (19.8), so global meanings apply
# there. Prompt 19.11 cites this table, prints no second rule.
# action: local verb, "inert", or "global" (food/main only).
# evidence: exact source or "interim" (VRF-19.10-key-precedence).
const PRECEDENCE := [
	["kitchen", "Tab", "change category", "ref47 footer Tab: Change category."],
	["kitchen", "Left", "inert", "interim"],
	["kitchen", "Right", "inert", "interim"],
	["kitchen", "Enter", "inert", "interim"],
	["kitchen", "Esc", "leave one level", "interim"],
	["stone", "Tab", "stone type", "ref48 footer Tab: Stone type"],
	["stone", "Left", "browse reactions", "interim"],
	["stone", "Right", "browse reactions", "interim"],
	["stone", "Enter", "set restricted", "ref48 footer Enter: Set"],
	["stone", "Esc", "leave one level", "ref48 footer ESC: Done"],
	["animals", "Tab", "inert", "interim"],
	["animals", "Left", "toggle view", "interim"],
	["animals", "Right", "toggle view", "interim"],
	["animals", "Enter", "toggle pet availability", "ref46 footer Enter"],
	["animals", "Esc", "leave one level", "interim"],
	["health", "Tab", "inert", "interim"],
	["health", "Left", "inert", "interim"],
	["health", "Right", "inert", "interim"],
	["health", "Enter", "inert", "interim"],
	["health", "Esc", "leave one level", "interim"],
	["stocks", "Tab", "toggle grouped/single mode", "19.5/19.7 captured Tab: Mode"],
	["stocks", "Left", "inert", "interim"],
	["stocks", "Right", "inert", "interim"],
	["stocks", "Enter", "inert", "interim"],
	["stocks", "Esc", "leave one level", "interim"],
	["food", "Tab", "global", "19.8: on z main screen, cited"],
	["food", "Left", "global", "19.8: on z main screen, cited"],
	["food", "Right", "global", "19.8: on z main screen, cited"],
	["food", "Enter", "global", "19.8: on z main screen, cited"],
	["food", "Esc", "leave one level", "19.8: on z main screen, cited"],
]
# Frame descriptors at 80x25. Columns hard-truncate, no ellipsis;
# blanks keep width. Colours are 16-colour palette names only.
const FRAMES := {
	"kitchen": {"evidence": "ref47 exact",
		"header": "Vegetables/fruit/leaves Seeds Drinks Meat/fish/other (row2, active white)",
		"columns": "Ingredient Type x2, Number x58, Permissions x67; Cook x68 Brew x73",
		"cells": "Cook/Brew blue permitted, red forbidden, ---- dark grey incapable; names green, selected light green; ? counts magenta",
		"footer": "c: Toggle cook.  b: Toggle brew.    Tab: Change category. (green keys)",
		"empty": "(none) x2 dark grey interim candidate non-classic"},
	"stone": {"evidence": "ref48 exact",
		"header": "Stone Restrictions title; Economic Stone x2, Other Stone x21 (row4, active white)",
		"columns": "list x2, Magma-safe x30 red, selected task x41 light grey",
		"cells": "restricted dark red, selected restricted bright red, allowed green",
		"footer": "Enter: Set    Tab: Stone type    829346: Scroll    ESC: Done (green keys); warning Restricted stones are reserved for use by the listed tasks.",
		"empty": "(none) x2 dark grey interim candidate non-classic"},
	"animals": {"evidence": "ref46 exact, marks/empty interim",
		"header": "Creatures x2 / Overall Training x15 (row4); Status: Domesticated row6",
		"columns": "Creature x2, D mark x36, Owner x50",
		"cells": "name, species, sex glyph, (Tame) green; Unavailable red, Uninterested grey, owner blue; slaughter/geld/training marks interim candidate non-classic",
		"footer": "829346: Scroll  Enter: Toggle pet availability.  b: Slaughter.  x: Geld. / t: Select trainer.  w: War training.  h: Hunting training. (green keys)",
		"empty": "(none) x2 dark grey interim candidate non-classic"},
	"health": {"evidence": "interim candidate non-classic",
		"header": "Health interim; Citizens then Livestock section headers yellow interim",
		"columns": "Name x2 w24, Problems x28 w34 wrap continuation x28, Treatment x64 w16 interim",
		"cells": "multi-problem name once, further problems aligned x28 interim",
		"footer": "Enter: View  Esc: Back interim; r recenter exact interface.txt",
		"empty": "(none) x2 dark grey per section interim; supplies block above footer interim"},
}
const REGISTER_IDS := ["VRF-19.10-key-precedence", "VRF-19.10-kitchen-columns",
	"VRF-19.10-kitchen-colours-footer", "VRF-19.10-stone-panes",
	"VRF-19.10-stone-wording", "VRF-19.10-animals-columns-marks",
	"VRF-19.10-animals-footer-empty", "VRF-19.10-health-headings",
	"VRF-19.10-health-supplies-empty"]
# Discharged on quoted ref evidence; the rest stay open PARTIAL.
const DISCHARGED := ["VRF-19.10-kitchen-columns",
	"VRF-19.10-kitchen-colours-footer", "VRF-19.10-stone-panes",
	"VRF-19.10-stone-wording"]
const OPEN_IDS := ["VRF-19.10-key-precedence",
	"VRF-19.10-animals-columns-marks", "VRF-19.10-animals-footer-empty",
	"VRF-19.10-health-headings", "VRF-19.10-health-supplies-empty"]

static func precedence(subscreen: String, key: String) -> Dictionary:
	for row in PRECEDENCE:
		if row[0] == subscreen and row[1] == key:
			return {"subscreen": row[0], "key": row[1], "action": row[2],
				"evidence": row[3], "global_inert": row[2] != "global",
				"actions_per_press": 0 if row[2] == "inert" else 1,
				"queued_for_replay": false}
	return {}

static func is_local_action(subscreen: String, key: String) -> bool:
	var p := precedence(subscreen, key)
	return not p.is_empty() and str(p["action"]) not in ["inert", "global"]

static func validate() -> Array:
	var defects := []
	if PRECEDENCE.size() != SUBSCREENS.size() * KEYS.size():
		defects.append("precedence rows %d" % PRECEDENCE.size())
	for sub in SUBSCREENS:
		for key in KEYS:
			var p := precedence(sub, key)
			if p.is_empty():
				defects.append("missing %s %s" % [sub, key])
			elif int(p["actions_per_press"]) > 1 or bool(p["queued_for_replay"]):
				defects.append("double action %s %s" % [sub, key])
			if sub != "food" and not p.is_empty() and not bool(p["global_inert"]):
				defects.append("global not inert %s %s" % [sub, key])
	for sub in ["kitchen", "stone", "animals", "health"]:
		var f: Dictionary = FRAMES[sub]
		for field in ["header", "columns", "cells", "footer", "empty", "evidence"]:
			if str(f.get(field, "")).strip_edges().is_empty():
				defects.append("frame %s %s" % [sub, field])
	if REGISTER_IDS.size() != 9 or OPEN_IDS.size() + DISCHARGED.size() != 9:
		defects.append("register counts")
	for id in OPEN_IDS:
		if id in DISCHARGED:
			defects.append("both open and discharged " + id)
	return defects
