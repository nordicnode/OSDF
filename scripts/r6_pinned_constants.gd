extends RefCounted
## Discharge batch 13: R6 pinned corrections (2026-12-20 research).
## PARTIAL: gait selection/formulas, room enclosure %, base-value table,
## corpse/ghost timers, vampire feeding remain UNKNOWN; never invented here.
const TRAFFIC_COSTS: Array[int] = [1, 2, 5, 25] # d_init PATH_COST
const TRAFFIC_KEYS := {"high": "h", "normal": "n", "low": "l", "restricted": "r"}
const DWARF_GAITS: Array[int] = [900, 711, 521, 293, 1900, 2900] # ticks/100 tiles
const WATER_PATH_MAX := 3 # <=3/7 pathed, >=4/7 cancels
const MAGMA_PATH_MAX := 0 # 1/7 cancels
const BRIDGE_TRIGGER_DELAY := 100
const BRIDGE_SIZE_LIMIT := 1200000
const ROOM_MAX := 60
const ZONE_MAX := 31
const ROOM_OVERLAP_KEEP_PERCENT := 25 # 75% off once, not v50 ~99%
const ROOM_VALUE_TIERS: Array[int] = [1, 100, 250, 500, 1000, 1500, 2500, 10000]
const ZONE_KEYS := {"water": "w", "fishing": "f", "gather": "g", "dump": "d", "pit": "n", "pasture": "p", "hospital": "h", "sand": "s", "clay": "c", "meeting": "m", "training": "t", "archery": "a"}
const QUALITY_MULTIPLIERS: Array[int] = [1, 2, 3, 4, 5, 12]
const ARTIFACT_MULTIPLIER := 120
const DECORATION_BASE := 10
const WEAR_VALUE_PERCENT: Array[int] = [100, 75, 50, 25]
const CORPSE_STATES: Array[String] = ["corpse", "rotten corpse", "skeleton"]
const GHOST_TYPES: Array[String] = ["Murderous", "Sadistic", "Violent", "Moaning Spirit", "Howling Spirit", "Angry Ghost", "Energetic Poltergeist", "Secretive Poltergeist", "Troublesome Poltergeist", "Restless Haunt", "Forlorn Haunt"] # evaluation order
const NECRO_RAISE_RANGE := 10 # generated raw, not prose ~15
const WERE_WEAK_METAL_MULTIPLIER := 10
const SYNDROME_CLASSES: Array[String] = ["VAMPCURSE", "WERECURSE", "DISTURBANCE_CURSE", "RAISED_UNDEAD", "RAISED_GHOST", "GHOUL"]

static func traffic_obeys(faction: String, species: String) -> bool:
	return faction == "fortress" and species == "dwarf" # only player dwarves

static func fluid_pathable(kind: String, depth: int) -> bool:
	if depth < 0 or depth > 7: return false
	if kind == "water": return depth <= WATER_PATH_MAX
	if kind == "magma": return depth <= MAGMA_PATH_MAX
	return true

static func room_value(base: int, overlaps: bool) -> int:
	if base < 0: return -1
	return base * ROOM_OVERLAP_KEEP_PERCENT / 100 if overlaps else base

static func room_tier(value: int) -> int:
	var tier := -1
	for i in range(ROOM_VALUE_TIERS.size()):
		if value >= ROOM_VALUE_TIERS[i]: tier = i
	return tier

static func zone_extent_ok(w: int, h: int) -> bool:
	return w >= 1 and h >= 1 and w <= ZONE_MAX and h <= ZONE_MAX

static func item_value(base: int, material: int, quality: int, decorations: Array, artifact: bool = false) -> int:
	if base < 0 or material < 0 or quality < 0 or quality >= QUALITY_MULTIPLIERS.size(): return -1
	var decor := 0
	for d in decorations:
		if not (d is Dictionary): return -1
		var dq := int(d.get("quality", 0))
		if dq < 0 or dq >= QUALITY_MULTIPLIERS.size() or int(d.get("material", -1)) < 0: return -1
		decor += DECORATION_BASE * int(d["material"]) * QUALITY_MULTIPLIERS[dq]
	if artifact: return (base * material + decor) * ARTIFACT_MULTIPLIER
	return base * material * QUALITY_MULTIPLIERS[quality] + decor

static func meal_value(quality: int, ingredients: Array, stack: int) -> int:
	if quality < 0 or quality >= QUALITY_MULTIPLIERS.size() or stack < 1: return -1
	var per := 10 * QUALITY_MULTIPLIERS[quality]
	for v in ingredients:
		if int(v) < 0: return -1
		per += int(v)
	return per * stack

static func wear_value(value: int, wear: int) -> int:
	if value < 0 or wear < 0 or wear >= WEAR_VALUE_PERCENT.size(): return -1
	return value * WEAR_VALUE_PERCENT[wear] / 100

static func receptacle_name(material_kind: String) -> String:
	match material_kind:
		"wood": return "coffin"
		"stone": return "casket"
		"metal": return "sarcophagus"
		_: return ""

static func ghost_eligible(faction: String, historical: bool, pet: bool, visitor: bool) -> bool:
	if pet: return false
	if faction == "invader" and not historical: return false
	if faction == "invader": return false # invaders never ghost (Bay 12)
	return historical or visitor or faction == "fortress"

static func vampire_infects(route: String) -> bool:
	return route in ["drink_blood", "contaminated_water"] # no bite route

static func were_infects(wound: String) -> bool:
	return wound in ["tear_skin", "tear_fat", "tear_muscle"]

static func syndrome_conflict(a: String, b: String) -> bool:
	return a != b and a in SYNDROME_CLASSES and b in SYNDROME_CLASSES
