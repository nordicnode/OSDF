class_name MinimapAggregation
extends RefCounted
## Prompt 4.13 sole owner: minimap level-of-detail
## aggregation, extending Prompt 4.12 knowledge masking
## (cited, none restated) and 4.11 per-tile draw order.
## Scale-tier tuple cited from Prompt 70.26 template,
## cadence values cited from Prompt 14.37; neither
## redefined, no rival tier vocabulary.
## Genuine evidence: minimap-capture contact sheet pins
## current-z reading, dense varied surface glyphs
## consistent with point sampling one tile per cell
## (not block majority), unrevealed solid light grey,
## single yellow X. Live renderer conforms:
## fortress_renderer partitions whole embark into clip
## cells by floor boundaries and point-samples the
## centre tile of each span; no units/threats/recent
## changes sampled. Exact sample offset, embark-size
## ratio behaviour and tie behaviour are not stated in
## genuine text/captures searched, so rows are
## candidate interim project-chosen non-classic behind
## VERIFY-34.16-scale. PARTIAL.
const VERIFY_ROW := "VERIFY-34.16-scale"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE_PINS := "minimap-capture: current-z content, dense varied surface glyphs (point sample form), unrevealed solid light grey 192, single yellow X"
const CLASSES := ["terrain", "units", "fluids", "threats", "recent_changes", "masked_tiles"]
const TRANSITIONS := ["aggregate_cell", "embark_size_change", "read_z_change", "mask_unmask", "tie"]
const HAZARDS := [
	["masked_content_leaks_through_majority", "repaired-interim"],
	["tie_outcome_depends_on_iteration_order", "repaired-interim"],
	["cell_shows_content_no_winner_row_selects", "repaired-interim"],
]

# Representation per class: sampled tile is a full
# individual; non-sampled members are absent from the
# cell (counted in span, never pooled/shown). Units,
# threats and recent changes have no minimap
# representation at any grain (interim).
static func representation(content_class: String) -> String:
	match content_class:
		"terrain", "fluids":
			return "full individual (sampled tile only); other span members absent"
		"masked_tiles":
			return "abstract record (solid light grey mass, contents absent)"
		"units", "threats", "recent_changes":
			return "explicitly absent"
	return ""

static func row(content_class: String, transition: String) -> Dictionary:
	if content_class not in CLASSES or transition not in TRANSITIONS:
		return {}
	return {
		"class": content_class, "transition": transition,
		"before": representation(content_class),
		"after": representation(content_class),
		"grain": "one minimap cell = floor-partition span of embark at current z; one sampled tile (70.26 cited)",
		"cadence_tier": "per render revision / z change (14.37 cited, no rate re-derived)",
		"materialisation_trigger": "cell rendered: sample centre tile of span at current z",
		"dematerialisation_trigger": "z, embark size or clip change re-partitions; no residue carried",
		"loss_ledger": "non-sampled span members lose cell representation only; world state, counts and identity unchanged, remainder owned by span",
		"count_individual_boundary": "sampled tile individual; span remainder counted, never pooled or shown",
		"conservation": "sum of cell spans = embark tiles at read z; each tile in exactly one span; sampled + remainder = span",
		"trigger_moment": "render of that cell; observation alone changes nothing",
		"sampled_fields": "sampled tile form/colour and revealed state at current z (4.12 cited)",
		"carried_fields": "none across transitions; re-derived",
		"remainder_fate": "counted in span, owner is the cell span, never orphaned or double-shown",
		"surface": "minimap cell glyph/colour of sampled tile, or solid light grey; no legend/tooltip finer than grain",
		"actions": "win_cell granted sampled terrain/fluid only; lose_cell all non-sampled; stay_masked granted masked; break_tie refused (no tie: single sample); refresh_cell granted renderer only",
		"verify": VERIFY_ROW, "label": INTERIM, "genuine_pins": GENUINE_PINS,
	}

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for t in TRANSITIONS:
			rows.append(row(c, t))
	return rows

# Floor partition of world axis into clip cells:
# span [start, end) for cell i. Spans tile the axis
# exactly for any embark size, no overlap/gap.
static func span(world: int, clip: int, i: int) -> Vector2i:
	if world <= 0 or clip <= 0 or i < 0 or i >= clip:
		return Vector2i(-1, -1)
	var start: int = int(floor(float(i) * float(world) / float(clip)))
	var end: int = int(floor(float(i + 1) * float(world) / float(clip)))
	end = maxi(end, start + 1)
	end = mini(end, world)
	start = mini(start, end - 1)
	return Vector2i(start, end)

static func sample_coord(world: int, clip: int, i: int) -> int:
	var s := span(world, clip, i)
	if s.x < 0:
		return -1
	return (s.x + s.y) / 2

# Winner: sampled tile form only. Majority counts,
# units, threats, recency and tie counts are accepted
# and deliberately unused; masked sample is grey.
static func winner(sampled_revealed: bool, sampled_form: String,
		_majority_form: String, _units: int, _threats: int,
		_recent: int, _tie: bool) -> String:
	if not sampled_revealed:
		return "masked_grey"
	return sampled_form

static func hazards() -> Array:
	var out: Array = []
	for h in HAZARDS:
		out.append({"hazard": h[0], "ruling": h[1],
			"verify": VERIFY_ROW, "label": INTERIM})
	return out
