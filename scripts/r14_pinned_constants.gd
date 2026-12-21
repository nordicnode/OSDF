extends RefCounted
## Discharge batch 21: R14 pinned corrections (2026-12-20 research).
## PARTIAL: burrow text/caps, partial-match/equipment scoring,
## aquifer placement/refill, tower-siege radius/cadence UNKNOWN/NARROWED.
# Burrows/alerts: civilian alert genuine 0.47.05, removed v50 (reverse trap).
static func civilian_alert_exists() -> bool: return true
static func civilian_alert_overrides_individual() -> bool: return true
static func civilian_alert_includes_animals() -> bool: return true
static func civilian_alert_overrides_food_drink() -> bool: return false
static func individual_assignment_is_job_gate_only() -> bool: return true
static func starvation_override_threshold_known() -> bool: return false
const BURROW_BINDS := "interface.txt:1311-1332 c overloaded by sub-screen"
const ALERT_BINDS := "interface.txt:1129-1142"
static func burrow_alert_announcement_type_shipped() -> bool: return false # generic CANCEL_JOB only
static func burrow_suspend_exists() -> bool: return false # v50 trap
static func burrow_bulk_assign_all_exists() -> bool: return false # v50 trap
static func burrow_layer_painting_exists() -> bool: return false # v50 trap
static func routines_replace_alert_levels() -> bool: return false # v50 trap
const BURROW_DEFECTS_REPLICATE_OR_WAIVE := [600, 597, 5062, 6484, 1735]
static func burrow_caps_known() -> bool: return false
static func defend_burrow_detection_known() -> bool: return false
# Squads/schedules/uniforms.
const COMMANDER_SITE := 1
const COMMANDER_PRECEDENCE := 120
const CAPTAIN_PRECEDENCE := 200 # AS_NEEDED, MILITARY_SCREEN_ONLY
static func captain_of_guard_is_law_squad() -> bool: return true
static func civ_general_player_filled() -> bool: return false
static func squad_symbol_editor_shipped() -> bool: return false # v50 trap
const UNIFORM_CATEGORIES := 7 # + material/colour only
static func uniform_slot(kind: String) -> bool:
	return kind.to_lower() not in ["backpack", "flask", "quiver"] # auto-equipped, never slots
static func over_clothing_default_on() -> bool: return true
static func partial_match_default_on() -> bool: return true
static func partial_match_ranking_known() -> bool: return false
static func equipment_scoring_weights_known() -> bool: return false
static func ammo_assignment_lifo_squad_total() -> bool: return true # regardless distance
const QUIVER_BOLTS_MIN := 25
const QUIVER_BOLTS_MAX := 49
const HUNTER_BOLT_RESERVATION := 100
const STUCK_AMMO_BUG := 4530
static func supplies_stop_off_duty_eating() -> bool: return false
const SCHEDULE_MINIMUM_DEFAULT := 10
const PASSIVE_ORDERS := ["Train", "Defend Burrow", "Patrol Route", "Station"]
const MISSION_KEYS := "c/r/a/p/m" # Y is v50 trap
const RAID_SUBTYPES := 7 # + recover artifact/citizen
const EQUIPMENT_CORRUPTION_BUG := 11014
static func mercenary_can_be_captain() -> bool: return false
static func mercenary_gets_citizenship() -> bool: return false
static func mercenary_arrives_armoured() -> bool: return false
# Smelting/alloys/metal yields.
const ORE_MATERIALS := 16
const ORE_ROLLS_PER_BOULDER := 4 # independent percentage rolls, engine-generated
static func ore_silver_rolls(ore: String) -> String:
	match ore.to_lower():
		"galena": return "binomial(4,0.5)"
		"tetrahedrite": return "binomial(4,0.2)"
		_: return ""
