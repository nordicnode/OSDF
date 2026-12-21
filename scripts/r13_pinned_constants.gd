extends RefCounted
## Discharge batch 20: R13 pinned corrections (2026-12-20 research).
## PARTIAL: healthcare defaults/draws/infection/skill magnitudes,
## war/hunting multipliers UNKNOWN/NARROWED, never invented.
# Siege engines/traps: two engines only in 0.47.05.
static func siege_engine_allowed(kind: String) -> bool:
	return kind.to_lower() in ["ballista", "catapult"]
const SIEGE_ENGINE_SIZE := 3 # 3x3, cardinal only
const SIEGE_ENGINE_KEYS := {"ballista": "b-i-b", "catapult": "b-i-c"}
const SIEGE_MODES := ["Not In Use", "Prepare", "Fire at Will"] # f cycles
static func siege_reorient_instant() -> bool: return true # o key
const SIEGE_STRAIGHT_AIM_TILES := 60
const SIEGE_MAX_DRIFT_TILES := 10
static func siege_straight_percent(skill_level: int) -> int:
	# 3x(0-14) rolls vs skill cancel drift: Dabbling 0, Legendary 100.
	if skill_level <= 0: return 0
	if skill_level >= 15: return 100
	return -1 # intermediate exact curve NARROWED, not invented
const BALLISTA_RANGE_TILES_APPROX := 200 # pierces friend/foe, prone excepted
const CATAPULT_MIN_TILES_APPROX := 30
const CATAPULT_MAX_TILES := 100 # 80-100 reported
static func catapult_stone_harms_citizen() -> bool: return false # 0.47.05
static func bolt_thrower_exists() -> bool: return false # v50 trap
const TRAP_KEYS := {"stone_fall": "b-T-s", "weapon": "b-T-w", "lever": "b-T-l", "pressure_plate": "b-T-p", "cage": "b-T-c", "spikes": "b-T-S"}
const WEAPON_TRAP_JAM_PERCENT_OF_DIRECT_KILLS := 50
static func cage_trap_can_miss() -> bool: return false
static func trapavoid_defeated_by(state: String) -> bool:
	return state.to_lower() in ["webbed", "unconscious"]
const SPIKE_RETRACT_TICKS := 40 # inverted: on=retract, no mechanism, never jam
static func spike_needs_mechanism() -> bool: return false
static func destroyer_destroys(kind: String, submerged_depth: int = 0) -> bool:
	if submerged_depth >= 4: return false
	return kind.to_lower() in ["siege_engine", "ballista", "catapult", "workshop", "furniture"]
	# spares traps/levers/plates/spikes/cages/bridges
# Healthcare: hospital zone toggle, not v50 location.
static func hospital_is_location() -> bool: return false
const HOSPITAL_KEYS := "i-h zone, H options"
static func chief_medical_needs_office() -> bool: return false
const HEALTH_SKILLED_LABOURS := 5
const HEALTH_SUPPORT_LABOURS := 2
static func treatment_requires_diagnosis() -> bool: return true # resting patient
static func healing_rate(tissue: String) -> int:
	match tissue.to_lower():
		"soft": return 100
		"bone", "shell": return 1000
		"nerve", "brain": return 0 # no healing
		_: return -1
const HOSPITAL_UNIT_THREAD := 15000
const HOSPITAL_UNIT_CLOTH := 10000
const HOSPITAL_UNIT_SOAP := 150
const HOSPITAL_UNIT_PLASTER := 150
static func medical_announcement_type_shipped() -> bool: return false
static func hospital_defaults_known() -> bool: return false
static func infection_probability_known() -> bool: return false
static func splint_vs_cast_known() -> bool: return false
# Textiles/leather/crafts.
static func shearable(species: String) -> bool:
	return species.to_lower() in ["sheep", "llama", "alpaca", "troll"] # mammoth/rhino v50 trap
