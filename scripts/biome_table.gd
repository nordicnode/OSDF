class_name BiomeTable
extends RefCounted

# Explicit preloads: no global class cache in fresh archive.
const CP437 = preload("res://scripts/cp437.gd")
const GlyphTable = preload("res://scripts/glyph_table.gd")

## Authoritative Classic Dwarf Fortress 0.47.05 Biome, Ground Texture, and Surface Density Table.
## Single source of truth shared by World Generation (SimWorld), Embark Preview (F9),
## Local Map Renderer (FortressRenderer), and Plant Growth (Simulation).
##
## All per-biome density percentages are explicitly flagged as `verify_status: "tuned"`
## with observable bands (never invented as recovered classic constants).

# --- Selectable Primary Embark Biomes (F9 Embark Menu & worldgen_params["primary_biome"]) ---
const EMBARK_BIOMES: Array[Dictionary] = [
	{
		"key": "temperate_grassland",
		"name": "Temperate Grassland",
		"primary_biome_id": 1,    # SimWorld.BIOME_VALLEY
		"secondary_biome_id": 10, # SimWorld.BIOME_SAVANNA
		"tree_density_band": [5, 10],
		"summary": "Trees 5-10% (scattered), dark textured grass",
		"verify_status": "tuned",
	},
	{
		"key": "dense_forest",
		"name": "Dense Forest",
		"primary_biome_id": 9,    # SimWorld.BIOME_DENSE_FOREST
		"secondary_biome_id": 1,  # SimWorld.BIOME_VALLEY (natural clearings)
		"tree_density_band": [22, 35],
		"summary": "Trees 22-35% (dense mixed canopy with clearings)",
		"verify_status": "tuned",
	},
	{
		"key": "desert",
		"name": "Desert",
		"primary_biome_id": 11,   # SimWorld.BIOME_DESERT
		"secondary_biome_id": 12, # SimWorld.BIOME_BADLANDS
		"tree_density_band": [0, 1],
		"summary": "Trees 0-1% (treeless sand ~ & dry badlands)",
		"verify_status": "tuned",
	},
	{
		"key": "tundra",
		"name": "Tundra",
		"primary_biome_id": 13,   # SimWorld.BIOME_TUNDRA
		"secondary_biome_id": 14, # SimWorld.BIOME_GLACIER
		"tree_density_band": [0, 2],
		"summary": "Trees 0-2% (sparse conifers, snow & permafrost)",
		"verify_status": "tuned",
	},
]

