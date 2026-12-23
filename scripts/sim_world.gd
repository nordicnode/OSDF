class_name SimWorld
extends RefCounted

## Single authoritative 3D multi-z-level fortress tile data model.
## Allocated dynamically from embark block dimensions (48x48 tiles per block,
## default 4x4 = 192x192) and explicit vertical strata derived from worldgen
## parameters: Sky, Surface, Soil, Stone, Caverns, Magma Sea, and Underworld.
## Shared by rendering, pathfinding, fluids, temperature, jobs, and inspection.

# Geometry owned by EmbarkGeometry (M1 Lane 1 consolidation); aliases only.
const BLOCK_SIZE := EmbarkGeometry.TILES_PER_EMBARK_TILE
const DEFAULT_EMBARK_BLOCKS_X := EmbarkGeometry.DEFAULT_AXIS
const DEFAULT_EMBARK_BLOCKS_Y := EmbarkGeometry.DEFAULT_AXIS
const MIN_EMBARK_BLOCKS := EmbarkGeometry.AXIS_MIN
const MAX_EMBARK_BLOCKS := EmbarkGeometry.AXIS_MAX

# Default vertical stratum counts (all configurable via worldgen_params)
const DEFAULT_SKY_LEVELS := EmbarkGeometry.LEVELS_ABOVE_GROUND
const DEFAULT_SOIL_LEVELS := 2
const DEFAULT_STONE_LEVELS := 4
const DEFAULT_CAVERN_LEVELS := 3
const DEFAULT_MAGMA_LEVELS := 2
const DEFAULT_UNDERWORLD_LEVELS := 2

# Tile shapes (authoritative geometry)
const SHAPE_OPEN_SPACE := 0
const SHAPE_FLOOR := 1
const SHAPE_WALL := 2
const SHAPE_RAMP := 3
const SHAPE_STAIRS_UP := 4
const SHAPE_STAIRS_DOWN := 5
const SHAPE_STAIRS_UPDOWN := 6
const SHAPE_FORTIFICATION := 7

# Natural flora occupying a floor tile (keyed to GlyphTable.FLORA_TABLE)
const FLORA_NONE := 0
const FLORA_TREE := 1            # Oak Tree (♠)
const FLORA_SHRUB := 2           # Wild Strawberry Shrub (")
const FLORA_FUNGI_TREE := 3      # Tower-Cap (¶ white)
const FLORA_FUNGI_SHRUB := 4     # Cave Wheat Shrub (")
const FLORA_SAPLING := 5         # Oak Sapling (τ)
const FLORA_BIRCH := 6           # Birch Tree (♣)
const FLORA_PINE := 7            # Pine Tree (↑)
const FLORA_WILLOW := 8          # Willow Tree (Γ)
const FLORA_CEDAR := 9           # Cedar Tree (↨)
const FLORA_SAGUARO := 10        # Saguaro (⌠)
const FLORA_MANGROVE := 11       # Mangrove Tree (╞)
const FLORA_FEATHER_TREE := 12   # Feather Tree (♣ white)
const FLORA_SPORE_TREE := 13     # Spore Tree (♣ cyan)
const FLORA_NETHER_CAP := 14     # Nether-Cap (¶ blue)
const FLORA_BLOOD_THORN := 15    # Blood Thorn (⌠ red)
const FLORA_GOBLIN_CAP := 16     # Goblin-Cap (♠ light red)
const FLORA_GLUMPRONG := 17      # Glumprong (╞ magenta)
const FLORA_TUNNEL_TUBE := 18    # Tunnel Tube (↨ light magenta)
const FLORA_FUNGIWOOD := 19      # Fungiwood (¶ yellow)
const FLORA_TREE_TRUNK := 20     # Oak Trunk (O)
const FLORA_TREE_BRANCH := 21    # Oak Branches (Γ)
const FLORA_TREE_ROOT := 22      # Oak Roots (:)
const FLORA_TREE_CANOPY := 23    # Oak Canopy (♠)
const FLORA_PLUMP_HELMET := 24   # Plump Helmet (♠ magenta)
const FLORA_SUN_BERRY := 25      # Sun Berry Shrub (")
const FLORA_DIMPLE_CUP := 26
const FLORA_SLIVER_BARB := 27
const FLORA_EYEBALL_GRASS := 28
const FLORA_WORMY_TENDRILS := 29
const FLORA_GLUMPRONG_SAPLING := 30

# Materials (keyed to GlyphTable.MATERIALS)
const M_AIR := 0
const M_SOIL := 1
const M_GRASS := 2
const M_GRANITE := 3
const M_LIMESTONE := 4
const M_SLATE := 5
const M_IRON_ORE := 6            # Hematite (£ red)
const M_GOLD_ORE := 7            # Native Gold (£ yellow)
const M_COAL := 8                # Bituminous Coal (☼ dark grey)
const M_WOOD := 9                # Oak Wood
const M_STONE_BRICK := 10        # Stone Block
const M_OBSIDIAN := 11           # Obsidian (dark grey)
const M_CLAY := 12               # Red Clay
const M_SLADE := 13              # Raw Slade (dark grey)
const M_MICROCLINE := 14         # Microcline (light cyan)
const M_KIMBERLITE := 15         # Kimberlite (blue — only blue stone)
const M_COBALTITE := 16          # Cobaltite (£ light blue — only light blue stone)
const M_GARNIERITE := 17         # Garnierite (£ light green — only light green stone)
const M_RAW_ADAMANTINE := 18     # Raw Adamantine (£ light cyan)
const M_SANDSTONE := 19          # Sandstone (brown)
const M_BAUXITE := 20            # Bauxite (red)
const M_CINNABAR := 21           # Cinnabar (£ light red)
const M_SERPENTINE := 22         # Serpentine (green)
const M_NATIVE_COPPER := 23      # Native Copper (£ brown)
const M_NATIVE_SILVER := 24      # Native Silver (£ white)
const M_MALACHITE := 25          # Malachite (£ green)
const M_GALENA := 26             # Galena (£ white)
const M_LIMONITE := 27           # Limonite (£ yellow)
const M_TETRAHEDRITE := 28       # Tetrahedrite (£ dark grey)
const M_CASSITERITE := 29        # Cassiterite (£ brown)
const M_SPHALERITE := 30         # Sphalerite (£ dark grey)
const M_PITCHBLENDE := 31        # Pitchblende (* magenta)
const M_SELENITE := 32           # Selenite (* white)
const M_MAGNETITE := 33          # Magnetite (~ dark grey)
const M_BISMUTHINITE := 34       # Bismuthinite (% white)
const M_LIGNITE := 35            # Lignite (☼ dark grey)
const M_RUBY := 36               # Rough Ruby (☼ light red)
const M_EMERALD := 37            # Rough Emerald (☼ light green)
const M_SAPPHIRE := 38           # Rough Sapphire (☼ light blue)
const M_DIAMOND := 39            # Rough Clear Diamond (☼ white)
const M_YELLOW_SAND := 40        # Yellow Sand (~ yellow)
const M_RED_SAND := 41           # Red Sand (~ red)
const M_WHITE_SAND := 42         # White Sand (~ white)
const M_IRON := 43               # Iron metal
const M_COPPER := 44             # Copper metal
const M_GOLD := 45               # Gold metal
const M_STEEL := 46              # Steel metal
const M_ADAMANTINE := 47         # Adamantine metal
const M_BONE := 48               # Bone
const M_TOWER_CAP_WOOD := 49     # Tower-Cap Wood
const M_NETHER_CAP_WOOD := 50    # Nether-Cap Wood
const M_CAVE_MOSS := 51          # Subterranean Cave Moss

# Fluids
const F_NONE := 0
const F_WATER := 1
const F_MAGMA := 2
const F_BROOK := 3

# Designation flags (bitmask)
const DF_NONE := 0
const DF_DIG := 1 << 0
const DF_CHANNEL := 1 << 1
const DF_SMOOTH := 1 << 2
const DF_ENGRAVE := 1 << 3
const DF_CHOP := 1 << 4
const DF_FORTIFY := 1 << 5
const DF_REMOVE_CONSTRUCTION := 1 << 6
const DF_UP_STAIR := 1 << 7
const DF_DOWN_STAIR := 1 << 8
const DF_UD_STAIR := 1 << 9
const DF_UP_RAMP := 1 << 10
const DF_REMOVE_STAIRS := 1 << 11
const DF_MARKER := 1 << 12 # marker-only: designated, not worked (cyan)
const DF_AUTOMINE := 1 << 13 # automining ore/gems (green)
const DF_ALL_MASK := 0x3FFF

# Tile flags (bitmask)
const FLAG_REVEALED := 1 << 0
const FLAG_EXPLORED := FLAG_REVEALED
const FLAG_OUTSIDE := 1 << 1
const FLAG_LIT := 1 << 2
const FLAG_CONSTRUCTED := 1 << 3
const FLAG_CLEARED := 1 << 4
const FLAG_AQUIFER := 1 << 5 # Step 7: aquifer layer tile

# Traffic costs cite Prompt 2.2 PathCostTemperature (VRF-2.2-path-cost-defaults); stored value is exactly a configured cost, never free per-tile
const TRAFFIC_HIGH := 1        # Preferred main corridor
const TRAFFIC_NORMAL := 2      # Default floor
const TRAFFIC_LOW := 5         # Discouraged
const TRAFFIC_RESTRICTED := 25 # VRF-2.2-path-cost-defaults interim

# Smoothing & engraving states
const SMOOTH_ROUGH := 0
const SMOOTH_SMOOTHED := 1
const SMOOTH_ENGRAVED := 2

# Biomes
const BIOME_SKY := 0
const BIOME_VALLEY := 1          # Temperate Grassland
const BIOME_RIVERBANK := 2       # Riverbank
const BIOME_HIGHLAND_RIDGE := 3  # Highland Ridge
const BIOME_SOIL_STRATUM := 4
const BIOME_STONE_STRATUM := 5
const BIOME_CAVERN := 6
const BIOME_MAGMA_SEA := 7
const BIOME_UNDERWORLD := 8
const BIOME_DENSE_FOREST := 9    # Temperate Dense Forest
const BIOME_SAVANNA := 10        # Savanna
const BIOME_DESERT := 11         # Desert
const BIOME_BADLANDS := 12       # Badlands
const BIOME_TUNDRA := 13         # Tundra
const BIOME_GLACIER := 14        # Glacier

# Stockpiles
const S_NONE := 0
const S_FOOD := 1
const S_STONE := 2
const S_WOOD := 3
const S_ORE := 4

const SHAPE_NAMES: Array[String] = [
	"Open Space", "Floor", "Wall", "Ramp",
	"Up Stairs", "Down Stairs", "Up/Down Stairs", "Fortification",
]

const FLUID_NAMES: Array[String] = ["None", "Water", "Magma", "Brook Surface"]
const STOCK_NAMES: Array[String] = ["None", "Food", "Stone", "Wood", "Ore"]
const SMOOTH_NAMES: Array[String] = ["Rough", "Smoothed", "Engraved"]

const BIOME_NAMES: Array[String] = [
	"Open Sky", "Temperate Grassland", "Riverbank", "Highland Ridge",
	"Soil Stratum", "Stone Stratum", "Subterranean Cavern",
	"Magma Sea", "Underworld Depths",
	"Dense Forest", "Savanna", "Desert", "Badlands", "Tundra", "Glacier",
]

const QUALITY_NAMES: Array[String] = [
	"Plain", "Basic", "Fine", "Superior", "Exceptional", "Masterwork",
]

# Dynamic 3D grid dimensions derived from worldgen parameters
var embark_blocks_x: int = DEFAULT_EMBARK_BLOCKS_X
var embark_blocks_y: int = DEFAULT_EMBARK_BLOCKS_Y
var primary_biome: String = "temperate_grassland"
var local_map: Dictionary = {} # Step 7 field profile; empty = legacy
var world_seed: int = 1337
var width: int = DEFAULT_EMBARK_BLOCKS_X * BLOCK_SIZE
var height: int = DEFAULT_EMBARK_BLOCKS_Y * BLOCK_SIZE
var depth: int = 17
var total_tiles: int = DEFAULT_EMBARK_BLOCKS_X * BLOCK_SIZE * DEFAULT_EMBARK_BLOCKS_Y * BLOCK_SIZE * 17

# Vertical stratum extents derived from worldgen parameters
var sky_levels: int = DEFAULT_SKY_LEVELS
var soil_levels: int = DEFAULT_SOIL_LEVELS
var stone_levels: int = DEFAULT_STONE_LEVELS
var cavern_levels: int = DEFAULT_CAVERN_LEVELS
var magma_levels: int = DEFAULT_MAGMA_LEVELS
var underworld_levels: int = DEFAULT_UNDERWORLD_LEVELS

var z_underworld_min: int = 0
var z_underworld_max: int = 1
var z_magma_min: int = 2
var z_magma_max: int = 3
var z_cavern_min: int = 4
var z_cavern_max: int = 6
var z_stone_min: int = 7
var z_stone_max: int = 10
var z_soil_min: int = 11
var z_soil_max: int = 12
var surface_z: int = 13
var z_sky_min: int = 14
var z_sky_max: int = 28

# Key map landmarks derived during worldgen
var camp_x: int = 96
var camp_y: int = 96
var river_inflow_tiles: Array[Vector3i] = []
var river_outflow_tiles: Array[Vector3i] = []

# Authoritative dense per-tile arrays (Structure of Arrays)
var shape: PackedByteArray
var material: PackedByteArray
var flora: PackedByteArray
var designation: PackedInt32Array # widened M1: stair/ramp bits 7-11
var fluid_type: PackedByteArray
var fluid_depth: PackedByteArray
var temperature: PackedInt32Array
var biome_id: PackedByteArray
var region_id: PackedByteArray
var tile_flags: PackedByteArray
var traffic_cost: PackedInt32Array
var path_costs: Array[int] = [1, 2, 5, 25] # configured PATH_COST, VRF-2.2-path-cost-defaults
var smoothing: PackedByteArray
var stockpile: PackedByteArray

# Authoritative sparse per-tile records keyed by tile index (int)
var tile_engravings: Dictionary = {}      # idx -> {"quality": int, "text": String}
var tile_contaminants: Dictionary = {}    # idx -> Array[Dictionary] ({type, amount, color})
var tile_vapors: Dictionary = {}          # idx -> {"kind": String, "density": int (1..3)}
var designation_priority: Dictionary = {} # idx -> int (1..7, default 4)
var tile_items: Dictionary = {}           # idx -> Array[int] (item IDs)
var tile_creatures: Dictionary = {}       # idx -> Array[int] (creature IDs)
var tile_buildings: Dictionary = {}       # idx -> Array[int] (building IDs)
## Staged follow-up 2: stored per-plant state (genuine plant fields):
## idx -> {species, grow_counter, height, top_lvl, body_height:10,
## dim:7, hitpoints:400000, dead}. grow_counter is the age; sapling
## matures at exactly 120960. Height/top from staged census profile.
var plant_state: Dictionary = {}
## Lane 4 pile records (genuine stockpile object): id -> {id, kind,
## tiles:Array[int], settings:Dictionary, max_bins, max_barrels,
## max_wheelbarrows, give_to_pile, give_to_workshop, take_from_pile,
## take_from_workshop, use_links_only, jobs}. tile_pile maps tile
## index -> pile id. Extends the shared per-tile stockpile table;
## no panel/form surface.
var pile_records: Dictionary = {}
var tile_pile: Dictionary = {}
var next_pile_id: int = 1

# Dirty tracking for redraw and repathing
var dirty_render_tiles: Dictionary = {} # idx -> true
var dirty_path_tiles: Dictionary = {}   # idx -> true
var render_revision: int = 1
var flora_revision: int = 1 # bumped by flora mutators; renderer canopy fields key on it
var path_revision: int = 1

# Live O(1) summary counters for menus
var designation_count: int = 0
var stockpile_counts: Array[int] = [0, 0, 0, 0, 0]


func _init(params: Dictionary = {}) -> void:
	shape = PackedByteArray()
	material = PackedByteArray()
	flora = PackedByteArray()
	designation = PackedInt32Array()
	fluid_type = PackedByteArray()
	fluid_depth = PackedByteArray()
	temperature = PackedInt32Array()
	biome_id = PackedByteArray()
	region_id = PackedByteArray()
	tile_flags = PackedByteArray()
	traffic_cost = PackedInt32Array()
	smoothing = PackedByteArray()
	stockpile = PackedByteArray()
	_configure_from_params(params)
	_allocate()


func _configure_from_params(params: Dictionary) -> void:
	embark_blocks_x = EmbarkGeometry.clamp_axis(int(params.get("embark_blocks_x", DEFAULT_EMBARK_BLOCKS_X)))
	embark_blocks_y = EmbarkGeometry.clamp_axis(int(params.get("embark_blocks_y", DEFAULT_EMBARK_BLOCKS_Y)))
	var bkey: String = str(params.get("primary_biome", "temperate_grassland"))
	var bdef: Dictionary = BiomeTable.get_embark_biome(bkey)
	primary_biome = str(bdef["key"])
	if params.has("world_seed"):
		world_seed = int(params["world_seed"])
	sky_levels = clampi(int(params.get("sky_levels", DEFAULT_SKY_LEVELS)), 2, 15)
	# Step 7: genuine zero values honoured (no soil / no caverns /
	# bottom layers off), not clamped away.
	soil_levels = clampi(int(params.get("soil_levels", DEFAULT_SOIL_LEVELS)), 0, 4)
	stone_levels = clampi(int(params.get("stone_levels", DEFAULT_STONE_LEVELS)), 2, 8)
	cavern_levels = clampi(int(params.get("cavern_levels", DEFAULT_CAVERN_LEVELS)), 0, 6)
	magma_levels = clampi(int(params.get("magma_levels", DEFAULT_MAGMA_LEVELS)), 0, 4)
	underworld_levels = clampi(int(params.get("underworld_levels", DEFAULT_UNDERWORLD_LEVELS)), 0, 4)
	local_map = (params.get("local_map", {}) as Dictionary).duplicate(true) \
		if params.get("local_map") is Dictionary else {}

	var tile_dims := EmbarkGeometry.tile_dims(embark_blocks_x, embark_blocks_y)
	width = tile_dims.x
	height = tile_dims.y

	z_underworld_min = 0
	z_underworld_max = underworld_levels - 1
	z_magma_min = z_underworld_max + 1
	z_magma_max = z_magma_min + magma_levels - 1
	z_cavern_min = z_magma_max + 1
	z_cavern_max = z_cavern_min + cavern_levels - 1
	z_stone_min = z_cavern_max + 1
	z_stone_max = z_stone_min + stone_levels - 1
	z_soil_min = z_stone_max + 1
	z_soil_max = z_soil_min + soil_levels - 1
	surface_z = z_soil_max + 1
	z_sky_min = surface_z + 1
	z_sky_max = surface_z + sky_levels
	depth = z_sky_max + 1

	total_tiles = width * height * depth
	camp_x = width / 2
	camp_y = height / 2


