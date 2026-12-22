extends RefCounted
## Discharge batch 18: R11 pinned corrections (2026-12-20 research).
## PARTIAL: rejection threshold, embark XP/rank, standing-order embark
## defaults, building tail order, retire-blocking predicate UNKNOWN.
# Worldgen parameters: shipped data/init/world_gen.txt, F1/F6 whole-file.
const WORLDGEN_PRESETS := 10
const WORLDGEN_TOKENS_PER_PRESET := 87
const POCKET_EROSION := 10 # 250 elsewhere
const LARGE_ISLAND_SUBREGION_MAX := 3500
static func only_large_region_culls(preset: String) -> bool: return preset == "LARGE REGION"
const MINERAL_LABELS := {50000: "Everywhere", 10000: "Frequent", 2500: "Sparse", 500: "Scarce", 100: "Very Scarce"}
const MINERAL_DEFAULT := 2500 # Sparse in 0.47.05, not v50 default
static func low_scarcity_rejects() -> bool: return false
static func rejection_threshold_known() -> bool: return false # 86 vs few-hundred conflict
static func basic_civ_table_verified() -> bool: return false # unsafe post-0.47.02
static func show_embark_tunnel_implemented() -> bool: return false # inert token, preserve only
const HISTORY_FLOOR_YEARS := 2
# Embark preparation: exact default ledger reconstructs 1104/1304.
const EMBARK_POOL := 1504
const EMBARK_LEDGER_IRON := 1104
const EMBARK_LEDGER_STEEL := 1304
const EMBARK_PRICES := {"thread": 12, "cloth": 14, "bag": 20, "rope": 20, "quiver": 10, "pick": 44, "axe": 68, "anvil_iron": 100, "anvil_steel": 300, "drink": 2, "seed": 1, "meat": 2, "fish": 2, "plump_helmet": 4, "wheelbarrow": 50, "stepladder": 50, "bucket": 10, "splint": 10, "crutch": 10, "dog": 16, "war_dog": 31}
static func embark_points_left(steel_anvil: bool) -> int:
	return EMBARK_POOL - (EMBARK_LEDGER_STEEL if steel_anvil else EMBARK_LEDGER_IRON) # 400/200
static func skill_rank_cost(rank: int) -> int: return 4 + rank if rank >= 1 and rank <= 5 else -1 # 5/6/7/8/9
const SKILL_RANK_CAP_PER_DWARF := 10
const SKILL_PROFICIENT_CUMULATIVE := 35
static func attributes_bought() -> bool: return false # generated, never point-buy
static func prepare_starts_with_dogs_cats() -> bool: return false # Play Now only; 2 free pullers
const FREE_PULLERS := 2
static func embark_xp_per_rank_known() -> bool: return false
# Buildings/constructions: flat b menu, skill-free construction labours.
const BUILD_BINDS := 98 # 45 top-level + 53 submenu incl Alt binds
static func construction_labour(kind: String) -> String:
	match kind.to_lower():
		"road": return "Road building"
		"removal": return "Construction removal"
		_: return "Wall/Floor construction" # since 0.40.20, not masonry/carpentry
static func bridge_materials(tiles: int) -> int: return tiles / 4 + 1
const BRIDGE_MAX := 10
const LINKAGE_TICKS := 100
static func construction_engravable() -> bool: return false # terrain when complete, d-n only
static func support_diagonal() -> bool: return false # orthogonal only
const ARCHITECT_TYPES := 10
const ARCHITECT_XP := 30
static func deconstruction_lossless() -> bool: return true
# Designations/orders/manager.
static func designation_priority_default() -> int: return 4 # 1-7 dominates distance
const ITEM_FLAG_KEYS := "d-b-c/f/m/M/d/D/h/H"
static func restricted_is_ban() -> bool: return false # traffic cost 25, not prohibition
static func standing_order_defaults_known() -> bool: return false # fresh-fort capture owed
static func manager_validation_travel(dwarves: int) -> bool: return dwarves >= 20
static func work_order_quantity_perpetual(qty: int) -> bool: return qty == 0
static func manager_job_cap_exists() -> bool: return false # removed 0.43.01
# Retire/reclaim/saves: 0.40.01 world activation.
const ESC_ROWS: Array[String] = ["Return to Game", "Save Game", "Key Bindings", "Export Local Image", "Music and Sound", "Retire the Fortress (for the time being)", "Abandon the Fortress to Ruin"]
const ESC_SIEGE_ABANDON := "Succumb to the Invasion" # retire unavailable in siege
static func esc_rows(siege: bool) -> Array[String]:
	if not siege: return ESC_ROWS.duplicate()
	var rows := ESC_ROWS.duplicate()
	rows.remove_at(5)
	rows[5] = ESC_SIEGE_ABANDON
	return rows
static func unretire_skips_prepare() -> bool: return true # reclaim does not
const WORLD_ADVANCE_TICKS := 16800 # two weeks before every new game
static func legends_blocked_while_active() -> bool: return true
const SAVE_COMPAT_FLOOR := "0.40.03"
static func compressed_saves_default() -> bool: return true
