class_name VisibilityPrecedence
extends RefCounted
## Prompt 4.11 sole owner: visibility-precedence table for
## hidden creatures, hidden tiles and overlay views. Draw
## order is a knowledge surface: a glyph, colour, flash or
## overlay tint that changes when a hidden thing is present
## discloses it even when its name is never printed.
## Cites Prompt 4.5 known-content precedence, 6.10 adjacency,
## 6.8 noise glyphs, 2.3 revealed-flag census, 5.6 state
## colours, 12.24 discovery predicate, 14 step rendering;
## none restated. Rows contributed in Prompt 12.17
## knowledge-predicate schema to table owned by 63.14.
## Genuine evidence: announcements.txt AMBUSH_* labels
## (AMBUSH_AMBUSHER/THIEF/SNATCHER etc, A_D:D_D:P:R;
## AMBUSH_HERO BOX) pin a discovery event that pauses and
## reports; d_init ADVENTURER_Z_VIEWS UNHIDDEN/CREATURE
## pins unhidden-square vs creature view triggers. Drawn-
## or-not per case is not stated in genuine text searched,
## so every row is candidate, interim, project-chosen,
## non-classic behind VRF-4.11-visibility-precedence.
## No live consumer rewired; consumers cite this owner.
const VERIFY_ROW := "VRF-4.11-visibility-precedence"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE_PINS := "announcements.txt AMBUSH_* A_D:D_D:P:R discovery pauses+reports; d_init ADVENTURER_Z_VIEWS UNHIDDEN/CREATURE"
const CASES := [
	"undiscovered_ambusher_revealed_tile",
	"undiscovered_thief_revealed_tile",
	"undiscovered_snatcher_revealed_tile",
	"discovered_hostile_revealed_tile",
	"creature_unrevealed_adjacent_revealed",
	"level_below_through_opening",
	"level_above_through_opening",
	"hidden_tile_contents_noise",
	"corpse_item_contaminant_unrevealed",
	"discovery_flip_mid_frame",
]
const OVERLAYS := [
	"depot_access", "look_cursor", "designation_rectangle",
	"placement_preview", "burrow_painting",
	"stockpile_painting", "traffic_overlay", "zone_overlay",
]
const HAZARDS := [
	["hidden_glyph_or_colour_wins_precedence", "repaired-interim"],
	["overlay_validity_or_count_samples_hidden", "repaired-interim"],
	["paused_stepping_tracks_undiscovered_approach", "repaired-interim"],
	["one_frame_early_flip_flicker", "repaired-interim"],
]

# Interim verdict per case: drawn / not_drawn /
# drawn_as_underlying_known_tile / drawn_as_noise.
static func verdict(case_name: String) -> Dictionary:
	match case_name:
		"undiscovered_ambusher_revealed_tile", \
		"undiscovered_thief_revealed_tile", \
		"undiscovered_snatcher_revealed_tile":
			return _row(case_name, "drawn_as_underlying_known_tile",
				"underlying tile glyph/colour, no creature glyph, no flash (interim)")
		"discovered_hostile_revealed_tile":
			return _row(case_name, "drawn",
				"creature glyph, colour cited Prompt 5.6, flash per 4.5 (interim)")
		"creature_unrevealed_adjacent_revealed", \
		"corpse_item_contaminant_unrevealed":
			return _row(case_name, "drawn_as_noise",
				"6.8 noise glyph only, contents never sampled (interim)")
		"level_below_through_opening", "level_above_through_opening":
			return _row(case_name, "drawn_as_underlying_known_tile",
				"only if that tile revealed per 2.3/6.10, else noise; undiscovered creature withheld (interim)")
		"hidden_tile_contents_noise":
			return _row(case_name, "drawn_as_noise",
				"ore/feature/fluid/item under 6.8 noise, no tint change (interim)")
		"discovery_flip_mid_frame":
			return _row(case_name, "drawn",
				"flip applies on discovery-event tick only, no early frame (interim)")
	return {}

static func _row(case_name: String, drawn: String, form: String) -> Dictionary:
	return {
		"entity": case_name, "knower": "player (fortress)",
		"surface": "map draw order", "timing": "discovery-event tick",
		"grade": "undiscovered withheld / discovered shown (interim)",
		"as_of": "current tick", "staleness": "none; live known view",
		"naming": "no name printed while undiscovered (interim)",
		"verdict": drawn, "form": form,
		"party_vs_individual": "cited Prompt 12.24, not re-derived",
		"verify": VERIFY_ROW, "label": INTERIM,
		"genuine_pins": GENUINE_PINS,
	}

# Overlay query route: revealed/known view only (2.3/63.14).
# Hidden contents cannot change count, tint or validity:
# the hidden arguments are accepted and deliberately unused,
# so any future sampling is a visible code change + defect.
static func overlay(overlay_name: String, known_count: int,
		_hidden_count: int, known_valid: bool,
		_hidden_blocker: bool) -> Dictionary:
	if overlay_name not in OVERLAYS:
		return {}
	return {
		"overlay": overlay_name,
		"query_route": "revealed/known view cited Prompts 2.3 and 63.14, never authoritative tile",
		"over_unrevealed": "overlay form over noise, contents unsampled (interim)",
		"over_undiscovered": "no tint/validity change from hidden creature (interim)",
		"count": known_count, "valid": known_valid,
		"hidden_may_change": false,
		"verify": VERIFY_ROW, "label": INTERIM,
	}

# Discovery flip: glyph changes exactly at event tick.
static func drawn_at(tick: int, discovery_tick: int) -> String:
	return "drawn" if tick >= discovery_tick \
		else "drawn_as_underlying_known_tile"

# Paused stepping shows exactly live rendering at that tick.
static func stepping_verdict(tick: int, discovery_tick: int) -> String:
	return drawn_at(tick, discovery_tick)

static func census() -> Array:
	var rows: Array = []
	for c in CASES:
		rows.append(verdict(c))
	return rows

static func overlay_census() -> Array:
	var rows: Array = []
	for o in OVERLAYS:
		rows.append(overlay(o, 0, 0, true, false))
	return rows

static func hazards() -> Array:
	var out: Array = []
	for h in HAZARDS:
		out.append({"hazard": h[0], "ruling": h[1],
			"verify": VERIFY_ROW, "label": INTERIM})
	return out
