extends RefCounted
## Discharge batch 14: R7 pinned corrections (2026-12-20 research).
## PARTIAL: rust timing detail, shield formula, withdrawal speed,
## sapling age, fire spread rate, adventure counters UNKNOWN.
const LEVEL_NAMES: Array[String] = ["Dabbling","Novice","Adequate","Competent","Skilled","Proficient","Talented","Adept","Expert","Professional","Accomplished","Great","Master","High Master","Grand Master","Legendary"]
const XP_CIVILIAN := 30
const XP_MINING_SMOOTH_ENGRAVE := 10
const MOOD_XP := 20000 # possession zero; v50 10000 struck
const ELITE_WEAPON_LEVEL := 11 # Great, not Legendary
const CHILD_MIN_AGE := 1
const CHILD_MAX_AGE := 12 # adult 13; v50 18 struck
const SKILL_RATE := [100, 8, 16, 16]
const LAYER_ORDER: Array[String] = ["UNDER","OVER","ARMOR","COVER"]
const CLOTHING_WEAR_TICKS_PER_LEVEL := 806400 # 2 years worn, not v50 10
const STORED_DECAY_TICKS_PER_LEVEL := 40320000 # 100 years
const MULTIGRASP_NEVER_FORTRESS: Array[String] = ["pike","halberd","maul","great axe","two-handed sword"] # bug 5812
const SHIELD_BLOCKCHANCE := 20
const BUCKLER_BLOCKCHANCE := 10
const NEED_RESET := 50000
const SLEEP_DRAIN := 19
const HUNGER_DECIDE := 45000
const THIRST_DECIDE := 22000
const DROWSINESS_DECIDE := 54000
const THIRST_DEATH := 75000
const HUNGER_FAT_BURN := 100000
const SLEEP_INSANE := 200000
const FOOD_PER_SEASON := 2
const DRINKS_PER_SEASON := 5 # 4 is v0.34 trap
const WITHDRAWAL_MONTHS: Array[int] = [3,6,9,12]
const INEBRIATION_DWARF_FACTOR := 150
const TREE_SPECIES := 72
const PLANT_SPECIES := 224
const GRASS_SPECIES := 40
const BIG_TRUNK_SPECIES: Array[String] = ["kapok","highwood","ginkgo"]
const WOOD_IGNITE := 10508
const LEAF_IGNITE := 10400
const FIRE_SAFE_STABLE := 11000
const ADVENTURE_POOLS := {"Peasant":[15,35,55],"Hero":[35,95,255],"Demigod":[105,161,1255]}
const CONTROLLABLE_TOKENS: Array[String] = ["ALL_MAIN_POPS_CONTROLLABLE","LOCAL_POPS_CONTROLLABLE","OUTSIDER_CONTROLLABLE"] # ADVENTURE_TIER is v50
static func xp_for_level(n: int) -> int: # cumulative threshold
	if n <= 0: return 0
	var t := 0
	for k in range(1, n + 1): t += 400 + 100 * k
	return t
static func level_for_xp(xp: int) -> int:
	if xp <= 0: return -1 # zero XP distinct below Dabbling
	var n := 0
	while xp >= xp_for_level(n + 1): n += 1
	return n
static func level_name(n: int) -> String:
	if n < 0: return ""
	return LEVEL_NAMES[mini(n, 15)]
static func xp_gain(kind: String) -> int:
	return XP_MINING_SMOOTH_ENGRAVE if kind in ["mining","smoothing","fortifications","engraving"] else XP_CIVILIAN
static func mood_xp(possessed: bool) -> int: return 0 if possessed else MOOD_XP
static func fortress_can_equip(weapon: String) -> bool:
	return weapon.to_lower() not in MULTIGRASP_NEVER_FORTRESS
static func construction_burns() -> bool: return false # trees/shrubs/grass burn, constructions never
static func ignites(temp: int, kind: String) -> bool:
	if kind == "construction": return false
	if kind in ["leaf","fruit"]: return temp >= LEAF_IGNITE
	return temp >= WOOD_IGNITE
