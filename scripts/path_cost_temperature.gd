class_name PathCostTemperature
extends RefCounted
## Prompt 2.2 sole owner: PATH_COST defaults + temperature scale.
## All values candidate/project-chosen/non-classic unpinned interims behind VRF IDs;
## wiki leads never pin. Consumers cite IDs, restate no rival constants.
const IDS: Array[String] = ["VRF-2.2-path-cost-defaults","VRF-2.2-diagonal-multiplier","VRF-2.2-temperature-storage","VRF-2.2-phase-edges"]
# VRF-2.2-path-cost-defaults interim verbatim high 1 normal 2 low 5 restricted 25, range 1-1000
const DEFAULT_COSTS: Array[int] = [1,2,5,25]
const COST_MIN := 1
const COST_MAX := 1000
const DESIGNATIONS: Array[String] = ["high","normal","low","restricted"]
# VRF-2.2-diagonal-multiplier interim verbatim diagonal 1.0 vertical surcharge 0
const DIAGONAL_MULTIPLIER := 1.0
const VERTICAL_SURCHARGE := 0
# VRF-2.2-temperature-storage interim verbatim integer U 0-60000 NONE 60001 truncate toward zero
const TEMP_MIN := 0
const TEMP_MAX := 60000
const TEMP_NONE := 60001
# VRF-2.2-phase-edges interim verbatim all degrees Urist
const FREEZE_BELOW := 10000
const MELT_AT_OR_ABOVE := 10000
const BOIL_AT_OR_ABOVE := 10180
const UNDERGROUND_AMBIENT := 10015
const SURFACE_AMBIENT_DEFAULT := 10015
const MAGMA_ADJACENT := 10075
const MAGMA := 12000
const BODY_REFERENCE := 10067

static func parse_path_cost_token(token: String) -> Dictionary:
	var costs: Array[int] = DEFAULT_COSTS.duplicate()
	var log: Array[String] = []
	var body := token.strip_edges()
	if body.begins_with("[") and body.ends_with("]"): body = body.substr(1, body.length()-2)
	var parts := body.split(":")
	if parts.size() != 5 or parts[0] != "PATH_COST":
		log.append("malformed PATH_COST token, defaults 1/2/5/25: " + token)
		return {"costs": costs, "log": log}
	for i in 4:
		var s := parts[i+1].strip_edges()
		if not s.is_valid_int() or int(s) < COST_MIN or int(s) > COST_MAX:
			log.append("PATH_COST %s out of range/malformed '%s', fallback %d" % [DESIGNATIONS[i], s, DEFAULT_COSTS[i]])
		else:
			costs[i] = int(s)
	return {"costs": costs, "log": log}

static func designation_cost(designation: String, costs: Array = DEFAULT_COSTS) -> int:
	var i := DESIGNATIONS.find(designation)
	return int(costs[i]) if i >= 0 else int(costs[1])

static func is_configured_cost(cost: int, costs: Array = DEFAULT_COSTS) -> bool:
	return costs.has(cost)

static func route_cost(entered_costs: Array, diagonal_steps: int = 0, vertical_steps: int = 0) -> int:
	# Integer sum of entered tiles; diagonal x1.0 exactly, vertical +0. Step counts
	# accepted to prove they add nothing beyond destination tile already in sum.
	var total := 0
	for c in entered_costs: total += int(c)
	total += int(round(float(diagonal_steps) * 0.0)) + vertical_steps * VERTICAL_SURCHARGE
	return total

static func store_temperature(value: float) -> int:
	var t := int(value) # GDScript int() truncates toward zero
	return clampi(t, TEMP_MIN, TEMP_MAX)

static func is_real_temperature(t: int) -> bool:
	return t >= TEMP_MIN and t <= TEMP_MAX # 60001 NONE never real

static func fahrenheit_to_urist(f: float) -> int: return store_temperature(f + 9968.0)
static func celsius_to_urist(c: float) -> int: return store_temperature(c * 9.0 / 5.0 + 10000.0)

static func water_phase(t: int) -> String:
	if t < FREEZE_BELOW: return "frozen"
	if t >= BOIL_AT_OR_ABOVE: return "boiling"
	return "liquid" # melt side at exactly 10000, non-boil at 10179

static func constants_dump() -> Dictionary:
	return {"high":1,"normal":2,"low":5,"restricted":25,"diagonal_multiplier":DIAGONAL_MULTIPLIER,
	"vertical_surcharge":VERTICAL_SURCHARGE,"temp_min":TEMP_MIN,"temp_max":TEMP_MAX,"temp_none":TEMP_NONE,
	"freeze_below":FREEZE_BELOW,"melt_at_or_above":MELT_AT_OR_ABOVE,"boil_at_or_above":BOIL_AT_OR_ABOVE,
	"underground_ambient":UNDERGROUND_AMBIENT,"surface_ambient_default":SURFACE_AMBIENT_DEFAULT,
	"magma_adjacent":MAGMA_ADJACENT,"magma":MAGMA,"body_reference":BODY_REFERENCE}
