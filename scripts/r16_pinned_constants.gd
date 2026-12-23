extends RefCounted
## Discharge batch 23: R16 pinned corrections (2026-12-20 research).
## Batch 28 slice C (2026-12-21 staged genuine manager-validation-
## frequency-idlers): condition-add frequency + idler count measured;
## validation denominator measured for instant-validation eligibility
## (office-visit path at/above threshold still PARTIAL in staging).
## PARTIAL: gem split, farm plot cap/XP/wither timers UNKNOWN/NARROWED.
# Stockpiles/refuse/designations.
const STOCKPILE_PRESETS := 17 # plus custom/none
const PERMIT_FORBID_GRANULARITIES := 3
static func quality_filter_axes() -> Array: return ["core", "total"] # separate axes
static func material_filter_axis() -> String: return "core material" # decorations ignored
static func filter_axes_independent() -> bool: return true # block-all can brick a pile
static func forbidden_only_tile_free() -> bool: return true
static func disallowed_preexisting_tile_full() -> bool: return true
static func full_pile_generates_demand() -> bool: return false # no spill; clutter is overflow cost
const WORKSHOP_CLUTTER_DOUBLE_UNITS := 90000
static func pile_claims_containers_at_once() -> int: return 1 # one empty at a time up to max
static func reserve_counts_subtracted_first() -> bool: return true
static func container_combining_nearest() -> bool: return false # shipped STORE_DIST defaults
static func pile_links_reciprocal() -> bool: return true
static func any_workshop_link_all_inputs_link_only() -> bool: return true
static func manager_exempt_from_link_only() -> bool: return true
static func link_loops_guarded() -> bool: return false
static func quantum_storage_special_case() -> bool: return false # emerges from dump/forbid/overlap/track-stop
static func universal_one_item_tile_cap() -> bool: return false
static func corpse_route(sapient: bool, undead: bool) -> String:
	if sapient and not undead: return "corpse"
	if sapient and undead: return "refuse" # presumed bug, replicate
	return "refuse"
static func outdoor_refuse_ignored_default() -> bool: return true
static func outdoor_dump_ignored_default() -> bool: return true
static func designation_flags_independent() -> bool: return true # incl. contained/worn
static func hidden_still_blocks() -> bool: return true
static func forbidden_visible_to_jobs() -> bool: return false
static func forbidden_counts_for_wealth() -> bool: return true
static func stocks_group_toggles_skip_building_items() -> bool: return true
static func melt_return_tenths_banked_per_smelter_metal() -> bool: return true
static func melt_bank_lost_on_demolition() -> bool: return true
const TRAP_COMPONENT_MELT_RETURN_MIN_PCT := 120
const TRAP_COMPONENT_MELT_RETURN_MAX_PCT := 150
static func trade_prep_caravan_gated() -> bool: return true
static func mandate_culling_default_on() -> bool: return true
static func all_adults_haul_regardless_labour() -> bool: return true # trade prep
# Manager/work orders.
const MANAGER_PRECEDENCE := 160
const MANAGER_COLOR := "5:0:0"
static func manager_requires_quarters_dining_tomb() -> bool: return false
# Denominator measured genuine (batch 28C): citizens total including
# children and babies, any species (human citizen counts); a
# non-citizen dwarf visitor does not count. 19 citizens validated,
# 20 did not (adult, +child, +baby and 19 dwarf + human citizen
# compositions), 19 citizens + visitor validated, back-to-19 control
# validated again.
static func manager_validation_denominator_known() -> bool: return true
static func manager_validation_population(citizens_total: int) -> int:
	return citizens_total # incl. children/babies, excl. non-citizens
const MANAGER_VALIDATION_THRESHOLD := 20
# Measured genuine: below threshold orders validate with no manager job
# and no office travel, on a ~1645-tick manager check cycle (validated
# ticks 101433, 104754 at pop 7/19 in staged scene); manager_job stayed
# NoJob at every 25-tick poll. At/above threshold no instant validation.
const MANAGER_VALIDATION_CYCLE_TICKS_APPROX := 1645
static func manager_instant_validation(population: int) -> bool:
	return population < MANAGER_VALIDATION_THRESHOLD