func get_worldgen_params() -> Dictionary:
	return {
		"embark_blocks_x": embark_blocks_x,
		"embark_blocks_y": embark_blocks_y,
		"primary_biome": primary_biome,
		"world_seed": world_seed,
		"sky_levels": sky_levels,
		"soil_levels": soil_levels,
		"stone_levels": stone_levels,
		"cavern_levels": cavern_levels,
		"magma_levels": magma_levels,
		"underworld_levels": underworld_levels,
		"local_map": local_map.duplicate(true),
	}


func _allocate() -> void:
	shape.resize(total_tiles)
	material.resize(total_tiles)
	flora.resize(total_tiles)
	designation.resize(total_tiles)
	fluid_type.resize(total_tiles)
	fluid_depth.resize(total_tiles)
	temperature.resize(total_tiles)
	biome_id.resize(total_tiles)
	region_id.resize(total_tiles)
	tile_flags.resize(total_tiles)
	traffic_cost.resize(total_tiles)
	smoothing.resize(total_tiles)
	stockpile.resize(total_tiles)
	designation_count = 0
	stockpile_counts = [0, 0, 0, 0, 0]


func idx(x: int, y: int, z: int) -> int:
	return (z * height + y) * width + x


func idx_to_pos(i: int) -> Vector3i:
	var wh: int = width * height
	var z: int = i / wh
	var rem: int = i % wh
	var y: int = rem / width
	var x: int = rem % width
	return Vector3i(x, y, z)


const SAPLING_MATURE_COUNTER := 120960
const TREE_BODY_HEIGHT := 10
const TREE_DIM := 7

func _plant_record(i: int, species: int) -> Dictionary:
	var pos: Vector3i = idx_to_pos(i)
	var h1: int = _hash2d(pos.x, pos.y, world_seed + pos.z * 131 + species * 17)
	var h2: int = _hash2d(pos.y, pos.x, world_seed + 977 + species * 31)
	if species in [FLORA_SAPLING, FLORA_GLUMPRONG_SAPLING]:
		return {"species": species, "grow_counter": h1 % 109013,
			"height": 1, "top_lvl": 0, "body_height": TREE_BODY_HEIGHT,
			"dim": TREE_DIM, "hitpoints": 400000, "dead": false}
	if species in [FLORA_SHRUB, FLORA_FUNGI_SHRUB, FLORA_SUN_BERRY,
			FLORA_DIMPLE_CUP, FLORA_SLIVER_BARB]:
		return {"species": species, "grow_counter": h1 % 8456,
			"height": 1, "top_lvl": 0, "body_height": 1,
			"dim": 1, "hitpoints": 400000, "dead": false}
	# Rendered canopy census (audit19b staged broadleaf forest):
	# per-column stipple +2 18.02% +3 20.92% +4 25.18% +5 32.82%
	# +6 44.36% -- crowns broad and present to +6 for most trees.
	# Height profile accordingly (body-tile presence census
	# conflicts with rendered glyphs; PARTIAL).
	var pct: int = h2 % 1000
	var height: int
	if pct < 660:
		height = 7 + (h1 % 2)
	elif pct < 840:
		height = 8 + (h1 % 2)
	elif pct < 979:
		height = 9 + (h1 % 2)
	else:
		height = 10
	return {"species": species,
		"grow_counter": 131522 + (h1 % 20000000),
		"height": height, "top_lvl": height - 1,
		"body_height": TREE_BODY_HEIGHT, "dim": TREE_DIM,
		"hitpoints": 400000, "dead": false}

func _sync_plant_state(i: int) -> void:
	var sp: int = flora[i]
	if sp == FLORA_NONE or sp in [FLORA_TREE_TRUNK, FLORA_TREE_BRANCH,
			FLORA_TREE_ROOT, FLORA_TREE_CANOPY, FLORA_PLUMP_HELMET,
			FLORA_EYEBALL_GRASS, FLORA_WORMY_TENDRILS]:
		plant_state.erase(i)
		return
	var cur: Dictionary = plant_state.get(i, {})
	if cur.is_empty() or int(cur.get("species", -1)) != sp:
		plant_state[i] = _plant_record(i, sp)

func rebuild_plant_state() -> void:
	plant_state.clear()
	for i in range(total_tiles):
		if flora[i] != FLORA_NONE:
			_sync_plant_state(i)

