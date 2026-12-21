extends RefCounted
## Discharge batch 22: R15 pinned corrections (2026-12-20 research).
## PARTIAL: ghost probability/cadence, slab eligibility, hearing,
## grazer hunger, citizenship timer, job value formula UNKNOWN/NARROWED.
# Death/burial/ghosts.
const COFFIN_LOGS_OR_STONE := 1
const COFFIN_METAL_BARS := 3 # not in 1-bar exception list; v50 value/size/capacity not imported
static func coffin_cost(material: String) -> int:
	match material.to_lower():
		"wood", "stone": return COFFIN_LOGS_OR_STONE
		"metal": return COFFIN_METAL_BARS
		_: return -1 # glass per glass-furniture recipes
const GHOST_EARLIEST_MONTHS_AFTER_DEATH := 3 # starting at 3, not "up to 3" (wiki error)
static func ghost_can_rise(months_since_death: float) -> bool:
	return months_since_death >= float(GHOST_EARLIEST_MONTHS_AFTER_DEATH)
static func ghost_probability_known() -> bool: return false
static func decay_rides_item_wear() -> bool: return true # wear/wear_timer; remains faster than corpses
static func dfhack_deteriorate_thresholds_genuine() -> bool: return false # tool approximation
const DECAY_NAMES := 3 # no partially-decayed stage without staged proof
static func miasma_predicate() -> String: return "Dark Subterranean" # v50 subterranean-only not back-ported
static func miasma_translucent() -> bool: return false
const DWARF_MAXAGE_MIN := 150
const DWARF_MAXAGE_MAX := 170
static func adopted_pet_remains_usable() -> bool: return false # even as bones
static func owner_death_ends_pet_status() -> bool: return true
static func slab_eligibility_proven() -> bool: return false # interim citizens + histfigs dying on site
const SLAB_QUALITY_MULTIPLIERS := [1, 2, 3, 4, 5, 12]
static func half_parts_burial_threshold_proven() -> bool: return false # 2025 reverse-engineering, interim
const COMBAT_HARDENING_MAX := 100
const COMBAT_HARDENING_TIERS := [33, 67, 100]
# Creature AI/stealth: token disposition + role script + perception/fear gates only.
static func planner_or_utility_ai() -> bool: return false
static func animal_needs_hierarchy() -> bool: return false
static func predator_prey_ecology() -> bool: return false
const BENIGN_TOKENS := 180
const LARGE_PREDATOR_TOKENS := 75
const MEANDERER_TOKENS := 135
const EXTRAVISION_TOKENS := 37
const FLEEQUICK_TOKENS := 1
const AMBUSHPREDATOR_TOKENS := 1
static func grazer_value_token_ships() -> bool: return false # no [GRAZER:<value>]
static func hearing_radius_model() -> bool: return false # UNKNOWN, do not build
static func stealth_is_hidden_unit_flag() -> bool: return true
static func adventure_detection_per_observer() -> bool: return true
static func fortress_reveal_fort_wide() -> bool: return true # thieves/ambushes; modes not collapsed
static func civilians_panic_through_fortifications() -> bool: return true # sight, regardless reachability
const VISION_ARC := "50:310" # only shipped value
static func ambush_size_under() -> int: return 10
static func hunters_pick_prey_randomly() -> bool: return true
static func predators_filter_smaller_size() -> bool: return true
static func destroyers_prefer_creatures() -> bool: return true
static func wildlife_one_wave_per_layer() -> bool: return true
# Animals/taming/butchery.
const STANDARD_GRAZER_SPECIES := 40
static func grazer_hunger_equation_known() -> bool: return false
const PET_EXOTIC_SPECIES := 355
const PET_SPECIES := 62
const TRAINABLE_LINES := 22
const MILKABLE_SPECIES := 16
const MILKABLE_TICKS := 20000
const SHEARABLE_SPECIES := 4 # sheep/llama/alpaca/troll
const NOT_BUTCHERABLE_SPECIES := 126
static func littersize_token_ships() -> bool: return false
static func training_enum_monotonic() -> bool: return false # tame 7 < wild 8/9, never sort raw
const TRAINING_TAME := 7
const TRAINING_WILD := [8, 9]
static func dungeon_master_gates_exotic_taming() -> bool: return false
static func cage_stops_feeding() -> bool: return false # v50 trap
static func burrow_restricted_grazing() -> bool: return false # v50 trap
const BUTCHERY_DIVISOR := 25000 # per-part/per-layer tissue volume, 260 rescue clauses
const BUTCHERY_RESCUE_CLAUSES := 260
static func fixed_species_yield_table() -> bool: return false
const BREEDING_CAP_APPROX := 50 # + 75%-children observed; counting scope VERIFY
static func population_number_is_fort_cap() -> bool: return false
# Migrants/visitors/petitioners.
const PETITION_KINDS := 8 # incl. sanctuary; temple/guildhall/grand/priest internal
static func citizenship_timer_known() -> bool: return false # about two years only, never bake 672/730
static func citizenship_petitioner(kind: String) -> bool:
	return kind.to_lower() not in ["mercenary", "monster slayer", "beast hunter"]
static func expulsion_destination() -> String: return "holding-or-wilderness" # nearest-civ-site is later
static func nobles_expellable() -> bool: return false
static func expulsion_family_follows() -> bool: return true
static func visitors_need_food_drink_sleep() -> bool: return false
static func residents_take_labours() -> bool: return false # purpose-only
static func monster_slayer_needs_public_location() -> bool: return false # cavern discovery only
static func petition_review_screen_vanilla() -> bool: return false # blinking P only
static func pre_04705_migrant_frequencies_valid() -> bool: return false # 0.47.05 balance change
# Jobs/hauling/containers: seven generators, no single player-filled queue.
const JOB_GENERATORS := 7
static func designation_priority_strict() -> bool: return true # 1 beats 2 at any distance, not a weight
static func designation_priority_wins(a: int, b: int) -> bool: return a < b
const DESIGNATION_PRIORITY_MIN := 1
const DESIGNATION_PRIORITY_MAX := 7
static func do_it_now_promote_repeat_suspend_distinct() -> bool: return true
static func application_value_formula_known() -> bool: return false
static func claim_locks_at_job_creation() -> bool: return true # item + contents recursively
static func container_fetched_to_items() -> bool: return true # container->items->pile double walk
const CONTAINER_QUANTUM_CM3 := 60000
const WHEELBARROWS_MAX_PER_PILE := 3
const WHEELBARROWS_STONE_DEFAULT := 1
static func wheelbarrow_pile_hand_haul_fallback() -> bool: return false # exclusive, capped at barrow count
static func loaded_barrow_counts_contents_weight() -> bool: return false
static func suspended_construction_auto_retries() -> bool: return false # auto-unsuspend is DFHack, not vanilla
static func cancellation_announcements_pause() -> bool: return false # log-only except warm/damp digging
static func v50_work_details_exist() -> bool: return false
