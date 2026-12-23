class_name GlyphTable
extends RefCounted

# Explicit preloads: no global class cache in fresh archive.
const CP437 = preload("res://scripts/cp437.gd")
const WorkshopFootprints = preload("res://scripts/workshop_footprints.gd")

## Authoritative Classic Dwarf Fortress 0.47.05 First Glyph Assignment Table:
## Terrain, Stone, Ore, Gems, Flora, Fluids, Vapors, Designations, and Constructions.
##
## Single source of truth keyed by tile meaning, material, and state.
## Shared by FortressRenderer, Look mode (k), SimWorld, and JSON save/data exports.
## Strict CP437 glyph indices (0..255) and strict 16-colour palette slots (0..15) only.

# --- Varied Ground Family (exact classic set: . , ' `) ---
const VARIED_GROUND_GLYPHS: Array[int] = [
	CP437.G_DOT,        # .
	CP437.G_COMMA,      # ,
	CP437.G_APOSTROPHE, # '
	CP437.G_GRAVE,      # `
]

# --- Material Categories ---
const CAT_AIR := "air"
const CAT_SOIL := "soil"
const CAT_SAND := "sand"
const CAT_GRASS := "grass"
const CAT_STONE := "stone"
const CAT_ORE := "ore"
const CAT_GEM := "gem"
const CAT_COAL := "coal"
const CAT_WOOD := "wood"
const CAT_METAL := "metal"
const CAT_BONE := "bone"
const CAT_CONSTRUCTED := "constructed"

