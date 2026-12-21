extends RefCounted
## Discharge batch 24: R17 pinned corrections (2026-12-20 research).
## PARTIAL: atom artifact + 1,200,000 boundary settled staged genuine
## (removed flag survives; >= immune, caste size), plate defaults, wind gusts,
## refire/damage formulae, wool/soap/rot rates UNKNOWN/NARROWED.
# Mechanisms/linkages/levers/plates.
const MECHANISM_BASE_VALUE := 30
const WEAPON_TRAP_QUALITY_SKILL := [0, 3, 6, 9, 12, 15] # artifact caps 15
static func mechanism_sink(kind: String) -> int:
	match kind:
		"stone_trap", "weapon_trap", "cage_trap", "lever", "gear_assembly": return 1
		"link": return 2
		"upright_spikes", "screw_press": return 0 # no screw-press sink 0.47.05, v50 trap
		_: return -1 # plate 1-4 by families, rollers by length
static func link_mechanism_choice() -> String: return "player_chooses_both" # auto-oldest 50.04+ trap
static func vanilla_link_browser() -> bool: return false
const LINKABLE_TARGETS := ["bridge", "door", "floodgate", "hatch", "wall_grate", "floor_grate", "vertical_bars", "floor_bars", "support", "chain_restraint", "cage", "spikes", "gear", "track_stop"]
static func linkable(kind: String) -> bool: return kind in LINKABLE_TARGETS # no pump/millstone/roller/lever
static func de_link_verb() -> bool: return false # unlink only deconstruction, recovery end-local
static func one_use_plate_mechanisms_survive() -> bool: return false # all destroyed 0.47.05
static func lever_delay_ticks(kind: String) -> int:
	match kind:
		"door", "hatch", "gear", "cage", "restraint", "support", "track_stop_disable": return 0
		"spikes", "track_stop_enable": return 40
		"bridge", "floodgate", "grate", "bars": return 100
		_: return -1
static func gear_signal_toggles() -> bool: return true # sole exception, others absolute-state
static func refractory_ignores_later() -> bool: return true # same-tick on+off flips, exception
const PLATE_FAMILIES := ["water", "magma", "creature", "cart"]
const PLATE_CART_RANGE := [1, 2000]
const PLATE_CART_STEP_KG := 50
const HEAVIEST_EMPTY_CART_KG := 856
const PLATE_RESETTING_OPEN_DELAY := 0
const PLATE_RESETTING_CLOSE_DELAY := 99
# Batch 28 slice D, staged genuine pressure-plate-fluid-bands PASS
# 29/0: fresh plate_info defaults below, all trigger flags false,
# resets=true, state 0 idle / 101 triggered, close countdown state
# decrements 1/tick to 0. Fluid bands are INCLUSIVE at both edges:
# water 3-5 on at 3 and 5, off at 2 and 6; magma 2-4 on at 2 and 4,
# off at 1 and 5 (depth pinned per tick, 170-tick steps).
const PLATE_DEFAULT_UNIT := [50000, 200000]
const PLATE_DEFAULT_WATER := [1, 7]
const PLATE_DEFAULT_MAGMA := [1, 7]
const PLATE_DEFAULT_TRACK := [1, 2000]
const PLATE_STATE_IDLE := 0
const PLATE_STATE_TRIGGERED := 101
static func plate_default_flags() -> Dictionary:
	return {"units": false, "citizens": false, "water": false,
		"magma": false, "track": false, "resets": true}
static func plate_fluid_triggers(depth: int, band_min: int, band_max: int) -> bool:
	return depth >= band_min and depth <= band_max # inclusive both edges, measured
static func plate_first_link_signal() -> String: return "close" # toggles gear, wastes one-use
static func item_jam_needs_retrigger(kind: String) -> bool: return kind in ["door", "floodgate"] # bridge exempt
static func floodgate_jam_self_closes() -> bool: return true # opposite door
static func inverted_link_option() -> bool: return false
# Power/wind/pumps/rollers.
static func wind_strength(ew: int, ns: int) -> int: return absi(ew) + absi(ns) # uniform embark, no elevation
static func windmill_power(strength: int) -> int:
	if strength == 0: return 0
	if strength <= 14: return 20
	if strength <= 29: return 40
	return 60
static func windmill_power_exit() -> String: return "downward_centre_only" # horizontal 12-tile v50 trap
static func windmill_needs_centre_outside() -> bool: return true
static func pump_stack_latency_ticks(height: int, built_top_down: bool) -> int:
	return 1 if built_top_down else height # bottom-up 1 z/tick, top-down teleports
static func pump_pressure_diagonal() -> bool: return false # orthogonal only, magma pressurised
const ROLLER_SPEEDS := [10000, 20000, 30000, 40000, 50000]
const ROLLER_POWER_PER_TILE := 2
static func roller_mechanisms(length: int) -> int: return length / 4 + 1 # +1 rope
static func roller_powered_from_above() -> bool: return false
static func horizontal_axle_logs(length: int) -> int: return 1 if length <= 3 else (2 if length <= 7 else 3)
const REACTOR_START_LOAD_MAX := 100
static func only_powered_workshop() -> String: return "millstone" # screw press unpowered
static func screw_press_power() -> int: return 0
static func connection_forms_at_completion() -> bool: return true # build order is network rule
# Bridges/doors/cave-ins.
const BRIDGE_MAX := 10 # 10x10, not v50 span-20
const HUGE_CREATURE_SIZE := 1200000
static func huge_boundary_known() -> bool: return true # staged: exactly 1,200,000 caste size immune, >=
static func atom_artifact_fate_known() -> bool: return true # staged PASS 21/0
static func atom_smashed_artifact() -> String: return "survives_removed_flag" # not deleted, hidden=false, record intact; flag-only item deleted
static func bridge_delete_footprint(action: String) -> String:
	match action:
		"raise": return "anchor_edge_only"
		"lower": return "whole_footprint"
		"retract": return "nothing_until_reextend"
		_: return ""
