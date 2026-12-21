extends RefCounted
## Discharge batch 16: R9 pinned corrections (2026-12-20 research).
## PARTIAL: announcement feed/BOX queue/report lifecycle, init parser
## fallbacks, relation score/army speed/offsite battle formula,
## megabeast trigger conjunction + frequency, procedural generation
## weights UNKNOWN — never invented here.
# Interface / announcements: shipped censuses.
const BIND_ACTIONS := 1579
const BIND_KEY_LINES := 1696
const REPEAT_SPLIT := [1272, 271, 36] # REPEAT_NOT / SLOW / FAST
const ANNOUNCEMENT_TYPES := 339
const ANNOUNCEMENT_FLAG_CENSUS := {"A_D": 338, "D_D": 232, "P": 58, "R": 58, "UCR": 53, "UCR_A": 36, "BOX": 26}
const ANNOUNCEMENT_FLAGS: Array[String] = ["A_D", "D_D", "P", "R", "UCR", "UCR_A", "BOX", "NONE"]
static func announcement_flag_valid(flag: String) -> bool:
	return flag.to_upper() in ANNOUNCEMENT_FLAGS # no ZOOM, no ALERT in 0.47.05
static func keyboard_zoom_exists() -> bool: return false # wheel BUTTON 4/5, F10 reset
const ZOOM_SPEED := 10
const TEXT_FILTER_SCREENS: Array[String] = ["manager", "trade", "legends", "image", "workshop-details"]
# Init / rendering defaults.
const INIT_TOKENS := 41
const D_INIT_TOKENS := 198
const COLOR_VALUES := 48
const GRID := [80, 25]
const CELL := [8, 12] # rectangular, never square
const GRAPHICS_DEFAULT := false
const PRINT_MODE_DEFAULT := "2D"
const FPS_CAP := 100
const G_FPS_CAP := 50
const TRUETYPE := 24
const VOLUME := 255 # single volume, no split volumes
const AUTOSAVE_DEFAULT := "NONE"
const AUTOSAVE_VALUES: Array[String] = ["NONE", "SEASONAL", "YEARLY"] # no SEMIANNUAL
const AUTOBACKUP_DEFAULT := true # shipped YES; wiki NO is stale
const PAUSE_ON_LOAD := true
const CAPS := {"population": 200, "strict_population": 220, "baby_child": [100, 1000], "visitor": 100, "invasion_soldiers": 120, "invasion_monsters": 40, "seed_per_type": 200, "seed_total": 3000}
const EMBARK_POINTS := 1504 # world_gen, not d_init
static func autosave_valid(v: String) -> bool: return v.to_upper() in AUTOSAVE_VALUES
# Diplomacy / civilisations.
const CIVS: Array[String] = ["dwarf", "human", "elf", "goblin", "kobold"]
static func civ_traits(civ: String) -> Dictionary:
	match civ.to_lower():
		"goblin": return {"sieger": false, "ambusher": false, "babysnatcher": true, "all_seasons": true, "peace_stops_harassment": false}
		"elf": return {"ambusher": true, "season": "spring", "tree_quota": 100}
		"human": return {"variable_value": [-30, 30], "variable_positions": true, "fixed_values": false}
		"kobold": return {"cave_only": true}
		_: return {}
const MISSION_TYPES: Array[String] = ["raid", "pillage", "raze", "tribute", "conquer", "demand surrender", "explore", "artifact recovery", "citizen recovery"]
static func messenger_diplomacy_exists() -> bool: return false # declare-war/peace/alliance is v50
static func diplomat_needs_baron() -> bool: return true
static func visitor_cap_reached(visitors: int) -> bool: return visitors >= CAPS["visitor"]
# Megabeasts / titans / demons.
const MEGABEASTS: Array[String] = ["dragon", "bronze colossus", "hydra", "roc"]
const SEMI_MEGABEASTS: Array[String] = ["giant", "cyclops", "ettin", "minotaur"]
const TRIGGERS := {"megabeast": [80, 10000, 100000], "semi": [50, 5000, 50000], "titan": [80, 0, 100000], "forgotten_beast": [0, 0, 50000]}
static func trigger_magnitudes(kind: String) -> Array: return TRIGGERS.get(kind, [])
static func trigger_conjunction_known() -> bool: return false # any-vs-all UNKNOWN, never asserted
static func shipped_power_token() -> bool: return false # [POWER] generated beings only
static func curious_structure_exists() -> bool: return false # removed 0.40.01
const DRAGON_FULL_SIZE := 25000000
const DRAGON_FULL_SIZE_AGE := 1000
static func only_domesticable_megabeast() -> String: return "roc"
const COLOSSUS_DROP := "quality-5 bronze statue"
const BEAST_VALUE_MULTIPLIER := 1
# Personality / values / dreams.
const FACET_COUNT := 50
const FACET_RANGE := [0, 100]
const FACET_NEUTRAL := [40, 60] # silent band
const VALUE_COUNT := 33
const VALUE_RANGE := [-50, 50]
const SPECIES_FACET_BIASES := {"dwarf": 5, "elf": 8, "goblin": 11, "kobold": 4, "human": 0}
const BIASED_FACETS_VANILLA := 29 # of 50 ever biased
const CIV_VALUE_CENTRES := {"dwarf": ["CRAFTSMANSHIP", 50], "elf": ["NATURE", 50], "goblin": ["POWER", 50]}
const DREAM_TYPES := 15
const MAX_DREAMS_PER_CREATURE := 1
static func facet_described(v: int) -> bool: return v < FACET_NEUTRAL[0] or v > FACET_NEUTRAL[1]
static func human_facet_bias_exists() -> bool: return false # any human table is invented