# --- Authoritative Per-Biome Density, Species Mix, and Ground Profiles ---
# Keyed by SimWorld.BIOME_* integer ID.
# Species IDs reference SimWorld.FLORA_* constants:
#   1=Oak(♠), 2=WildShrub("), 5=Sapling(τ), 6=Birch(♣), 7=Pine(↑), 8=Willow(Γ),
#   9=Cedar(↨), 10=Saguaro(⌠), 11=Mangrove(╞), 12=FeatherTree(♣ white), 25=SunBerry(")
const BIOMES: Dictionary = {
	1: {
		"id": 1, "key": "temperate_grassland", "name": "Temperate Grassland",
		"verify_status": "tuned",
		"tree_density_band": [5, 10],
		"shrub_density_band": [1, 4],
		"sapling_density_band": [1, 3],
		"tree_pct_dense": 0.8, "tree_pct_mid": 0.8, "tree_pct_open": 0, # staged grassland tree 0.54% cols (census3); fractional pct, permille roll
		"shrub_pct_dense": 1.7, "shrub_pct_mid": 0.9, "shrub_pct_open": 0.9, # staged shrub 1.15%
		"sapling_pct_dense": 0.6, "sapling_pct_mid": 0, "sapling_pct_open": 0, # staged sapling 0.17%
		"tree_species": [1, 6, 7, 9, 31, 32, 33, 35], # near-equal shares staged; willow brook-only
		"shrub_species": [2, 25, 37, 38],
		"sapling_species": 5,
		"base_temp": 15,
		"snow_pct": 0,
		"ground_profile": "grassland",
	},
	2: {
		"id": 2, "key": "riverbank", "name": "Riverbank",
		"verify_status": "tuned",
		"tree_density_band": [6, 14],
		"shrub_density_band": [2, 6],
		"sapling_density_band": [1, 4],
		"tree_pct_dense": 3, "tree_pct_mid": 2, "tree_pct_open": 1, # audit6 trunk density
		"shrub_pct_dense": 5, "shrub_pct_mid": 3, "shrub_pct_open": 1,
		"sapling_pct_dense": 1, "sapling_pct_mid": 1, "sapling_pct_open": 0, # audit5 sapling density
		"tree_species": [8, 11, 1, 6],
		"shrub_species": [2, 25],
		"sapling_species": 5,
		"base_temp": 14,
		"snow_pct": 0,
		"ground_profile": "riverbank",
	},
	3: {
		"id": 3, "key": "highland_ridge", "name": "Highland Ridge",
		"verify_status": "tuned",
		"tree_density_band": [2, 7],
		"shrub_density_band": [1, 3],
		"sapling_density_band": [0, 2],
		"tree_pct_dense": 5, "tree_pct_mid": 2, "tree_pct_open": 1,
		"shrub_pct_dense": 2, "shrub_pct_mid": 1, "shrub_pct_open": 0,
		"sapling_pct_dense": 1, "sapling_pct_mid": 1, "sapling_pct_open": 0,
		"tree_species": [7, 9, 1],
		"shrub_species": [2],
		"sapling_species": 5,
		"base_temp": 9,
		"snow_pct": 0,
		"ground_profile": "highland",
	},
	6: {
		"id": 6, "key": "cavern", "name": "Subterranean Cavern",
		"verify_status": "tuned",
		"tree_density_band": [5, 10],
		"shrub_density_band": [6, 14],
		"sapling_density_band": [0, 0],
		"tree_pct_dense": 10, "tree_pct_mid": 7, "tree_pct_open": 4,
		"shrub_pct_dense": 12, "shrub_pct_mid": 9, "shrub_pct_open": 6,
		"sapling_pct_dense": 0, "sapling_pct_mid": 0, "sapling_pct_open": 0,
		"tree_species": [3, 13, 14, 15, 16, 17, 18, 19],
		"shrub_species": [4, 26],
		"sapling_species": 0,
		"base_temp": 20,
		"snow_pct": 0,
		"ground_profile": "cavern",
	},
	9: {
		"id": 9, "key": "dense_forest", "name": "Dense Forest",
		"verify_status": "tuned",
		"tree_density_band": [22, 35],
		"shrub_density_band": [4, 10],
		"sapling_density_band": [3, 7],
		"tree_pct_dense": 4.1, "tree_pct_mid": 4.1, "tree_pct_open": 4.1, # staged broadleaf tree 3.04% cols (was 3.69 census, coverage/tree low); flatter grove gradient
		"shrub_pct_dense": 12, "shrub_pct_mid": 10, "shrub_pct_open": 8, # staged shrub 8.54% broadleaf, 7.50% conifer
		"sapling_pct_dense": 6.3, "sapling_pct_mid": 5.4, "sapling_pct_open": 4.5, # staged sapling 4.63%
		"tree_species": [1, 6, 7, 9, 31, 32, 33, 34, 35, 36], # near-equal shares staged
		"shrub_species": [2, 25, 37, 38],
		"sapling_species": 5,
		"base_temp": 13,
		"snow_pct": 0,
		"ground_profile": "forest",
	},
	10: {
		"id": 10, "key": "savanna", "name": "Savanna",
		"verify_status": "tuned",
		"tree_density_band": [4, 9],
		"shrub_density_band": [1, 3],
		"sapling_density_band": [0, 2],
		"tree_pct_dense": 2, "tree_pct_mid": 1, "tree_pct_open": 0, # staged savanna tree 0.43% cols
		"shrub_pct_dense": 5, "shrub_pct_mid": 3, "shrub_pct_open": 2, # staged shrub 2.92%
		"sapling_pct_dense": 0.15, "sapling_pct_mid": 0.05, "sapling_pct_open": 0, # staged sapling 0.08%
		"tree_species": [1, 6, 8, 9],
		"shrub_species": [2, 25],
		"sapling_species": 5,
		"base_temp": 21,
		"snow_pct": 0,
		"ground_profile": "grassland",
	},
	11: {
		"id": 11, "key": "desert", "name": "Desert",
		"verify_status": "tuned",
		"tree_density_band": [0, 1],
		"shrub_density_band": [0, 1],
		"sapling_density_band": [0, 0],
		"tree_pct_dense": 0.08, "tree_pct_mid": 0.04, "tree_pct_open": 0.015, # staged desert saguaro 0.06% cols (fractional pct fixes integer floor)
		"shrub_pct_dense": 1.3, "shrub_pct_mid": 0.65, "shrub_pct_open": 0, # staged shrub 0.59%
		"sapling_pct_dense": 0, "sapling_pct_mid": 0, "sapling_pct_open": 0,
		"tree_species": [10], # Saguaro (⌠) only
		"shrub_species": [2],
		"sapling_species": 0,
		"base_temp": 34,
		"snow_pct": 0,
		"ground_profile": "desert",
	},
	12: {
		"id": 12, "key": "badlands", "name": "Badlands",
		"verify_status": "tuned",
		"tree_density_band": [0, 1],
		"shrub_density_band": [0, 1],
		"sapling_density_band": [0, 0],
		"tree_pct_dense": 0, "tree_pct_mid": 0, "tree_pct_open": 0, # staged badlands zero surface plants/grass
		"shrub_pct_dense": 0, "shrub_pct_mid": 0, "shrub_pct_open": 0,
		"sapling_pct_dense": 0, "sapling_pct_mid": 0, "sapling_pct_open": 0,
		"tree_species": [10],
		"shrub_species": [2],
		"sapling_species": 0,
		"base_temp": 30,
		"snow_pct": 0,
		"ground_profile": "badlands",
	},
	13: {
		"id": 13, "key": "tundra", "name": "Tundra",
		"verify_status": "tuned",
		"tree_density_band": [0, 2],
		"shrub_density_band": [0, 2],
		"sapling_density_band": [0, 1],
		"tree_pct_dense": 0, "tree_pct_mid": 0, "tree_pct_open": 0, # staged tundra zero trees/saplings (census3)
		"shrub_pct_dense": 1.3, "shrub_pct_mid": 0.7, "shrub_pct_open": 0, # staged shrub 0.59%
		"sapling_pct_dense": 0, "sapling_pct_mid": 0, "sapling_pct_open": 0,
		"tree_species": [7, 7, 9], # Hardy Pine (↑) & Cedar (↨)
		"shrub_species": [2],
		"sapling_species": 5,
		"base_temp": -3,
		"snow_pct": 52,
		"ground_profile": "tundra",
	},
	14: {
		"id": 14, "key": "glacier", "name": "Glacier",
		"verify_status": "tuned",
		"tree_density_band": [0, 0],
		"shrub_density_band": [0, 0],
		"sapling_density_band": [0, 0],
		"tree_pct_dense": 0, "tree_pct_mid": 0, "tree_pct_open": 0,
		"shrub_pct_dense": 0, "shrub_pct_mid": 0, "shrub_pct_open": 0,
		"sapling_pct_dense": 0, "sapling_pct_mid": 0, "sapling_pct_open": 0,
		"tree_species": [],
		"shrub_species": [],
		"sapling_species": 0,
		"base_temp": -12,
		"snow_pct": 85,
		"ground_profile": "glacier",
	},
}