const MANAGER_BINDS := 7
const CONDITION_BINDS := 11
const STANDING_ORDER_BINDS := 42
const STANDING_ORDER_GLOBALS_APPROX := 37
static func same_pile_bind_dead() -> bool: return true
const AUTOMATIC_VANILLA_REACTIONS := 2 # tan/render-fat; o-W K/S/o inert
# Measured genuine 0.47.05: frequency is a five-state enum, NOT the
# v50 nine-state model. +/- in the conditions screen cycles
# OneTime->Daily->Monthly->Seasonally->Yearly->OneTime; +/- on the
# manager main screen does not change frequency. Adding the first
# condition to a OneTime order auto-sets Daily; deleting all
# conditions leaves frequency unchanged.
const FREQUENCY_STATES := 5
const FREQUENCY_NAMES := ["OneTime", "Daily", "Monthly", "Seasonally", "Yearly"]
static func condition_add_frequency_known() -> bool: return true
static func condition_add_frequency(current: int) -> int:
	return 1 if current == 0 else current # Daily: restarts, checked daily
static func frequency_cycle(current: int, dir: int) -> int:
	return posmod(current + dir, FREQUENCY_STATES)
static func frequency_label(freq: int, has_conditions: bool) -> String:
	match freq:
		0:
			return "One-time order, conditions checked daily" if has_conditions else "One-time order"
		1:
			return "Restarts if completed, conditions checked daily" if has_conditions else "Restarts if completed, checked daily"
		2:
			return "Restarts if completed, conditions checked monthly" if has_conditions else "Restarts if completed, checked monthly"
		3:
			return "Restarts if completed, conditions checked seasonally" if has_conditions else "Restarts if completed, checked seasonally"
		4:
			return "Restarts if completed, conditions checked yearly" if has_conditions else "Restarts if completed, checked yearly"
	return "One-time order"
static func perpetual_amount_total() -> int: return 0
static func preset_only_traits_fail_hand_picked() -> bool: return true # melt-designated/unused/lye
static func dependency_cycles_constructible() -> bool: return true
static func condition_or_grouping() -> bool: return false
static func job_list_x_removes_worker() -> bool: return true # x != c cancel
# Measured genuine: Idlers = adult citizens with No Job. Children,
# babies and non-citizen visitors do not count; Drink/Fish/Sleep and
# other jobs do not count. Screen equalled adult-citizen-NoJob census
# at every staged read (base 2, pop19 17, child/baby phases 17 vs
# citizen-NoJob 18).
static func idler_count_rule_known() -> bool: return true
static func idlers_top_default() -> bool: return true
static func v50_labor_menu() -> bool: return false
# Carpentry/masonry/crafts/jeweler.
const DISPLAY_CASE_LOGS := 1
const DISPLAY_CASE_WINDOWS := 1
static func display_case_is_reaction() -> bool: return true # Carpentry, no hotkey
static func wooden_statue_job() -> bool: return false
static func bed_from_stone() -> bool: return false # wood-only
const BLOCKS_PER_BOULDER_OR_LOG := 4
static func blocks_have_quality() -> bool: return false
const BLOCKS_PER_BIN := 5 # classic; v50 30 must not back-port
static func blank_slab_workshop() -> String: return "mason"
static func memorial_engraving_workshop() -> String: return "craftsdwarf"
const GOBLETS_MUGS_CUPS_PER_JOB := 3
const BONE_BOLTS_PER_BONE := 5
const WOOD_BOLTS_PER_LOG := 25
const GREAVES_BONES := 3
static func sentient_bone_decoration_allowed() -> bool: return false
const CUT_GEM_BASE_VALUE := 5 # classic 10-300; v50 20 trap
const LARGE_GEM_CRAFT_BASE_VALUE := 10
const QUALITY_MULTIPLIERS := [1, 2, 3, 4, 5, 12]
static func gem_decorates_weapon_armour_fortress() -> bool: return false
static func one_decoration_per_material() -> bool: return true
static func decorations_add_weight() -> bool: return false
const BOWYER_JOBS := 2 # scroll-only crossbows, no bows/hotkeys
const TRACTION_BENCH_INPUTS := ["table", "mechanism", "rope_or_chain"]
static func traction_bench_keeps_only_table_material() -> bool: return true
# Forge/weapons/armour/adamantine.
static func forge_bars(material_size: int, adamantine: bool) -> int:
	if adamantine: return material_size # wafers
	return maxi(1, material_size / 3) # floor(MATERIAL_SIZE/3) min 1
