class_name VisibilityRules
extends RefCounted

## Authoritative Classic Dwarf Fortress 0.47.05 Visibility, Level-Below,
## Unrevealed Noise, and Reveal Adjacency Rules.
##
## Single source of truth shared by FortressRenderer, SimWorld, Simulation,
## Look mode (k), minimap (Tab), and JSON save/data exports.
## Rules confirmed from DF 0.47.05 are tagged "pinned_0.47.05"; undocumented or
## subtle edge cases are explicitly tagged "verify_before_writing" in data.

# --- 1. Air View (6.10) & Immediate Level-Below Visibility ---
# Open space on level z shows revealed terrain/objects 1 level below in normal palette colours on BLACK,
# and uniform dark-cyan stipple (CP437.G_SHADE_MED, CYAN on BLACK) for 2+ levels below (air view 6.10).
# No blue depth tint and no multi-level dimming.
# Unrevealed tiles below ground are NEVER revealed or peeked through (Rule 1 always wins).
const AIR_VIEW_DIRECT_BELOW_DEPTH := 1

const LEVEL_BELOW_SUBSTITUTIONS: Dictionary = {
	"air_view_source": "6.10",
	"direct_below_depth": AIR_VIEW_DIRECT_BELOW_DEPTH,
	"two_plus_levels_below": {
		"drawn": true,
		"mode": "uniform_dark_cyan_stipple_6_10",
		"glyph": CP437.G_SHADE_MED,
		"fg": CP437.CYAN,
		"bg": CP437.BLACK,
		"verify_status": "pinned_0.47.05",
	},
	"colour_rule": {
		"mode": "normal_palette_direct_below_and_cyan_stipple_6_10",
		"black_bg_stays_black": true,
		"computed_shades_allowed": false,
		"verify_status": "pinned_0.47.05",
	},
	"ramp": {
		"glyph_current": CP437.G_TRI_UP,   # ▲ (30)
		"glyph_below": CP437.G_TRI_DOWN,   # ▼ (31)
		"colour_rule": "normal_palette_on_black",
		"verify_status": "pinned_0.47.05",
	},
	"fluids": {
		"water_current": CP437.LBLUE,
		"water_below": CP437.BLUE,
		"magma_current": CP437.LRED,
		"magma_below": CP437.RED,
		"brook_current": CP437.LCYAN,
		"brook_below": CP437.CYAN,
		"verify_status": "pinned_0.47.05",
	},
	"boulder": {
		"glyph_below": CP437.G_BULLET_OP,  # ∙ (249)
		"colour_rule": "normal_palette_on_black",
		"item_kinds": ["stone", "ore", "boulder"],
		"verify_status": "pinned_0.47.05",
	},
	"tree": {
		"glyph_below": CP437.G_BULLET_OP,  # ∙ (249)
		"colour_rule": "normal_palette_on_black",
		"flora_kinds": ["tree", "fungi_tree", "tree_part"],
		"verify_status": "pinned_0.47.05",
	},
	"plant": {
		"glyph_below": CP437.G_MID_DOT,    # · (250)
		"colour_rule": "normal_palette_on_black",
		"flora_kinds": ["shrub", "fungi_shrub", "sapling", "crop"],
		"verify_status": "pinned_0.47.05",
	},
	"terrain": {
		"glyph_below": CP437.G_MID_DOT,    # · (250)
		"colour_rule": "normal_palette_on_black",
		"verify_status": "pinned_0.47.05",
	},
	"creatures_below": {
		"visible": true,
		"mode": "normal_palette_glyph",
		"bg": CP437.BLACK,
		"verify_status": "verify_before_writing",
		"notes": "Creatures on z-1 seen through open space render on BLACK (air view 6.10); Look mode describes the drawn creature below.",
	},
	"items_below": {
		"visible": true,
		"boulder_glyph": CP437.G_BULLET_OP,
		"other_items_mode": "normal_palette_glyph",
		"bg": CP437.BLACK,
		"verify_status": "verify_before_writing",
		"notes": "Boulders/ores substitute to ∙; other items on z-1 render on BLACK (air view 6.10); Look mode describes the drawn item below.",
	},
	"buildings_below": {
		"visible": true,
		"mode": "normal_palette_black_bg",
		"bg": CP437.BLACK,
		"verify_status": "verify_before_writing",
		"notes": "Buildings and bridges on z-1 render on BLACK background (air view 6.10); Look mode describes the drawn building below.",
	},
}