const SMELTER_MENU_REACTIONS := 20 # entity-permitted
const ALLOYS_BARS_ONLY := 6
const BRONZE_ORE_ROUTE_FUEL_SAVED_PER_8_BARS := 2
const STEEL_FUEL_PER_BAR := 2 # conventional all-in
const STEEL_FUEL_PER_BAR_MAGMA := 1
static func flux_allowed(kind: String) -> bool:
	return kind.to_lower() in ["limestone", "dolomite", "chalk", "marble", "calcite"] # consumed whole
const CHARCOAL_COKE_VALUE := 2 # one hardcoded material
const CHARCOAL_COKE_DENSITY := 1346
const CHARCOAL_COKE_IGNITION := 11440
static func coal_block_is_fuel() -> bool: return false
static func melt_forbidden_blocks() -> bool: return true # without clearing flag
static func melt_artifact_immune() -> bool: return true
static func melt_quality_returns_extra() -> bool: return false
const MELT_DUPLICATION_ROUTES := ["coin stack +10%", "split coins 50x", "trap parts +50%", "pairs ~180%"]
const BAR_BIN_CAPACITY := 10 # 5=v0.34, 12=v50 trap
static func forge_weapon_armour_metal(kind: String) -> bool:
	return kind.to_lower() in ["copper", "bronze", "bismuth bronze", "iron", "steel", "adamantine", "divine"]
static func pig_iron_forgeable() -> bool: return false
static func bronze_equals_bismuth_bronze_combat() -> bool: return true
const ADAMANTINE_STRANDS_PER_BOULDER := 1 # -> 1 wafer/cloth
# Aquifers/hydrology: light/heavy genuine 0.47.01, NOT v50 (reverse trap).
static func light_heavy_aquifer_genuine_047() -> bool: return true
static func is_heavy_aquifer(drainage: int) -> bool:
	return drainage % 20 == 7 # shipped light-aquifers-only.lua:45-55, per region tile
const AQUIFER_MATERIALS := 19 # 16 soils + sandstone/conglomerate/puddingstone
static func aquifer_material(kind: String) -> bool:
	return kind.to_lower() in ["sandstone", "conglomerate", "puddingstone"] or kind.to_lower().ends_with(" soil")
static func clay_family_aquifer() -> bool: return false
static func stone_aquifer_sedimentary_only() -> bool: return true
const RIVER_BIOMES := 6
const LAKE_BIOMES := 6
const POOL_BIOMES := 6
const OCEAN_BIOMES := 3
static func brackish_tile_water() -> bool: return false # fauna/biome only; fresh/salt x stagnant
const RIVER_CLASSES := 5
static func brook_walkable() -> bool: return true
static func brook_on_region_map() -> bool: return false
static func ocean_waves_exist() -> bool: return true # item displacement, no flow/tides
static func aquifer_placement_known() -> bool: return false
static func source_refill_rates_known() -> bool: return false
# Undead/necromancers/reanimation: nothing undead ships in raws, all generated.
const SECRET_TYPES := 52
const REGIONAL_TYPES := 52
const DISTURBANCE_TYPES := 52
const EVIL_CLOUD_TYPES := 26
const EVIL_RAIN_TYPES := 26
const NECROMANCER_TOGGLES := 4 # ALLOW_NECROMANCER_*
static func fort_undead_toggle() -> String: return "INVADERS:YES"
const INVADER_CAP := 120
const ANIMAL_CAP := 40 # caps exclude special units
static func vanilla_undead_expire() -> bool: return false # starvingdead is a mod
static func tower_siege_pop_wealth_gate() -> bool: return false # proximity only
static func tower_siege_radius_known() -> bool: return false
static func undead_can_dodge_block_parry_wrestle_run() -> bool: return false
static func undead_skills_frozen() -> bool: return true
static func husk_is_living_transformation() -> bool: return true # contaminant chain-infection
static func undead_generic_trap_immunity() -> bool: return false # inherited trapavoid only
static func intelligent_undead_genuine_047() -> bool: return true
static func coffin_stops_rising() -> bool: return false
const UNDEAD_ANNOUNCEMENT := "UNDEAD_ATTACK" # sole undead announcement type