static func get_embark_biome(key: String) -> Dictionary:
	for entry in EMBARK_BIOMES:
		if str(entry["key"]) == key:
			return entry
	return EMBARK_BIOMES[0]


static func get_embark_biome_index(key: String) -> int:
	for i in range(EMBARK_BIOMES.size()):
		if str(EMBARK_BIOMES[i]["key"]) == key:
			return i
	return 0


static func get_biome(biome_id: int) -> Dictionary:
	if BIOMES.has(biome_id):
		return BIOMES[biome_id]
	return BIOMES[1]


## High-avalanche deterministic integer hash of (x, y, z, world_seed).
## Pure integer arithmetic, zero allocations, no stripes or checkerboard artifacts.
static func ground_hash(x: int, y: int, z: int, world_seed: int) -> int:
	var h: int = (x * 374761393 + y * 668265263 + z * 2147483647 + world_seed * 1442695041 + 1013904223) & 0x7FFFFFFF
	h = ((h ^ (h >> 13)) * 1274126177) & 0x7FFFFFFF
	h = (h ^ (h >> 16)) & 0x7FFFFFFF
	h = ((h * 2246822519) ^ (h >> 15)) & 0x7FFFFFFF
	return h


## Resolves the deterministic rough-floor glyph for a tile.
## Zero allocations. When `varied_ground` is OFF, rough grass/soil/stone/moss render plain `.`.
## Sand always renders `~` (CP437 126).
static func resolve_ground_glyph(x: int, y: int, z: int, world_seed: int, mat_id: int, varied_ground: bool) -> int:
	if mat_id == 40 or mat_id == 41 or mat_id == 42: # M_YELLOW_SAND, M_RED_SAND, M_WHITE_SAND
		return CP437.G_TILDE
	if not varied_ground:
		return CP437.G_DOT
	var h: int = ground_hash(x, y, z, world_seed)
	var r: int = h % 100
	# Weighted 4-glyph distribution (. , ' `) — avoids stripes/checkerboard while using all 4 glyphs
	if r < 34:
		return CP437.G_DOT        # .
	if r < 58:
		return CP437.G_COMMA      # ,
	if r < 79:
		return CP437.G_APOSTROPHE # '
	return CP437.G_GRAVE          # `