const THREAD_PLANTS := 8
const PLANT_THREAD_PER_VALUE2 := 12
const WOOL_SILK_VALUE := 6
const GCS_SILK_VALUE := 24
const CLOTH_BASE_VALUE := 7
const THREAD_BASE_VALUE := 6
const LEATHER_BASE_VALUE := 5
const CRAFT_BASE_VALUE := 10
const TOTEM_BASE_VALUE := 10
static func quality_multiplier(q: int) -> int:
	return [1, 2, 3, 4, 5, 12][clampi(q, 0, 5)]
const ARTIFACT_MULTIPLIER := 120
const MASTERWORK_CAP_DENOMINATOR := 3 # capped 1/3
const CLOTHING_UNITS_PER_JOB := 1 # regardless MATERIAL_SIZE, pairs independent
static func tanning_automatic() -> bool: return true
static func tanning_accepts(rotten: bool) -> bool: return not rotten
const LEATHER_PER_HIDE := 1 # any size; size-scaled is later-version trap
const DYE_PLANTS := 4
static func dyeable(kind: String) -> bool:
	return kind.to_lower() in ["thread", "cloth"] # leather v52.03, finished clothing no
static func redye_dyed_thread_cloth() -> bool: return false
const BONE_CRAFT_TEMPLATE_VALUE := 1 # bone/horn/hoof/shell/tooth/pearl
static func pearl_vanilla_source() -> bool: return false
# Cooking/brewing/glass/ceramics.
static func meal_stacks(kind: String) -> int:
	match kind.to_lower():
		"easy": return 2
		"fine": return 3
		"lavish": return 4
		_: return 0
static func meal_level(kind: String) -> int: return meal_stacks(kind)
const BREW_DRINK_PER_PLANT := 5 # + seed returned
const MILKABLE_TICKS := 20000
const MILKABLE_SITES := 17
const CHEESE_ITEM_BASE := 10 # not MATERIAL_VALUE:1
const CHEESE_STACK_MAX := 5
const SOAP_LYE := 150
const SOAP_FAT := 150 # tallow/oil -> dim-150 bar
static func ash_glaze_hardcoded() -> bool: return true # only cassiterite tin glaze raw
static func glass_value(kind: String) -> int:
	match kind.to_lower():
		"green": return 2
		"clear": return 5
		"crystal": return 10
		_: return 0
static func crystal_glass_needs_rough_rock_crystal() -> bool: return true
const REACTIONS_OTHER := 46
# Hunting/fishing/beekeeping/training.
static func exotic_pet_needs_dungeon_master() -> bool: return false # removed 0.34.06
const DUNGEON_MASTER_POP := 50 # MANAGE_ANIMALS, does not gate
const HIVE_PRODUCT_TICKS := 201600 # x2 = 6 months
const HIVE_SPLIT_READY_MONTHS := 3
static func hive_gather_destroys_colony() -> bool: return true
static func hive_gather_needs_jug() -> bool: return true
const HIVE_SOFT_LIMIT := 40
const HIVE_HARD_LIMIT := 60 # v50 60-only trap
const STING_PAIN_SEV := 50
const STING_SWELLING_SEV := 75
const STING_START := 50
const STING_PEAK := 500
const STING_END := 1500
static func hunter_tool_allowed(kind: String) -> bool:
	return kind.to_lower() in ["crossbow", "quiver", "bolts"]
static func fishing_needs_tool() -> bool: return false
static func shell_from_fishing() -> bool: return false # only via cleaning
static func pearls_implemented() -> bool: return false
const TRAINING_LADDER := ["Wild", "Trained", "Domesticated"]
const KNOWLEDGE_LEVELS := [30, 100, 250, 500] # 10/3 levels
static func child_once_tame_permanent() -> bool: return true
static func war_hunting_multiplier_known() -> bool: return false
const EGG_HATCH_MONTHS := 3
const ANIMALS_KEYS := "z-Animals b/x/t/w/h"
