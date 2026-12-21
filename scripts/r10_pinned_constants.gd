extends RefCounted
## Discharge batch 17: R10 pinned corrections (2026-12-20 research).
## PARTIAL: guided cart speed, departure-condition semantics, derail
## threshold, impassable table, fish renewability (bug 2780), fluid
## throughput/evaporation/drowning, cabinet enforcement UNKNOWN.
# Minecarts/tracks/routes: single shipped type, measured physics.
const CART_TYPE := "ITEM_TOOL_MINECART"
const CART_MATERIALS: Array[String] = ["wood", "metal"]
const CART_SIZE := 40000
const CART_MATERIAL_SIZE := 6
const CART_CAPACITY := 500000
const PUSH_SPEED := 20000
const ROLLER_SPEED := [10000, 50000] # set-velocity, 2 power/tile
const ROLLER_POWER_PER_TILE := 2
const FRICTION_TRACK := 10
const FRICTION_FLOOR := 200
const RAMP_DELTA := 4900
const CORNER_DELTA := -1000
const TRACK_STOP_FRICTION := [10, 50, 500, 10000, 50000]
static func load_affects_acceleration() -> bool: return false # collisions/plates only
static func track_direction_matters_free() -> bool: return false # two-exit corners/ramps only
static func fluid_cart_can_fill(depth: int, speed: int) -> bool:
	return depth >= 6 and speed <= 10000 # 833 units, dump-only emptying
const FLUID_CART_UNITS := 833
static func cart_announcements_exist() -> bool: return false
# Workshops/furnaces catalogue.
const WORKSHOP_COUNT := 24 # flat b-w, 22 hardcoded + Soap Maker + Screw Press raw
const FURNACE_COUNT := 7 # b-e, no magma wood furnace
const RAW_BUILDINGS: Array[String] = ["Soap Maker's Workshop", "Screw Press"]
static func guildhall_is_workshop() -> bool: return false # location
static func footprint(kind: String) -> Array:
	match kind.to_lower():
		"siege workshop": return [5, 5]
		"quern", "millstone", "screw press": return [1, 1]
		_: return [3, 3]
static func architect_needed(menu: String) -> bool: return menu == "b-e" # furnaces only
const QUEUE_MAX := 10
static func queue_can_add(size: int) -> bool: return size < QUEUE_MAX
static func clutter_multiplier(units: int) -> int:
	if units < 90000: return 1
	return mini(10, 2 + (units - 90000) / 30000) # (CLT) 2x at 90k, 10x at 330k
static func magma_building_operable(depth_below_noncentre: int) -> bool:
	return depth_below_noncentre >= 4 # hidden until discovery, consumes none
const FUEL_PER_HEATED_JOB := 1
# Vermin/fish/wildlife.
const CREATURE_CENSUS := 767
const VERMIN_SPECIES := 114 # union of VERMIN_* classes, no bare [VERMIN]
static func bare_vermin_token_exists() -> bool: return false
const FISHITEM_SPECIES := 39 # fishery eligibility, not VERMIN_FISH 29
const VERMIN_FISH_SPECIES := 29
static func hunts_vermin_carrier() -> String: return "cat" # sole carrier
static func dive_hunts_carrier() -> String: return "peregrine falcon"
static func pearls_implemented() -> bool: return false
static func fish_renewability_known() -> bool: return false # bug 2780 contradiction
const VERMIN_POPULATION := [250, 500] # per-biome lifetime budget
# Fluids/pumps/pressure.
static func show_flow_amounts_default() -> bool: return false
const AQUIFER_MATERIALS := 19 # no kaolinite/clay family
const PUMP_POWER := 10 # dry or wet
const PUMP_RUN_ON_TICKS := 49
static func pump_power_draw(wet: bool) -> int: return PUMP_POWER
static func well_draw_uses_per_seventh() -> int: return 10 # 10 uses = 1/7 source
static func well_operable(depth_below: int) -> bool: return depth_below >= 3
# Batch 28 slice D, staged genuine well-draw-timing PASS 6/0: bucket
# descent 10 ticks/z (bucket_timer 0-9 at 1/tick), ascent 110 ticks/z
# (timer 0-9 held ~11 ticks each); source 1z vs 6z Drink jobs finished
# t+149 vs t+749, difference exactly 600 = 5z x 120. Draw ticks below
# are bucket travel only, excluding pathing/drinking overhead (~29).
const WELL_BUCKET_DESCENT_TICKS_PER_Z := 10
const WELL_BUCKET_ASCENT_TICKS_PER_Z := 110
static func well_draw_ticks(depth_z: int) -> int:
	return (WELL_BUCKET_DESCENT_TICKS_PER_Z + WELL_BUCKET_ASCENT_TICKS_PER_Z) * maxi(depth_z, 0)
static func evaporation_rate_known() -> bool: return false
# Items/containers/furniture.
const CONTAINER_QUANTUM := 60000 # bin/barrel/pot/bag/box/cabinet/stand/rack/cage/coffin
const CAPACITIES := {"backpack": 30000, "quiver": 12000, "flask": 1800, "bucket": 6000, "jug": 10000, "minecart": 500000, "wheelbarrow": 100000}
static func container_capacity(kind: String) -> int:
	return int(CAPACITIES.get(kind.to_lower(), CONTAINER_QUANTUM))
const ITEM_SUBTYPES := 111
static func pedestal_is_v50() -> bool: return false # shipped 0.44.01, b-F
static func artifact_tradeable() -> bool: return true # 0.47.05, never dump/melt
static func artifact_dump_designatable() -> bool: return false
