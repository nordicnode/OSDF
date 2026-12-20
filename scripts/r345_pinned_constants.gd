extends RefCounted
## Discharge batch 12: R3+R4+R5 pinned corrections (2026-12-20 research).
## Guilds/guildhalls/temple petitions shipped 0.47.01, NOT v50 (R5-5).
## Thresholds shipped d_init.txt:253 VISITOR_CAP, :317-319 value levels.
## PARTIAL: petition cadence, FB trigger staged test, weather rates UNKNOWN.
const LOCATION_KINDS: Array[String] = ["Tavern", "Temple", "Library", "Guildhall"]
const GUILD_UNIT_COUNTS: Array[int] = [10, 25]
const GUILDHALL_VALUE_LEVELS: Array[int] = [2000, 10000]
const TEMPLE_VALUE_LEVELS: Array[int] = [2000, 10000]
const VISITOR_CAP := 100
# R5-3 extracted 0.47.04 raws: FB trigger 0 pop / 0 exported / 50000 created.
const FB_TRIGGER_POP := 0
const FB_TRIGGER_EXPORTED := 0
const FB_TRIGGER_CREATED_WEALTH := 50000
# R5-2 shipped-raw censuses.
const LAYER_STONES := 25
const SOILS := 21
const MINERALS := 58
const GEMS := 127
const ORE_MINERALS := 16
const FLUX_MATERIALS := 5
const AQUIFER_MATERIALS := 19
const MAGMA_SAFE_LAYER_STONES: Array[String] = ["sandstone", "chert", "dolomite", "gabbro", "basalt", "obsidian", "quartzite"]
const KAOLINITE_AQUIFER := false # v50 trap: no [AQUIFER] token in 0.47.05
const GEM_ROUGH_VALUE := 3 # DF2014-era; 6 is v50 trap
const GEM_CUT_VALUE := 5 # DF2014-era; 20 is v50 trap
# R5-4 weather/seasons.
const HEMISPHERE_SEASON_FLIP := false
const WEATHER_STATES: Array[String] = ["clear", "rain", "snow"]
const DAYS_PER_YEAR := 336
const TICKS_PER_YEAR := 403200
const TEMP_FREEZE := 10000
const TEMP_BOIL := 10180
const TEMP_SUBTERRANEAN := 10015
const TEMP_MAGMA := 12000
# R5-1 designations / R4 mechanisms+military+animals / R3 nobles.
const FORTIFY_KEY := "F" # d-F; mine-mode a; d-a is stale DF2014
const MINE_MODE_KEY := "a"
const DESIGNATION_PRIORITY_MIN := 1
const DESIGNATION_PRIORITY_MAX := 7
const DESIGNATION_PRIORITY_DEFAULT := 4
const TRAFFIC_COSTS: Array[int] = [1, 2, 5, 25]
const CONSTRUCTED_SMOOTHABLE := false
const CONSTRUCTED_ENGRAVABLE := false
const SIGNAL_DELAY_DOOR := 0
const SIGNAL_DELAY_SPIKES := 40
const SIGNAL_DELAY_BRIDGE := 100
const POWER_WATER_WHEEL_NET := 90
const POWER_GEAR := -5
const POWER_AXLE_PER_TILE := -1
const POWER_PUMP := -10
const SQUAD_SIZE := 10
const SQUAD_AMMO_DEFAULT := 250
const STATION_SCATTER := 7
const MILK_INTERVAL_TICKS := 20000
const HOLDINGS_BARON := 1
const HOLDINGS_COUNT := 4
const HOLDINGS_DUKE := 9
const MAYOR_POP := 50
const MANAGER_VALIDATION_POP := 20

static func is_location_kind(kind: String) -> bool:
	return kind in LOCATION_KINDS

static func guildhall_level(members: int, value: int) -> int:
	# 0 none, 1 guildhall, 2 grand guildhall; exact shipped thresholds.
	if members < 0 or value < 0:
		return -1
	if members >= GUILD_UNIT_COUNTS[1] and value >= GUILDHALL_VALUE_LEVELS[1]:
		return 2
	if members >= GUILD_UNIT_COUNTS[0] and value >= GUILDHALL_VALUE_LEVELS[0]:
		return 1
	return 0

static func temple_level(value: int) -> int:
	if value < 0:
		return -1
	if value >= TEMPLE_VALUE_LEVELS[1]:
		return 2
	if value >= TEMPLE_VALUE_LEVELS[0]:
		return 1
	return 0

static func fb_trigger_met(created_wealth: int) -> bool:
	return created_wealth >= FB_TRIGGER_CREATED_WEALTH

static func visitor_admitted(current_visitors: int) -> bool:
	return current_visitors >= 0 and current_visitors < VISITOR_CAP