static func dwarf_forge_catalogue() -> Array:
	return ["battle axe", "war hammer", "short sword", "spear", "mace", "crossbow", "pick", "bolts"]
static func silver_forge_allowed(kind: String) -> bool:
	return kind.to_lower() in ["weapon", "ammo"] # no crossbow/pick/armour
static func pig_iron_or_bismuth_forgeable() -> bool: return false
const ARMOUR_KIT_BARS := 11
static func armour_cost(piece: String) -> int:
	match piece.to_lower():
		"breastplate": return 3
		"mail shirt", "greaves": return 2
		"leggings", "helm", "gauntlets", "high boots", "shield": return 1
		_: return -1
static func melt_tenths(material_size: int) -> int:
	return int(round(0.3 * float(material_size) * 10.0)) # 0.3 x MATERIAL_SIZE bars, in tenths
static func duplication_pct(kind: String) -> int:
	match kind.to_lower():
		"battle axe", "pick", "shield", "gauntlets", "high boots": return 120
		"leggings", "trap component": return 150
		"coins": return 110
		_: return 100
const COIN_SPLIT_MULTIPLIER := 50
const FORGE_CRAFTS_MIN := 1
const FORGE_CRAFTS_MAX := 3 # skill-scaled
const FORGE_GOBLETS_FLASKS := 3
const FORGE_COINS := 500
static func studding_target_player_chosen() -> bool: return false
static func adamantine_chain() -> Array: return ["boulder", "strand", "wafer_or_cloth"] # no direct smelt
static func adamantine_leggings_duplicate() -> bool: return false # ordinary tenths
static func v50_coin_split_removal() -> bool: return false
# Farming/crops/irrigation.
const FIELD_CROPS := 34
const GARDEN_PLANTS := 57
static func crop_season_tokens() -> bool: return false # all 91 all-season
static func crop_growdur_tokens() -> bool: return true # shipped plant raws carry GROWDUR (plump helmet 300); M1 Lane 6 correction
static func thread_plants() -> Array:
	return ["flax", "jute", "hemp", "cotton", "ramie", "kenaf", "pig tail", "rope reed"]
const EXTRACT_PLANTS := 3
static func farmable_from_seed_raw_alone() -> bool: return false # bloated tuber/muck root hardcoded out
static func farmable(plant: String) -> bool:
	return plant.to_lower() not in ["bloated tuber", "muck root", "valley herb", "kobold bulb"]
static func quarry_bush_sole_bag_item() -> bool: return true
const PROCESS_TO_BAG_LEAVES := 5
const PROCESS_TO_BAG_NUTS := 1 # rock nut
static func make_sheet_labour() -> String: return "Papermaking" # not Thresher
static func gnomeblight_workshop() -> String: return "still"
static func v50_fertiliser_or_seed_cap() -> bool: return false
static func orchard_planting_or_grafting() -> bool: return false
static func rain_mudding() -> bool: return false
static func winter_underground_crops() -> Array: return ["plump helmet", "dimple cup"]
static func seasonal_fertilise_immediate() -> bool: return false # next season
static func surface_channelling_above_grounds_permanently() -> bool: return true
const BUCKET_IRRIGATION_UNITS_PER_TRIP := 1
static func farm_plot_cap_known() -> bool: return false
static func plant_harvest_xp_known() -> bool: return false
# Batch 28 slice D, staged genuine rot-wither-timers PASS 4/0 over
# 36167 ticks: item age increments exactly 1 per 10 ticks. All 30
# ground meat/plant items flipped rotten=true simultaneously at
# t+19981 regardless of staged age (0-200000), wear_timer (0-1000)
# or wear (0-3); wear/wear_timer never changed. Barrel-contained
# pair stayed fresh through t+36167. Onset is a periodic ground-food
# sweep (first sweep <=19981 ticks after staging), not an age or
# wear_timer threshold; exact period/phase remains UNKNOWN.
const ITEM_AGE_TICKS_PER_UNIT := 10
const GROUND_FOOD_ROT_SWEEP_BOUND_TICKS := 19981 # measured upper bound, batch 28D
static func barrel_protects_from_rot() -> bool: return true # staged genuine
static func wither_rot_timers_known() -> bool: return false # sweep period/phase unknown