# --- Authoritative Material Table (keyed by SimWorld M_* ID) ---
# Per-material colour is raw DF 0.47.05 data, never taste:
#   - Microcline & Raw Adamantine = LIGHT_CYAN (11)
#   - Kimberlite = BLUE (1) — ONLY blue stone
#   - Cobaltite = LIGHT_BLUE (9) — ONLY light blue stone
#   - Garnierite = LIGHT_GREEN (10) — ONLY light green stone
#   - No natural stone uses BLACK (0), CYAN (3), or LIGHT_MAGENTA (13)
# Per-ore tile glyph pinned from DF 0.47.05 raw/objects/inorganic_stone_mineral.txt:
#   - £ (156): Hematite, Limonite, Native Gold, Native Silver, Native Copper, Malachite,
#              Tetrahedrite, Galena, Cassiterite, Sphalerite, Garnierite, Cobaltite, Raw Adamantine
#   - * (42):  Pitchblende, Selenite
#   - ~ (126): Magnetite
#   - % (37):  Bismuthinite
#   - ☼ (15):  All gems (Ruby, Emerald, Sapphire, Diamond) and coals (Bituminous Coal, Lignite)
const MATERIALS: Dictionary = {
	# Base terrain & legacy IDs (0..13 preserved for save/test compatibility)
	0: {"id": 0, "key": "air", "name": "Air", "category": CAT_AIR, "fg": CP437.DGRAY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SPACE, "double_wall": false},
	1: {"id": 1, "key": "loam_soil", "name": "Loam Soil", "category": CAT_SOIL, "fg": CP437.BROWN, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_MED, "double_wall": false},
	2: {"id": 2, "key": "grass", "name": "Grass", "category": CAT_GRASS, "fg": CP437.GREEN, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_MED, "double_wall": false},
	3: {"id": 3, "key": "granite", "name": "Granite", "category": CAT_STONE, "fg": CP437.LIGHT_GREY, "bg": CP437.DARK_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	4: {"id": 4, "key": "limestone", "name": "Limestone", "category": CAT_STONE, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	5: {"id": 5, "key": "slate", "name": "Slate", "category": CAT_STONE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	6: {"id": 6, "key": "hematite", "name": "Hematite", "category": CAT_ORE, "fg": CP437.RED, "bg": CP437.DARK_GREY, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	7: {"id": 7, "key": "native_gold", "name": "Native Gold", "category": CAT_ORE, "fg": CP437.YELLOW, "bg": CP437.BROWN, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	8: {"id": 8, "key": "bituminous_coal", "name": "Bituminous Coal", "category": CAT_COAL, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SUN, "double_wall": true},
	9: {"id": 9, "key": "wood", "name": "Oak Wood", "category": CAT_WOOD, "fg": CP437.YELLOW, "bg": CP437.BROWN, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": false},
	10: {"id": 10, "key": "stone_block", "name": "Stone Block", "category": CAT_CONSTRUCTED, "fg": CP437.LIGHT_GREY, "bg": CP437.DARK_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	11: {"id": 11, "key": "obsidian", "name": "Obsidian", "category": CAT_STONE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	12: {"id": 12, "key": "red_clay", "name": "Red Clay", "category": CAT_SOIL, "fg": CP437.RED, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_MED, "double_wall": false},
	13: {"id": 13, "key": "slade", "name": "Raw Slade", "category": CAT_STONE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},

	# Exact DF 0.47.05 Stones & Minerals (14..39)
	14: {"id": 14, "key": "microcline", "name": "Microcline", "category": CAT_STONE, "fg": CP437.LIGHT_CYAN, "bg": CP437.CYAN, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	15: {"id": 15, "key": "kimberlite", "name": "Kimberlite", "category": CAT_STONE, "fg": CP437.BLUE, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	16: {"id": 16, "key": "cobaltite", "name": "Cobaltite", "category": CAT_ORE, "fg": CP437.LIGHT_BLUE, "bg": CP437.BLUE, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	17: {"id": 17, "key": "garnierite", "name": "Garnierite", "category": CAT_ORE, "fg": CP437.LIGHT_GREEN, "bg": CP437.GREEN, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	18: {"id": 18, "key": "raw_adamantine", "name": "Raw Adamantine", "category": CAT_ORE, "fg": CP437.LIGHT_CYAN, "bg": CP437.CYAN, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	19: {"id": 19, "key": "sandstone", "name": "Sandstone", "category": CAT_STONE, "fg": CP437.BROWN, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	20: {"id": 20, "key": "bauxite", "name": "Bauxite", "category": CAT_STONE, "fg": CP437.RED, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	21: {"id": 21, "key": "cinnabar", "name": "Cinnabar", "category": CAT_ORE, "fg": CP437.LIGHT_RED, "bg": CP437.RED, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	22: {"id": 22, "key": "serpentine", "name": "Serpentine", "category": CAT_STONE, "fg": CP437.GREEN, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	23: {"id": 23, "key": "native_copper", "name": "Native Copper", "category": CAT_ORE, "fg": CP437.BROWN, "bg": CP437.BLACK, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	24: {"id": 24, "key": "native_silver", "name": "Native Silver", "category": CAT_ORE, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	25: {"id": 25, "key": "malachite", "name": "Malachite", "category": CAT_ORE, "fg": CP437.GREEN, "bg": CP437.BLACK, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	26: {"id": 26, "key": "galena", "name": "Galena", "category": CAT_ORE, "fg": CP437.WHITE, "bg": CP437.DARK_GREY, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	27: {"id": 27, "key": "limonite", "name": "Limonite", "category": CAT_ORE, "fg": CP437.YELLOW, "bg": CP437.BROWN, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	28: {"id": 28, "key": "tetrahedrite", "name": "Tetrahedrite", "category": CAT_ORE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	29: {"id": 29, "key": "cassiterite", "name": "Cassiterite", "category": CAT_ORE, "fg": CP437.BROWN, "bg": CP437.BLACK, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	30: {"id": 30, "key": "sphalerite", "name": "Sphalerite", "category": CAT_ORE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_POUND, "ore_glyph": CP437.G_POUND, "double_wall": true},
	# DF 0.47.05 ores/minerals assigned * (42), ~ (126), % (37)
	31: {"id": 31, "key": "pitchblende", "name": "Pitchblende", "category": CAT_ORE, "fg": CP437.MAGENTA, "bg": CP437.BLACK, "wall_glyph": CP437.G_ASTERISK, "ore_glyph": CP437.G_ASTERISK, "double_wall": true},
	32: {"id": 32, "key": "selenite", "name": "Selenite", "category": CAT_ORE, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_ASTERISK, "ore_glyph": CP437.G_ASTERISK, "double_wall": true},
	33: {"id": 33, "key": "magnetite", "name": "Magnetite", "category": CAT_ORE, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_TILDE, "ore_glyph": CP437.G_TILDE, "double_wall": true},
	34: {"id": 34, "key": "bismuthinite", "name": "Bismuthinite", "category": CAT_ORE, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_PERCENT, "ore_glyph": CP437.G_PERCENT, "double_wall": true},

	# Gems & Coal (all use ☼ = CP437 15)
	35: {"id": 35, "key": "lignite", "name": "Lignite", "category": CAT_COAL, "fg": CP437.DARK_GREY, "bg": CP437.BLACK, "wall_glyph": CP437.G_SUN, "double_wall": true},
	36: {"id": 36, "key": "ruby", "name": "Rough Ruby", "category": CAT_GEM, "fg": CP437.LIGHT_RED, "bg": CP437.RED, "wall_glyph": CP437.G_SUN, "double_wall": true},
	37: {"id": 37, "key": "emerald", "name": "Rough Emerald", "category": CAT_GEM, "fg": CP437.LIGHT_GREEN, "bg": CP437.GREEN, "wall_glyph": CP437.G_SUN, "double_wall": true},
	38: {"id": 38, "key": "sapphire", "name": "Rough Sapphire", "category": CAT_GEM, "fg": CP437.LIGHT_BLUE, "bg": CP437.BLUE, "wall_glyph": CP437.G_SUN, "double_wall": true},
	39: {"id": 39, "key": "diamond", "name": "Rough Clear Diamond", "category": CAT_GEM, "fg": CP437.WHITE, "bg": CP437.LIGHT_CYAN, "wall_glyph": CP437.G_SUN, "double_wall": true},

	# Sand (uses ~ = CP437 126)
	40: {"id": 40, "key": "yellow_sand", "name": "Yellow Sand", "category": CAT_SAND, "fg": CP437.YELLOW, "bg": CP437.BLACK, "wall_glyph": CP437.G_TILDE, "double_wall": false},
	41: {"id": 41, "key": "red_sand", "name": "Red Sand", "category": CAT_SAND, "fg": CP437.RED, "bg": CP437.BLACK, "wall_glyph": CP437.G_TILDE, "double_wall": false},
	42: {"id": 42, "key": "white_sand", "name": "White Sand", "category": CAT_SAND, "fg": CP437.WHITE, "bg": CP437.BLACK, "wall_glyph": CP437.G_TILDE, "double_wall": false},

	# Metals & Bone (for doors, floodgates, hatches, tracks, supports, grates)
	43: {"id": 43, "key": "iron", "name": "Iron", "category": CAT_METAL, "fg": CP437.WHITE, "bg": CP437.DARK_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	44: {"id": 44, "key": "copper", "name": "Copper", "category": CAT_METAL, "fg": CP437.LIGHT_RED, "bg": CP437.BROWN, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	45: {"id": 45, "key": "gold", "name": "Gold", "category": CAT_METAL, "fg": CP437.YELLOW, "bg": CP437.BROWN, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	46: {"id": 46, "key": "steel", "name": "Steel", "category": CAT_METAL, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	47: {"id": 47, "key": "adamantine", "name": "Adamantine", "category": CAT_METAL, "fg": CP437.LIGHT_CYAN, "bg": CP437.CYAN, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": true},
	48: {"id": 48, "key": "bone", "name": "Bone", "category": CAT_BONE, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": false},
	# Fungiwood / named woods for constructions
	49: {"id": 49, "key": "tower_cap_wood", "name": "Tower-Cap Wood", "category": CAT_WOOD, "fg": CP437.WHITE, "bg": CP437.LIGHT_GREY, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": false},
	50: {"id": 50, "key": "nether_cap_wood", "name": "Nether-Cap Wood", "category": CAT_WOOD, "fg": CP437.LIGHT_BLUE, "bg": CP437.BLUE, "wall_glyph": CP437.G_SHADE_DARK, "double_wall": false},
	51: {"id": 51, "key": "cave_moss", "name": "Cave Moss", "category": CAT_SOIL, "fg": CP437.CYAN, "bg": CP437.BLACK, "wall_glyph": CP437.G_SHADE_MED, "double_wall": false},
}

# --- Authoritative Flora & Species Table (keyed by SimWorld FLORA_* ID) ---
# Shrub is ALWAYS " (CP437 34) in species colour. NEVER ♠.
# Sapling is ALWAYS τ (CP437 231) in species colour.
# Trees use classic species family glyphs: ♣ ♠ Γ ↑ ¶ ↨ ⌠ ╞.
# Underground fungi tree colours pinned from DF 0.47.05:
#   Spore Tree = CYAN, Nether-Cap = BLUE, Blood Thorn = RED, Goblin-Cap = LIGHT_RED,
#   Glumprong = MAGENTA, Tunnel Tube = LIGHT_MAGENTA, Fungiwood = YELLOW,
#   Tower-Cap & Feather Tree = WHITE.
const FLORA_TABLE: Dictionary = {
	0: {"id": 0, "key": "none", "name": "None", "kind": "none", "glyph": CP437.G_SPACE, "fg": CP437.DGRAY, "passable": true},
	# Surface trees (by species family)
	1: {"id": 1, "key": "oak_tree", "name": "Oak Tree", "kind": "tree", "glyph": CP437.G_SPADE, "fg": CP437.GREEN, "passable": false},
	2: {"id": 2, "key": "wild_shrub", "name": "Wild Strawberry Shrub", "kind": "shrub", "glyph": CP437.G_QUOTE, "fg": CP437.GREEN, "passable": true},
	3: {"id": 3, "key": "tower_cap", "name": "Tower-Cap", "kind": "fungi_tree", "glyph": CP437.G_PILCROW, "fg": CP437.WHITE, "passable": false},
	4: {"id": 4, "key": "cave_shrub", "name": "Cave Wheat Shrub", "kind": "fungi_shrub", "glyph": CP437.G_QUOTE, "fg": CP437.YELLOW, "passable": true},
	5: {"id": 5, "key": "sapling", "name": "Oak Sapling", "kind": "sapling", "glyph": CP437.G_TAU, "fg": CP437.GREEN, "passable": true},
	6: {"id": 6, "key": "birch_tree", "name": "Birch Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	7: {"id": 7, "key": "pine_tree", "name": "Pine Tree", "kind": "tree", "glyph": CP437.G_UP, "fg": CP437.GREEN, "passable": false},
	8: {"id": 8, "key": "willow_tree", "name": "Willow Tree", "kind": "tree", "glyph": 244, "fg": CP437.GREEN, "passable": false},
	9: {"id": 9, "key": "cedar_tree", "name": "Cedar Tree", "kind": "tree", "glyph": CP437.G_UPDOWN_BASE, "fg": CP437.GREEN, "passable": false},
	10: {"id": 10, "key": "saguaro_tree", "name": "Saguaro", "kind": "tree", "glyph": CP437.G_INTEGRAL_TOP, "fg": CP437.GREEN, "passable": false},
	11: {"id": 11, "key": "mangrove_tree", "name": "Mangrove Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	12: {"id": 12, "key": "feather_tree", "name": "Feather Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.WHITE, "passable": false},
	# Underground fungi trees (exact DF 0.47.05 species colours)
	13: {"id": 13, "key": "spore_tree", "name": "Spore Tree", "kind": "fungi_tree", "glyph": CP437.G_CLUB, "fg": CP437.CYAN, "passable": false},
	14: {"id": 14, "key": "nether_cap", "name": "Nether-Cap", "kind": "fungi_tree", "glyph": CP437.G_PILCROW, "fg": CP437.BLUE, "passable": false},
	15: {"id": 15, "key": "blood_thorn", "name": "Blood Thorn", "kind": "fungi_tree", "glyph": 181, "fg": CP437.RED, "passable": false},
	16: {"id": 16, "key": "goblin_cap", "name": "Goblin-Cap", "kind": "fungi_tree", "glyph": CP437.G_SPADE, "fg": CP437.LIGHT_RED, "passable": false},
	17: {"id": 17, "key": "glumprong", "name": "Glumprong", "kind": "tree", "glyph": 180, "fg": CP437.MAGENTA, "passable": false},
	18: {"id": 18, "key": "tunnel_tube", "name": "Tunnel Tube", "kind": "fungi_tree", "glyph": CP437.G_UPDOWN_BASE, "fg": CP437.LIGHT_MAGENTA, "passable": false},
	19: {"id": 19, "key": "fungiwood", "name": "Fungiwood", "kind": "fungi_tree", "glyph": CP437.G_PILCROW, "fg": CP437.YELLOW, "passable": false},
	# Classic tree part tiles (trunk, branch, root, canopy)
	20: {"id": 20, "key": "tree_trunk", "name": "Oak Trunk", "kind": "tree_part", "glyph": CP437.G_O_UPPER, "fg": CP437.BROWN, "passable": false},
	21: {"id": 21, "key": "tree_branch", "name": "Oak Branches", "kind": "tree_part", "glyph": CP437.G_GAMMA, "fg": CP437.BROWN, "passable": true},
	22: {"id": 22, "key": "tree_root", "name": "Oak Roots", "kind": "tree_part", "glyph": CP437.G_COLON, "fg": CP437.BROWN, "passable": true},
	23: {"id": 23, "key": "tree_canopy", "name": "Oak Canopy", "kind": "tree_part", "glyph": CP437.G_SPADE, "fg": CP437.LIGHT_GREEN, "passable": true},
	# Plump helmet crop (uses ♠ — never a shrub)
	24: {"id": 24, "key": "plump_helmet", "name": "Plump Helmet", "kind": "crop", "glyph": CP437.G_SPADE, "fg": CP437.MAGENTA, "passable": true},
	# Additional coloured shrub species (all use ")
	25: {"id": 25, "key": "sun_berry_shrub", "name": "Sun Berry Shrub", "kind": "shrub", "glyph": CP437.G_QUOTE, "fg": CP437.LIGHT_GREEN, "passable": true},
	26: {"id": 26, "key": "dimple_cup_shrub", "name": "Dimple Cup Shrub", "kind": "fungi_shrub", "glyph": CP437.G_QUOTE, "fg": CP437.BLUE, "passable": true},
	27: {"id": 27, "key": "sliver_barb", "name": "Sliver Barb", "kind": "shrub", "glyph": CP437.G_QUOTE, "fg": CP437.GREEN, "passable": true},
	28: {"id": 28, "key": "eyeball_grass", "name": "Eyeball Grass", "kind": "grass", "glyph": CP437.G_O_UPPER, "fg": CP437.LGRAY, "passable": true},
	29: {"id": 29, "key": "wormy_tendrils", "name": "Wormy Tendrils", "kind": "grass", "glyph": 242, "fg": CP437.MAGENTA, "passable": true},
	# Fruit/nut+berry species (plant_new_trees/plant_garden raws):
	# audit19 genuine canopy red/purple/yellow = flower/fruit prints.
	30: {"id": 30, "key": "glumprong_sapling", "name": "Glumprong Sapling", "kind": "sapling", "glyph": CP437.G_TAU, "fg": CP437.GREEN, "passable": true},
	31: {"id": 31, "key": "plum_tree", "name": "Plum Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	32: {"id": 32, "key": "apple_tree", "name": "Apple Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	33: {"id": 33, "key": "cherry_tree", "name": "Cherry Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	34: {"id": 34, "key": "pear_tree", "name": "Pear Tree", "kind": "tree", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "passable": false},
	35: {"id": 35, "key": "hazel_tree", "name": "Hazel Tree", "kind": "tree", "glyph": CP437.G_SPADE, "fg": CP437.GREEN, "passable": false},
	36: {"id": 36, "key": "walnut_tree", "name": "Walnut Tree", "kind": "tree", "glyph": CP437.G_SPADE, "fg": CP437.GREEN, "passable": false},
	37: {"id": 37, "key": "raspberry_bush", "name": "Raspberry Bush", "kind": "shrub", "glyph": CP437.G_QUOTE, "fg": CP437.GREEN, "passable": true},
	38: {"id": 38, "key": "blackberry_bush", "name": "Blackberry Bush", "kind": "shrub", "glyph": CP437.G_QUOTE, "fg": CP437.GREEN, "passable": true},
}


## Staged follow-up 2: species/season growth prints from shipped
## 0.47.05 plant raws. Returns {glyph: override or -1, fg: slot}.
## Deciduous (oak/birch/sapling): leaves 0..300000; green to
## 209999, bright yellow 210000..239999, bright red
## 240000..269999, red 270000..300000, bare after (fg -1 =
## host branch/twig default). Evergreen green all year; pine
## overrides host glyph with '*'. Willow catkins prio3 '*'
## bright white 30000..99999. Mangrove flowers club bright
## white 50000..119999. Feather white all year, eggs '%'
## bright white 120000..200000. Underground/glumprong/blood
## thorn have no growths: species colour year-round.
static func tree_print(flora_id: int, year_tick: int) -> Dictionary:
	var yt: int = ((year_tick % 403200) + 403200) % 403200
	match flora_id:
		1, 5, 6: # oak, oak sapling, birch: deciduous
			if yt <= 209999:
				return {"glyph": -1, "fg": CP437.GREEN}
			if yt <= 239999:
				return {"glyph": -1, "fg": CP437.YELLOW}
			if yt <= 269999:
				return {"glyph": -1, "fg": CP437.LIGHT_RED}
			if yt <= 300000:
				return {"glyph": -1, "fg": CP437.RED}
			return {"glyph": -1, "fg": -1}
		7: # pine: '*' green all year
			return {"glyph": 42, "fg": CP437.GREEN}
		8: # willow: catkins over evergreen leaves
			if yt >= 30000 and yt <= 99999:
				return {"glyph": 42, "fg": CP437.WHITE}
			return {"glyph": -1, "fg": CP437.GREEN}
		11: # mangrove flowers over evergreen leaves
			if yt >= 50000 and yt <= 119999:
				return {"glyph": 5, "fg": CP437.WHITE}
			return {"glyph": -1, "fg": CP437.GREEN}
		10: # saguaro flowers (trunk host)
			if yt >= 50000 and yt <= 119999:
				return {"glyph": 5, "fg": CP437.WHITE}
			return {"glyph": -1, "fg": CP437.GREEN}
		12: # feather tree
			if yt >= 120000 and yt <= 200000:
				return {"glyph": 37, "fg": CP437.WHITE}
			return {"glyph": -1, "fg": CP437.WHITE}
		9: # cedar evergreen
			return {"glyph": -1, "fg": CP437.GREEN}
		31, 32, 33, 34, 35, 36: # fruit/nut raws growth prints
			if yt >= 120000 and yt <= 200000: # fruit '%' prio3
				var fruit_fg: int = CP437.MAGENTA if flora_id == 31 else (CP437.LGREEN if flora_id == 34 else (CP437.BROWN if flora_id >= 35 else CP437.LIGHT_RED))
				return {"glyph": 37, "fg": fruit_fg}
			if yt >= 60000 and yt <= 119999 and flora_id <= 34: # flowers prio2
				return {"glyph": 5, "fg": CP437.MAGENTA if flora_id == 32 else CP437.WHITE}
			if yt <= 209999:
				return {"glyph": -1, "fg": CP437.GREEN}
			if yt <= 239999:
				return {"glyph": -1, "fg": CP437.YELLOW}
			if yt <= 269999:
				return {"glyph": -1, "fg": CP437.LIGHT_RED}
			if yt <= 300000:
				return {"glyph": -1, "fg": CP437.RED}
			return {"glyph": -1, "fg": -1}
		2, 37, 38: # strawberry/raspberry/blackberry fruit '%' prio3
			if yt >= 120000 and yt <= 200000:
				return {"glyph": 37, "fg": CP437.BLACK if flora_id == 38 else CP437.LIGHT_RED}
			return {"glyph": -1, "fg": CP437.GREEN}
		_:
			var row: Dictionary = FLORA_TABLE.get(flora_id, {})
			return {"glyph": -1, "fg": int(row.get("fg", CP437.GREEN))}

# --- Fluid Visual Table ---
const FLUIDS: Dictionary = {
	1: {"key": "water", "name": "Water", "glyph": CP437.G_WAVES, "fg_current": CP437.LIGHT_BLUE, "fg_below": CP437.BLUE},
	2: {"key": "magma", "name": "Magma", "glyph": CP437.G_WAVES, "fg_current": CP437.LIGHT_RED, "fg_below": CP437.RED},
	3: {"key": "brook", "name": "Brook Surface", "glyph": CP437.G_WAVES, "fg_current": CP437.LIGHT_CYAN, "fg_below": CP437.CYAN},
}

# --- Vapor / Mist / Dust / Smoke / Miasma Table ---
# Density 1 -> ░ (176), Density 2 -> ▒ (177), Density 3 -> ▓ (178)
const VAPOR_DENSITY_GLYPHS: Array[int] = [
	CP437.G_SPACE,
	CP437.G_SHADE_LIGHT, # ░
	CP437.G_SHADE_MED,   # ▒
	CP437.G_SHADE_DARK,  # ▓
]

const VAPORS: Dictionary = {
	"dust": {"name": "Dust", "fg": CP437.BROWN},
	"smoke": {"name": "Smoke", "fg": CP437.DARK_GREY},
	"steam": {"name": "Steam", "fg": CP437.WHITE},
	"mist": {"name": "Mist", "fg": CP437.LIGHT_CYAN},
	"miasma": {"name": "Miasma", "fg": CP437.MAGENTA},
}

# --- Contaminant / Surface Context Glyphs ---
# ~ for sand, furrowed soil, dirt road, blood smear.
# ≈ for snow, vomit, blood pool, farm plot.
const SURFACE_CONTEXTS: Dictionary = {
	"blood_smear": {"name": "Smear of Blood", "glyph": CP437.G_TILDE, "fg": CP437.RED},
	"blood_pool": {"name": "Pool of Blood", "glyph": CP437.G_WAVES, "fg": CP437.RED},
	"vomit": {"name": "Vomit", "glyph": CP437.G_WAVES, "fg": CP437.GREEN},
	"snow": {"name": "Snow", "glyph": CP437.G_WAVES, "fg": CP437.WHITE},
	"furrowed_soil": {"name": "Furrowed Soil", "glyph": CP437.G_TILDE, "fg": CP437.BROWN},
	"farm_plot": {"name": "Farm Plot", "glyph": CP437.G_WAVES, "fg": CP437.BROWN},
	"mud": {"name": "Mud", "glyph": CP437.G_COMMA, "fg": CP437.BROWN},
	"ash": {"name": "Ash", "glyph": CP437.G_DOT, "fg": CP437.DARK_GREY},
}

# --- Bridge Orientation Glyphs ---
const BRIDGE_ORIENTATION_GLYPHS: Dictionary = {
	"ew": CP437.G_BOX_DH,       # ═
	"ns": CP437.G_BOX_DV,       # ║
	"raise_e": CP437.G_BOX_VR_D, # ╞
	"raise_w": CP437.G_BOX_VL_D, # ╡
	"raise_n": CP437.G_BOX_HU_D, # ╨
	"raise_s": CP437.G_BOX_HD_D, # ╥
}

const BRIDGE_ORIENTATION_NAMES: Dictionary = {
	"ew": "Retracting (E-W)",
	"ns": "Retracting (N-S)",
	"raise_e": "Raising East",
	"raise_w": "Raising West",
	"raise_n": "Raising North",
	"raise_s": "Raising South",
}

# --- Track Direction Glyphs (box-drawing family by direction) ---
const TRACK_DIRECTION_GLYPHS: Dictionary = {
	"ew": CP437.G_BOX_H,      # ─
	"ns": CP437.G_BOX_V,      # │
	"ne": CP437.G_BOX_BL,     # └
	"nw": CP437.G_BOX_BR,     # ┘
	"se": CP437.G_BOX_TL,     # ┌
	"sw": CP437.G_BOX_TR,     # ┐
	"nse": CP437.G_BOX_VR,    # ├
	"nsw": CP437.G_BOX_VL,    # ┤
	"sew": CP437.G_BOX_HD,    # ┬
	"new": CP437.G_BOX_HU,    # ┴
	"nsew": CP437.G_BOX_CROSS,# ┼
}

# --- Designation Overlay Glyphs (shown ONLY in designation view mode) ---
const DESIGNATION_OVERLAYS: Dictionary = {
	"mine": {"glyph": CP437.G_PLUS, "fg": CP437.YELLOW, "bg": CP437.BROWN},
	"channel": {"glyph": CP437.G_UNDERSCORE, "fg": CP437.YELLOW, "bg": CP437.BROWN},
	"remove_construction": {"glyph": CP437.G_C_UPPER, "fg": CP437.LIGHT_RED, "bg": CP437.RED},
	"traffic_high": {"glyph": CP437.G_H_UPPER, "fg": CP437.LIGHT_CYAN, "bg": CP437.BLUE},
	"traffic_low": {"glyph": CP437.G_L_UPPER, "fg": CP437.YELLOW, "bg": CP437.BROWN},
	"traffic_restricted": {"glyph": CP437.G_R_UPPER, "fg": CP437.LIGHT_RED, "bg": CP437.RED},
}


# --- Material Queries ---

static func get_material(mat_id: int) -> Dictionary:
	if MATERIALS.has(mat_id):
		return MATERIALS[mat_id]
	return MATERIALS[3] # Default Granite


static func get_material_name(mat_id: int) -> String:
	return str(get_material(mat_id).get("name", "Stone"))


static func get_material_category(mat_id: int) -> String:
	return str(get_material(mat_id).get("category", CAT_STONE))


static func get_material_fg(mat_id: int) -> int:
	return CP437.clamp_slot(int(get_material(mat_id).get("fg", CP437.LIGHT_GREY)))


static func get_material_bg(mat_id: int) -> int:
	return CP437.clamp_slot(int(get_material(mat_id).get("bg", CP437.BLACK)))


static func is_double_line_material(mat_id: int) -> bool:
	return bool(get_material(mat_id).get("double_wall", true))


static func get_unmined_wall_glyph(mat_id: int) -> int:
	return int(get_material(mat_id).get("wall_glyph", CP437.G_SHADE_DARK))


# --- Flora Queries ---

static func get_flora(flora_id: int) -> Dictionary:
	if FLORA_TABLE.has(flora_id):
		return FLORA_TABLE[flora_id]
	return FLORA_TABLE[0]


static func get_flora_name(flora_id: int) -> String:
	return str(get_flora(flora_id).get("name", "None"))


static func is_flora_tree(flora_id: int) -> bool:
	var k: String = str(get_flora(flora_id).get("kind", "none"))
	return k == "tree" or k == "fungi_tree"


static func is_flora_fungi(flora_id: int) -> bool:
	var k: String = str(get_flora(flora_id).get("kind", "none"))
	return k == "fungi_tree" or k == "fungi_shrub"


static func is_flora_passable(flora_id: int) -> bool:
	return bool(get_flora(flora_id).get("passable", true))


# --- Varied Ground Query ---

static func get_varied_ground_glyph(tile_hash: int) -> int:
	return VARIED_GROUND_GLYPHS[tile_hash & 3]


# --- Box-Drawing Wall Join Resolver (4-bit NESW mask: N=1, E=2, S=4, W=8) ---

static func get_wall_join_glyph(mask: int, double_line: bool) -> int:
	if double_line:
		match mask & 15:
			0: return CP437.G_BOX_DCROSS # ╬ (pillar/isolated)
			1, 4, 5: return CP437.G_BOX_DV   # ║
			2, 8, 10: return CP437.G_BOX_DH  # ═
			3: return CP437.G_BOX_DBL        # ╚ (N+E)
			6: return CP437.G_BOX_DTL        # ╔ (E+S)
			9: return CP437.G_BOX_DBR        # ╝ (N+W)
			12: return CP437.G_BOX_DTR       # ╗ (S+W)
			7: return CP437.G_BOX_DVR        # ╠ (N+E+S)
			13: return CP437.G_BOX_DVL       # ╣ (N+S+W)
			14: return CP437.G_BOX_DHD       # ╦ (E+S+W)
			11: return CP437.G_BOX_DHU       # ╩ (N+E+W)
			_: return CP437.G_BOX_DCROSS     # ╬ (N+E+S+W)
	else:
		match mask & 15:
			0: return CP437.G_BOX_CROSS      # ┼
			1, 4, 5: return CP437.G_BOX_V    # │
			2, 8, 10: return CP437.G_BOX_H   # ─
			3: return CP437.G_BOX_BL         # └ (N+E)
			6: return CP437.G_BOX_TL         # ┌ (E+S)
			9: return CP437.G_BOX_BR         # ┘ (N+W)
			12: return CP437.G_BOX_TR        # ┐ (S+W)
			7: return CP437.G_BOX_VR         # ├ (N+E+S)
			13: return CP437.G_BOX_VL        # ┤ (N+S+W)
			14: return CP437.G_BOX_HD        # ┬ (E+S+W)
			11: return CP437.G_BOX_HU        # ┴ (N+E+W)
			_: return CP437.G_BOX_CROSS      # ┼ (N+E+S+W)


# --- SECOND GLYPH ASSIGNMENT TABLE (DF 0.47.05): FURNITURE, DUAL-COLOUR, WORKSHOPS, ITEMS, TAGS ---

# --- 1. Furniture Catalogue (material colour unless fixed accent; inverted = fg/bg swap) ---
const FURNITURE_TABLE: Dictionary = {
	"bed": {"name": "Bed", "glyph": CP437.G_THETA, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"table": {"name": "Table", "glyph": CP437.G_BOX_HD_S, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"chair": {"name": "Chair", "glyph": CP437.G_BOX_HD_D, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"throne": {"name": "Throne", "glyph": CP437.G_BOX_HD_D, "inverted": false, "dual_colour": false, "brighter": true, "passable": true},
	"cabinet": {"name": "Cabinet", "glyph": CP437.G_PI, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"chest": {"name": "Chest", "glyph": CP437.G_AE_UPPER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"coffer": {"name": "Coffer", "glyph": CP437.G_AE_UPPER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"armour_stand": {"name": "Armour Stand", "glyph": CP437.G_NOTES, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"weapon_rack": {"name": "Weapon Rack", "glyph": CP437.G_SQRT, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"statue": {"name": "Statue", "glyph": CP437.G_OMEGA, "inverted": false, "dual_colour": false, "brighter": false, "passable": false},
	"coffin": {"name": "Coffin", "glyph": CP437.G_ZERO, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"slab": {"name": "Slab", "glyph": CP437.G_INTERSECT, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"well": {"name": "Well", "glyph": CP437.G_CIRCLE, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"lever": {"name": "Lever", "glyph": CP437.G_O_GRAVE_LOWER, "active_glyph": CP437.G_O_ACUTE_LOWER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"cage": {"name": "Cage", "glyph": CP437.G_EXCL2, "inverted": false, "dual_colour": true, "brighter": false, "passable": true},
	"restraint": {"name": "Restraint", "glyph": CP437.G_SECTION, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"chain": {"name": "Chain", "glyph": CP437.G_SECTION, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"trap": {"name": "Trap", "glyph": CP437.G_CARET, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"gear_assembly": {"name": "Gear Assembly", "glyph": CP437.G_SUN, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"screw_pump": {"name": "Screw Pump", "glyph": CP437.G_DIVIDE, "active_glyph": CP437.G_PERCENT, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"mechanism": {"name": "Mechanism", "glyph": CP437.G_C_CEDILLA_UPPER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"anvil": {"name": "Anvil", "glyph": CP437.G_SIGMA_LOWER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"pedestal": {"name": "Pedestal", "glyph": CP437.G_I_UMLAUT, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"altar": {"name": "Altar", "glyph": CP437.G_E_ACUTE_UPPER, "inverted": false, "dual_colour": false, "brighter": false, "passable": true},
	"display_case": {"name": "Display Case", "glyph": CP437.G_PI, "inverted": true, "dual_colour": false, "brighter": false, "passable": true},
	"bookcase": {"name": "Bookcase", "glyph": CP437.G_EQUIV, "inverted": true, "dual_colour": false, "brighter": false, "passable": true},
	"minecart": {"name": "Minecart", "glyph": CP437.G_SQUARE, "inverted": true, "dual_colour": false, "brighter": false, "passable": true},
}

# --- 2. Complete Dual-Colour Specification (fg & bg pinned in data; never flat single-colour) ---
const DUAL_COLOUR_RULES: Dictionary = {
	"wooden_door": {"glyph": CP437.G_BOX_DV, "fg_rule": "material_fg_bright", "bg_rule": "material_bg_dark", "verify_status": "pinned_0.47.05"},
	"metal_door": {"glyph": CP437.G_EQUIV, "fg_rule": "material_fg", "bg_rule": "material_bg_nonblack", "verify_status": "pinned_0.47.05"},
	"artifact_gem_door": {"glyph": CP437.G_BOX_CROSS, "fg_rule": "gem_fg_bright", "bg_rule": "gem_bg_dark", "verify_status": "pinned_0.47.05"},
	"floodgate_wood_bone": {"glyph": CP437.G_BOX_CROSS_VD, "fg_rule": "material_fg", "bg_rule": "material_bg_nonblack", "verify_status": "pinned_0.47.05"},
	"floodgate_metal": {"glyph": CP437.G_X_UPPER, "fg_rule": "material_fg", "bg_rule": "material_bg_nonblack", "verify_status": "pinned_0.47.05"},
	"floodgate_gem": {"glyph": CP437.G_ASTERISK, "fg_rule": "gem_fg_bright", "bg_rule": "gem_bg_dark", "verify_status": "pinned_0.47.05"},
	"hatch_cover": {"glyph": CP437.G_CENT, "fg_rule": "material_fg", "bg_rule": "material_bg_nonblack", "verify_status": "pinned_0.47.05"},
	"cage": {"glyph": CP437.G_EXCL2, "fg_rule": "material_fg", "bg_rule": "material_bg_nonblack", "verify_status": "pinned_0.47.05"},
	"barrel_empty": {"glyph": CP437.G_DIVIDE, "fg_rule": "black", "bg_rule": "material_bg_dark", "verify_status": "pinned_0.47.05"},
	"barrel_filled": {"glyph": CP437.G_DIVIDE, "fg_rule": "material_fg_bright", "bg_rule": "material_bg_dark", "verify_status": "pinned_0.47.05"},
	"bin_empty": {"glyph": CP437.G_X_UPPER, "fg_rule": "black", "bg_rule": "material_bg_dark", "verify_status": "pinned_0.47.05"},
	"bin_filled": {"glyph": CP437.G_X_UPPER, "fg_rule": "material_fg_bright", "bg_rule": "material_bg_dark", "verify_status": "pinned_0.47.05"},
}

# --- 3. Multi-Tile Building Patterns: Prompt 4.10 footprints govern (siege 5x5, quern/millstone 1x1, other workshop/furnace rows 3x3; trade depot/wagon outside the 33-row denominator) ---
# Cell tuple: [cp437_glyph: int, color_slot_or_mat: int (-1 = material fg), passable: bool]
const C_MAT := -1

const WORKSHOP_PATTERNS: Dictionary = {
	"carpenter": {
		"name": "Carpenter's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_QUOTE, CP437.BROWN, true], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"mason": {
		"name": "Mason's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SEMICOLON, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"craftsdwarf": {
		"name": "Craftsdwarf's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_SHADE_LIGHT, C_MAT, false], [CP437.G_SHADE_LIGHT, C_MAT, false], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
		],
	},
	"jeweler": {
		"name": "Jeweler's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACE, CP437.LIGHT_CYAN, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"bowyer": {
		"name": "Bowyer's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_LPAREN, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_EPSILON, CP437.BROWN, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"mechanic": {
		"name": "Mechanic's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_HOUSE, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_CARET, CP437.LIGHT_CYAN, false], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"kitchen": {
		"name": "Kitchen", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_DIVIDE, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SEMICOLON, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"still": {
		"name": "Still", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_DIVIDE, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_CIRCLE, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"ashery": {
		"name": "Ashery", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_X_UPPER, CP437.DARK_GREY, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_DIVIDE, CP437.BROWN, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"tanner": {
		"name": "Tanner's Shop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_SHADE_DARK, CP437.BROWN, true], [CP437.G_SHADE_DARK, CP437.BROWN, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_SHADE_DARK, CP437.BROWN, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"butcher": {
		"name": "Butcher's Shop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BOX_HD_S, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_SHADE_DARK, CP437.RED, true], [CP437.G_SHADE_DARK, CP437.RED, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SHADE_DARK, CP437.RED, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"fishery": {
		"name": "Fishery", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_SHADE_LIGHT, C_MAT, false], [CP437.G_ALPHA, CP437.LIGHT_CYAN, false], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
		],
	},
	"farmer": {
		"name": "Farmer's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_A_UPPER, CP437.BROWN, false], [CP437.G_O_UPPER, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_PHI_LOWER, CP437.WHITE, true], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BOX_HD_D, CP437.BROWN, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"loom": {
		"name": "Loom", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BOX_VL, CP437.BROWN, false], [CP437.G_BOX_DH, CP437.BROWN, false], [CP437.G_BOX_VR, CP437.BROWN, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_PHI_LOWER, CP437.WHITE, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"forge": {
		"name": "Metalsmith's Forge", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_INV_BULLET, C_MAT, false], [CP437.G_INV_BULLET, C_MAT, false], [CP437.G_INV_BULLET, C_MAT, false]],
			[[CP437.G_INV_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_INV_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SIGMA_LOWER, CP437.DARK_GREY, false], [CP437.G_RBRACKET, C_MAT, true]],
		],
	},
	"magma_forge": {
		"name": "Magma Forge", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_INV_BULLET, CP437.RED, false], [CP437.G_INV_BULLET, CP437.LIGHT_RED, false], [CP437.G_INV_BULLET, CP437.RED, false]],
			[[CP437.G_INV_BULLET, CP437.RED, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_INV_BULLET, CP437.RED, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SIGMA_LOWER, CP437.DARK_GREY, false], [CP437.G_RBRACKET, C_MAT, true]],
		],
	},
	"smelter": {
		"name": "Smelter", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"magma_smelter": {
		"name": "Magma Smelter", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_BULLET, CP437.LIGHT_RED, false], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
		],
	},
	"siege": {
		"name": "Siege Workshop", "w": 5, "h": 5, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BLOCK_TOP, CP437.BROWN, false], [CP437.G_BLOCK_TOP, CP437.BROWN, false], [CP437.G_BLOCK_RIGHT, CP437.BROWN, false]],
			[[CP437.G_BLOCK_LEFT, CP437.BROWN, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BLOCK_RIGHT, CP437.BROWN, false]],
			[[CP437.G_BLOCK_LEFT, CP437.BROWN, false], [CP437.G_BLOCK_LOW, CP437.BROWN, false], [CP437.G_RBRACKET, C_MAT, true]],
		],
	},
	"clothier": {
		"name": "Clothier's Shop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_SHADE_LIGHT, C_MAT, false], [CP437.G_ORDINAL_MASC, CP437.WHITE, false], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_PHI_LOWER, CP437.WHITE, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
		],
	},
	"dyer": {
		"name": "Dyer's Shop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_DIVIDE, CP437.BLUE, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_TILDE, CP437.LIGHT_BLUE, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"leatherworks": {
		"name": "Leatherworks", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BETA, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"wood_furnace": {
		"name": "Wood Furnace", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_CARET, CP437.LIGHT_RED, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"glass_furnace": {
		"name": "Glass Furnace", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_SUN, CP437.LIGHT_GREEN, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"magma_glass_furnace": {
		"name": "Magma Glass Furnace", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_SUN, CP437.LIGHT_GREEN, false], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
		],
	},
	"kiln": {
		"name": "Kiln", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_PHI_UPPER, CP437.BROWN, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"magma_kiln": {
		"name": "Magma Kiln", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_PHI_UPPER, CP437.BROWN, false], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
			[[CP437.G_BULLET, CP437.RED, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, CP437.RED, false]],
		],
	},
	"soap_maker": {
		"name": "Soap Maker's Workshop", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_DIVIDE, CP437.BROWN, false], [CP437.G_SQUARE, CP437.WHITE, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"quern": {
		"name": "Quern", "w": 1, "h": 1, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_LBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_CIRCLE, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true]],
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"millstone": {
		"name": "Millstone", "w": 1, "h": 1, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_SUN, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_BULLET, C_MAT, false]],
		],
	},
	"kennel": {
		"name": "Kennel", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_SHADE_LIGHT, C_MAT, false], [CP437.G_EXCL2, CP437.BROWN, false], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
			[[CP437.G_LBRACKET, C_MAT, true], [CP437.G_RBRACKET, C_MAT, true], [CP437.G_SHADE_LIGHT, C_MAT, false]],
		],
	},
	"trade_depot": {
		"name": "Trade Depot", "w": 5, "h": 5, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_O_UPPER, CP437.YELLOW, false], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_O_UPPER, CP437.YELLOW, false]],
			[[CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true]],
			[[CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true]],
			[[CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true]],
			[[CP437.G_O_UPPER, CP437.YELLOW, false], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_BLOCK_FULL, C_MAT, true], [CP437.G_O_UPPER, CP437.YELLOW, false]],
		],
	},
	"embark_wagon": {
		"name": "Embark Wagon", "w": 3, "h": 3, "verify_status": "pinned_0.47.05",
		"cells": [
			[[CP437.G_O_UPPER, CP437.BROWN, true], [CP437.G_BOX_DH, CP437.BROWN, true], [CP437.G_O_UPPER, CP437.BROWN, true]],
			[[CP437.G_BOX_DV, CP437.BROWN, true], [CP437.G_EQUIV, CP437.BROWN, true], [CP437.G_BOX_DV, CP437.BROWN, true]],
			[[CP437.G_O_UPPER, CP437.BROWN, true], [CP437.G_BOX_DH, CP437.BROWN, true], [CP437.G_O_UPPER, CP437.BROWN, true]],
		],
	},
}

# --- Authoritative Classic Named Build Menu Catalogs (shared by main.gd & fortress_renderer.gd) ---
# Entry format: {"key": String, "kc": int, "id": String, "label": String, "mat": int}
const BUILD_WORKSHOPS: Array[Dictionary] = [
	{"key": "e", "kc": KEY_E, "id": "leatherworks", "label": "Leather Works", "mat": 9},
	{"key": "q", "kc": KEY_Q, "id": "quern", "label": "Quern", "mat": 3},
	{"key": "M", "kc": KEY_M, "id": "millstone", "label": "Millstone", "mat": 3},
	{"key": "o", "kc": KEY_O, "id": "loom", "label": "Loom", "mat": 9},
	{"key": "k", "kc": KEY_K, "id": "clothier", "label": "Clothier's Shop", "mat": 9},
	{"key": "b", "kc": KEY_B, "id": "bowyer", "label": "Bowyer's Workshop", "mat": 9},
	{"key": "c", "kc": KEY_C, "id": "carpenter", "label": "Carpenter's Workshop", "mat": 9},
	{"key": "f", "kc": KEY_F, "id": "forge", "label": "Metalsmith's Forge", "mat": 43},
	{"key": "j", "kc": KEY_J, "id": "jeweler", "label": "Jeweler's Workshop", "mat": 14},
	{"key": "m", "kc": KEY_M, "id": "mason", "label": "Mason's Workshop", "mat": 3},
	{"key": "u", "kc": KEY_U, "id": "butcher", "label": "Butcher's Shop", "mat": 3},
	{"key": "n", "kc": KEY_N, "id": "tanner", "label": "Tanner's Shop", "mat": 9},
	{"key": "r", "kc": KEY_R, "id": "craftsdwarf", "label": "Craftsdwarf's Workshop", "mat": 3},
	{"key": "s", "kc": KEY_S, "id": "siege", "label": "Siege Workshop", "mat": 9},
	{"key": "t", "kc": KEY_T, "id": "mechanic", "label": "Mechanic's Workshop", "mat": 3},
	{"key": "l", "kc": KEY_L, "id": "still", "label": "Still", "mat": 9},
	{"key": "w", "kc": KEY_W, "id": "farmer", "label": "Farmer's Workshop", "mat": 9},
	{"key": "z", "kc": KEY_Z, "id": "kitchen", "label": "Kitchen", "mat": 4},
	{"key": "h", "kc": KEY_H, "id": "fishery", "label": "Fishery", "mat": 3},
	{"key": "y", "kc": KEY_Y, "id": "ashery", "label": "Ashery", "mat": 5},
	{"key": "d", "kc": KEY_D, "id": "dyer", "label": "Dyer's Shop", "mat": 9},
	{"key": "p", "kc": KEY_P, "id": "soap_maker", "label": "Soap Maker's Workshop", "mat": 4},
	{"key": "a", "kc": KEY_A, "id": "kennel", "label": "Kennel", "mat": 9},
]

const BUILD_FURNACES: Array[Dictionary] = [
	{"key": "w", "kc": KEY_W, "id": "wood_furnace", "label": "Wood Furnace", "mat": 3},
	{"key": "s", "kc": KEY_S, "id": "smelter", "label": "Smelter", "mat": 3},
	{"key": "l", "kc": KEY_L, "id": "magma_smelter", "label": "Magma Smelter", "mat": 11},
	{"key": "f", "kc": KEY_F, "id": "magma_forge", "label": "Magma Forge", "mat": 11},
	{"key": "k", "kc": KEY_K, "id": "kiln", "label": "Kiln", "mat": 12},
	{"key": "n", "kc": KEY_N, "id": "magma_kiln", "label": "Magma Kiln", "mat": 11},
	{"key": "g", "kc": KEY_G, "id": "glass_furnace", "label": "Glass Furnace", "mat": 3},
	{"key": "a", "kc": KEY_A, "id": "magma_glass_furnace", "label": "Magma Glass Furnace", "mat": 11},
]

const BUILD_FURNITURE: Array[Dictionary] = [
	{"key": "b", "kc": KEY_B, "id": "bed", "label": "Bed", "mat": 9},
	{"key": "t", "kc": KEY_T, "id": "table", "label": "Table", "mat": 9},
	{"key": "c", "kc": KEY_C, "id": "chair", "label": "Chair", "mat": 9},
	{"key": "h", "kc": KEY_H, "id": "throne", "label": "Throne", "mat": 45},
	{"key": "f", "kc": KEY_F, "id": "cabinet", "label": "Cabinet", "mat": 9},
	{"key": "n", "kc": KEY_N, "id": "chest", "label": "Chest", "mat": 9},
	{"key": "a", "kc": KEY_A, "id": "armour_stand", "label": "Armour Stand", "mat": 43},
	{"key": "w", "kc": KEY_W, "id": "weapon_rack", "label": "Weapon Rack", "mat": 43},
	{"key": "s", "kc": KEY_S, "id": "statue", "label": "Statue", "mat": 3},
	{"key": "o", "kc": KEY_O, "id": "coffin", "label": "Coffin", "mat": 3},
	{"key": "l", "kc": KEY_L, "id": "slab", "label": "Slab", "mat": 4},
	{"key": "e", "kc": KEY_E, "id": "well", "label": "Well", "mat": 3},
	{"key": "v", "kc": KEY_V, "id": "lever", "label": "Lever", "mat": 3},
	{"key": "j", "kc": KEY_J, "id": "cage", "label": "Cage", "mat": 9},
	{"key": "r", "kc": KEY_R, "id": "restraint", "label": "Restraint", "mat": 43},
	{"key": "p", "kc": KEY_P, "id": "trap", "label": "Trap", "mat": 3},
	{"key": "g", "kc": KEY_G, "id": "gear_assembly", "label": "Gear Assembly", "mat": 9},
	{"key": "u", "kc": KEY_U, "id": "screw_pump", "label": "Screw Pump", "mat": 9},
	{"key": "m", "kc": KEY_M, "id": "mechanism", "label": "Mechanism", "mat": 3},
	{"key": "i", "kc": KEY_I, "id": "anvil", "label": "Anvil", "mat": 43},
	{"key": "d", "kc": KEY_D, "id": "pedestal", "label": "Pedestal", "mat": 3},
	{"key": "q", "kc": KEY_Q, "id": "altar", "label": "Altar", "mat": 4},
	{"key": "y", "kc": KEY_Y, "id": "display_case", "label": "Display Case", "mat": 9},
	{"key": "k", "kc": KEY_K, "id": "bookcase", "label": "Bookcase", "mat": 9},
	{"key": "z", "kc": KEY_Z, "id": "minecart", "label": "Minecart", "mat": 43},
]

const BUILD_CONSTRUCTIONS: Array[Dictionary] = [
	{"key": "w", "kc": KEY_W, "id": "build_wall", "label": "Wall"},
	{"key": "f", "kc": KEY_F, "id": "build_floor", "label": "Floor"},
	{"key": "d", "kc": KEY_D, "id": "build_door", "label": "Door"},
	{"key": "g", "kc": KEY_G, "id": "build_bridge", "label": "Bridge"},
	{"key": "s", "kc": KEY_S, "id": "build_stairs", "label": "Up/Down Stair"},
	{"key": "r", "kc": KEY_R, "id": "build_ramp", "label": "Ramp"},
	{"key": "t", "kc": KEY_T, "id": "build_fortification", "label": "Fortification"},
	{"key": "x", "kc": KEY_X, "id": "build_floodgate", "label": "Floodgate"},
	{"key": "h", "kc": KEY_H, "id": "build_hatch", "label": "Hatch Cover"},
]

# --- 4. Item Catalogue (material or dye colour; stacked items draw top item; never quality-recoloured) ---
const ITEM_TABLE: Dictionary = {
	"log": {"name": "Log", "glyph": CP437.G_LOG, "dual_colour": false, "default_fg": CP437.BROWN},
	"wood": {"name": "Log", "glyph": CP437.G_LOG, "dual_colour": false, "default_fg": CP437.BROWN},
	"block": {"name": "Block", "glyph": CP437.G_SQUARE, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"bar": {"name": "Bar", "glyph": CP437.G_EQUIV, "dual_colour": false, "default_fg": CP437.WHITE},
	"rough_gem": {"name": "Rough Gem", "glyph": CP437.G_SUN, "dual_colour": false, "default_fg": CP437.LIGHT_GREEN},
	"raw_glass": {"name": "Raw Glass", "glyph": CP437.G_SUN, "dual_colour": false, "default_fg": CP437.LIGHT_GREEN},
	"cut_gem": {"name": "Cut Gem", "glyph": CP437.G_DIAMOND, "dual_colour": false, "default_fg": CP437.LIGHT_RED},
	"weapon": {"name": "Weapon", "glyph": CP437.G_SLASH, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"ammo": {"name": "Bolt", "glyph": CP437.G_SLASH, "flight_h": CP437.G_BOX_H, "flight_v": CP437.G_BOX_V, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"bolt": {"name": "Bolt", "glyph": CP437.G_SLASH, "flight_h": CP437.G_BOX_H, "flight_v": CP437.G_BOX_V, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"arrow": {"name": "Arrow", "glyph": CP437.G_SLASH, "flight_h": CP437.G_BOX_H, "flight_v": CP437.G_BOX_V, "dual_colour": false, "default_fg": CP437.BROWN},
	"armour": {"name": "Armour", "glyph": CP437.G_LBRACKET, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"clothing": {"name": "Clothing", "glyph": CP437.G_LBRACKET, "dual_colour": false, "default_fg": CP437.WHITE},
	"bin": {"name": "Bin", "glyph": CP437.G_X_UPPER, "dual_colour": true, "container": true, "default_fg": CP437.BROWN},
	"barrel": {"name": "Barrel", "glyph": CP437.G_DIVIDE, "dual_colour": true, "container": true, "default_fg": CP437.BROWN},
	"cage": {"name": "Cage", "glyph": CP437.G_EXCL2, "dual_colour": true, "container": false, "default_fg": CP437.BROWN},
	"large_pot": {"name": "Large Pot", "glyph": CP437.G_PHI_UPPER, "dual_colour": false, "default_fg": CP437.BROWN},
	"bag": {"name": "Bag", "glyph": CP437.G_MALE, "dual_colour": false, "default_fg": CP437.WHITE},
	"bucket": {"name": "Bucket", "glyph": CP437.G_U_CIRC_LOWER, "dual_colour": false, "default_fg": CP437.BROWN},
	"mechanism": {"name": "Mechanism", "glyph": CP437.G_C_CEDILLA_UPPER, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"trap_component": {"name": "Trap Component", "glyph": CP437.G_SIGMA_UPPER, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"anvil": {"name": "Anvil", "glyph": CP437.G_SIGMA_LOWER, "dual_colour": false, "default_fg": CP437.DARK_GREY},
	"coin": {"name": "Coins", "glyph": CP437.G_DOLLAR, "dual_colour": false, "default_fg": CP437.YELLOW},
	"prepared_meal": {"name": "Prepared Meal", "glyph": CP437.G_PERCENT, "dual_colour": false, "default_fg": CP437.YELLOW},
	"food": {"name": "Prepared Meal", "glyph": CP437.G_PERCENT, "dual_colour": false, "default_fg": CP437.YELLOW},
	"meat": {"name": "Meat", "glyph": CP437.G_ALPHA, "dual_colour": false, "default_fg": CP437.LIGHT_RED},
	"leather": {"name": "Leather", "glyph": CP437.G_BETA, "dual_colour": false, "default_fg": CP437.BROWN},
	"thread": {"name": "Thread", "glyph": CP437.G_PHI_LOWER, "dual_colour": false, "default_fg": CP437.WHITE},
	"cloth": {"name": "Cloth", "glyph": CP437.G_ORDINAL_MASC, "dual_colour": false, "default_fg": CP437.WHITE},
	"seeds": {"name": "Seeds", "glyph": CP437.G_MID_DOT, "dual_colour": false, "default_fg": CP437.BROWN},
	"egg": {"name": "Egg", "glyph": CP437.G_DEGREE, "dual_colour": false, "default_fg": CP437.WHITE},
	"toy": {"name": "Toy", "glyph": CP437.G_AE_LOWER, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"figurine": {"name": "Figurine", "glyph": CP437.G_A_RING_UPPER, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"totem": {"name": "Totem", "glyph": CP437.G_C_CEDILLA_LOWER, "dual_colour": false, "default_fg": CP437.WHITE},
	"amulet": {"name": "Amulet", "glyph": CP437.G_FEMALE, "dual_colour": false, "default_fg": CP437.YELLOW},
	"ring": {"name": "Ring", "glyph": CP437.G_O_UMLAUT_LOWER, "dual_colour": false, "default_fg": CP437.YELLOW},
	"earring": {"name": "Earring", "glyph": CP437.G_DELTA, "dual_colour": false, "default_fg": CP437.YELLOW},
	"bracelet": {"name": "Bracelet", "glyph": CP437.G_O_UMLAUT_UPPER, "dual_colour": false, "default_fg": CP437.YELLOW},
	"crown": {"name": "Crown", "glyph": CP437.G_MU, "dual_colour": false, "default_fg": CP437.YELLOW},
	"sceptre": {"name": "Sceptre", "glyph": CP437.G_MINUS, "dual_colour": false, "default_fg": CP437.YELLOW},
	"mug": {"name": "Mug", "glyph": CP437.G_PILCROW, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"goblet": {"name": "Goblet", "glyph": CP437.G_PILCROW, "dual_colour": false, "default_fg": CP437.YELLOW},
	"flask": {"name": "Flask", "glyph": CP437.G_INV_EXCL, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"waterskin": {"name": "Waterskin", "glyph": CP437.G_INV_EXCL, "dual_colour": false, "default_fg": CP437.BROWN},
	"instrument": {"name": "Instrument", "glyph": CP437.G_INV_QUESTION, "dual_colour": false, "default_fg": CP437.BROWN},
	"corpse": {"name": "Corpse", "glyph": CP437.G_PERCENT, "dual_colour": false, "default_fg": CP437.RED},
	"body_part": {"name": "Body Part", "glyph": CP437.G_SUP2, "dual_colour": false, "default_fg": CP437.RED},
	"book": {"name": "Book", "glyph": CP437.G_INV_BULLET, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"codex": {"name": "Codex", "glyph": CP437.G_INFINITY, "dual_colour": false, "default_fg": CP437.WHITE},
	"scroll": {"name": "Scroll", "glyph": CP437.G_EQUIV, "dual_colour": false, "default_fg": CP437.WHITE},
	"quire": {"name": "Quire", "glyph": CP437.G_INFINITY, "dual_colour": false, "default_fg": CP437.WHITE},
	"stone": {"name": "Boulder", "glyph": CP437.G_ASTERISK, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
	"ore": {"name": "Ore", "glyph": CP437.G_ASTERISK, "dual_colour": false, "default_fg": CP437.LIGHT_GREY},
}

# --- 5. Quality & Wear Name Tags (TEXT ONLY — never recolour or reglyph map tiles) ---
const QUALITY_TAGS: Array[String] = ["", "-", "+", "*", "≡", "☼"]
const QUALITY_LABELS: Array[String] = ["Plain", "Well-Crafted", "Finely Crafted", "Superior", "Exceptional", "Masterwork"]
const WEAR_TAGS: Array[String] = ["", "x", "X", "XX"]
const WEAR_LABELS: Array[String] = ["Unworn", "Worn", "Threadbare", "Tattered"]


# --- Dual-Colour Container & Structure Helper ---

static func _resolve_dual_bg(mat: Dictionary) -> int:
	var bg: int = CP437.clamp_slot(int(mat.get("bg", CP437.BLACK)))
	if bg != CP437.BLACK:
		return bg
	var cat: String = str(mat.get("category", CAT_STONE))
	if cat == CAT_WOOD:
		return CP437.BROWN
	var fg: int = CP437.clamp_slot(int(mat.get("fg", CP437.LIGHT_GREY)))
	var d: int = CP437.dark(fg)
	return d if d != CP437.BLACK else CP437.DARK_GREY


static func _resolve_container_dual_colors(mat: Dictionary, filled: bool) -> Vector2i:
	var c_bg: int = _resolve_dual_bg(mat)
	if not filled:
		# Empty barrel/bin: black glyph on material dark background (never flat single-colour)
		return Vector2i(CP437.BLACK, c_bg)
	# Filled barrel/bin: bright material foreground on material dark background
	var fg: int = CP437.clamp_slot(int(mat.get("fg", CP437.YELLOW)))
	var c_fg: int = CP437.bright(fg)
	if c_fg == c_bg:
		c_fg = CP437.WHITE if c_bg != CP437.WHITE else CP437.YELLOW
	return Vector2i(c_fg, c_bg)


# --- Building Footprint & Passability Queries ---

static func get_building_footprint(b: Dictionary) -> Vector2i:
	var kind: String = str(b.get("kind", ""))
	if kind == "workshop":
		var wtype: String = str(b.get("workshop_type", "mason"))
		if not WorkshopFootprints.row(wtype).is_empty():
			return WorkshopFootprints.footprint(wtype)
		return Vector2i(3, 3)
	if kind == "trade_depot":
		return Vector2i(5, 5)
	if kind == "embark_wagon":
		return Vector2i(3, 3)
	return Vector2i(int(b.get("w", 1)), int(b.get("h", 1)))


static func is_building_tile_passable(b: Dictionary, lx: int = 0, ly: int = 0) -> bool:
	var kind: String = str(b.get("kind", ""))
	if kind == "workshop" and not WorkshopFootprints.row(str(b.get("workshop_type", ""))).is_empty():
		return WorkshopFootprints.passable_at(str(b.get("workshop_type", "")), lx, ly)
	if kind == "workshop" or kind == "trade_depot" or kind == "embark_wagon":
		var pkey: String = str(b.get("workshop_type", "mason")) if kind == "workshop" else kind
		if WORKSHOP_PATTERNS.has(pkey):
			var pat: Dictionary = WORKSHOP_PATTERNS[pkey]
			var rows: Array = pat["cells"]
			if ly >= 0 and ly < rows.size():
				var row: Array = rows[ly]
				if lx >= 0 and lx < row.size():
					return bool(row[lx][2])
		return true
	if FURNITURE_TABLE.has(kind):
		return bool(FURNITURE_TABLE[kind].get("passable", true))
	if kind == "door" and bool(b.get("locked", false)):
		return false
	return true


static func resolve_wagon_tile(dx: int, dy: int) -> Dictionary:
	var lx: int = dx + 1
	var ly: int = dy + 1
	if lx < 0 or lx > 2 or ly < 0 or ly > 2:
		return {}
	var pat: Dictionary = WORKSHOP_PATTERNS["embark_wagon"]
	var cell: Array = pat["cells"][ly][lx]
	return {
		"glyph": int(cell[0]),
		"fg": int(cell[1]),
		"bg": CP437.BLACK,
		"passable": bool(cell[2]),
		"inverted": false,
		"dual_colour": false,
		"label": "Oak Wood Embark Wagon",
	}


# --- Building, Furniture, Workshop & Dual-Colour Construction Resolver ---
# Returns {"glyph": int, "fg": int, "bg": int, "label": String, "passable": bool, "inverted": bool, "dual_colour": bool}
# Locked doors NEVER flash; locked state is reported in label only.

static func resolve_building_visual(b: Dictionary) -> Dictionary:
	return resolve_building_tile_visual(b, 0, 0)


static func resolve_building_tile_visual(b: Dictionary, lx: int = 0, ly: int = 0) -> Dictionary:
	var kind: String = str(b.get("kind", ""))
	var mat_id: int = int(b.get("material", 10))
	var mat: Dictionary = get_material(mat_id)
	var cat: String = str(mat.get("category", CAT_STONE))
	var mat_name: String = str(mat.get("name", "Stone"))
	var fg: int = CP437.clamp_slot(int(mat.get("fg", CP437.LIGHT_GREY)))
	var bg: int = CP437.clamp_slot(int(mat.get("bg", CP437.BLACK)))
	var locked: bool = bool(b.get("locked", false))
	var active: bool = bool(b.get("active", false))
	var orient: String = str(b.get("orientation", "ew"))

	# 1) Multi-tile Workshops, Furnaces, 5x5 Trade Depot, and 3x3 Embark Wagon
	if kind == "workshop" or kind == "trade_depot" or kind == "embark_wagon":
		var pkey: String = str(b.get("workshop_type", "mason")) if kind == "workshop" else kind
		if not WORKSHOP_PATTERNS.has(pkey):
			pkey = "mason"
		var pat: Dictionary = WORKSHOP_PATTERNS[pkey]
		var rows: Array = pat["cells"]
		var cy: int = clampi(ly, 0, rows.size() - 1)
		var row: Array = rows[cy]
		var cx: int = clampi(lx, 0, row.size() - 1)
		var cell: Array = row[cx]
		var w_glyph: int = int(cell[0])
		var c_spec: int = int(cell[1])
		var base_mat_fg: int = CP437.BROWN if (kind == "trade_depot" and cat == CAT_WOOD) else fg
		var w_fg: int = base_mat_fg if c_spec == C_MAT else CP437.clamp_slot(c_spec)
		var w_pass: bool = bool(cell[2])
		var base_name: String = str(b.get("name", str(pat["name"])))
		if base_name.is_empty():
			base_name = str(pat["name"])
		return {
			"glyph": w_glyph,
			"fg": w_fg,
			"bg": CP437.BLACK,
			"passable": w_pass,
			"inverted": false,
			"dual_colour": false,
			"label": "%s (%s)" % [base_name, "Walkable" if w_pass else "Impassable"],
		}

	# 2) Furniture Catalogue (27-row interim lead, VRF-4.8-furniture-count, PARTIAL)
	if FURNITURE_TABLE.has(kind):
		var fdef: Dictionary = FURNITURE_TABLE[kind]
		var f_glyph: int = int(fdef["glyph"])
		if active and fdef.has("active_glyph"):
			f_glyph = int(fdef["active_glyph"])
		var f_fg: int = fg
		var f_bg: int = CP437.BLACK
		var is_inv: bool = bool(fdef.get("inverted", false))
		var is_dual: bool = bool(fdef.get("dual_colour", false))
		var f_pass: bool = bool(fdef.get("passable", true))
		if bool(fdef.get("brighter", false)):
			f_fg = CP437.bright(f_fg)
		elif kind == "chair" and f_fg != CP437.BLACK:
			f_fg = CP437.dark(f_fg)
		if is_dual:
			f_bg = _resolve_dual_bg(mat)
			if f_fg == f_bg:
				f_fg = CP437.bright(f_fg)
		elif is_inv:
			# Inverted: foreground and background swap (black glyph on material-coloured tile)
			var inv_bg: int = f_fg if f_fg != CP437.BLACK else CP437.LIGHT_GREY
			f_fg = CP437.BLACK
			f_bg = inv_bg
		var f_label: String = str(b.get("name", "%s %s" % [mat_name, str(fdef["name"])]))
		if kind == "lever":
			f_label += " (On)" if active else " (Off)"
		elif kind == "screw_pump":
			f_label += " (Active)" if active else " (Idle)"
		return {
			"glyph": f_glyph,
			"fg": f_fg,
			"bg": f_bg,
			"passable": f_pass,
			"inverted": is_inv,
			"dual_colour": is_dual,
			"label": f_label,
		}

	# 3) Dual-colour & classic constructions (doors, floodgates, hatches, bridges, tracks, supports, grates, roads)
	match kind:
		"door":
			# Stone door: ┼; wooden door: ║ (dual-colour); metal door: ≡ (dual-colour); artifact gem door: ┼ (dual-colour).
			# Locked doors do NOT flash.
			var d_glyph: int = CP437.G_BOX_CROSS
			var d_fg: int = fg
			var d_bg: int = CP437.BLACK
			var d_type: String = "Door"
			var d_dual: bool = false
			if cat == CAT_WOOD:
				d_glyph = CP437.G_BOX_DV # ║
				d_fg = CP437.bright(fg)
				d_bg = _resolve_dual_bg(mat)
				d_type = "Wooden Door"
				d_dual = true
			elif cat == CAT_METAL:
				d_glyph = CP437.G_EQUIV # ≡
				d_fg = fg
				d_bg = _resolve_dual_bg(mat)
				d_type = "Metal Door"
				d_dual = true
			elif cat == CAT_GEM or bool(b.get("artifact_gem", false)):
				d_glyph = CP437.G_BOX_CROSS # ┼
				d_fg = CP437.bright(fg)
				d_bg = _resolve_dual_bg(mat)
				d_type = "Artifact Gem Door"
				d_dual = true
			else:
				d_glyph = CP437.G_BOX_CROSS # ┼
				d_fg = fg
				d_bg = CP437.BLACK
				d_type = "Door"
			var lock_suffix: String = " (Locked)" if locked else ""
			return {
				"glyph": d_glyph,
				"fg": d_fg,
				"bg": d_bg,
				"passable": not locked,
				"inverted": false,
				"dual_colour": d_dual,
				"label": "%s %s%s" % [mat_name, d_type, lock_suffix],
			}
		"floodgate":
			# Wood/bone floodgate: ╫ (dual-colour); metal/gem floodgate: X or * (dual-colour).
			var f_glyph: int = CP437.G_BOX_CROSS_VD # ╫
			var f_fg: int = fg
			var f_bg: int = _resolve_dual_bg(mat)
			if cat == CAT_WOOD:
				f_glyph = CP437.G_BOX_CROSS_VD # ╫
			elif cat == CAT_BONE:
				f_glyph = CP437.G_BOX_CROSS_VD # ╫
			elif cat == CAT_GEM:
				f_glyph = CP437.G_ASTERISK # *
			elif cat == CAT_METAL:
				f_glyph = CP437.G_X_UPPER # X
			else:
				f_glyph = CP437.G_X_UPPER # X
			return {
				"glyph": f_glyph,
				"fg": f_fg,
				"bg": f_bg,
				"passable": true,
				"inverted": false,
				"dual_colour": true,
				"label": "%s Floodgate" % mat_name,
			}
		"hatch":
			# Hatch cover: ¢ (dual-colour)
			var h_bg: int = _resolve_dual_bg(mat)
			return {
				"glyph": CP437.G_CENT, # ¢
				"fg": fg,
				"bg": h_bg,
				"passable": true,
				"inverted": false,
				"dual_colour": true,
				"label": "%s Hatch Cover" % mat_name,
			}
		"barrel":
			var filled: bool = bool(b.get("filled", false))
			var cols: Vector2i = _resolve_container_dual_colors(mat, filled)
			return {
				"glyph": CP437.G_DIVIDE, # ÷
				"fg": cols.x,
				"bg": cols.y,
				"passable": true,
				"inverted": false,
				"dual_colour": true,
				"label": "%s Barrel (%s)" % [mat_name, "Filled" if filled else "Empty"],
			}
		"bin":
			var filled_b: bool = bool(b.get("filled", false))
			var cols_b: Vector2i = _resolve_container_dual_colors(mat, filled_b)
			return {
				"glyph": CP437.G_X_UPPER, # X
				"fg": cols_b.x,
				"bg": cols_b.y,
				"passable": true,
				"inverted": false,
				"dual_colour": true,
				"label": "%s Bin (%s)" % [mat_name, "Filled" if filled_b else "Empty"],
			}
		"bridge":
			var br_glyph: int = int(BRIDGE_ORIENTATION_GLYPHS.get(orient, CP437.G_BOX_DH))
			var br_orient_name: String = str(BRIDGE_ORIENTATION_NAMES.get(orient, "E-W"))
			return {
				"glyph": br_glyph,
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "%s Bridge (%s)" % [mat_name, br_orient_name],
			}
		"track":
			var tr_glyph: int = int(TRACK_DIRECTION_GLYPHS.get(orient, CP437.G_BOX_H))
			return {
				"glyph": tr_glyph,
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "%s Track (%s)" % [mat_name, orient.to_upper()],
			}
		"support":
			return {
				"glyph": CP437.G_I_UPPER, # I
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "%s Support" % mat_name,
			}
		"floor_grate":
			return {
				"glyph": CP437.G_HASH, # #
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "%s Floor Grate" % mat_name,
			}
		"road_dirt":
			return {
				"glyph": CP437.G_TILDE, # ~
				"fg": CP437.BROWN,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "Dirt Road",
			}
		"road_paved":
			return {
				"glyph": CP437.G_SHADE_LIGHT, # ░
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "%s Paved Road" % mat_name,
			}
		"farm_plot":
			return {
				"glyph": CP437.G_WAVES, # ≈
				"fg": CP437.BROWN,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": "Farm Plot",
			}
		_:
			return {
				"glyph": CP437.G_HOUSE,
				"fg": fg,
				"bg": CP437.BLACK,
				"passable": true,
				"inverted": false,
				"dual_colour": false,
				"label": str(b.get("name", "Building")),
			}


# --- Item Visual Resolver (NEVER reads quality, wear, decoration, owner, or artifact_name) ---

static func resolve_item_visual(item: Dictionary) -> Dictionary:
	var kind: String = str(item.get("kind", "stone"))
	var idef: Dictionary = ITEM_TABLE.get(kind, ITEM_TABLE["stone"])
	var glyph: int = int(idef["glyph"])

	# Bolts & arrows in flight use ─ (horizontal) or │ (vertical)
	var flight: String = str(item.get("in_flight", ""))
	if not flight.is_empty():
		if flight == "h" and idef.has("flight_h"):
			glyph = int(idef["flight_h"])
		elif flight == "v" and idef.has("flight_v"):
			glyph = int(idef["flight_v"])

	var mat_id: int = int(item.get("material", 3))
	var mat: Dictionary = get_material(mat_id)
	var fg: int = CP437.clamp_slot(int(mat.get("fg", int(idef.get("default_fg", CP437.LIGHT_GREY)))))
	if item.has("dye_color") and int(item["dye_color"]) >= 0:
		fg = CP437.clamp_slot(int(item["dye_color"]))
	elif kind in ["log", "wood", "leather", "waterskin"] and mat_id == 9:
		fg = CP437.BROWN
	elif kind in ["corpse", "meat", "body_part"] and mat_id == 1:
		fg = CP437.RED if kind == "corpse" else CP437.LIGHT_RED
	elif kind in ["prepared_meal", "food"] and mat_id == 9:
		fg = CP437.YELLOW

	var bg: int = CP437.BLACK
	var is_dual: bool = bool(idef.get("dual_colour", false))
	if is_dual:
		if bool(idef.get("container", false)):
			var filled: bool = bool(item.get("filled", false))
			var cols: Vector2i = _resolve_container_dual_colors(mat, filled)
			fg = cols.x
			bg = cols.y
		else:
			bg = _resolve_dual_bg(mat)
			if fg == bg:
				fg = CP437.bright(fg)

	return {
		"glyph": glyph,
		"fg": fg,
		"bg": bg,
		"dual_colour": is_dual,
		"kind_name": str(idef.get("name", kind.capitalize())),
	}


# --- Item Name Formatting (Quality, Wear, Decoration, Ownership/Artifact — TEXT ONLY) ---

static func format_item_name(item: Dictionary) -> String:
	var base_name: String = str(item.get("name", "Item"))
	var quality: int = clampi(int(item.get("quality", 0)), 0, 5)
	var wear: int = clampi(int(item.get("wear", 0)), 0, 3)
	var deco: String = str(item.get("decoration", ""))
	var art_name: String = str(item.get("artifact_name", ""))

	var out: String = base_name
	if quality > 0:
		var qtag: String = QUALITY_TAGS[quality]
		out = "%s%s%s" % [qtag, out, qtag]
	if not deco.is_empty():
		out = "«%s»" % out
		# Genuine look-precision-identity (PASS 26/0): with
		# SHOW_IMP_QUALITY on (d_init default YES) the improvement
		# quality adds outer marks, e.g. ☼«☼steel short sword☼»☼;
		# off leaves inner marks only. No live off-toggle yet, so
		# the default-on form is rendered when the improvement
		# quality is recorded — PARTIAL.
		var deco_quality: int = clampi(int(item.get("decoration_quality", 0)), 0, 5)
		if deco_quality > 0:
			var dtag: String = QUALITY_TAGS[deco_quality]
			out = "%s%s%s" % [dtag, out, dtag]
	if wear > 0:
		var wtag: String = WEAR_TAGS[wear]
		out = "%s%s%s" % [wtag, out, wtag]
	if not art_name.is_empty():
		out = "%s (%s)" % [art_name, out]
	return out


static func get_item_detail_lines(item: Dictionary) -> Array[String]:
	var lines: Array[String] = []
	var kind: String = str(item.get("kind", ""))
	if kind == "barrel" or kind == "bin":
		lines.append("  Contents: %s" % ("Filled" if bool(item.get("filled", false)) else "Empty"))
	var deco: String = str(item.get("decoration", ""))
	if not deco.is_empty():
		lines.append("  Decorated: %s" % deco)
	var owner: String = str(item.get("owner", ""))
	if not owner.is_empty():
		lines.append("  Owned by %s" % owner)
	return lines


# --- Fluid Visual Resolver ---

static func resolve_fluid_visual(ftype: int, fdepth: int, is_below: bool, show_flow_amounts: bool) -> Dictionary:
	if ftype == 0 or fdepth <= 0 or not FLUIDS.has(ftype):
		return {}
	var fd: Dictionary = FLUIDS[ftype]
	var col: int = int(fd["fg_below"]) if is_below else int(fd["fg_current"])
	var g: int = int(fd["glyph"])
	if show_flow_amounts:
		g = CP437.digit_code(clampi(fdepth, 1, 7))
	return {
		"glyph": g,
		"fg": col,
		"bg": CP437.BLACK,
		"name": str(fd["name"]),
	}


# --- Vapor Visual Resolver ---

static func resolve_vapor_visual(kind: String, density: int) -> Dictionary:
	var d: int = clampi(density, 1, 3)
	var v: Dictionary = VAPORS.get(kind, {"name": "Mist", "fg": CP437.WHITE})
	return {
		"glyph": VAPOR_DENSITY_GLYPHS[d],
		"fg": int(v["fg"]),
		"bg": CP437.BLACK,
		"name": str(v["name"]),
		"density": d,
	}


# --- Data Export (shared by saves, diagnostics, and external tools) ---

static func export_table() -> Dictionary:
	return {
		"version": "DF_0.47.05_glyph_table_v2",
		"varied_ground": VARIED_GROUND_GLYPHS.duplicate(),
		"materials": MATERIALS.duplicate(true),
		"flora": FLORA_TABLE.duplicate(true),
		"fluids": FLUIDS.duplicate(true),
		"vapors": VAPORS.duplicate(true),
		"surface_contexts": SURFACE_CONTEXTS.duplicate(true),
		"bridges": BRIDGE_ORIENTATION_GLYPHS.duplicate(true),
		"tracks": TRACK_DIRECTION_GLYPHS.duplicate(true),
		"designations": DESIGNATION_OVERLAYS.duplicate(true),
		"furniture": FURNITURE_TABLE.duplicate(true),
		"dual_colour_rules": DUAL_COLOUR_RULES.duplicate(true),
		"workshops": WORKSHOP_PATTERNS.duplicate(true),
		"items": ITEM_TABLE.duplicate(true),
		"quality_tags": QUALITY_TAGS.duplicate(),
		"wear_tags": WEAR_TAGS.duplicate(),
	}