# --- 2. Unrevealed Underground Noise Rules ---
# Exact classic DF 0.47.05 unrevealed underground look: ~99.9% pure black (CP437 space) with
# very sparse dark grey (DGRAY, RGB 128,128,128) . / ' / % specks (~0.1% density).
# Zero blue, green, brown, cyan, or bright colours; zero terrain tracing or bands.
# Pure function of (x, y, z, world_seed) — NEVER reads shape, material, fluid, biome, creature,
# item, or building, guaranteeing zero leakage over ore, cavern, or solid stone.
const UNREVEALED_NOISE_GLYPHS: Array[int] = [
	CP437.G_SPACE,      # ' ' (32)
	CP437.G_DOT,        # . (46)
	CP437.G_APOSTROPHE, # ' (39)
	CP437.G_PERCENT,    # % (37)
]

# Strictly DGRAY (RGB 128,128,128) on BLACK background — zero colour specks.
const UNREVEALED_NOISE_COLORS: Array[int] = [
	CP437.DGRAY,
]

const UNREVEALED_NOISE_RULE: Dictionary = {
	"glyph_set": UNREVEALED_NOISE_GLYPHS,
	"glyph_chars": [" ", ".", "'", "%"],
	"color_slots": UNREVEALED_NOISE_COLORS,
	"bg_slot": CP437.BLACK,
	"stability": "per_tile_deterministic_coord_seed",
	"leaks_contents": false,
	"surface_and_sky_excluded": true,
	"verify_status": "pinned_0.47.05",
	"notes": "Pinned DF 0.47.05 underground unrevealed noise (~99.9% pure black space, ~0.1% very sparse DGRAY 128,128,128 . / ' / % specks only; zero blue/green/brown/bright colours and zero terrain tracing).",
}

# --- 3. Explicit Reveal Adjacency Table ---
# Binary and permanent per tile: once revealed, a tile never re-hides on save/reload,
# abandon/reclaim, dwarf departure, or door closure.
const REVEAL_ADJACENCY_TABLE: Dictionary = {
	"persistence": {
		"binary": true,
		"permanent": true,
		"survives_save_reload": true,
		"survives_abandon_reclaim": true,
		"rehides_on_dwarf_leave_or_door_close": false,
		"verify_status": "pinned_0.47.05",
	},
	"horizontal_cardinal": {
		"reveals": true,
		"flood_continues_if_open": true,
		"verify_status": "pinned_0.47.05",
	},
	"horizontal_diagonal": {
		"reveals": true,
		"flood_continues_if_open": true,
		"verify_status": "verify_before_writing",
		"notes": "8-connected horizontal adjacency reveals diagonal wall corners when digging corridors and propagates through diagonal open cavern corners.",
	},
	"solid_floor_below": {
		"passes_through": false,
		"verify_status": "pinned_0.47.05",
		"notes": "Mining a horizontal corridor on z does NOT reveal z-1 through solid floors.",
	},
	"solid_ceiling_above": {
		"passes_through": false,
		"verify_status": "pinned_0.47.05",
		"notes": "Mining a horizontal corridor on z does NOT reveal z+1 through solid ceilings.",
	},
	"open_space_below": {
		"passes_through": true,
		"reveals_below_tile": true,
		"verify_status": "pinned_0.47.05",
		"notes": "Channeling or open space on z reveals z-1 directly beneath and continues flood if z-1 is open.",
	},
	"stairs_down": {
		"reveals_below": true,
		"reveals_above": false,
		"verify_status": "pinned_0.47.05",
	},
	"stairs_up": {
		"reveals_below": false,
		"reveals_above": true,
		"verify_status": "pinned_0.47.05",
	},
	"stairs_updown": {
		"reveals_below": true,
		"reveals_above": true,
		"verify_status": "pinned_0.47.05",
	},
	"ramp_up": {
		"reveals_below": false,
		"reveals_above": true,
		"verify_status": "pinned_0.47.05",
	},
	"grate": {
		"passes_through": false,
		"verify_status": "pinned_0.47.05",
		"notes": "Nothing reveals through floor or wall grates.",
	},
	"fortification": {
		"passes_through": false,
		"verify_status": "pinned_0.47.05",
		"notes": "Nothing reveals through fortifications.",
	},
	"constructed_wall": {
		"passes_through": false,
		"never_rehides": true,
		"verify_status": "pinned_0.47.05",
		"notes": "Constructed walls block further reveal propagation like natural walls and never re-hide previously revealed tiles.",
	},
	"warm_damp_stone": {
		"cancels_dig": true,
		"announces_hazard": true,
		"reveals_fluid_behind_stone": false,
		"verify_status": "pinned_0.47.05",
		"notes": "Warm stone (adjacent magma) and damp stone (adjacent water/brook) cancel digging and warn without revealing the fluid tile behind the stone.",
	},
}