## Resolves the deterministic rough-floor foreground colour slot (0..15) for a tile.
## Zero allocations. Keeps surface dark at a glance (~92% dark variants on grass),
## restricts soil/sand/stone speckles strictly to where those materials exist,
## and uses subterranean moss/stone families in caverns.
static func resolve_ground_fg(x: int, y: int, z: int, world_seed: int, mat_id: int, biome_id: int, varied_ground: bool) -> int:
	if mat_id == 40 or mat_id == 41 or mat_id == 42: # Sand keeps exact material colour
		return GlyphTable.get_material_fg(mat_id)
	if not varied_ground:
		return GlyphTable.get_material_fg(mat_id)

	var h: int = ground_hash(x, y, z, world_seed ^ 0x5A3C9)
	var r: int = h % 100

	# Grass (M_GRASS = 2): mostly dark GREEN & BROWN, bright variants rare (~8%)
	if mat_id == 2:
		if biome_id == 13 or biome_id == 14: # Tundra / Glacier cold lichen & hardy grass
			if r < 62:
				return CP437.GREEN
			if r < 86:
				return CP437.BROWN
			if r < 96:
				return CP437.DGRAY
			return CP437.LGREEN
		if biome_id == 11 or biome_id == 12: # Desert succulent grass: dry olive/brown mix (census3/4 GrassDry, census5 Warm light/dark)
			if r < 40:
				return CP437.GREEN
			if r < 85:
				return CP437.BROWN
			return CP437.LGRAY
		if biome_id == 10: # Savanna: drier balance, more olive/yellow dry grass
			if r < 32:
				return CP437.GREEN
			if r < 60:
				return CP437.LGREEN
			if r < 94:
				return CP437.BROWN
			return CP437.YELLOW
		# Temperate Grassland, Dense Forest, Riverbank, Highland.
		# Audit #3 genuine Temperate Shrubland embark (200x75, 2026-12-19):
		# map-pixel census dark green 3.36% / bright green 3.29% / olive
		# 1.36% -- grass is roughly half dark, half bright green species,
		# NOT the old 74% dark / 6% bright mix (OSDF census was 6.22/0.76).
		# Audit #5 map census: OSDF olive 2.98% vs genuine fresh 0.75%;
		# olive/yellow grass share halved.
		# Audit #6: olive census still 1.63% vs genuine 0.75%;
		# olive/yellow grass share cut to ~4%.
		if r < 47:
			return CP437.GREEN
		if r < 96:
			return CP437.LGREEN
		if r < 99:
			return CP437.BROWN
		return CP437.YELLOW

	# Loam Soil (M_SOIL = 1): BROWN & DGRAY family only (no orange noise)
	if mat_id == 1:
		if r < 78:
			return CP437.BROWN
		return CP437.DGRAY

	# Red Clay (M_CLAY = 12): RED & BROWN family
	if mat_id == 12:
		if r < 70:
			return CP437.RED
		return CP437.BROWN

	# Underground Cave Moss (M_CAVE_MOSS = 51): subterranean CYAN / BLUE / DGRAY family
	if mat_id == 51:
		if r < 70:
			return CP437.CYAN
		if r < 86:
			return CP437.BLUE
		if r < 95:
			return CP437.DGRAY
		return CP437.LCYAN

	# Rough stone floors (Granite=3, Limestone=4, Slate=5, Sandstone=19, etc.)
	var base_fg: int = GlyphTable.get_material_fg(mat_id)
	if mat_id == 3: # Granite: LGRAY with subdued DGRAY speckles
		return CP437.DGRAY if r < 30 else CP437.LGRAY
	if mat_id == 4: # Limestone: WHITE/LGRAY with subdued LGRAY/DGRAY speckles
		if r < 55:
			return CP437.LGRAY
		if r < 85:
			return CP437.WHITE
		return CP437.DGRAY
	if mat_id == 19: # Sandstone: BROWN with subdued DGRAY speckles
		return CP437.DGRAY if r < 25 else CP437.BROWN
	return base_fg


static func export_table() -> Dictionary:
	return {
		"version": "DF_0.47.05_biome_table_v1",
		"embark_biomes": EMBARK_BIOMES.duplicate(true),
		"biomes": BIOMES.duplicate(true),
	}
