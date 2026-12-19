class_name MinimapMasking
extends RefCounted
## Prompt 4.12 sole owner: minimap knowledge masking,
## extending Prompt 4.11 main-map draw order under
## ignorance. The minimap is a parallel knowledge
## channel: a cell form, colour or brightness that
## changes when a hidden thing is present discloses it
## even when no name is printed. Cites Prompt 2.3
## revealed flag, 2.5 content freshness, 4.11 verdicts,
## implemented minimap geometry (11.1/11.2, batch 3);
## none restated, no rival visibility/geometry register.
## Genuine evidence: minimap-capture contact sheet
## (200x75 and 80x25, z+15..z-10) pins minimap reads
## current z, unrevealed underground is solid light
## grey (192) across the content rect, part-revealed
## level shows a hard boundary into that grey mass,
## single yellow X camera marker, dense varied surface
## glyphs (point sample, not block majority), no
## creature glyphs visible in surface panels.
## Undiscovered-creature, designation, overlay and
## interaction behaviour is not stated in genuine text
## or captures searched, so those rows are candidate,
## interim, project-chosen, non-classic behind
## VRF-4.12-minimap-masking: minimap inherits main-map
## masking per class until a quoted pin prints a
## difference. Live renderer already conforms:
## fortress_renderer._sample_minimap_block counts
## revealed tiles only, unrevealed returns solid
## LGRAY, no creatures/items/designations sampled.
## No live consumer rewired; consumers cite this owner.
const VERIFY_ROW := "VRF-4.12-minimap-masking"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE_PINS := "minimap-capture contact: current-z content, unrevealed solid light grey 192, part-revealed hard grey boundary, single yellow X, point-sampled surface glyphs, no creature glyphs in surface panels"
const CLASSES := [
	"revealed_terrain",
	"unrevealed_terrain",
	"undiscovered_creature",
	"discovered_creature",
	"fluid_revealed",
	"fluid_unrevealed",
	"designation",
	"overlay",
]
const HAZARDS := [
	["aggregation_brightness_encodes_hidden_minority", "repaired-interim"],
	["hover_or_click_readout_names_masked_contents", "repaired-interim"],
	["stale_cache_unmasks_after_z_change_or_scroll", "repaired-interim"],
	["overlay_tint_or_marker_encodes_hidden_presence", "repaired-interim"],
]

# Cell derivation per knowledge class. Interim verdict:
# drawn / masked_grey / not_drawn / marker_only.
static func cell(knowledge_class: String) -> Dictionary:
	match knowledge_class:
		"revealed_terrain":
			return _row(knowledge_class, "drawn",
				"point-sampled terrain glyph/colour of sampled revealed tile (genuine-pinned form)")
		"unrevealed_terrain":
			return _row(knowledge_class, "masked_grey",
				"solid light grey 192 mass, contents never sampled (genuine-pinned form)")
		"undiscovered_creature":
			return _row(knowledge_class, "not_drawn",
				"cell is underlying known tile form, no creature glyph, no flash, no brightening (interim, inherits 4.11)")
		"discovered_creature":
			return _row(knowledge_class, "not_drawn",
				"no creature glyph on minimap, cell stays terrain form (interim; matches live renderer, unpinned)")
		"fluid_revealed":
			return _row(knowledge_class, "drawn",
				"fluid waves glyph/colour of sampled revealed tile (interim form)")
		"fluid_unrevealed":
			return _row(knowledge_class, "masked_grey",
				"solid light grey mass, fluid type/depth never sampled (interim, inherits unrevealed terrain)")
		"designation":
			return _row(knowledge_class, "not_drawn",
				"no designation tint or glyph on minimap (interim; matches live renderer, unpinned)")
		"overlay":
			return _row(knowledge_class, "marker_only",
				"single yellow X camera marker only (genuine-pinned); no overlay tint samples hidden contents (interim)")
	return {}

static func _row(knowledge_class: String, verdict: String, form: String) -> Dictionary:
	return {
		"entity": knowledge_class, "knower": "player (fortress)",
		"surface": "minimap cell", "timing": "same beat as main-map entitlement",
		"grade": "revealed shown / unrevealed and undiscovered withheld (interim)",
		"as_of": "current tick, current z", "staleness": "none; re-derived per z and render revision",
		"naming": "no name or readout for masked contents (interim)",
		"verdict": verdict, "form": form,
		"inherits": "Prompt 4.11 main-map verdict per class, cited not restated",
		"verify": VERIFY_ROW, "label": INTERIM,
		"genuine_pins": GENUINE_PINS,
	}

# Aggregation: point sample decides the cell. Hidden
# minority inputs are accepted and deliberately unused,
# so any future sampling is a visible code change and
# a defect: form, colour and brightness cannot encode
# an undiscovered creature or unrevealed minority.
static func aggregate(sampled_revealed: bool, known_form: String,
		_hidden_unrevealed: int, _hidden_undiscovered: int) -> String:
	if not sampled_revealed:
		return "masked_grey"
	return known_form

# Interaction channel: hover/click/drag readout names
# known contents only. Masked cell readout is empty;
# camera jump target is the player's own camera
# position, never a disclosure of masked contents.
static func readout(cell_revealed: bool, known_label: String,
		_hidden_label: String) -> String:
	if not cell_revealed:
		return ""
	return known_label

# Transitions: reveal/discovery flips minimap and main
# map in the same beat, exactly at the event tick;
# scroll, zoom and z change re-derive from current-z
# revealed state and never unmask.
static func cell_at(tick: int, event_tick: int,
		before_form: String, after_form: String) -> String:
	return after_form if tick >= event_tick else before_form

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		rows.append(cell(c))
	return rows

static func hazards() -> Array:
	var out: Array = []
	for h in HAZARDS:
		out.append({"hazard": h[0], "ruling": h[1],
			"verify": VERIFY_ROW, "label": INTERIM})
	return out