static func get_air_view_direct_depth() -> int:
	return AIR_VIEW_DIRECT_BELOW_DEPTH


static func _mix_u32(v: int) -> int:
	var h: int = v & 0xFFFFFFFF
	h = ((h ^ (h >> 16)) * 0x85EBCA6B) & 0xFFFFFFFF
	h = ((h ^ (h >> 13)) * 0xC2B2AE35) & 0xFFFFFFFF
	h = (h ^ (h >> 16)) & 0xFFFFFFFF
	return h


## Pure deterministic underground unrevealed noise sampler.
## Depends STRICTLY on (x, y, z, world_seed) — NEVER reads any tile contents,
## guaranteeing zero information leakage across ore, cavern, fluid, creature, or artifact.
## Matches DF 0.47.05: ~99.9% pure black space (' '), ~0.1% very sparse dark grey
## (DGRAY, RGB 128,128,128) . / ' / % specks only — zero blue/green/brown/bright colours.
## Returns Vector2i(cp437_glyph, fg_palette_slot).
static func sample_unrevealed_noise(x: int, y: int, z: int, world_seed: int) -> Vector2i:
	var h: int = _mix_u32((world_seed & 0xFFFFFFFF) ^ 0x9E3779B9)
	h = _mix_u32(h ^ (((x + 0x10001) * 0x27D4EB2D) & 0xFFFFFFFF))
	h = _mix_u32(h ^ (((y + 0x20003) * 0x165667B1) & 0xFFFFFFFF))
	h = _mix_u32(h ^ (((z + 0x30005) * 0x9E3779B1) & 0xFFFFFFFF))
	var r: int = ((h >> 8) & 0xFFFFFF) % 10000
	var glyph: int = CP437.G_SPACE
	# Audit #6 census: genuine unrevealed speckle ~1.7% of cells
	# (% . ' in dark grey), OSDF was 0.1% and read as empty black.
	if r < 9830:
		glyph = CP437.G_SPACE      # ' ' (032) — 98.30% pure black
	elif r < 9890:
		glyph = CP437.G_DOT        # . (046) — 0.60%
	elif r < 9940:
		glyph = CP437.G_APOSTROPHE # ' (039) — 0.50%
	else:
		glyph = CP437.G_PERCENT    # % (037) — 0.60%
	return Vector2i(glyph, CP437.DGRAY)


## Returns true if an item dictionary represents a boulder/ore chunk that substitutes to ∙ on z-1.
static func is_boulder_item(it: Dictionary) -> bool:
	var k: String = str(it.get("kind", ""))
	return k == "stone" or k == "ore" or k == "boulder"


## Returns true if a flora entry substitutes to ∙ (tree family) vs · (plant/shrub/sapling/crop) on z-1.
static func is_tree_flora_below(flora_id: int) -> bool:
	if flora_id == 0:
		return false
	var fdata: Dictionary = GlyphTable.get_flora(flora_id)
	var kind: String = str(fdata.get("kind", ""))
	return kind == "tree" or kind == "fungi_tree" or kind == "tree_part"


## Returns true if reveal flood-fill propagates through a tile with the given wall/fortification/grate flags,
## strictly following REVEAL_ADJACENCY_TABLE.
static func does_reveal_pass_through(is_wall: bool, is_fortification: bool, has_grate: bool = false) -> bool:
	if is_wall:
		return false
	if is_fortification:
		return bool(REVEAL_ADJACENCY_TABLE["fortification"]["passes_through"])
	if has_grate:
		return bool(REVEAL_ADJACENCY_TABLE["grate"]["passes_through"])
	return true


## Returns true if horizontal diagonal neighbors reveal during adjacency propagation.
static func reveals_diagonals() -> bool:
	return bool(REVEAL_ADJACENCY_TABLE["horizontal_diagonal"]["reveals"])


## Data export shared by saves, diagnostics, and external tools.
static func export_table() -> Dictionary:
	return {
		"version": "DF_0.47.05_visibility_rules_v1",
		"level_below": LEVEL_BELOW_SUBSTITUTIONS.duplicate(true),
		"unrevealed_noise": UNREVEALED_NOISE_RULE.duplicate(true),
		"reveal_adjacency": REVEAL_ADJACENCY_TABLE.duplicate(true),
	}