func get_plant_state(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	return plant_state.get(idx(x, y, z), {})

func in_bounds(x: int, y: int, z: int) -> bool:
	return x >= 0 and x < width and y >= 0 and y < height and z >= 0 and z < depth


func is_edge_tile(x: int, y: int) -> bool:
	return x <= 0 or x >= width - 1 or y <= 0 or y >= height - 1


func get_edge_name(x: int, y: int) -> String:
	if y <= 0:
		return "north"
	if y >= height - 1:
		return "south"
	if x <= 0:
		return "west"
	if x >= width - 1:
		return "east"
	return "interior"


func is_river_inflow(x: int, y: int, z: int) -> bool:
	for p in river_inflow_tiles:
		if p.x == x and p.y == y and p.z == z:
			return true
	return false


func is_river_outflow(x: int, y: int, z: int) -> bool:
	for p in river_outflow_tiles:
		if p.x == x and p.y == y and p.z == z:
			return true
	return false


func get_stratum_name(z: int) -> String:
	if z >= z_sky_min:
		return "SKY +%d" % (z - surface_z)
	if z == surface_z:
		return "SURFACE"
	if z >= z_soil_min:
		return "SOIL"
	if z >= z_stone_min:
		return "STONE"
	if z >= z_cavern_min:
		return "CAVERN"
	if z >= z_magma_min:
		return "MAGMA SEA"
	return "UNDERWORLD"


# --- Dirty Tracking ---

func mark_dirty_render(x: int, y: int, z: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	dirty_render_tiles[i] = true
	if z + 1 < depth:
		var above_i: int = idx(x, y, z + 1)
		if shape[above_i] == SHAPE_OPEN_SPACE:
			dirty_render_tiles[above_i] = true
	render_revision += 1


func mark_dirty_path(x: int, y: int, z: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	dirty_path_tiles[i] = true
	path_revision += 1


func mark_dirty_both(x: int, y: int, z: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	dirty_render_tiles[i] = true
	dirty_path_tiles[i] = true
	if z + 1 < depth:
		var above_i: int = idx(x, y, z + 1)
		if shape[above_i] == SHAPE_OPEN_SPACE:
			dirty_render_tiles[above_i] = true
	render_revision += 1
	path_revision += 1


func has_dirty_render() -> bool:
	return not dirty_render_tiles.is_empty()


func consume_dirty_render() -> int:
	var count: int = dirty_render_tiles.size()
	dirty_render_tiles.clear()
	return count


func consume_dirty_path() -> int:
	var count: int = dirty_path_tiles.size()
	dirty_path_tiles.clear()
	return count


# --- Flag Helpers ---

func is_revealed(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (tile_flags[idx(x, y, z)] & FLAG_REVEALED) != 0


func is_revealed_idx(i: int) -> bool:
	return (tile_flags[i] & FLAG_REVEALED) != 0


func set_revealed(x: int, y: int, z: int, val: bool) -> void:
	# Prompt 2.3: binary and permanent. The public setter
	# can reveal, never un-reveal; fixture staging writes
	# tile_flags directly inside its fixture volume.
	if not val:
		return
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var cur: bool = (tile_flags[i] & FLAG_REVEALED) != 0
	if cur == val:
		return
	if val:
		tile_flags[i] = tile_flags[i] | FLAG_REVEALED
	else:
		tile_flags[i] = tile_flags[i] & ~FLAG_REVEALED
	mark_dirty_both(x, y, z)


func count_revealed_tiles() -> int:
	var count: int = 0
	for i in range(total_tiles):
		if (tile_flags[i] & FLAG_REVEALED) != 0:
			count += 1
	return count


func is_explored(x: int, y: int, z: int) -> bool:
	return is_revealed(x, y, z)


func is_explored_idx(i: int) -> bool:
	return is_revealed_idx(i)


func is_outside(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (tile_flags[idx(x, y, z)] & FLAG_OUTSIDE) != 0


func is_outside_idx(i: int) -> bool:
	return (tile_flags[i] & FLAG_OUTSIDE) != 0


func is_lit(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (tile_flags[idx(x, y, z)] & FLAG_LIT) != 0


func is_lit_idx(i: int) -> bool:
	return (tile_flags[i] & FLAG_LIT) != 0


func set_explored(x: int, y: int, z: int, val: bool) -> void:
	set_revealed(x, y, z, val)


func set_outside(x: int, y: int, z: int, val: bool) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if val:
		tile_flags[i] = tile_flags[i] | FLAG_OUTSIDE
	else:
		tile_flags[i] = tile_flags[i] & ~FLAG_OUTSIDE
	mark_dirty_render(x, y, z)


func set_lit(x: int, y: int, z: int, val: bool) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if val:
		tile_flags[i] = tile_flags[i] | FLAG_LIT
	else:
		tile_flags[i] = tile_flags[i] & ~FLAG_LIT
	mark_dirty_render(x, y, z)


func is_constructed(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (tile_flags[idx(x, y, z)] & FLAG_CONSTRUCTED) != 0


func is_constructed_idx(i: int) -> bool:
	return (tile_flags[i] & FLAG_CONSTRUCTED) != 0


func set_constructed(x: int, y: int, z: int, val: bool) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if val:
		tile_flags[i] = tile_flags[i] | FLAG_CONSTRUCTED
	else:
		tile_flags[i] = tile_flags[i] & ~FLAG_CONSTRUCTED
	mark_dirty_render(x, y, z)
	_mark_wall_neighbors_dirty(x, y, z)


func is_cleared(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (tile_flags[idx(x, y, z)] & FLAG_CLEARED) != 0


func is_cleared_idx(i: int) -> bool:
	return (tile_flags[i] & FLAG_CLEARED) != 0


func set_cleared(x: int, y: int, z: int, val: bool) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if val:
		tile_flags[i] = tile_flags[i] | FLAG_CLEARED
	else:
		tile_flags[i] = tile_flags[i] & ~FLAG_CLEARED
	mark_dirty_render(x, y, z)


## Authoritatively clears all flora in the inclusive rectangle [x0..x1] x [y0..y1] at z
## and marks each tile FLAG_CLEARED so plant growth will not respawn trees over a cleared patch.
func clear_flora_patch(x0: int, y0: int, x1: int, y1: int, z: int) -> int:
	var cleared_count: int = 0
	var min_x: int = clampi(mini(x0, x1), 0, width - 1)
	var max_x: int = clampi(maxi(x0, x1), 0, width - 1)
	var min_y: int = clampi(mini(y0, y1), 0, height - 1)
	var max_y: int = clampi(maxi(y0, y1), 0, height - 1)
	if z < 0 or z >= depth:
		return 0
	for py in range(min_y, max_y + 1):
		for px in range(min_x, max_x + 1):
			var i: int = idx(px, py, z)
			if flora[i] != FLORA_NONE:
				flora[i] = FLORA_NONE
				plant_state.erase(i)
				cleared_count += 1
			tile_flags[i] = tile_flags[i] | FLAG_CLEARED
			flora_revision += 1
			mark_dirty_both(px, py, z)
	return cleared_count


func _mark_wall_neighbors_dirty(x: int, y: int, z: int) -> void:
	for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		var nx: int = x + d.x
		var ny: int = y + d.y
		if in_bounds(nx, ny, z):
			mark_dirty_render(nx, ny, z)


func set_vapor(x: int, y: int, z: int, kind: String, density: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if kind.is_empty() or density <= 0:
		tile_vapors.erase(i)
	else:
		tile_vapors[i] = {"kind": kind, "density": clampi(density, 1, 3)}
	mark_dirty_render(x, y, z)


func get_vapor_at(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	var i: int = idx(x, y, z)
	if tile_vapors.has(i):
		return tile_vapors[i]
	return {}


func set_designation_priority(x: int, y: int, z: int, prio: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	designation_priority[i] = clampi(prio, 1, 7)
	mark_dirty_render(x, y, z)


func get_designation_priority(x: int, y: int, z: int) -> int:
	if not in_bounds(x, y, z):
		return 4
	return int(designation_priority.get(idx(x, y, z), 4))


## Recomputes inside/outside and sunlight flags down a vertical column (x, y).
func recompute_column_lighting(x: int, y: int) -> void:
	if x < 0 or x >= width or y < 0 or y >= height:
		return
	var exposed_to_sky: bool = true
	var wh: int = width * height
	var base_xy: int = y * width + x
	for z in range(depth - 1, -1, -1):
		var i: int = z * wh + base_xy
		var sh: int = shape[i]
		var fl: int = tile_flags[i]
		if exposed_to_sky:
			fl = fl | FLAG_OUTSIDE | FLAG_LIT
		else:
			fl = fl & ~FLAG_OUTSIDE
			if fluid_type[i] == F_MAGMA and fluid_depth[i] > 0:
				fl = fl | FLAG_LIT
			elif GlyphTable.is_flora_fungi(flora[i]):
				# Bioluminescent cavern fungi softly illuminate their tile
				fl = fl | FLAG_LIT
			else:
				fl = fl & ~FLAG_LIT
		tile_flags[i] = fl
		if sh != SHAPE_OPEN_SPACE:
			exposed_to_sky = false


# --- Authoritative Tile Mutators ---

func set_shape(x: int, y: int, z: int, new_shape: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var prev_shape: int = shape[i]
	if prev_shape == new_shape:
		return
	shape[i] = new_shape & 0xFF
	if new_shape == SHAPE_OPEN_SPACE:
		flora[i] = FLORA_NONE
		plant_state.erase(i)
		smoothing[i] = SMOOTH_ROUGH
		tile_flags[i] = tile_flags[i] & ~FLAG_CONSTRUCTED
		tile_engravings.erase(i)
	elif new_shape == SHAPE_WALL or new_shape == SHAPE_FORTIFICATION:
		flora[i] = FLORA_NONE
		plant_state.erase(i)
	elif prev_shape == SHAPE_WALL or prev_shape == SHAPE_FORTIFICATION:
		# Mining or destroying a wall clears constructed/smoothing wall state
		smoothing[i] = SMOOTH_ROUGH
		tile_flags[i] = tile_flags[i] & ~FLAG_CONSTRUCTED
		tile_engravings.erase(i)
	flora_revision += 1
	recompute_column_lighting(x, y)
	mark_dirty_both(x, y, z)
	if prev_shape == SHAPE_WALL or prev_shape == SHAPE_FORTIFICATION or new_shape == SHAPE_WALL or new_shape == SHAPE_FORTIFICATION:
		_mark_wall_neighbors_dirty(x, y, z)


func set_material(x: int, y: int, z: int, new_mat: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if material[i] == new_mat:
		return
	material[i] = new_mat & 0xFF
	mark_dirty_render(x, y, z)


func set_flora(x: int, y: int, z: int, new_flora: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if flora[i] == new_flora:
		return
	flora[i] = new_flora & 0xFF
	_sync_plant_state(i)
	flora_revision += 1
	mark_dirty_both(x, y, z)


func set_designation_flag(x: int, y: int, z: int, flag: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var old_d: int = designation[i]
	var new_d: int = (old_d | flag) & DF_ALL_MASK
	if old_d == new_d:
		return
	if old_d == DF_NONE and new_d != DF_NONE:
		designation_count += 1
	designation[i] = new_d
	mark_dirty_both(x, y, z)


func clear_designation_flag(x: int, y: int, z: int, flag: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var old_d: int = designation[i]
	var new_d: int = (old_d & ~flag) & DF_ALL_MASK
	if old_d == new_d:
		return
	if old_d != DF_NONE and new_d == DF_NONE:
		designation_count = maxi(0, designation_count - 1)
	designation[i] = new_d
	mark_dirty_both(x, y, z)


func clear_all_designations(x: int, y: int, z: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if designation[i] == DF_NONE:
		return
	designation[i] = DF_NONE
	designation_count = maxi(0, designation_count - 1)
	mark_dirty_both(x, y, z)


func has_designation_flag(x: int, y: int, z: int, flag: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	return (designation[idx(x, y, z)] & flag) != 0


func set_fluid(x: int, y: int, z: int, ftype: int, fdepth: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var clamped_depth: int = clampi(fdepth, 0, 7)
	var final_type: int = ftype if clamped_depth > 0 else F_NONE
	if fluid_type[i] == final_type and fluid_depth[i] == clamped_depth:
		return
	fluid_type[i] = final_type & 0xFF
	fluid_depth[i] = clamped_depth & 0xFF
	if final_type == F_MAGMA:
		tile_flags[i] = tile_flags[i] | FLAG_LIT
		temperature[i] = PathCostTemperature.MAGMA # genuine magma 12000 U (lava-magma scenario)
	mark_dirty_both(x, y, z)


func set_temperature(x: int, y: int, z: int, temp: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var t: int = clampi(temp, PathCostTemperature.TEMP_MIN, PathCostTemperature.TEMP_MAX) # integer U, NONE 60001 never stored (VRF-2.2-temperature-storage)
	if temperature[i] == t:
		return
	temperature[i] = t
	mark_dirty_render(x, y, z)


func set_traffic_cost(x: int, y: int, z: int, cost: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var c: int = cost if PathCostTemperature.is_configured_cost(cost, path_costs) else path_costs[1] # exactly configured value; unconfigured -> normal, never free number
	if traffic_cost[i] == c:
		return
	traffic_cost[i] = c
	mark_dirty_both(x, y, z)


func paint_traffic(x: int, y: int, z: int, designation: String) -> void:
	set_traffic_cost(x, y, z, PathCostTemperature.designation_cost(designation, path_costs))


func erase_traffic(x: int, y: int, z: int) -> void:
	set_traffic_cost(x, y, z, path_costs[1])


func set_smoothing(x: int, y: int, z: int, state: int, quality: int = 0, text: String = "") -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	smoothing[i] = clampi(state, SMOOTH_ROUGH, SMOOTH_ENGRAVED)
	if smoothing[i] == SMOOTH_ENGRAVED:
		tile_engravings[i] = {
			"quality": clampi(quality, 1, 5),
			"text": text if not text.is_empty() else "An image of dwarves and mountains.",
		}
	else:
		tile_engravings.erase(i)
	mark_dirty_render(x, y, z)


func add_contaminant(x: int, y: int, z: int, ctype: String, amount: int, color: int) -> void:
	if not in_bounds(x, y, z) or amount <= 0:
		return
	var i: int = idx(x, y, z)
	var list: Array = tile_contaminants.get(i, [])
	var found: bool = false
	for entry in list:
		if str(entry["type"]) == ctype:
			entry["amount"] = mini(10, int(entry["amount"]) + amount)
			entry["color"] = color & 15
			found = true
			break
	if not found:
		list.append({
			"type": ctype,
			"amount": mini(10, amount),
			"color": color & 15,
		})
	tile_contaminants[i] = list
	mark_dirty_both(x, y, z)


func clear_contaminants(x: int, y: int, z: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	if not tile_contaminants.has(i):
		return
	tile_contaminants.erase(i)
	mark_dirty_both(x, y, z)


func get_contaminants_at(x: int, y: int, z: int) -> Array:
	if not in_bounds(x, y, z):
		return []
	var i: int = idx(x, y, z)
	if tile_contaminants.has(i):
		return tile_contaminants[i]
	return []


func get_engraving_at(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	var i: int = idx(x, y, z)
	if tile_engravings.has(i):
		return tile_engravings[i]
	return {}


func set_stockpile(x: int, y: int, z: int, kind: int) -> void:
	if not in_bounds(x, y, z):
		return
	var i: int = idx(x, y, z)
	var old_k: int = stockpile[i]
	var new_k: int = kind & 0xFF
	if old_k == new_k:
		if new_k != S_NONE and not tile_pile.has(i):
			_assign_pile_tile(x, y, z, i, new_k)
		return
	if old_k >= 0 and old_k < stockpile_counts.size():
		stockpile_counts[old_k] = maxi(0, stockpile_counts[old_k] - 1)
	if new_k >= 0 and new_k < stockpile_counts.size():
		stockpile_counts[new_k] += 1
	stockpile[i] = new_k
	if new_k == S_NONE:
		_remove_pile_tile(i)
	else:
		_assign_pile_tile(x, y, z, i, new_k)
	mark_dirty_render(x, y, z)


func _new_pile_record(kind: int) -> Dictionary:
	var pid: int = next_pile_id
	next_pile_id += 1
	var rec: Dictionary = {
		"id": pid, "kind": kind, "tiles": [], "settings": {},
		"max_bins": 2, "max_barrels": 3, "max_wheelbarrows": 1,
		"give_to_pile": [], "give_to_workshop": [],
		"take_from_pile": [], "take_from_workshop": [],
		"use_links_only": false, "jobs": [],
	}
	pile_records[pid] = rec
	return rec


func _assign_pile_tile(x: int, y: int, z: int, i: int, kind: int) -> void:
	# Join an adjacent same-kind pile (one designated footprint);
	# otherwise start a new pile record. Re-kind in place if owned.
	if tile_pile.has(i):
		var owned: Dictionary = pile_records.get(int(tile_pile[i]), {})
		if not owned.is_empty():
			owned["kind"] = kind
			return
	for d in [Vector3i(1, 0, 0), Vector3i(-1, 0, 0), Vector3i(0, 1, 0), Vector3i(0, -1, 0)]:
		var nx: int = x + d.x
		var ny: int = y + d.y
		if in_bounds(nx, ny, z):
			var ni: int = idx(nx, ny, z)
			if stockpile[ni] == kind and tile_pile.has(ni):
				var rec: Dictionary = pile_records[int(tile_pile[ni])]
				(rec["tiles"] as Array).append(i)
				tile_pile[i] = int(rec["id"])
				return
	var fresh: Dictionary = _new_pile_record(kind)
	(fresh["tiles"] as Array).append(i)
	tile_pile[i] = int(fresh["id"])


func _remove_pile_tile(i: int) -> void:
	if not tile_pile.has(i):
		return
	var pid: int = int(tile_pile[i])
	tile_pile.erase(i)
	var rec: Dictionary = pile_records.get(pid, {})
	if rec.is_empty():
		return
	(rec["tiles"] as Array).erase(i)
	if (rec["tiles"] as Array).is_empty():
		pile_records.erase(pid)
		for other_id in pile_records.keys():
			var other: Dictionary = pile_records[other_id]
			(other["give_to_pile"] as Array).erase(pid)
			(other["take_from_pile"] as Array).erase(pid)


func get_pile_at(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	var i: int = idx(x, y, z)
	if not tile_pile.has(i):
		return {}
	return (pile_records.get(int(tile_pile[i]), {}) as Dictionary).duplicate(true)


func get_pile_record(pid: int) -> Dictionary:
	return (pile_records.get(pid, {}) as Dictionary).duplicate(true)


const PILE_LINK_FIELDS: Array[String] = [
	"give_to_pile", "give_to_workshop", "take_from_pile", "take_from_workshop",
]


func set_pile_link(pid: int, field: String, target_id: int) -> bool:
	if not pile_records.has(pid) or not PILE_LINK_FIELDS.has(field):
		return false
	if field.ends_with("_pile") and (target_id == pid or not pile_records.has(target_id)):
		return false
	if field.ends_with("_workshop") and target_id < 0:
		return false
	var rec: Dictionary = pile_records[pid]
	var links: Array = rec[field]
	if not links.has(target_id):
		links.append(target_id)
	# Pile-to-pile links are reciprocal in genuine DF storage.
	if field == "take_from_pile":
		var src: Dictionary = pile_records[target_id]
		if not (src["give_to_pile"] as Array).has(pid):
			(src["give_to_pile"] as Array).append(pid)
	elif field == "give_to_pile":
		var dst: Dictionary = pile_records[target_id]
		if not (dst["take_from_pile"] as Array).has(pid):
			(dst["take_from_pile"] as Array).append(pid)
	return true


func clear_pile_link(pid: int, field: String, target_id: int) -> bool:
	if not pile_records.has(pid) or not PILE_LINK_FIELDS.has(field):
		return false
	(pile_records[pid][field] as Array).erase(target_id)
	if field == "take_from_pile" and pile_records.has(target_id):
		(pile_records[target_id]["give_to_pile"] as Array).erase(pid)
	elif field == "give_to_pile" and pile_records.has(target_id):
		(pile_records[target_id]["take_from_pile"] as Array).erase(pid)
	return true


func set_pile_use_links_only(pid: int, enabled: bool) -> bool:
	if not pile_records.has(pid):
		return false
	pile_records[pid]["use_links_only"] = enabled
	return true


## Sourcing rule for hauling job generation: with use_links_only set,
## only linked take-from piles may supply this pile; otherwise any
## source pile is allowed. Workshop links do not restrict pile sourcing.
func pile_source_allowed(dest_id: int, source_id: int) -> bool:
	if not pile_records.has(dest_id):
		return false
	var rec: Dictionary = pile_records[dest_id]
	if not bool(rec.get("use_links_only", false)):
		return true
	return (rec["take_from_pile"] as Array).has(source_id)


func get_total_stockpile_tiles() -> int:
	return stockpile_counts[S_FOOD] + stockpile_counts[S_STONE] + stockpile_counts[S_WOOD] + stockpile_counts[S_ORE]


func recount_designations_and_stockpiles() -> void:
	designation_count = 0
	stockpile_counts = [0, 0, 0, 0, 0]
	for i in range(total_tiles):
		if designation[i] != DF_NONE:
			designation_count += 1
		var sk: int = stockpile[i]
		if sk >= 0 and sk < stockpile_counts.size():
			stockpile_counts[sk] += 1


# --- Authoritative Occupant Lists ---

func _add_unique_id(map: Dictionary, i: int, entity_id: int) -> void:
	var arr: Array = map.get(i, [])
	if not arr.has(entity_id):
		arr.append(entity_id)
		arr.sort()
		map[i] = arr


func _remove_id(map: Dictionary, i: int, entity_id: int) -> void:
	if not map.has(i):
		return
	var arr: Array = map[i]
	var pos: int = arr.find(entity_id)
	if pos >= 0:
		arr.remove_at(pos)
	if arr.is_empty():
		map.erase(i)
	else:
		map[i] = arr


func add_creature_occupant(x: int, y: int, z: int, cid: int) -> void:
	if not in_bounds(x, y, z):
		return
	_add_unique_id(tile_creatures, idx(x, y, z), cid)
	mark_dirty_render(x, y, z)


func remove_creature_occupant(x: int, y: int, z: int, cid: int) -> void:
	if not in_bounds(x, y, z):
		return
	_remove_id(tile_creatures, idx(x, y, z), cid)
	mark_dirty_render(x, y, z)


func move_creature_occupant(fx: int, fy: int, fz: int, tx: int, ty: int, tz: int, cid: int) -> void:
	if fx == tx and fy == ty and fz == tz:
		return
	if in_bounds(fx, fy, fz):
		_remove_id(tile_creatures, idx(fx, fy, fz), cid)
		mark_dirty_render(fx, fy, fz)
	if in_bounds(tx, ty, tz):
		_add_unique_id(tile_creatures, idx(tx, ty, tz), cid)
		mark_dirty_render(tx, ty, tz)


func get_creatures_at(x: int, y: int, z: int) -> Array:
	if not in_bounds(x, y, z):
		return []
	var i: int = idx(x, y, z)
	return tile_creatures.get(i, [])


func add_item_occupant(x: int, y: int, z: int, item_id: int) -> void:
	if not in_bounds(x, y, z):
		return
	_add_unique_id(tile_items, idx(x, y, z), item_id)
	mark_dirty_render(x, y, z)


func remove_item_occupant(x: int, y: int, z: int, item_id: int) -> void:
	if not in_bounds(x, y, z):
		return
	_remove_id(tile_items, idx(x, y, z), item_id)
	mark_dirty_render(x, y, z)


func get_items_at(x: int, y: int, z: int) -> Array:
	if not in_bounds(x, y, z):
		return []
	var i: int = idx(x, y, z)
	return tile_items.get(i, [])


func add_building_occupant(x: int, y: int, z: int, bld_id: int) -> void:
	if not in_bounds(x, y, z):
		return
	_add_unique_id(tile_buildings, idx(x, y, z), bld_id)
	mark_dirty_both(x, y, z)


func remove_building_occupant(x: int, y: int, z: int, bld_id: int) -> void:
	if not in_bounds(x, y, z):
		return
	_remove_id(tile_buildings, idx(x, y, z), bld_id)
	mark_dirty_both(x, y, z)


func get_buildings_at(x: int, y: int, z: int) -> Array:
	if not in_bounds(x, y, z):
		return []
	var i: int = idx(x, y, z)
	return tile_buildings.get(i, [])


# --- Authoritative Tile Record Read ---

func get_tile_record(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	var i: int = idx(x, y, z)
	var eng: Dictionary = tile_engravings.get(i, {})
	var edge: bool = is_edge_tile(x, y)
	var edge_role: String = "Interior"
	if edge:
		if is_river_inflow(x, y, z):
			edge_role = "River Inflow (No Dig)"
		elif is_river_outflow(x, y, z):
			edge_role = "River Outflow (No Dig)"
		else:
			edge_role = "%s Border (No Dig)" % get_edge_name(x, y).capitalize()
	var mat_id: int = material[i]
	var fl_id: int = flora[i]
	var vap: Dictionary = tile_vapors.get(i, {})
	var prio: int = int(designation_priority.get(i, 4))
	return {
		"x": x,
		"y": y,
		"z": z,
		"idx": i,
		"stratum": get_stratum_name(z),
		"is_edge": edge,
		"edge_role": edge_role,
		"shape": shape[i],
		"shape_name": SHAPE_NAMES[shape[i]],
		"material": mat_id,
		"material_name": GlyphTable.get_material_name(mat_id),
		"material_category": GlyphTable.get_material_category(mat_id),
		"flora": fl_id,
		"flora_name": GlyphTable.get_flora_name(fl_id),
		"designation": designation[i],
		"designation_names": format_designations(designation[i]),
		"designation_priority": prio,
		"fluid_type": fluid_type[i],
		"fluid_name": FLUID_NAMES[clampi(fluid_type[i], 0, FLUID_NAMES.size() - 1)],
		"fluid_depth": fluid_depth[i],
		"temperature": temperature[i],
		"biome_id": biome_id[i],
		"biome_name": BIOME_NAMES[clampi(biome_id[i], 0, BIOME_NAMES.size() - 1)],
		"region_id": region_id[i],
		"revealed": (tile_flags[i] & FLAG_REVEALED) != 0,
		"explored": (tile_flags[i] & FLAG_REVEALED) != 0,
		"outside": (tile_flags[i] & FLAG_OUTSIDE) != 0,
		"lit": (tile_flags[i] & FLAG_LIT) != 0,
		"constructed": (tile_flags[i] & FLAG_CONSTRUCTED) != 0,
		"traffic_cost": traffic_cost[i],
		"traffic_label": format_traffic_label(traffic_cost[i]),
		"smoothing": smoothing[i],
		"smoothing_name": SMOOTH_NAMES[smoothing[i]],
		"engraving_quality": int(eng.get("quality", 0)),
		"engraving_text": str(eng.get("text", "")),
		"stockpile": stockpile[i],
		"stockpile_name": STOCK_NAMES[stockpile[i]],
		"vapor": vap.duplicate(true),
		"contaminants": tile_contaminants.get(i, []).duplicate(true),
		"items": tile_items.get(i, []).duplicate(),
		"creatures": tile_creatures.get(i, []).duplicate(),
		"buildings": tile_buildings.get(i, []).duplicate(),
	}


## Hidden-safe tile inspection record for Look/Inspect [k] mode and HUD summaries.
## Never exposes shape, material, fluid, temperature, biome, or occupants on unrevealed tiles.
func get_inspected_tile_record(x: int, y: int, z: int) -> Dictionary:
	if not in_bounds(x, y, z):
		return {}
	if not is_revealed(x, y, z):
		return {
			"x": x,
			"y": y,
			"z": z,
			"revealed": false,
			"explored": false,
			"hidden": true,
		}
	var rec: Dictionary = get_tile_record(x, y, z)
	rec["hidden"] = false
	return rec


static func format_designations(flags: int) -> String:
	if flags == DF_NONE:
		return "None"
	var parts: Array[String] = []
	if (flags & DF_DIG) != 0:
		parts.append("Dig")
	if (flags & DF_CHANNEL) != 0:
		parts.append("Channel")
	if (flags & DF_SMOOTH) != 0:
		parts.append("Smooth")
	if (flags & DF_ENGRAVE) != 0:
		parts.append("Engrave")
	if (flags & DF_CHOP) != 0:
		parts.append("Chop")
	if (flags & DF_FORTIFY) != 0:
		parts.append("Fortify")
	if (flags & DF_REMOVE_CONSTRUCTION) != 0:
		parts.append("Remove Construction")
	if (flags & DF_UP_STAIR) != 0:
		parts.append("Up Stair")
	if (flags & DF_DOWN_STAIR) != 0:
		parts.append("Down Stair")
	if (flags & DF_UD_STAIR) != 0:
		parts.append("U/D Stair")
	if (flags & DF_UP_RAMP) != 0:
		parts.append("Up Ramp")
	if (flags & DF_REMOVE_STAIRS) != 0:
		parts.append("Remove Up Stairs/Ramps")
	if (flags & DF_MARKER) != 0:
		parts.append("Marker")
	if (flags & DF_AUTOMINE) != 0:
		parts.append("Automining")
	return ",".join(parts)


static func format_traffic_label(cost: int) -> String:
	if cost <= TRAFFIC_HIGH:
		return "High"
	if cost <= TRAFFIC_NORMAL:
		return "Normal"
	if cost <= TRAFFIC_LOW:
		return "Low"
	return "Restricted"


# --- Pathfinding Queries (Authoritative) ---

func has_building_kind_at(x: int, y: int, z: int, kind: String, buildings_by_id: Dictionary) -> bool:
	var bids: Array = get_buildings_at(x, y, z)
	for bid in bids:
		var b: Variant = buildings_by_id.get(int(bid))
		if b is Dictionary and str(b["kind"]) == kind:
			return true
	return false


func is_passable(x: int, y: int, z: int, buildings_by_id: Dictionary = {}, require_revealed: bool = true) -> bool:
	if not in_bounds(x, y, z):
		return false
	var i: int = idx(x, y, z)
	if require_revealed and not is_revealed_idx(i):
		return false
	var sh: int = shape[i]
	var has_bridge: bool = false
	if not buildings_by_id.is_empty():
		has_bridge = has_building_kind_at(x, y, z, "bridge", buildings_by_id)
		var bids: Array = get_buildings_at(x, y, z)
		for bid in bids:
			var b: Variant = buildings_by_id.get(int(bid))
			if b is Dictionary:
				var lx: int = x - int(b.get("x", x))
				var ly: int = y - int(b.get("y", y))
				if not GlyphTable.is_building_tile_passable(b, lx, ly):
					return false
	if sh == SHAPE_WALL or sh == SHAPE_FORTIFICATION:
		return false
	if sh == SHAPE_OPEN_SPACE and not has_bridge:
		return false
	if not GlyphTable.is_flora_passable(flora[i]):
		return false
	if fluid_type[i] == F_MAGMA and fluid_depth[i] >= 1 and not has_bridge:
		return false
	if fluid_type[i] == F_WATER and fluid_depth[i] >= 5 and not has_bridge:
		return false
	return true


func get_move_cost(x: int, y: int, z: int) -> int:
	if not in_bounds(x, y, z):
		return 9999
	var i: int = idx(x, y, z)
	var cost: int = maxi(1, int(traffic_cost[i]))
	if fluid_type[i] == F_WATER and fluid_depth[i] > 0:
		cost += int(fluid_depth[i])
	if tile_contaminants.has(i):
		var conts: Array = tile_contaminants[i]
		for c in conts:
			if str(c["type"]) == "mud":
				cost += 2
			else:
				cost += 1
	return cost


func can_move_between_z(x: int, y: int, from_z: int, to_z: int, buildings_by_id: Dictionary = {}, require_revealed: bool = true) -> bool:
	if abs(to_z - from_z) != 1:
		return false
	if not in_bounds(x, y, from_z) or not in_bounds(x, y, to_z):
		return false
	if require_revealed and (not is_revealed(x, y, from_z) or not is_revealed(x, y, to_z)):
		return false
	if not is_passable(x, y, to_z, buildings_by_id, require_revealed):
		return false
	var sh_from: int = shape[idx(x, y, from_z)]
	var sh_to: int = shape[idx(x, y, to_z)]
	if to_z > from_z:
		var from_ok: bool = (sh_from == SHAPE_STAIRS_UP or sh_from == SHAPE_STAIRS_UPDOWN or sh_from == SHAPE_RAMP)
		var to_ok: bool = (sh_to == SHAPE_STAIRS_DOWN or sh_to == SHAPE_STAIRS_UPDOWN or sh_from == SHAPE_RAMP)
		return from_ok and to_ok
	else:
		var from_ok: bool = (sh_from == SHAPE_STAIRS_DOWN or sh_from == SHAPE_STAIRS_UPDOWN)
		var to_ok: bool = (sh_to == SHAPE_STAIRS_UP or sh_to == SHAPE_STAIRS_UPDOWN or sh_to == SHAPE_RAMP)
		if sh_to == SHAPE_RAMP and sh_from == SHAPE_FLOOR:
			return true
		return from_ok and to_ok



## M1 Lane2 VRF-8.4-channel-ramp-stair-carving: a ramp connects to a
## cardinally adjacent tile on the level above (channel-created ramps
## included), provided the tile directly above the ramp is open headroom
## (open space / down / up-down stair). Diagonal ramp exits are
## unknown/unevidenced and not implemented (PARTIAL).
func ramp_headroom_open(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z) or shape[idx(x, y, z)] != SHAPE_RAMP:
		return false
	if z + 1 >= depth:
		return true
	var above: int = shape[idx(x, y, z + 1)]
	return above == SHAPE_OPEN_SPACE or above == SHAPE_STAIRS_DOWN or above == SHAPE_STAIRS_UPDOWN


func can_move_ramp_edge(x: int, y: int, z: int, nx: int, ny: int, nz: int, buildings_by_id: Dictionary = {}, require_revealed: bool = true) -> bool:
	if abs(nx - x) + abs(ny - y) != 1 or abs(nz - z) != 1:
		return false
	if not in_bounds(x, y, z) or not in_bounds(nx, ny, nz):
		return false
	var rx: int = x if nz == z + 1 else nx
	var ry: int = y if nz == z + 1 else ny
	var rz: int = z if nz == z + 1 else nz
	if not ramp_headroom_open(rx, ry, rz):
		return false
	if require_revealed and (not is_revealed(x, y, z) or not is_revealed(nx, ny, nz)):
		return false
	return is_passable(x, y, z, buildings_by_id, require_revealed) and is_passable(nx, ny, nz, buildings_by_id, require_revealed)


# --- Fast Deterministic Spatial Hash (for large 3D strata without per-tile RNG stalls) ---

static func _hash2d(x: int, y: int, seed_salt: int) -> int:
	var n: int = (x * 374761393 + y * 668265263 + seed_salt * 1442695041) & 0x7FFFFFFF
	n = ((n ^ (n >> 13)) * 1274126177) & 0x7FFFFFFF
	return n ^ (n >> 16)


static func _smooth_noise(x: int, y: int, scale: int, seed_salt: int) -> int:
	# Returns deterministic value in [0, 100] interpolated across grid cells of size `scale`
	var gx: int = x / scale
	var gy: int = y / scale
	var fx: int = x % scale
	var fy: int = y % scale
	var v00: int = _hash2d(gx, gy, seed_salt) % 101
	var v10: int = _hash2d(gx + 1, gy, seed_salt) % 101
	var v01: int = _hash2d(gx, gy + 1, seed_salt) % 101
	var v11: int = _hash2d(gx + 1, gy + 1, seed_salt) % 101
	var top: int = (v00 * (scale - fx) + v10 * fx) / scale
	var bot: int = (v01 * (scale - fx) + v11 * fx) / scale
	return (top * (scale - fy) + bot * fy) / scale


# --- Procedural 3D World Generation ---

func generate(rng: SeededRng) -> Dictionary:
	shape.fill(SHAPE_OPEN_SPACE)
	material.fill(M_AIR)
	flora.fill(FLORA_NONE)
	designation.fill(DF_NONE)
	fluid_type.fill(F_NONE)
	fluid_depth.fill(0)
	temperature.fill(PathCostTemperature.UNDERGROUND_AMBIENT)
	biome_id.fill(BIOME_SKY)
	region_id.fill(1)
	tile_flags.fill(0)
	traffic_cost.fill(TRAFFIC_NORMAL)
	smoothing.fill(SMOOTH_ROUGH)
	stockpile.fill(S_NONE)
	tile_engravings.clear()
	tile_contaminants.clear()
	tile_vapors.clear()
	designation_priority.clear()
	tile_items.clear()
	tile_creatures.clear()
	tile_buildings.clear()
	plant_state.clear()
	pile_records.clear()
	tile_pile.clear()
	next_pile_id = 1
	dirty_render_tiles.clear()
	dirty_path_tiles.clear()
	river_inflow_tiles.clear()
	river_outflow_tiles.clear()
	render_revision = 1
	path_revision = 1

	var starter_buildings: Array[Dictionary] = []
	var wh: int = width * height
	var noise_salt: int = int(rng.next_u32() & 0xFFFF)

	# 1) Fill underground solid strata (z = 0 .. surface_z - 1)
	for z in range(0, surface_z):
		var base_mat: int = M_GRANITE
		var base_temp: int = PathCostTemperature.UNDERGROUND_AMBIENT
		var b_id: int = BIOME_STONE_STRATUM
		var r_id: int = 3
		if z >= z_soil_min and soil_levels > 0:
			# Step 7: clay only where readout reported clay.
			var has_clay: bool = local_map.is_empty() \
				or bool(local_map.get("clay", false))
			base_mat = M_SOIL if z == z_soil_max \
				else (M_CLAY if has_clay else M_SOIL)
			base_temp = PathCostTemperature.UNDERGROUND_AMBIENT
			b_id = BIOME_SOIL_STRATUM
			r_id = 2
		elif z >= z_stone_min:
			var stone_offset: int = z - z_stone_min
			match stone_offset % 4:
				0: base_mat = M_GRANITE
				1: base_mat = M_SLATE
				# Step 7: limestone is flux; only where reported.
				2: base_mat = M_LIMESTONE if (local_map.is_empty() \
					or bool(local_map.get("flux", false))) else M_GRANITE
				_: base_mat = M_SANDSTONE
			base_temp = PathCostTemperature.UNDERGROUND_AMBIENT
			b_id = BIOME_STONE_STRATUM
			r_id = 3
		elif z >= z_cavern_min:
			base_mat = M_KIMBERLITE if z == z_cavern_min else (M_SLATE if z == z_cavern_max else M_GRANITE)
			base_temp = PathCostTemperature.UNDERGROUND_AMBIENT
			b_id = BIOME_CAVERN
			r_id = 4
		elif z >= z_magma_min:
			base_mat = M_OBSIDIAN
			base_temp = PathCostTemperature.MAGMA_ADJACENT
			b_id = BIOME_MAGMA_SEA
			r_id = 5
		else:
			base_mat = M_SLADE
			base_temp = PathCostTemperature.MAGMA_ADJACENT
			b_id = BIOME_UNDERWORLD
			r_id = 6

		# Step 7: aquifer layers (light 1, heavy 2) at soil/stone
		# boundary, flagged so digging/fluids can honour them.
		var aquifer_n: int = int(local_map.get("aquifer", 0))
		var aquifer_top: int = z_soil_max if soil_levels > 0 else z_stone_max
		# M1 Lane2 VRF-5.3: aquifer only in genuine aquifer materials
		# present in OSDF strata (soil excl. clay family, sandstone);
		# never clay/granite/slate/limestone. Heavy count may drop
		# below 2 when boundary layer is clay (PARTIAL, flagged).
		var is_aquifer: bool = aquifer_n > 0 and z <= aquifer_top \
			and z > aquifer_top - aquifer_n and z >= z_stone_min \
			and base_mat in [M_SOIL, M_SANDSTONE]
		var z_off: int = z * wh
		for k in range(wh):
			var i: int = z_off + k
			shape[i] = SHAPE_WALL
			material[i] = base_mat
			temperature[i] = base_temp
			biome_id[i] = b_id
			region_id[i] = r_id
			if is_aquifer:
				tile_flags[i] = tile_flags[i] | FLAG_AQUIFER

	# 2) Diverse DF 0.47.05 mineral, ore (£ and *), gem (☼), and coal (☼) veins across stone & cavern strata
	var area_blocks: int = embark_blocks_x * embark_blocks_y
	var vein_mats: Array[int] = [
		M_IRON_ORE, M_GOLD_ORE, M_COAL, M_MICROCLINE, M_COBALTITE, M_GARNIERITE,
		M_NATIVE_COPPER, M_MALACHITE, M_GALENA, M_PITCHBLENDE, M_RUBY, M_EMERALD,
	]
	for z in range(z_cavern_min, z_stone_max + 1):
		# Step 7: shallow metals = first two stone layers, deep =
		# below; count scales with reported metal class (0 = none).
		var vein_count: int = maxi(8, area_blocks * 5)
		if not local_map.is_empty():
			var shallow_zone: bool = z > z_stone_max - 2
			var metals: int = int(local_map.get(
				"shallow_metals" if shallow_zone else "deep_metals", 0))
			vein_count = area_blocks * metals * 3
		for _v in range(vein_count):
			var vx: int = rng.next_int(2, width - 3)
			var vy: int = rng.next_int(2, height - 3)
			var ore_mat: int = vein_mats[rng.next_int(0, vein_mats.size() - 1)]
			var steps: int = rng.next_int(10, 26)
			for _s in range(steps):
				material[idx(vx, vy, z)] = ore_mat
				vx = clampi(vx + rng.next_int(-1, 1), 1, width - 2)
				vy = clampi(vy + rng.next_int(-1, 1), 1, height - 2)

	# 3) Caverns stratum (z_cavern_min .. z_cavern_max): natural caves, underground water, diverse fungi flora
	var fungi_trees: Array[int] = [
		FLORA_FUNGI_TREE, FLORA_SPORE_TREE, FLORA_NETHER_CAP, FLORA_BLOOD_THORN,
		FLORA_GOBLIN_CAP, FLORA_GLUMPRONG, FLORA_TUNNEL_TUBE, FLORA_FUNGIWOOD,
	]
	var cav_salt: int = noise_salt + 17
	for z in range(z_cavern_min, z_cavern_max + 1):
		var z_off: int = z * wh
		var is_upper_cav: bool = (z > z_cavern_min)
		for y in range(1, height - 1):
			var row_off: int = z_off + y * width
			for x in range(1, width - 1):
				var n: int = _smooth_noise(x, y, 12, cav_salt + (z - z_cavern_min) * 3)
				var i: int = row_off + x
				if n >= 52:
					if is_upper_cav and n >= 68:
						shape[i] = SHAPE_OPEN_SPACE
						material[i] = M_AIR
					else:
						shape[i] = SHAPE_FLOOR
						var cav_m_h: int = _hash2d(x, y, cav_salt + z * 23) % 100
						if cav_m_h < 55:
							material[i] = M_CAVE_MOSS
						elif cav_m_h < 80:
							material[i] = M_SLATE
						else:
							material[i] = M_LIMESTONE
						var h: int = _hash2d(x, y, cav_salt + z * 11) % 100
						if z == z_cavern_min and n >= 72:
							fluid_type[i] = F_WATER
							fluid_depth[i] = 5 if n >= 80 else 3
							temperature[i] = PathCostTemperature.UNDERGROUND_AMBIENT
						elif h < 7:
							flora[i] = fungi_trees[_hash2d(x, y, cav_salt + 71) % fungi_trees.size()]
						elif h < 17:
							flora[i] = FLORA_FUNGI_SHRUB if ((x + y) % 2 == 0) else FLORA_DIMPLE_CUP
						elif h < 20:
							flora[i] = FLORA_PLUMP_HELMET

	# 4) Magma Sea stratum (z_magma_min .. z_magma_max): vast molten sea on obsidian floor (unrevealed until breached)
	var mag_salt: int = noise_salt + 53
	for z in range(z_magma_min, z_magma_max + 1):
		var z_off: int = z * wh
		var is_top_magma: bool = (z > z_magma_min)
		for y in range(1, height - 1):
			var row_off: int = z_off + y * width
			for x in range(1, width - 1):
				var n: int = _smooth_noise(x, y, 14, mag_salt)
				var i: int = row_off + x
				if n >= 38:
					if is_top_magma and n >= 54:
						shape[i] = SHAPE_OPEN_SPACE
						material[i] = M_AIR
						temperature[i] = PathCostTemperature.MAGMA_ADJACENT
					else:
						shape[i] = SHAPE_FLOOR
						material[i] = M_OBSIDIAN
						if n >= 48 and z == z_magma_min:
							fluid_type[i] = F_MAGMA
							fluid_depth[i] = 7
							temperature[i] = PathCostTemperature.MAGMA
						else:
							temperature[i] = PathCostTemperature.MAGMA_ADJACENT
							if (_hash2d(x, y, mag_salt + 9) % 100) < 25:
								add_contaminant(x, y, z, "ash", 1, CP437.DARK_GREY)

	# 5) Underworld stratum (z_underworld_min .. z_underworld_max): deepest slade abyss, spires & vents (unrevealed until breached)
	var und_salt: int = noise_salt + 97
	for z in range(z_underworld_min, z_underworld_max + 1):
		var z_off: int = z * wh
		var is_upper_und: bool = (z > z_underworld_min)
		for y in range(1, height - 1):
			var row_off: int = z_off + y * width
			for x in range(1, width - 1):
				var n: int = _smooth_noise(x, y, 16, und_salt)
				var i: int = row_off + x
				if n >= 34:
					var spire: int = _hash2d(x / 3, y / 3, und_salt + 5) % 100
					if spire < 8 and (x % 3 == 1 and y % 3 == 1):
						shape[i] = SHAPE_WALL
						material[i] = M_SLADE
						temperature[i] = PathCostTemperature.MAGMA_ADJACENT
					elif is_upper_und and n >= 46:
						shape[i] = SHAPE_OPEN_SPACE
						material[i] = M_AIR
						temperature[i] = PathCostTemperature.MAGMA_ADJACENT
					else:
						shape[i] = SHAPE_FLOOR
						material[i] = M_SLADE
						temperature[i] = PathCostTemperature.MAGMA_ADJACENT
						if z == z_underworld_min and n >= 82:
							fluid_type[i] = F_MAGMA
							fluid_depth[i] = 6
							temperature[i] = PathCostTemperature.MAGMA

	# 6) Surface level (surface_z) & Sky levels (z_sky_min .. z_sky_max)
	# Driven strictly by BiomeTable primary + secondary embark biomes with organic noise transitions.
	var embark_def: Dictionary = BiomeTable.get_embark_biome(primary_biome)
	var primary_b_id: int = int(embark_def["primary_biome_id"])
	var secondary_b_id: int = int(embark_def["secondary_biome_id"])
	# Step 7: field biome ids override the 4-key embark menu table.
	if not local_map.is_empty():
		primary_b_id = int(local_map.get("primary_biome_id", primary_b_id))
		secondary_b_id = int(local_map.get("secondary_biome_id", secondary_b_id))
	var primary_b_def: Dictionary = BiomeTable.get_biome(primary_b_id)
	var is_desert_embark: bool = (primary_b_id == BIOME_DESERT or primary_b_id == BIOME_BADLANDS)
	var is_tundra_embark: bool = (primary_b_id == BIOME_TUNDRA or primary_b_id == BIOME_GLACIER)

	# River (or desert oasis brook) meanders from north edge (y = 0) to south edge (y = height - 1)
	var river_min_x: int = maxi(5, width / 8)
	var river_max_x: int = maxi(river_min_x + 4, camp_x - 10)
	var river_x: int = rng.next_int(river_min_x + 2, maxi(river_min_x + 2, river_max_x - 2))
	# Step 7: river only where finder/readout reported one; hill
	# extent from elevation field. Legacy (no profile) unchanged.
	var river_kind: String = str(local_map.get("river_kind", "river"))
	# Audit19d: broad undulating heightfield (below), no east hill.
	# Flat only for staged tundra / profile hill_fraction ~0.
	var relief_flat: bool = is_tundra_embark and local_map.is_empty()
	if not local_map.is_empty() and float(local_map.get("hill_fraction", 0.2)) <= 0.01:
		relief_flat = true

	# Desert flora is temperature-driven, not readout-fixed
	# (census5 Warm temp59 desert: grass 11.79% cols, shrubs
	# 0.25%; census3/4 Hot temp87/88: grass 31.5/31.2%, shrubs
	# 0.59/0.62%, trees ~same). temp_c here: field59 -> 18.4C,
	# field87 -> 36.6C, legacy desert base 34C (Hot-like).
	var desert_temp_c: float = float(local_map.get("temp_c", 34.0))
	var desert_grass_pct: float = clampf(13.4 + (desert_temp_c - 18.0) * 1.24, 9.0, 36.0) # pooled staged Warm grass 11.53 Hot 29.84 (audit19h n=5); legacy was 34.45
	var desert_shrub_scale: float = clampf(0.65 + (desert_temp_c - 18.0) * 0.028, 0.5, 1.15) # Warm shrub 0.24 Hot 0.72->~0.5, legacy 0.84->~0.58 vs staged 0.59 (audit19h; 0.05 slope overshot)
	# Pre-fill sky layers as revealed open air
	var base_sky_temp: int = PathCostTemperature.celsius_to_urist(float(primary_b_def.get("base_temp", 15))) - 4
	for sz in range(z_sky_min, depth):
		var z_off: int = sz * wh
		var sky_temp: int = base_sky_temp - (sz - surface_z) * 2
		for k in range(wh):
			var isky: int = z_off + k
			shape[isky] = SHAPE_OPEN_SPACE
			material[isky] = M_AIR
			biome_id[isky] = BIOME_SKY
			region_id[isky] = 1
			tile_flags[isky] = FLAG_REVEALED
			temperature[isky] = sky_temp

	var surf_off: int = surface_z * wh
	for y in range(height):
		if y > 0 and rng.next_chance(38):
			river_x = clampi(river_x + rng.next_int(-1, 1), river_min_x, river_max_x)
		var row_off: int = surf_off + y * width
		for x in range(width):
			var i_surf: int = row_off + x
			var is_border: bool = (x == 0 or x == width - 1 or y == 0 or y == height - 1)
			var river_half_w: int = 0 if (is_desert_embark \
				or river_kind == "brook") else 1
			if river_kind != "none" and abs(x - river_x) <= river_half_w:
				shape[i_surf] = SHAPE_FLOOR
				material[i_surf] = M_YELLOW_SAND if (is_desert_embark or abs(x - river_x) == 1) else M_SOIL
				fluid_type[i_surf] = F_BROOK if (is_desert_embark \
					or river_kind == "brook") else F_WATER
				if y == 0:
					fluid_depth[i_surf] = 7 if x == river_x else 5
					river_inflow_tiles.append(Vector3i(x, y, surface_z))
				elif y == height - 1:
					fluid_depth[i_surf] = 5 if x == river_x else 4
					river_outflow_tiles.append(Vector3i(x, y, surface_z))
				else:
					fluid_depth[i_surf] = 6 if x == river_x else 4
				temperature[i_surf] = PathCostTemperature.celsius_to_urist(16.0 if is_desert_embark else (2.0 if is_tundra_embark else 12.0))
				biome_id[i_surf] = BIOME_RIVERBANK
				region_id[i_surf] = 7
				tile_flags[i_surf] = tile_flags[i_surf] | FLAG_REVEALED
			else:
				shape[i_surf] = SHAPE_FLOOR
				# Organic non-rectangular biome transition via continuous smooth noise
				var b_noise: int = _smooth_noise(x, y, 24, noise_salt + 503)
				var tile_b: int = primary_b_id
				if not is_desert_embark and not is_tundra_embark and abs(x - river_x) == river_half_w + 1:
					tile_b = BIOME_RIVERBANK
				elif b_noise >= 68:
					tile_b = secondary_b_id
				var bdef: Dictionary = BiomeTable.get_biome(tile_b)
				biome_id[i_surf] = tile_b
				region_id[i_surf] = 7 if tile_b == BIOME_RIVERBANK else (2 if tile_b == secondary_b_id else 1)
				temperature[i_surf] = PathCostTemperature.celsius_to_urist(
					float(local_map.get("temp_c", float(bdef.get("base_temp", 15)))))
				tile_flags[i_surf] = tile_flags[i_surf] | FLAG_REVEALED
				# Murky ponds: wet poorly-drained profile sites, and
				# legacy temperate/forest/savanna embarks (audit19:
				# genuine surface has pond clusters w/ soil rims;
				# flat pondless grass was the green-census root).
				var pond_ok: bool = bool(local_map.get("ponds", false)) or (local_map.is_empty() and primary_b_id in [1, 9, 10])
				if pond_ok and not is_border and abs(x - camp_x) + abs(y - camp_y) > 9 \
						and _smooth_noise(x, y, 9, noise_salt + 907) >= 86:
					fluid_type[i_surf] = F_WATER
					fluid_depth[i_surf] = 3

				# Biome-coherent ground material selection (sand only where sand is, soil/stone where they belong)
				var vh: int = _hash2d(x, y, noise_salt + 211) % 100
				var gprof: String = str(bdef.get("ground_profile", "grassland"))
				if gprof == "desert":
					# Succulent grass cover (genuine 11.79% Warm /
					# ~31% Hot cols); was zero grass material.
					if float(vh) < desert_grass_pct:
						material[i_surf] = M_GRASS
					elif vh < 68:
						material[i_surf] = M_YELLOW_SAND
					elif vh < 80:
						material[i_surf] = M_RED_SAND
					elif vh < 90:
						material[i_surf] = M_SANDSTONE
					else:
						material[i_surf] = M_SOIL
				elif gprof == "badlands":
					if vh < 36:
						material[i_surf] = M_SANDSTONE
					elif vh < 68:
						material[i_surf] = M_SOIL
					elif vh < 88:
						material[i_surf] = M_RED_SAND
					else:
						material[i_surf] = M_SLATE
				elif gprof == "tundra":
					if vh < 42:
						material[i_surf] = M_GRASS
					elif vh < 76:
						material[i_surf] = M_SOIL
					else:
						material[i_surf] = M_SLATE
				elif gprof == "glacier":
					if vh < 55:
						material[i_surf] = M_SLATE
					elif vh < 85:
						material[i_surf] = M_LIMESTONE
					else:
						material[i_surf] = M_SOIL
				elif gprof == "riverbank":
					if vh >= 72:
						material[i_surf] = M_YELLOW_SAND
					elif vh < 58:
						material[i_surf] = M_GRASS
					else:
						material[i_surf] = M_SOIL
					if vh < 32 and not is_border:
						add_contaminant(x, y, surface_z, "mud", 1 + (vh % 2), CP437.BROWN)
				elif gprof == "forest":
					material[i_surf] = M_GRASS if vh < 97 else M_SOIL # audit6: bare-soil speckle -> 3% (olive census)
				else:
					material[i_surf] = M_GRASS if vh < 98 else M_SOIL # audit6: bare-soil speckle -> 2% (olive census)

				# Snow coverage in cold biomes (tundra / glacier) via smooth drift noise
				var snow_pct: int = int(bdef.get("snow_pct", 0))
				if snow_pct > 0 and not is_border:
					var snow_n: int = _smooth_noise(x, y, 12, noise_salt + 613)
					var snow_h: int = _hash2d(x, y, noise_salt + 617) % 100
					if snow_n >= (100 - snow_pct) or (snow_pct >= 80 and snow_h < snow_pct):
						add_contaminant(x, y, surface_z, "snow", 1 + (snow_h % 2), CP437.WHITE)

				# Biome-driven grove-clustered trees, saplings (τ), and shrubs (")
				var dist_camp: int = abs(x - camp_x) + abs(y - camp_y)
				if dist_camp > 7 and not is_border:
					var grove: int = _smooth_noise(x, y, 10, noise_salt + 311)
					# Permille roll: fractional pcts (desert saguaro
					# staged 0.06% cols was below integer-pct floor).
					var veg: int = _hash2d(x, y, noise_salt + 307) % 1000
					var t_pct: float = float(bdef["tree_pct_dense"]) if grove >= 58 else (float(bdef["tree_pct_mid"]) if grove >= 42 else float(bdef["tree_pct_open"]))
					var sap_pct: float = float(bdef["sapling_pct_dense"]) if grove >= 58 else (float(bdef["sapling_pct_mid"]) if grove >= 42 else float(bdef["sapling_pct_open"]))
					var sh_pct: float = float(bdef["shrub_pct_dense"]) if grove >= 58 else (float(bdef["shrub_pct_mid"]) if grove >= 42 else float(bdef["shrub_pct_open"]))
					# Step 7: rainfall/trees field scales flora.
					if not local_map.is_empty():
						var fs: float = float(local_map.get("flora_scale", 1.0))
						t_pct *= fs; sap_pct *= fs; sh_pct *= fs
					if primary_b_id == BIOME_DESERT:
						sh_pct *= desert_shrub_scale
					t_pct *= 10.0; sap_pct *= 10.0; sh_pct *= 10.0
					var tree_list: Array = bdef.get("tree_species", [])
					var shrub_list: Array = bdef.get("shrub_species", [])
					var sap_id: int = int(bdef.get("sapling_species", 0))

					# Tree spacing: no two trunks adjacent (genuine
					# coverage/tree implies anti-clustered spacing;
					# clustered Poisson crowns wasted overlap and
					# stipple stayed 31.6% vs genuine 18.0%).
					var tree_near: bool = false
					if t_pct > 0.0 and float(veg) < t_pct:
						for oy9 in range(-1, 2):
							for ox9 in range(-1, 2):
								if ox9 == 0 and oy9 == 0: continue
								var nx9: int = x + ox9; var ny9: int = y + oy9
								if nx9 < 0 or nx9 >= width or ny9 < 0 or ny9 >= height: continue
								if GlyphTable.is_flora_tree(flora[surf_off + ny9 * width + nx9]):
									tree_near = true
					if t_pct > 0.0 and not tree_near and not tree_list.is_empty() and float(veg) < t_pct:
						if not is_desert_embark and not is_tundra_embark and abs(x - river_x) <= 4 and (_hash2d(x, y, noise_salt + 431) % 100) < 55:
							flora[i_surf] = FLORA_WILLOW
						else:
							var sp_pick: int = _hash2d(x, y, noise_salt + 419) % tree_list.size()
							flora[i_surf] = int(tree_list[sp_pick])
							# Step 7: evil/good flora substitution.
							var align7: String = str(local_map.get("alignment", ""))
							var ah: int = _hash2d(x, y, noise_salt + 449) % 100
							if align7 == "evil" and flora[i_surf] == FLORA_FEATHER_TREE:
								flora[i_surf] = FLORA_GLUMPRONG
							elif align7 == "evil" and ah < 17: # genuine census 16.6% of trees
								# blood thorn cavern-only, never surface (evil census)
								flora[i_surf] = FLORA_GLUMPRONG
							elif align7 == "good" and ah < 25:
								flora[i_surf] = FLORA_FEATHER_TREE
					elif sap_pct > 0.0 and sap_id > 0 and float(veg) < t_pct + sap_pct:
						flora[i_surf] = sap_id
						if str(local_map.get("alignment", "")) == "evil":
							flora[i_surf] = FLORA_GLUMPRONG_SAPLING
					elif sh_pct > 0.0 and not shrub_list.is_empty() and float(veg) < t_pct + sap_pct + sh_pct:
						var sh_pick: int = _hash2d(x, y, noise_salt + 433) % shrub_list.size()
						flora[i_surf] = int(shrub_list[sh_pick])
						if str(local_map.get("alignment", "")) == "evil" \
								and (_hash2d(x, y, noise_salt + 467) % 100) < 14:
							flora[i_surf] = FLORA_SLIVER_BARB # census 13.7% shrubs
					elif str(local_map.get("alignment", "")) == "evil" \
							and material[i_surf] == M_GRASS:
						# Evil ground flora (follow-up 2): eyeball
						# grass / wormy tendrils replace plain grass
						# patches; census: each ~1/6 of grasses,
						# combined 32.9% (named evil region).
						var eh: int = _hash2d(x, y, noise_salt + 461) % 100
						if eh < 16:
							flora[i_surf] = FLORA_EYEBALL_GRASS
						elif eh < 32:
							flora[i_surf] = FLORA_WORMY_TENDRILS

	# Pond rims: dry tiles beside pond water are soil/sand, not grass
	# (genuine pond rim census brown/yellow band).
	for py in range(height):
		for px in range(width):
			var pi: int = surf_off + py * width + px
			if shape[pi] != SHAPE_FLOOR or fluid_type[pi] != F_NONE or material[pi] != M_GRASS: continue
			for od2 in [[1,0],[-1,0],[0,1],[0,-1]]:
				var qx: int = px + od2[0]
				var qy: int = py + od2[1]
				if qx < 0 or qx >= width or qy < 0 or qy >= height: continue
				var qi: int = surf_off + qy * width + qx
				if fluid_type[qi] == F_WATER and biome_id[qi] != BIOME_RIVERBANK:
					material[pi] = M_YELLOW_SAND if (_hash2d(px, py, noise_salt + 929) % 100) < 40 else M_SOIL
					flora[pi] = FLORA_NONE
					break

	# Audit19d broad undulating relief. Staged genuine ground-z
	# histograms (modal level = surface_z here) and slope-pair %:
	# forest -1/0/+1 4.9/58.5/36.6 slope 12.34 (low level is 831
	# small pool/depression patches, high level one broad mass);
	# grassland 3.6/88.8/7.6 slope 3.02; savanna -1..+2
	# 1.3/71.5/13.5/13.8 slope 3.12; badlands 22.8/42.2/30.8/4.3
	# slope 3.04; desert 28.0/45.2/26.8 slope 2.12; tundra flat.
	# The old flat-west/east-hill shape (79.6/18.1/2.3, slope 0.87)
	# was the named debt. Broad value-noise field rank-assigned to
	# the staged shares; forest/grassland low level carved as
	# small depression patches instead. Neighbour dz only 0/+-1:
	# rank bands of a continuous field can jump 2 at a point, so
	# spikes are clamped to one above their lowest neighbour.
	# PARTIAL: one staged site per biome (census4 pending), field
	# shape interim, camp/river forced modal.
	var relief_h := PackedInt32Array()
	relief_h.resize(width * height)
	var relief_dep := PackedByteArray()
	relief_dep.resize(width * height)
	if not relief_flat:
		# [broad_scale, dep_scale, shares...] shares = [lvl, pct]
		# Site-specific relief (census4): range/pstdev vary per
		# site, not biome (forest 3/0.56 -> 7/1.16, grassland
		# 3/0.33 -> 5/0.86, desert 4/0.74 -> 5/1.05, savanna
		# 4/0.74 -> 3/0.24) while slope-pair share stays in a
		# narrow per-biome band. World-field sites take range/
		# pstdev seeded by tile+rect (local_map_fields);
		# legacy sites draw one of the two staged variants per
		# biome deterministically from the world seed, so the
		# distribution across sites matches census, not one
		# fixed profile. PARTIAL: empirical draw interim,
		# three staged sites per biome is not a distribution.
		var site_range: int = int(local_map.get("relief_range", 0))
		var site_pstdev: float = float(local_map.get("relief_pstdev", 0.0))
		if site_range <= 0:
			var variants: Array = [3, 3]
			var pstdevs: Array = [0.4, 0.8]
			match primary_b_id:
				BIOME_DENSE_FOREST: variants = [3, 7, 3]; pstdevs = [0.56, 1.16, 0.39]
				BIOME_SAVANNA: variants = [4, 3, 8]; pstdevs = [0.74, 0.24, 1.80]
				BIOME_BADLANDS: variants = [4, 4, 4]; pstdevs = [0.74, 0.74, 0.74]
				BIOME_DESERT: variants = [4, 5, 4]; pstdevs = [0.74, 1.05, 0.34]
				_: variants = [3, 5, 4]; pstdevs = [0.33, 0.86, 0.51]
			var vi: int = _hash2d(world_seed, primary_b_id, 7919) % 3
			site_range = int(variants[vi]); site_pstdev = float(pstdevs[vi])
		site_range = clampi(site_range, 1, 8)
		if site_pstdev <= 0.0: site_pstdev = 0.25 + 0.14 * float(site_range)
		var prof: Array
		match primary_b_id:
			BIOME_DENSE_FOREST: prof = [16, 3, [[0, 63.4], [1, 36.6]], 4.9, 201]
			BIOME_SAVANNA: prof = [28, 0, [[-1, 1.3], [0, 71.5], [1, 13.5], [2, 13.7]], 0.0]
			BIOME_BADLANDS: prof = [28, 0, [[-1, 22.8], [0, 42.2], [1, 30.8], [2, 4.2]], 0.0]
			BIOME_DESERT: prof = [28, 0, [[-1, 28.0], [0, 45.2], [1, 26.8]], 0.0]
			_: prof = [32, 10, [[0, 92.4], [1, 7.6]], 3.6, 41] # grassland staged
		if site_range >= 5:
			# Broad multi-level relief: levels -(range-3)..+2,
			# shares from a discretized bell with the site
			# pstdev, mode near the top (census4 forest modal
			# level 51.9% at range top, tail below). No fine
			# depression carve at this range.
			# Exact census4 second-site shares, modal level at
			# +2 (forest 7 levels 0.01/0.49/1.74/10.61/16.37/
			# 18.85/51.93; grassland 5 levels modal-top 41.28;
			# desert 5 levels modal-top 45.97). Tail levels are
			# a handful of tiles in genuine too.
			# Anchored modal = surface_z (arrival/wagon level):
			# census4 forest modal is range top, grassland/desert
			# modal top; census5 savanna modal mid-valley. Shares
			# shifted so modal sits at 0, tails below -- surface
			# view then matches genuine modal view (black plateau
			# only where ground rises above modal), instead of
			# arrival two levels under a black plateau mass.
			match primary_b_id:
				BIOME_DENSE_FOREST:
					prof[2] = [[-6, 0.01], [-5, 0.49], [-4, 1.74], [-3, 10.61], [-2, 16.37], [-1, 18.85], [0, 51.93]]
				BIOME_SAVANNA:
					# census5 savanna 8-level valley, pstdev 1.80
					prof[2] = [[-5, 0.90], [-4, 24.80], [-3, 5.84], [-2, 8.37], [-1, 23.34], [0, 27.31], [1, 6.77], [2, 2.68]]
				BIOME_DESERT:
					prof[2] = [[-3, 12.61], [-2, 14.37], [-1, 27.04], [0, 45.97]]
				_:
					prof[2] = [[-3, 2.40], [-2, 25.10], [-1, 31.21], [0, 41.28]]
			prof[3] = 0.0
		elif site_range <= 4 and not local_map.has("relief_range") and _hash2d(world_seed, primary_b_id, 7919) % 3 == 2:
			# census5 third sites: forest 3lvl modal 84.27,
			# grassland 4lvl modal 69.36, desert 4lvl modal 87.27.
			match primary_b_id:
				BIOME_DENSE_FOREST: prof[2] = [[-1, 9.98], [0, 84.27], [1, 5.75]]; prof[3] = 0.0
				BIOME_DESERT: prof[2] = [[-1, 1.68], [0, 87.27], [1, 11.05]]
				BIOME_SAVANNA: pass
				# Audit20: the -1 share was a broad rank band, so
				# seed 1337 got one contiguous dry 22x10 basin
				# (103 solid teal stipple cells at surface+1, no
				# flora/fluid). Genuine low ground is stream/pool
				# dips in small patches, so carve the same 0.91%
				# as fine depression patches (hist unchanged:
				# modal 70.27 - 0.91 carved = 69.36).
				_: prof[2] = [[0, 70.27], [1, 28.31], [2, 1.42]]; prof[3] = 0.91
		elif site_range <= 2 and primary_b_id == BIOME_SAVANNA:
			prof[2] = [[-1, 6.0], [0, 94.0]] # census4 savanna near-flat
		elif site_range == 3 and primary_b_id == BIOME_SAVANNA:
			prof[2] = [[-1, 6.0], [0, 88.0], [1, 6.0]]
		if local_map.has("relief_range") and site_range >= 3:
			# World-field sites: template shares ignored the
			# drawn range/pstdev (desert range7 got 4-level
			# shares, forest range5 got 7-level). Resample
			# template CDF to exactly site_range levels, modal
			# anchored 0, then power-blend shares to hit the
			# drawn pstdev (audit19h). Legacy census variants
			# keep exact staged shares untouched.
			var tmpl: Array = prof[2].duplicate()
			tmpl.sort_custom(func(a9: Array, b9: Array) -> bool: return int(a9[0]) < int(b9[0]))
			var cdf: Array[float] = []
			var run9: float = 0.0
			for sh9 in tmpl:
				run9 += float(sh9[1]); cdf.append(run9)
			# CDF F(u): u = level fraction, piecewise linear
			# through ((j+1)/n, cdf_j); new share i =
			# F((i+1)/range) - F(i/range).
			var cdf_at := func(u9: float) -> float:
				if u9 <= 0.0: return 0.0
				if u9 >= 1.0: return cdf[cdf.size() - 1]
				var pos9: float = u9 * float(tmpl.size())
				var j9: int = mini(int(pos9), tmpl.size() - 1)
				var f_lo: float = 0.0 if j9 == 0 else cdf[j9 - 1]
				return lerpf(f_lo, cdf[j9], pos9 - float(j9))
			var raw_shares: Array[float] = []
			for li9 in range(site_range):
				var acc9: float = cdf_at.call(float(li9 + 1) / float(site_range)) \
					- cdf_at.call(float(li9) / float(site_range))
				raw_shares.append(maxf(acc9, 0.02))
			var modal_i: int = 0
			for li9 in range(site_range):
				if raw_shares[li9] > raw_shares[modal_i]: modal_i = li9
			var best_p: float = 1.0; var best_err: float = 1e9
			for pi9 in range(55):
				var pw: float = 0.3 + 0.05 * float(pi9)
				var tot9: float = 0.0; var mean9: float = 0.0
				for li9 in range(site_range):
					var w9: float = pow(raw_shares[li9], pw); tot9 += w9
					mean9 += w9 * float(li9 - modal_i)
				mean9 /= tot9
				var var9: float = 0.0
				for li9 in range(site_range):
					var w9: float = pow(raw_shares[li9], pw) / tot9
					var d9: float = float(li9 - modal_i) - mean9
					var9 += w9 * d9 * d9
				var err9: float = absf(sqrt(var9) - site_pstdev)
				if err9 < best_err: best_err = err9; best_p = pw
			var tot10: float = 0.0
			for li9 in range(site_range): tot10 += pow(raw_shares[li9], best_p)
			var new_shares: Array = []
			for li9 in range(site_range):
				new_shares.append([li9 - modal_i,
					100.0 * pow(raw_shares[li9], best_p) / tot10])
			prof[2] = new_shares
			prof[3] = 0.0
		var broad_scale: int = int(prof[0])
		var dep_scale: int = int(prof[1])
		var shares: Array = prof[2]
		var dep_pct: float = float(prof[3])
		var dep_hash_amp: int = int(prof[4]) if prof.size() > 4 else 201
		var field := PackedInt32Array()
		field.resize(width * height)
		var forced := PackedByteArray()
		forced.resize(width * height)
		for fy in range(height):
			for fx in range(width):
				var fk: int = fy * width + fx
				# Fine component everywhere: without it grassland/
				# desert slope pairs ran 2.0/0.8% vs genuine
				# 2.79-3.68/1.50-3.49 (census3/4/5).
				var detail_w: int = 1
				field[fk] = _smooth_noise(fx, fy, broad_scale, noise_salt + 701) * 2 \
					+ detail_w * _smooth_noise(fx, fy, maxi(8, broad_scale / 2), noise_salt + 733)
				var fi2: int = surf_off + fk
				# Forced modal only wagon clearing (r5) + river
				# channel itself. Camp r13 + all riverbank/pond
				# columns flattened ~3% of map into an artificial
				# modal plateau and anchored dz projection
				# (audit19h camp/river modal debt); genuine
				# terrain is not flattened around wagon/river.
				if absi(fx - camp_x) + absi(fy - camp_y) <= 5 \
						or (biome_id[fi2] == BIOME_RIVERBANK \
						and fluid_type[fi2] != F_NONE and fluid_depth[fi2] > 0):
					forced[fk] = 1
		var order: Array = []
		order.resize(width * height)
		for oi in range(width * height): order[oi] = oi
		order.sort_custom(func(a2: int, b2: int) -> bool: return field[a2] < field[b2])
		var free_n: int = 0
		for fk2 in range(width * height):
			if forced[fk2] == 0: free_n += 1
		# Non-modal levels get their staged share of all columns;
		# modal takes the remaining free columns (forced camp/river
		# columns are modal, a small known inflation, PARTIAL).
		var acc: int = 0
		var nonmodal: int = 0
		for sh in shares:
			if int(sh[0]) != 0:
				nonmodal += int(round(float(sh[1]) / 100.0 * float(width * height)))
		for sh in shares:
			var want: int = int(round(float(sh[1]) / 100.0 * float(width * height))) \
				if int(sh[0]) != 0 else maxi(free_n - nonmodal, 0)
			var got: int = 0
			while acc < order.size() and got < want:
				var ok2: int = int(order[acc]); acc += 1
				if forced[ok2] != 0: continue
				relief_h[ok2] = int(sh[0]); got += 1
		# Depression patches: lowest dep-noise modal columns -> -1.
		if dep_pct > 0.0 and dep_scale > 0:
			var dep_field := PackedInt32Array()
			dep_field.resize(width * height)
			for dy2 in range(height):
				for dx2 in range(width):
					# Genuine forest low patches: 831 patches, avg
					# 2.2 tiles -- fine grain, not broad blobs.
					dep_field[dy2 * width + dx2] = _smooth_noise(dx2, dy2, dep_scale, noise_salt + 757) * 2 \
						+ (_hash2d(dx2, dy2, noise_salt + 761) % dep_hash_amp)
			var dorder: Array = []
			dorder.resize(width * height)
			for oi2 in range(width * height): dorder[oi2] = oi2
			dorder.sort_custom(func(a3: int, b3: int) -> bool: return dep_field[a3] < dep_field[b3])
			var dep_want: int = int(round(dep_pct / 100.0 * float(width * height)))
			var dep_got: int = 0
			for ok3 in dorder:
				if dep_got >= dep_want: break
				if forced[int(ok3)] != 0 or relief_h[int(ok3)] != 0: continue
				relief_h[int(ok3)] = -1; relief_dep[int(ok3)] = 1; dep_got += 1
		# Project to neighbour dz<=1 (genuine: no dz>=2 pairs in
		# 16 staged sites). Pair relaxation: move non-forced
		# sides toward each other; forced camp/river anchors fixed.
		for _pass in range(96):
			var changed: bool = false
			for cy2 in range(height):
				for cx2 in range(width):
					var ck: int = cy2 * width + cx2
					for od4 in [[1,0],[0,1]]:
						var nx4: int = cx2 + od4[0]; var ny4: int = cy2 + od4[1]
						if nx4 >= width or ny4 >= height: continue
						var nk: int = ny4 * width + nx4
						var dz4: int = relief_h[ck] - relief_h[nk]
						if absi(dz4) <= 1: continue
						var step: int = signi(dz4)
						if forced[ck] == 0 and forced[nk] == 0:
							relief_h[ck] -= step; relief_h[nk] += step
						elif forced[ck] == 0:
							relief_h[ck] = relief_h[nk] + step
						elif forced[nk] == 0:
							relief_h[nk] = relief_h[ck] - step
						else:
							continue
						changed = true
			if not changed: break
	# Apply heightfield: move each column's surface tile to
	# surface_z+h, fill beneath with wall, carve -1 depressions.
	for hy in range(height):
		for hx in range(width):
			var hk: int = hy * width + hx
			var hh: int = relief_h[hk]
			if hh == 0: continue
			var si: int = surf_off + hk
			if shape[si] == SHAPE_WALL: continue
			var s_shape: int = shape[si]; var s_mat: int = material[si]
			var s_flora: int = flora[si]; var s_biome: int = biome_id[si]
			var s_region: int = region_id[si]; var s_temp: int = temperature[si]
			var s_ft: int = fluid_type[si]; var s_fd: int = fluid_depth[si]
			var s_cont = tile_contaminants.get(si, null)
			if hh > 0:
				for lvl in range(0, hh):
					var wi: int = idx(hx, hy, surface_z + lvl)
					shape[wi] = SHAPE_WALL
					# Genuine relief wall is soil (SoilWall census),
					# orange contour faces; interior unrevealed black.
					material[wi] = M_SANDSTONE if is_desert_embark else M_SOIL
					flora[wi] = FLORA_NONE; fluid_type[wi] = F_NONE; fluid_depth[wi] = 0
					biome_id[wi] = s_biome; region_id[wi] = s_region
					tile_contaminants.erase(wi)
					var exposed_w: bool = false
					for odw in [[1,0],[-1,0],[0,1],[0,-1]]:
						var nxw: int = hx + odw[0]; var nyw: int = hy + odw[1]
						if nxw < 0 or nxw >= width or nyw < 0 or nyw >= height: continue
						if relief_h[nyw * width + nxw] <= lvl: exposed_w = true
					if exposed_w:
						tile_flags[wi] = tile_flags[wi] | FLAG_REVEALED
					else:
						tile_flags[wi] = tile_flags[wi] & ~FLAG_REVEALED
				var ti: int = idx(hx, hy, surface_z + hh)
				shape[ti] = s_shape; material[ti] = s_mat; flora[ti] = s_flora
				biome_id[ti] = s_biome; region_id[ti] = s_region; temperature[ti] = s_temp
				fluid_type[ti] = s_ft; fluid_depth[ti] = s_fd
				tile_flags[ti] = tile_flags[ti] | FLAG_REVEALED
				if s_cont != null: tile_contaminants[ti] = s_cont
			else: # hh < 0 (depression / multi-level low ground)
				var ti2: int = idx(hx, hy, surface_z + hh)
				shape[ti2] = SHAPE_FLOOR; material[ti2] = s_mat
				# Genuine forest low ground: no plants (pool patches).
				flora[ti2] = FLORA_NONE if relief_dep[hk] != 0 else s_flora
				biome_id[ti2] = s_biome; region_id[ti2] = s_region; temperature[ti2] = s_temp
				fluid_type[ti2] = s_ft; fluid_depth[ti2] = s_fd
				tile_flags[ti2] = tile_flags[ti2] | FLAG_REVEALED
				if s_cont != null: tile_contaminants[ti2] = s_cont
				for lvl3 in range(hh + 1, 1):
					var oi: int = idx(hx, hy, surface_z + lvl3)
					shape[oi] = SHAPE_OPEN_SPACE; material[oi] = M_AIR
					flora[oi] = FLORA_NONE; fluid_type[oi] = F_NONE; fluid_depth[oi] = 0
					biome_id[oi] = BIOME_SKY; region_id[oi] = 1
					tile_contaminants.erase(oi)
					tile_flags[oi] = tile_flags[oi] | FLAG_REVEALED
	# Contour wall faces above low ground: higher neighbour's
	# wall tiles at levels above the low column are soil/sand
	# faces, revealed (genuine SoilWall contour census). With
	# modal-anchored multi-level relief most relief is below
	# surface, so these faces carry the contour band.
	for wy in range(height):
		for wx in range(width):
			var wk: int = wy * width + wx
			var wh2: int = relief_h[wk]
			if wh2 >= 0: continue
			for odw2 in [[1,0],[-1,0],[0,1],[0,-1]]:
				var nxw2: int = wx + odw2[0]; var nyw2: int = wy + odw2[1]
				if nxw2 < 0 or nxw2 >= width or nyw2 < 0 or nyw2 >= height: continue
				var nh: int = relief_h[nyw2 * width + nxw2]
				for lvl4 in range(wh2, mini(nh, 0)):
					var wi2: int = idx(nxw2, nyw2, surface_z + lvl4)
					if shape[wi2] == SHAPE_WALL:
						material[wi2] = M_SANDSTONE if is_desert_embark else M_SOIL
						biome_id[wi2] = primary_b_id
						tile_flags[wi2] = tile_flags[wi2] | FLAG_REVEALED
	# Ramps: lower contour tiles facing higher ground. Genuine ramp
	# share 3.5-5.6% cols vs slope pairs 2.1-12.3%: broad-facet
	# biomes ramp nearly every contour, forest depression edges
	# mostly pool/wall faces (MurkyPoolRamp 984 of 1643 ramps).
	var ramp_pct_broad: int = 30 if primary_b_id == BIOME_DENSE_FOREST else 100
	var ramp_pct_dep: int = 25 if primary_b_id == BIOME_DENSE_FOREST else 80
	for ry in range(height):
		for rx in range(width):
			var rk: int = ry * width + rx
			var rh: int = relief_h[rk]
			var higher: bool = false
			for od5 in [[1,0],[-1,0],[0,1],[0,-1]]:
				var nx5: int = rx + od5[0]; var ny5: int = ry + od5[1]
				if nx5 < 0 or nx5 >= width or ny5 < 0 or ny5 >= height: continue
				if relief_h[ny5 * width + nx5] == rh + 1: higher = true
			if not higher: continue
			var gi: int = idx(rx, ry, surface_z + rh)
			if shape[gi] != SHAPE_FLOOR or fluid_type[gi] != F_NONE: continue
			var rp: int = ramp_pct_dep if relief_dep[rk] != 0 else ramp_pct_broad
			if (_hash2d(rx, ry, noise_salt + 787) % 100) < rp:
				shape[gi] = SHAPE_RAMP
	# Reveal ground tiles and exposed wall faces at every relief
	# level; interior rock stays unrevealed until dug into.
	for y in range(height):
		for x in range(width):
			var hk2: int = y * width + x
			var gz: int = surface_z + relief_h[hk2]
			for zz in range(mini(surface_z - 1, gz), gz + 1):
				var ii2: int = idx(x, y, zz)
				if shape[ii2] != SHAPE_WALL:
					tile_flags[ii2] = tile_flags[ii2] | FLAG_REVEALED
				else:
					var exposed: bool = zz == gz
					if not exposed:
						for od6 in [[1,0],[-1,0],[0,1],[0,-1]]:
							var nx6: int = x + od6[0]; var ny6: int = y + od6[1]
							if nx6 < 0 or nx6 >= width or ny6 < 0 or ny6 >= height: continue
							if relief_h[ny6 * width + nx6] < zz - surface_z:
								exposed = true; break
					if exposed:
						tile_flags[ii2] = tile_flags[ii2] | FLAG_REVEALED

	# 7) Natural embark clearing around wagon (camp_x, camp_y - 2) on surface_z
	# Keeps biome-coherent natural ground with no artificial structures, stockpiles, or staged glyph clusters.
	var wagon_cy: int = camp_y - 2
	for dy in range(-5, 6):
		for dx in range(-5, 6):
			var dist_sq: int = dx * dx + (dy + 2) * (dy + 2)
			if dist_sq > 20:
				continue
			var tx: int = camp_x + dx
			var ty: int = camp_y + dy
			if not in_bounds(tx, ty, surface_z):
				continue
			var i: int = idx(tx, ty, surface_z)
			if shape[i] == SHAPE_WALL or fluid_type[i] != F_NONE:
				continue
			shape[i] = SHAPE_FLOOR
			flora[i] = FLORA_NONE
			if is_desert_embark:
				material[i] = M_YELLOW_SAND
			elif is_tundra_embark:
				material[i] = M_GRASS if ((tx + ty) % 2 == 0) else M_SOIL
			else:
				material[i] = M_GRASS
			biome_id[i] = primary_b_id
			region_id[i] = 1
			tile_flags[i] = tile_flags[i] | FLAG_REVEALED
			if abs(dx) <= 2 and abs(ty - wagon_cy) <= 2:
				tile_contaminants.erase(i)

	# Underground -1 entrance stair shaft and -2 dug chamber (revealed with 1-tile-thick wall faces;
	# everything outside the 1-tile wall ring and all levels -3 and deeper remain strictly UNREVEALED).
	var z_entry: int = z_soil_max
	# -1 (surface_z - 1): entrance stair shaft with > / < / X stairs in soil stratum
	for dy in range(-2, 1):
		for dx in range(-2, 3):
			var ie: int = idx(camp_x + dx, camp_y + dy, z_entry)
			shape[ie] = SHAPE_STAIRS_DOWN
			material[ie] = M_SOIL
	# Central up/down stair connecting surface <-> -1 <-> -2, plus south vestibule
	shape[idx(camp_x, camp_y, z_entry)] = SHAPE_STAIRS_UPDOWN
	material[idx(camp_x, camp_y, z_entry)] = M_GRANITE
	shape[idx(camp_x, camp_y + 1, z_entry)] = SHAPE_STAIRS_UP
	material[idx(camp_x, camp_y + 1, z_entry)] = M_GRANITE
	for dy in range(2, 4):
		for dx in range(-1, 2):
			var iv: int = idx(camp_x + dx, camp_y + dy, z_entry)
			shape[iv] = SHAPE_FLOOR
			material[iv] = M_SOIL
	# Ensure 1-tile-thick soil wall ring around the -1 entrance opening
	for dy in range(-3, 5):
		for dx in range(-3, 4):
			var wx: int = camp_x + dx
			var wy: int = camp_y + dy
			if in_bounds(wx, wy, z_entry):
				var iw: int = idx(wx, wy, z_entry)
				if shape[iw] == SHAPE_WALL:
					material[iw] = M_SOIL
	reveal_around(camp_x, camp_y + 1, z_entry, 4)

	# -2 (surface_z - 2): dug chamber with rough floor tiles bordered by 1-tile-thick white limestone (%) walls
	var z_chamber: int = z_entry - 1
	if z_chamber >= 0:
		for dy in range(-3, 5):
			for dx in range(-4, 5):
				var ic: int = idx(camp_x + dx, camp_y + dy, z_chamber)
				shape[ic] = SHAPE_FLOOR
				material[ic] = M_SANDSTONE
		# Small south alcove matching classic dug chamber silhouette
		for dy in range(5, 7):
			for dx in range(-2, 2):
				var ia: int = idx(camp_x + dx, camp_y + dy, z_chamber)
				shape[ia] = SHAPE_FLOOR
				material[ia] = M_SANDSTONE
		# Matching up-stairs under the -1 down-stairs shaft
		for dy in range(-1, 1):
			for dx in range(1, 4):
				var isu: int = idx(camp_x + dx, camp_y + dy, z_chamber)
				shape[isu] = SHAPE_STAIRS_UP
				material[isu] = M_LIMESTONE
		shape[idx(camp_x, camp_y, z_chamber)] = SHAPE_STAIRS_UP
		material[idx(camp_x, camp_y, z_chamber)] = M_LIMESTONE
		# 1-tile-thick white limestone wall ring bordering the dug chamber (renders as white % faces)
		for dy in range(-4, 8):
			for dx in range(-5, 6):
				var wx2: int = camp_x + dx
				var wy2: int = camp_y + dy
				if in_bounds(wx2, wy2, z_chamber):
					var iw2: int = idx(wx2, wy2, z_chamber)
					if shape[iw2] == SHAPE_WALL:
						material[iw2] = M_LIMESTONE
		reveal_around(camp_x, camp_y + 1, z_chamber, 7)

	# Deeper levels (z_stone_max and below) remain strictly unrevealed until player digs down
	for z in range(z_stone_max, mini(z_chamber, z_entry)):
		for dy in range(-1, 2):
			for dx in range(-2, 3):
				var iz: int = idx(camp_x + dx, camp_y + dy, z)
				shape[iz] = SHAPE_FLOOR
				material[iz] = M_LIMESTONE if z == z_stone_max else M_CLAY
		shape[idx(camp_x, camp_y, z)] = SHAPE_STAIRS_UP if z == z_stone_max else SHAPE_STAIRS_UPDOWN
		material[idx(camp_x, camp_y, z)] = M_GRANITE

	# 8) Fast full-volume column lighting pass
	for xy in range(wh):
		var exposed_to_sky: bool = true
		for z in range(depth - 1, -1, -1):
			var i: int = z * wh + xy
			var sh: int = shape[i]
			var fl: int = tile_flags[i]
			if exposed_to_sky:
				fl = fl | FLAG_OUTSIDE | FLAG_LIT
			else:
				fl = fl & ~FLAG_OUTSIDE
				if fluid_type[i] == F_MAGMA and fluid_depth[i] > 0:
					fl = fl | FLAG_LIT
				elif flora[i] == FLORA_FUNGI_TREE or flora[i] == FLORA_FUNGI_SHRUB:
					fl = fl | FLAG_LIT
				else:
					fl = fl & ~FLAG_LIT
			tile_flags[i] = fl
			if sh != SHAPE_OPEN_SPACE:
				exposed_to_sky = false

	# Step 7: no flux reported -> no limestone anywhere in column.
	if not local_map.is_empty() and not bool(local_map.get("flux", false)):
		for i in range(total_tiles):
			if material[i] == M_LIMESTONE:
				material[i] = M_GRANITE
	# Step 7: no clay reported -> no clay material.
	if not local_map.is_empty() and not bool(local_map.get("clay", false)):
		for i in range(total_tiles):
			if material[i] == M_CLAY:
				material[i] = M_SOIL

	# M1 Lane2 VRF-5.3: later vein/structure overwrites must not leave
	# FLAG_AQUIFER on non-aquifer materials.
	for i in range(total_tiles):
		if (tile_flags[i] & FLAG_AQUIFER) != 0 and material[i] not in [M_SOIL, M_SANDSTONE]:
			tile_flags[i] = tile_flags[i] & ~FLAG_AQUIFER

	rebuild_plant_state()
	# Clear startup dirty sets so initial state is clean
	dirty_render_tiles.clear()
	dirty_path_tiles.clear()
	render_revision = 1
	path_revision = 1

	return {"starter_buildings": starter_buildings}


## Reveals tiles adjacent to an open/floor tile (used during initial embark chamber setup).
func reveal_around(cx: int, cy: int, cz: int, radius: int = 1) -> void:
	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			var nx: int = cx + dx
			var ny: int = cy + dy
			if not in_bounds(nx, ny, cz):
				continue
			var ni: int = idx(nx, ny, cz)
			if shape[ni] != SHAPE_WALL:
				tile_flags[ni] = tile_flags[ni] | FLAG_REVEALED
				for oy in range(-1, 2):
					for ox in range(-1, 2):
						if in_bounds(nx + ox, ny + oy, cz):
							var adj_i: int = idx(nx + ox, ny + oy, cz)
							tile_flags[adj_i] = tile_flags[adj_i] | FLAG_REVEALED


## Permanently reveals a single tile and marks it dirty for both redraw and repathing.
## Returns true if the tile transitioned from unrevealed to revealed.
func reveal_tile(x: int, y: int, z: int) -> bool:
	if not in_bounds(x, y, z):
		return false
	var i: int = idx(x, y, z)
	if (tile_flags[i] & FLAG_REVEALED) != 0:
		return false
	tile_flags[i] = tile_flags[i] | FLAG_REVEALED
	mark_dirty_both(x, y, z)
	_mark_wall_neighbors_dirty(x, y, z)
	return true


func _has_grate_idx(i: int, buildings_by_id: Dictionary) -> bool:
	if buildings_by_id.is_empty() or not tile_buildings.has(i):
		return false
	var bids: Array = tile_buildings[i]
	for bid in bids:
		var b: Variant = buildings_by_id.get(int(bid))
		if b is Dictionary:
			var k: String = str((b as Dictionary).get("kind", ""))
			if k == "floor_grate" or k == "wall_grate" or k == "grate":
				return true
	return false


func _is_open_for_flood(i: int, buildings_by_id: Dictionary = {}) -> bool:
	var sh: int = shape[i]
	return VisibilityRules.does_reveal_pass_through(sh == SHAPE_WALL, sh == SHAPE_FORTIFICATION, _has_grate_idx(i, buildings_by_id))


## Classic DF 0.47.05 warm/damp stone check for a tile about to be dug or channeled.
## Inspects 4 cardinal horizontal neighbors and the tile directly above (z + 1) for magma (warm)
## or water/brook (damp) WITHOUT revealing those fluid tiles.
func check_warm_damp_stone(x: int, y: int, z: int) -> Dictionary:
	var has_warm: bool = false
	var has_damp: bool = false
	var offsets: Array[Vector3i] = [
		Vector3i(1, 0, 0),
		Vector3i(-1, 0, 0),
		Vector3i(0, 1, 0),
		Vector3i(0, -1, 0),
		Vector3i(0, 0, 1),
	]
	for off in offsets:
		var nx: int = x + off.x
		var ny: int = y + off.y
		var nz: int = z + off.z
		if not in_bounds(nx, ny, nz):
			continue
		var ni: int = idx(nx, ny, nz)
		# M1 Lane2 VRF-5.3 interim: adjacent aquifer = damp stone.
		if (tile_flags[ni] & FLAG_AQUIFER) != 0:
			has_damp = true
		var ft: int = fluid_type[ni]
		var fd: int = fluid_depth[ni]
		if fd <= 0:
			continue
		if ft == F_MAGMA:
			has_warm = true
		elif ft == F_WATER or ft == F_BROOK:
			has_damp = true
	return {
		"warm": has_warm,
		"damp": has_damp,
	}


## Permanently reveals (x, y, z) and its pinned adjacency from VisibilityRules.REVEAL_ADJACENCY_TABLE
## (horizontal cardinal + diagonal when enabled, plus z-1/z+1 when requested for channels/stairs/ramps).
## If any newly revealed tile opens into an unrevealed pass-through space (cavern, magma sea,
## underworld, or hidden pocket), deterministically BFS flood-fills the connected open space
## and its 1-tile wall rim without ever revealing unrelated underground strata.
func reveal_tile_and_neighbors(x: int, y: int, z: int, include_below: bool = false, include_above: bool = false, buildings_by_id: Dictionary = {}) -> Dictionary:
	var queue: Array[int] = []
	var revealed_count: int = 0
	var breached_map: Dictionary = {}
	var allow_diag: bool = VisibilityRules.reveals_diagonals()

	var seed_zs: Array[int] = [z]
	if include_below and z > 0:
		seed_zs.append(z - 1)
	if include_above and z + 1 < depth:
		seed_zs.append(z + 1)

	for sz in seed_zs:
		for oy in range(-1, 2):
			for ox in range(-1, 2):
				if not allow_diag and ox != 0 and oy != 0:
					continue
				var nx: int = x + ox
				var ny: int = y + oy
				if not in_bounds(nx, ny, sz):
					continue
				if reveal_tile(nx, ny, sz):
					revealed_count += 1
					var ni: int = idx(nx, ny, sz)
					if _is_open_for_flood(ni, buildings_by_id):
						queue.append(ni)

	# Deterministic O(N) BFS flood-fill through newly breached connected open spaces
	var head: int = 0
	while head < queue.size():
		var cur_i: int = queue[head]
		head += 1
		var p: Vector3i = idx_to_pos(cur_i)
		var px: int = p.x
		var py: int = p.y
		var pz: int = p.z

		var bid: int = biome_id[cur_i]
		if bid == BIOME_CAVERN or bid == BIOME_MAGMA_SEA or bid == BIOME_UNDERWORLD:
			breached_map[bid] = true

		# Reveal horizontal neighbors per pinned adjacency table; expand through pass-through tiles
		for oy in range(-1, 2):
			for ox in range(-1, 2):
				if ox == 0 and oy == 0:
					continue
				if not allow_diag and ox != 0 and oy != 0:
					continue
				var nx: int = px + ox
				var ny: int = py + oy
				if not in_bounds(nx, ny, pz):
					continue
				if reveal_tile(nx, ny, pz):
					revealed_count += 1
					var ni: int = idx(nx, ny, pz)
					if _is_open_for_flood(ni, buildings_by_id):
						queue.append(ni)

		# Vertical propagation strictly per REVEAL_ADJACENCY_TABLE (solid floors/ceilings/grates block)
		var sh: int = shape[cur_i]
		if (sh == SHAPE_OPEN_SPACE or sh == SHAPE_STAIRS_DOWN or sh == SHAPE_STAIRS_UPDOWN) and not _has_grate_idx(cur_i, buildings_by_id) and pz > 0:
			if reveal_tile(px, py, pz - 1):
				revealed_count += 1
				var bi: int = idx(px, py, pz - 1)
				if _is_open_for_flood(bi, buildings_by_id):
					queue.append(bi)
		if pz + 1 < depth:
			var above_i: int = idx(px, py, pz + 1)
			var connect_up: bool = (
				(shape[above_i] == SHAPE_OPEN_SPACE and not _has_grate_idx(above_i, buildings_by_id))
				or sh == SHAPE_STAIRS_UP
				or sh == SHAPE_STAIRS_UPDOWN
				or sh == SHAPE_RAMP
			)
			if connect_up and reveal_tile(px, py, pz + 1):
				revealed_count += 1
				if _is_open_for_flood(above_i, buildings_by_id):
					queue.append(above_i)

	var breached_biomes: Array[int] = []
	var bkeys: Array = breached_map.keys()
	bkeys.sort()
	for bk in bkeys:
		breached_biomes.append(int(bk))

	return {
		"revealed_count": revealed_count,
		"breached_biomes": breached_biomes,
	}


# --- Deterministic Hashing ---

func compute_hash() -> int:
	var h: int = 2166136261
	for dim_v in [embark_blocks_x, embark_blocks_y, width, height, depth, surface_z]:
		h = ((h ^ (dim_v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF

	for i in range(total_tiles):
		var v1: int = (
			shape[i]
			| (material[i] << 4)
			| (flora[i] << 8)
			| (fluid_type[i] << 18)
			| (fluid_depth[i] << 20)
			| (tile_flags[i] << 24)
		)
		var v2: int = (
			biome_id[i]
			| (region_id[i] << 4)
			| (traffic_cost[i] << 8)
			| (smoothing[i] << 16)
			| (stockpile[i] << 20)
		)
		h = ((h ^ (v1 & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		h = ((h ^ (designation[i] & 0x3FFF)) * 16777619) & 0xFFFFFFFF # widened 14-bit, hashed separately to avoid fluid overlap
		h = ((h ^ (v2 & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		h = ((h ^ (temperature[i] & 0xFFFF)) * 16777619) & 0xFFFFFFFF

	h = _hash_int_array_dict(h, tile_items)
	h = _hash_int_array_dict(h, tile_creatures)
	h = _hash_int_array_dict(h, tile_buildings)

	var eng_keys: Array = tile_engravings.keys()
	eng_keys.sort()
	for k in eng_keys:
		var e: Dictionary = tile_engravings[k]
		h = ((h ^ (int(k) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		h = ((h ^ int(e["quality"])) * 16777619) & 0xFFFFFFFF
		for bi in str(e["text"]).to_utf8_buffer():
			h = ((h ^ int(bi)) * 16777619) & 0xFFFFFFFF

	var cont_keys: Array = tile_contaminants.keys()
	cont_keys.sort()
	for k in cont_keys:
		var arr: Array = tile_contaminants[k]
		h = ((h ^ (int(k) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		for c in arr:
			h = ((h ^ int(c["amount"])) * 16777619) & 0xFFFFFFFF
			h = ((h ^ int(c["color"])) * 16777619) & 0xFFFFFFFF
			for bi in str(c["type"]).to_utf8_buffer():
				h = ((h ^ int(bi)) * 16777619) & 0xFFFFFFFF

	var vap_keys: Array = tile_vapors.keys()
	vap_keys.sort()
	for k in vap_keys:
		var v: Dictionary = tile_vapors[k]
		h = ((h ^ (int(k) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		h = ((h ^ int(v["density"])) * 16777619) & 0xFFFFFFFF
		for bi in str(v["kind"]).to_utf8_buffer():
			h = ((h ^ int(bi)) * 16777619) & 0xFFFFFFFF

	var prio_keys: Array = designation_priority.keys()
	prio_keys.sort()
	for k in prio_keys:
		h = ((h ^ (int(k) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		h = ((h ^ int(designation_priority[k])) * 16777619) & 0xFFFFFFFF

	return h


static func _hash_int_array_dict(h: int, d: Dictionary) -> int:
	var keys: Array = d.keys()
	keys.sort()
	for k in keys:
		h = ((h ^ (int(k) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		var arr: Array = d[k]
		for v in arr:
			h = ((h ^ (int(v) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
	return h


# --- RLE & Serialization ---

static func _rle_encode_bytes(arr: PackedByteArray) -> Array:
	var out: Array = []
	var n: int = arr.size()
	if n == 0:
		return out
	var cur: int = arr[0]
	var run: int = 1
	for i in range(1, n):
		var v: int = arr[i]
		if v == cur:
			run += 1
		else:
			out.append(cur)
			out.append(run)
			cur = v
			run = 1
	out.append(cur)
	out.append(run)
	return out


static func _rle_decode_bytes(rle: Array, target_len: int) -> PackedByteArray:
	var out := PackedByteArray()
	out.resize(target_len)
	var pos: int = 0
	var i: int = 0
	var n: int = rle.size()
	while i + 1 < n and pos < target_len:
		var val: int = int(rle[i]) & 0xFF
		var run: int = int(rle[i + 1])
		var end_pos: int = mini(pos + run, target_len)
		while pos < end_pos:
			out[pos] = val
			pos += 1
		i += 2
	return out


static func _rle_encode_ints(arr: PackedInt32Array) -> Array:
	var out: Array = []
	var n: int = arr.size()
	if n == 0:
		return out
	var cur: int = arr[0]
	var run: int = 1
	for i in range(1, n):
		var v: int = arr[i]
		if v == cur:
			run += 1
		else:
			out.append(cur)
			out.append(run)
			cur = v
			run = 1
	out.append(cur)
	out.append(run)
	return out


static func _rle_decode_ints(rle: Array, target_len: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	out.resize(target_len)
	var pos: int = 0
	var i: int = 0
	var n: int = rle.size()
	while i + 1 < n and pos < target_len:
		var val: int = int(rle[i])
		var run: int = int(rle[i + 1])
		var end_pos: int = mini(pos + run, target_len)
		while pos < end_pos:
			out[pos] = val
			pos += 1
		i += 2
	return out


static func _serialize_sparse_int_arrays(d: Dictionary) -> Dictionary:
	var out: Dictionary = {}
	var keys: Array = d.keys()
	keys.sort()
	for k in keys:
		var arr: Array = d[k]
		if not arr.is_empty():
			out[str(int(k))] = arr.duplicate()
	return out


static func _deserialize_sparse_int_arrays(raw: Variant) -> Dictionary:
	var out: Dictionary = {}
	if raw is Dictionary:
		for k in raw.keys():
			var arr: Array = []
			if raw[k] is Array:
				for v in raw[k]:
					arr.append(int(v))
			if not arr.is_empty():
				arr.sort()
				out[int(k)] = arr
	return out


static func _serialize_vec3_array(arr: Array[Vector3i]) -> Array:
	var out: Array = []
	for p in arr:
		out.append([p.x, p.y, p.z])
	return out


static func _deserialize_vec3_array(raw: Variant) -> Array[Vector3i]:
	var out: Array[Vector3i] = []
	if raw is Array:
		for item in raw:
			if item is Array and item.size() >= 3:
				out.append(Vector3i(int(item[0]), int(item[1]), int(item[2])))
	return out


func _serialize_pile_records() -> Dictionary:
	var out: Dictionary = {}
	var keys: Array = pile_records.keys()
	keys.sort()
	for k in keys:
		out[str(int(k))] = (pile_records[k] as Dictionary).duplicate(true)
	return out


func _restore_pile_records(raw: Variant, p_next: int) -> void:
	pile_records.clear()
	tile_pile.clear()
	next_pile_id = maxi(1, p_next)
	if raw is Dictionary:
		for k in (raw as Dictionary).keys():
			var e: Variant = raw[k]
			if e is Dictionary:
				var rec: Dictionary = (e as Dictionary).duplicate(true)
				var pid: int = int(rec.get("id", int(k)))
				rec["id"] = pid
				for f in PILE_LINK_FIELDS:
					if not (rec.get(f) is Array):
						rec[f] = []
				if not (rec.get("tiles") is Array):
					rec["tiles"] = []
				pile_records[pid] = rec
				for ti in rec["tiles"]:
					tile_pile[int(ti)] = pid
				next_pile_id = maxi(next_pile_id, pid + 1)

func serialize() -> Dictionary:
	var ser_eng: Dictionary = {}
	var eng_keys: Array = tile_engravings.keys()
	eng_keys.sort()
	for k in eng_keys:
		ser_eng[str(int(k))] = tile_engravings[k].duplicate(true)

	var ser_cont: Dictionary = {}
	var cont_keys: Array = tile_contaminants.keys()
	cont_keys.sort()
	for k in cont_keys:
		ser_cont[str(int(k))] = tile_contaminants[k].duplicate(true)

	var ser_vap: Dictionary = {}
	var vap_keys: Array = tile_vapors.keys()
	vap_keys.sort()
	for k in vap_keys:
		ser_vap[str(int(k))] = tile_vapors[k].duplicate(true)

	var ser_plant: Dictionary = {}
	var plant_keys: Array = plant_state.keys()
	plant_keys.sort()
	for k in plant_keys:
		ser_plant[str(int(k))] = plant_state[k].duplicate(true)

	var ser_pile: Dictionary = _serialize_pile_records()

	var ser_prio: Dictionary = {}
	var prio_keys: Array = designation_priority.keys()
	prio_keys.sort()
	for k in prio_keys:
		ser_prio[str(int(k))] = int(designation_priority[k])

	return {
		"params": get_worldgen_params(),
		"w": width,
		"h": height,
		"d": depth,
		"cx": camp_x,
		"cy": camp_y,
		"rin": _serialize_vec3_array(river_inflow_tiles),
		"rout": _serialize_vec3_array(river_outflow_tiles),
		"sh": _rle_encode_bytes(shape),
		"mt": _rle_encode_bytes(material),
		"fl": _rle_encode_bytes(flora),
		"dg": _rle_encode_ints(designation),
		"ft": _rle_encode_bytes(fluid_type),
		"fd": _rle_encode_bytes(fluid_depth),
		"tp": _rle_encode_ints(temperature),
		"bm": _rle_encode_bytes(biome_id),
		"rg": _rle_encode_bytes(region_id),
		"tf": _rle_encode_bytes(tile_flags),
		"tc": _rle_encode_ints(traffic_cost),
		"sm": _rle_encode_bytes(smoothing),
		"sp": _rle_encode_bytes(stockpile),
		"pl": ser_pile,
		"np": next_pile_id,
		"en": ser_eng,
		"cn": ser_cont,
		"vp": ser_vap,
		"dp": ser_prio,
		"ps": ser_plant,
		"oi": _serialize_sparse_int_arrays(tile_items),
		"oc": _serialize_sparse_int_arrays(tile_creatures),
		"ob": _serialize_sparse_int_arrays(tile_buildings),
		"rr": render_revision,
		"pr": path_revision,
	}


static func _diff_bytes(cur: PackedByteArray, orig: PackedByteArray) -> Array[int]:
	var out: Array[int] = []
	var n: int = mini(cur.size(), orig.size())
	for i in range(n):
		if cur[i] != orig[i]:
			out.append(i)
			out.append(cur[i])
	return out


static func _apply_byte_diff(target: PackedByteArray, raw: Variant) -> void:
	if not (raw is Array):
		return
	var arr: Array = raw as Array
	var n: int = target.size()
	var i: int = 0
	while i + 1 < arr.size():
		var idx_i: int = int(arr[i])
		if idx_i >= 0 and idx_i < n:
			target[idx_i] = clampi(int(arr[i + 1]), 0, 255)
		i += 2


static func _diff_ints(cur: PackedInt32Array, orig: PackedInt32Array) -> Array[int]:
	var out: Array[int] = []
	var n: int = mini(cur.size(), orig.size())
	for i in range(n):
		if cur[i] != orig[i]:
			out.append(i)
			out.append(cur[i])
	return out


static func _apply_int_diff(target: PackedInt32Array, raw: Variant) -> void:
	if not (raw is Array):
		return
	var arr: Array = raw as Array
	var n: int = target.size()
	var i: int = 0
	while i + 1 < arr.size():
		var idx_i: int = int(arr[i])
		if idx_i >= 0 and idx_i < n:
			target[idx_i] = int(arr[i + 1])
		i += 2


static func _diff_sparse_dict(cur: Dictionary, orig: Dictionary) -> Dictionary:
	var set_map: Dictionary = {}
	var del_list: Array[String] = []
	var cur_keys: Array = cur.keys()
	cur_keys.sort()
	for k in cur_keys:
		var ks: String = str(int(k))
		if not orig.has(k) or JSON.stringify(cur[k]) != JSON.stringify(orig[k]):
			var v: Variant = cur[k]
			if v is Dictionary:
				set_map[ks] = (v as Dictionary).duplicate(true)
			elif v is Array:
				set_map[ks] = (v as Array).duplicate(true)
			else:
				set_map[ks] = v
	var orig_keys: Array = orig.keys()
	orig_keys.sort()
	for k in orig_keys:
		if not cur.has(k):
			del_list.append(str(int(k)))
	return {"set": set_map, "del": del_list}


## Compact, lossless delta serialization against deterministic worldgen baseline.
## Cuts typical save size from ~716 KB down to a few KB while preserving every tile edit,
## fluid change, reveal flag, engraving, contaminant, vapor, and occupancy map.
## Last worldgen baseline, kept so a save does not regenerate the world.
## One entry only, keyed by seed + worldgen params, to bound memory.
static var _baseline_key: String = ""
static var _baseline: Dictionary = {}


static func _baseline_key_for(p_seed: int, params: Dictionary) -> String:
	var p: Dictionary = params.duplicate(true)
	p["world_seed"] = p_seed
	return "%d|%s" % [p_seed, JSON.stringify(p, "", true)]


## Snapshot of the fields serialize_delta diffs against. Packed arrays are
## copy-on-write; dictionaries are deep-copied so later edits don't leak in.
func _baseline_snapshot() -> Dictionary:
	return {
		"shape": shape.duplicate(), "material": material.duplicate(),
		"flora": flora.duplicate(), "designation": designation.duplicate(),
		"fluid_type": fluid_type.duplicate(), "fluid_depth": fluid_depth.duplicate(),
		"temperature": temperature.duplicate(), "biome_id": biome_id.duplicate(),
		"region_id": region_id.duplicate(), "tile_flags": tile_flags.duplicate(),
		"traffic_cost": traffic_cost.duplicate(), "smoothing": smoothing.duplicate(),
		"stockpile": stockpile.duplicate(),
		"tile_engravings": tile_engravings.duplicate(true),
		"tile_contaminants": tile_contaminants.duplicate(true),
		"tile_vapors": tile_vapors.duplicate(true),
		"designation_priority": designation_priority.duplicate(true),
		"plant_state": plant_state.duplicate(true),
	}


## Call right after generate() with the DfStreamRng(seed, 101) stream, before
## any embark edits, so the next save can diff without regenerating.
func remember_as_baseline(p_seed: int) -> void:
	_baseline_key = _baseline_key_for(p_seed, get_worldgen_params())
	_baseline = _baseline_snapshot()


func serialize_delta(p_seed: int) -> Dictionary:
	var params: Dictionary = get_worldgen_params()
	params["world_seed"] = p_seed
	var key: String = _baseline_key_for(p_seed, params)
	if key != _baseline_key or _baseline.is_empty():
		var gen := SimWorld.new(params)
		gen.world_seed = p_seed
		# The live world is generated with DfStreamRng (Simulation._init), so the
		# baseline must use the same stream; a SeededRng baseline is a different
		# map and turns the delta into a near-full copy of every layer.
		gen.generate(DfStreamRng.new(p_seed, 101))
		_baseline_key = key
		_baseline = gen._baseline_snapshot()
	var base: Dictionary = _baseline

	return {
		"delta": true,
		"base_rng": "df_stream",
		"seed": p_seed,
		"params": params,
		"w": width,
		"h": height,
		"d": depth,
		"cx": camp_x,
		"cy": camp_y,
		"rin": _serialize_vec3_array(river_inflow_tiles),
		"rout": _serialize_vec3_array(river_outflow_tiles),
		"sh_d": _diff_bytes(shape, base["shape"]),
		"mt_d": _diff_bytes(material, base["material"]),
		"fl_d": _diff_bytes(flora, base["flora"]),
		"dg_d": _diff_ints(designation, base["designation"]),
		"ft_d": _diff_bytes(fluid_type, base["fluid_type"]),
		"fd_d": _diff_bytes(fluid_depth, base["fluid_depth"]),
		"tp_d": _diff_ints(temperature, base["temperature"]),
		"bm_d": _diff_bytes(biome_id, base["biome_id"]),
		"rg_d": _diff_bytes(region_id, base["region_id"]),
		"tf_d": _diff_bytes(tile_flags, base["tile_flags"]),
		"tc_d": _diff_ints(traffic_cost, base["traffic_cost"]),
		"sm_d": _diff_bytes(smoothing, base["smoothing"]),
		"sp_d": _diff_bytes(stockpile, base["stockpile"]),
		"pl": _serialize_pile_records(),
		"np": next_pile_id,
		"en_d": _diff_sparse_dict(tile_engravings, base["tile_engravings"]),
		"cn_d": _diff_sparse_dict(tile_contaminants, base["tile_contaminants"]),
		"vp_d": _diff_sparse_dict(tile_vapors, base["tile_vapors"]),
		"dp_d": _diff_sparse_dict(designation_priority, base["designation_priority"]),
		"ps_d": _diff_sparse_dict(plant_state, base["plant_state"]),
		"oi": _serialize_sparse_int_arrays(tile_items),
		"oc": _serialize_sparse_int_arrays(tile_creatures),
		"ob": _serialize_sparse_int_arrays(tile_buildings),
		"rr": render_revision,
		"pr": path_revision,
	}


static func deserialize(data: Dictionary) -> SimWorld:
	var params: Dictionary = {}
	if data.get("params") is Dictionary:
		params = (data["params"] as Dictionary).duplicate(true)
	var old_sky_levels: int = int(params.get("sky_levels", DEFAULT_SKY_LEVELS))
	if old_sky_levels < DEFAULT_SKY_LEVELS:
		params["sky_levels"] = DEFAULT_SKY_LEVELS
	var w := SimWorld.new(params)

	if bool(data.get("delta", false)):
		var dseed: int = int(data.get("seed", params.get("world_seed", 1337)))
		w.world_seed = dseed
		# Saves written before base_rng existed were diffed against a
		# SeededRng baseline; keep loading those against the same one.
		if str(data.get("base_rng", "")) == "df_stream":
			w.generate(DfStreamRng.new(dseed, 101))
			w.remember_as_baseline(dseed)
		else:
			w.generate(SeededRng.new(dseed, 101))
		w.camp_x = int(data.get("cx", w.camp_x))
		w.camp_y = int(data.get("cy", w.camp_y))
		if data.has("rin"):
			w.river_inflow_tiles = _deserialize_vec3_array(data.get("rin"))
		if data.has("rout"):
			w.river_outflow_tiles = _deserialize_vec3_array(data.get("rout"))
		_apply_byte_diff(w.shape, data.get("sh_d"))
		_apply_byte_diff(w.material, data.get("mt_d"))
		_apply_byte_diff(w.flora, data.get("fl_d"))
		_apply_int_diff(w.designation, data.get("dg_d"))
		_apply_byte_diff(w.fluid_type, data.get("ft_d"))
		_apply_byte_diff(w.fluid_depth, data.get("fd_d"))
		_apply_int_diff(w.temperature, data.get("tp_d"))
		_apply_byte_diff(w.biome_id, data.get("bm_d"))
		_apply_byte_diff(w.region_id, data.get("rg_d"))
		_apply_byte_diff(w.tile_flags, data.get("tf_d"))
		_apply_int_diff(w.traffic_cost, data.get("tc_d"))
		_apply_byte_diff(w.smoothing, data.get("sm_d"))
		_apply_byte_diff(w.stockpile, data.get("sp_d"))

		if data.get("en_d") is Dictionary:
			var en_d: Dictionary = data["en_d"]
			if en_d.get("del") is Array:
				for dk in en_d["del"]:
					w.tile_engravings.erase(int(dk))
			if en_d.get("set") is Dictionary:
				for k in en_d["set"].keys():
					var e: Variant = en_d["set"][k]
					if e is Dictionary:
						w.tile_engravings[int(k)] = {
							"quality": int(e.get("quality", 1)),
							"text": str(e.get("text", "")),
						}

		if data.get("cn_d") is Dictionary:
			var cn_d: Dictionary = data["cn_d"]
			if cn_d.get("del") is Array:
				for dk in cn_d["del"]:
					w.tile_contaminants.erase(int(dk))
			if cn_d.get("set") is Dictionary:
				for k in cn_d["set"].keys():
					var arr: Variant = cn_d["set"][k]
					if arr is Array:
						var cleaned: Array = []
						for entry in arr:
							if entry is Dictionary:
								cleaned.append({
									"type": str(entry.get("type", "mud")),
									"amount": int(entry.get("amount", 1)),
									"color": int(entry.get("color", CP437.BROWN)),
								})
						if cleaned.is_empty():
							w.tile_contaminants.erase(int(k))
						else:
							w.tile_contaminants[int(k)] = cleaned

		if data.get("vp_d") is Dictionary:
			var vp_d: Dictionary = data["vp_d"]
			if vp_d.get("del") is Array:
				for dk in vp_d["del"]:
					w.tile_vapors.erase(int(dk))
			if vp_d.get("set") is Dictionary:
				for k in vp_d["set"].keys():
					var v: Variant = vp_d["set"][k]
					if v is Dictionary:
						w.tile_vapors[int(k)] = {
							"kind": str(v.get("kind", "mist")),
							"density": clampi(int(v.get("density", 1)), 1, 3),
						}

		if data.get("dp_d") is Dictionary:
			var dp_d: Dictionary = data["dp_d"]
			if dp_d.get("del") is Array:
				for dk in dp_d["del"]:
					w.designation_priority.erase(int(dk))
			if dp_d.get("set") is Dictionary:
				for k in dp_d["set"].keys():
					w.designation_priority[int(k)] = clampi(int(dp_d["set"][k]), 1, 7)

		if data.get("ps_d") is Dictionary:
			var ps_d: Dictionary = data["ps_d"]
			if ps_d.get("del") is Array:
				for dk in ps_d["del"]:
					w.plant_state.erase(int(dk))
			if ps_d.get("set") is Dictionary:
				for k in ps_d["set"].keys():
					var e: Variant = ps_d["set"][k]
					if e is Dictionary:
						w.plant_state[int(k)] = (e as Dictionary).duplicate(true)
		# Flora diff may have removed/added plants without state rows.
		for i in range(w.total_tiles):
			if w.flora[i] == FLORA_NONE:
				w.plant_state.erase(i)
			elif not w.plant_state.has(i):
				w._sync_plant_state(i)

		w._restore_pile_records(data.get("pl"), int(data.get("np", 1)))
		w.tile_items = _deserialize_sparse_int_arrays(data.get("oi"))
		w.tile_creatures = _deserialize_sparse_int_arrays(data.get("oc"))
		w.tile_buildings = _deserialize_sparse_int_arrays(data.get("ob"))
		w.render_revision = int(data.get("rr", 1))
		w.path_revision = int(data.get("pr", 1))
		w.recount_designations_and_stockpiles()
		return w

	w.camp_x = int(data.get("cx", w.width / 2))
	w.camp_y = int(data.get("cy", w.height / 2))
	w.river_inflow_tiles = _deserialize_vec3_array(data.get("rin"))
	w.river_outflow_tiles = _deserialize_vec3_array(data.get("rout"))

	var n: int = w.total_tiles
	if data.get("sh") is Array:
		w.shape = _rle_decode_bytes(data["sh"], n)
	if data.get("mt") is Array:
		w.material = _rle_decode_bytes(data["mt"], n)
	if data.get("fl") is Array:
		w.flora = _rle_decode_bytes(data["fl"], n)
	if data.get("dg") is Array:
		w.designation = _rle_decode_ints(data["dg"], n)
	if data.get("ft") is Array:
		w.fluid_type = _rle_decode_bytes(data["ft"], n)
	if data.get("fd") is Array:
		w.fluid_depth = _rle_decode_bytes(data["fd"], n)
	if data.get("tp") is Array:
		w.temperature = _rle_decode_ints(data["tp"], n)
	if data.get("bm") is Array:
		w.biome_id = _rle_decode_bytes(data["bm"], n)
	if data.get("rg") is Array:
		w.region_id = _rle_decode_bytes(data["rg"], n)
	if data.get("tf") is Array:
		w.tile_flags = _rle_decode_bytes(data["tf"], n)
	if data.get("tc") is Array:
		w.traffic_cost = _rle_decode_ints(data["tc"], n)
	if data.get("sm") is Array:
		w.smoothing = _rle_decode_bytes(data["sm"], n)
	if data.get("sp") is Array:
		w.stockpile = _rle_decode_bytes(data["sp"], n)

	if old_sky_levels < w.sky_levels:
		var wh_up: int = w.width * w.height
		var start_z_up: int = clampi(w.surface_z + maxi(0, old_sky_levels) + 1, w.z_sky_min, w.depth)
		for sz_up in range(start_z_up, w.depth):
			var z_off_up: int = sz_up * wh_up
			var sky_temp_up: int = 13 - (sz_up - w.surface_z)
			for k_up in range(wh_up):
				var isky_up: int = z_off_up + k_up
				w.shape[isky_up] = SHAPE_OPEN_SPACE
				w.material[isky_up] = M_AIR
				w.biome_id[isky_up] = BIOME_SKY
				w.region_id[isky_up] = 1
				w.tile_flags[isky_up] = FLAG_REVEALED
				w.temperature[isky_up] = sky_temp_up

	if data.get("en") is Dictionary:
		for k in data["en"].keys():
			var e: Variant = data["en"][k]
			if e is Dictionary:
				w.tile_engravings[int(k)] = {
					"quality": int(e.get("quality", 1)),
					"text": str(e.get("text", "")),
				}

	if data.get("cn") is Dictionary:
		for k in data["cn"].keys():
			var arr: Variant = data["cn"][k]
			if arr is Array:
				var cleaned: Array = []
				for entry in arr:
					if entry is Dictionary:
						cleaned.append({
							"type": str(entry.get("type", "mud")),
							"amount": int(entry.get("amount", 1)),
							"color": int(entry.get("color", CP437.BROWN)),
						})
				if not cleaned.is_empty():
					w.tile_contaminants[int(k)] = cleaned

	if data.get("vp") is Dictionary:
		for k in data["vp"].keys():
			var v: Variant = data["vp"][k]
			if v is Dictionary:
				w.tile_vapors[int(k)] = {
					"kind": str(v.get("kind", "mist")),
					"density": clampi(int(v.get("density", 1)), 1, 3),
				}

	if data.get("dp") is Dictionary:
		for k in data["dp"].keys():
			w.designation_priority[int(k)] = clampi(int(data["dp"][k]), 1, 7)

	if data.get("ps") is Dictionary:
		for k in data["ps"].keys():
			var e: Variant = data["ps"][k]
			if e is Dictionary:
				w.plant_state[int(k)] = (e as Dictionary).duplicate(true)
	for i in range(w.total_tiles):
		if w.flora[i] == FLORA_NONE:
			w.plant_state.erase(i)
		elif not w.plant_state.has(i):
			w._sync_plant_state(i)

	w._restore_pile_records(data.get("pl"), int(data.get("np", 1)))
	w.tile_items = _deserialize_sparse_int_arrays(data.get("oi"))
	w.tile_creatures = _deserialize_sparse_int_arrays(data.get("oc"))
	w.tile_buildings = _deserialize_sparse_int_arrays(data.get("ob"))
	w.render_revision = int(data.get("rr", 1))
	w.path_revision = int(data.get("pr", 1))
	w.recount_designations_and_stockpiles()
	return w