static func raised_bridge_destroyer_proof() -> bool: return true
static func bridge_gives_support() -> bool: return false
static func tightly_closed_pathing_lag_linked_exempt() -> bool: return true # bug 797
static func constructed_fortification_open_topped() -> bool: return true # carved floored
static func cavein_huge_immunity() -> bool: return false # unlike bridges
static func cavein_carries_fluid_on_top() -> bool: return true
const CAVEIN_ITEM_SURVIVORS := ["stone_boulder_not_ice", "rough_gem", "corpse_not_severed_part", "artifact"]
const ICE_FLOOR_MAX_DEPTH := 3
const ICE_WALL_MIN_DEPTH := 4
const METAL_DOOR_FLOODGATE_HATCH_GRATE_BARS := 3
const ADAMANTINE_HATCH_WAFERS := 9
# Traps/wells.
const TRAPAVOID_RAW := ["kobold", "gremlin"] # rest procedural, small beasts excluded 0.47.04
static func triggers_self_trap(hostile: bool, conscious: bool, webbed: bool, trapavoid: bool, friendly: bool) -> bool:
	if not conscious or webbed: return true # incl citizens/pets
	if trapavoid: return false
	if conscious and friendly: return false
	return hostile
const WEAPON_TRAP_MAX := 10
const TRAPCOMP_HITS := {"spiked_ball": 3, "serrated_disc": 3, "axe_blade": 1, "corkscrew": 1, "menacing_spike": 1}
const SPIKE_MAX := 10
const SPIKE_DELAY_TICKS := 40
const JAM_CHANCE_DIRECT_KILL := 0.5 # bleed-out/ranged never jam
static func cage_trap_can_miss() -> bool: return false
static func cage_assigned_capacity_capped() -> bool: return false # effectively unbounded
static func trap_cleaning_labour() -> String: return "clean" # reloading mechanic
const WELL_MIN_SOURCE_DEPTH := 3
static func well_cleans_or_desalinates() -> bool: return false
const POND_FILL_STOP_DEPTH := 6
# Food/drink/soap.
const MILKABLE_COUNT := 16
const CHEESE_STACK_CAP := 5
const SHEARABLE := ["sheep", "llama", "alpaca", "troll"] # LENGTH:300 all
const EGG_LAYER_COUNT := 84
const DOMESTIC_EGGS := {"chicken": [4, 15, 62], "duck": [8, 13, 52], "goose": [3, 8, 152], "guineafowl": [4, 15, 42], "blue peafowl": [6, 8, 102], "turkey": [10, 14, 87]}
const MILK_FREEZE_U := 10000
const CHEESE_MELT_U := 10078
static func hiveable_only() -> String: return "honey bee" # bumblebee not hiveable, honey not mead
const HIVE_PRODUCT_TICKS := 201600
const FISHITEM_COUNT := 39
const DRINK_MAT_LINKS := 76
const DRINK_VALUE_EXCEPTIONS := {"swamp whiskey": 1, "prickle berry wine": 1, "sewer brew": 1, "gutter cruor": 1, "whip wine": 3, "sunshine": 5}
static func drink_value(name: String) -> int: return int(DRINK_VALUE_EXCEPTIONS.get(name, 2))
const BREW_DRINK_UNITS := 5
const PLANT_EXTRACTS := ["sweet pod", "kobold bulb", "valley herb"]
const CREATURE_EXTRACT_COUNT := 8
const MILLABLE_COUNT := 33
const OIL_PLANTS := ["flax", "hemp", "cotton", "kenaf", "olive", "quarry bush"]
const SCREW_PRESS_MECHANISMS := 2
const MEAL_BASE_VALUE := 10
const MEAL_QUALITY_MULT := [1, 2, 3, 4, 5, 12] # 0.47 formula, 51.06 averaging trap
static func meal_value(ingredient_values: Array, stack: int) -> int:
	var total := 0
	for v in ingredient_values: total += int(v)
	return total * stack
const SOAP_DIMENSION := 150
# Batch 28 slice D, staged genuine soap-wash-draw PASS 7/0: one
# CleanSelf wash at a depth-1 well consumed dimension 150 -> 96.
# Identical 54 draw with 0, 500x10 and 5000x10 added mud spatter on
# the washer (baseline spatter large), so 54 is the measured draw
# for this dwarf/wash, NOT a proven universal formula: dirtier
# dwarves are reported to consume faster and the scaling is still
# UNKNOWN. Do not bake the anecdotal 15 (1/10 bar) or 1.
const SOAP_WASH_DRAW_MEASURED := 54
static func soap_per_wash_known() -> bool: return false # formula unknown; 54 measured once
static func fishing_depletable_everywhere() -> bool: return true # bug 2780
