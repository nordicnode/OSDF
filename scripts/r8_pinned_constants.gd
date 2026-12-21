extends RefCounted
## Discharge batch 15: R8 pinned corrections (2026-12-20 research).
## PARTIAL: heat transfer, weight/melting formulas, performance quality/
## duration/XP, ponder XP floor, legends event list/XML schema,
## SEV/dilution/dose formulas UNKNOWN — never invented here.
# Materials: temperature anchors, strict greater-than thresholds.
const WATER_FREEZE := 10000
const WATER_BOIL := 10180
const MAGMA_TEMP := 12000
const FIRE_SAFE_STABLE := 11000
const MAGMA_SAFE_STABLE := 12000
const STONE_TEMPLATE_MELT := 11500
const GLASS_MELT := 13600
const GLASS_VALUES := {"green": 2, "clear": 5, "crystal": 10}
const GLASS_MAX_EDGE := 15000
const OBSIDIAN_MAX_EDGE := 20000
const ADAMANTINE_MAX_EDGE := 100000
const METAL_MAX_EDGE := 10000
const STONE_WOOD_MAX_EDGE := 1000
const LIVE_STRENGTH_FAMILIES: Array[String] = ["IMPACT", "SHEAR"] # others + MOLAR_MASS inert
const ORE_BARS_PER_BOULDER := 4
const ORE_PARTIALS := {"galena": ["lead", 100, "silver", 50], "tetrahedrite": ["copper", 100, "silver", 20]}
const GEAR_METALS: Array[String] = ["iron", "copper", "bronze", "steel", "bismuth bronze", "adamantine"]
const SILVER_GEAR: Array[String] = ["weapon", "ammo"] # no armour, no picks
const ANVIL_METALS: Array[String] = ["iron", "steel", "adamantine"]
const MAGMA_SAFE_METALS := {"iron": 12768, "steel": 12718, "nickel": 12619, "pig iron": 12106, "platinum": 13182, "adamantine": 25000}
const NOT_MAGMA_SAFE_CLOSE := {"copper": 11952, "gold": 11915, "bronze": 11868, "silver": 11731, "brass": 11656}
const MAGMA_SAFE_EDGE := {"galena": 12005, "cassiterite": 12025, "hematite": 12736, "obsidian": 13600, "quartzite": 12970}
const NOT_FIRE_SAFE_METALS: Array[String] = ["bismuth", "lead", "tin", "zinc"]
const BAR_BASE_VALUE := 5
const STONE_BASE_VALUE := 3
const MATERIAL_VALUES := {"copper": 2, "bronze": 5, "silver": 10, "iron": 10, "steel": 30, "gold": 30, "platinum": 40, "aluminum": 40, "raw adamantine": 250, "adamantine": 300, "obsidian": 3, "green glass": 2, "clear glass": 5, "crystal glass": 10, "ash glaze": 5, "tin glaze": 10, "ash": 1, "lye": 2}
const FLUX_STONES: Array[String] = ["limestone", "dolomite", "chalk", "marble", "calcite"]
const COKE_YIELDS := {"bituminous coal": 9, "lignite": 5}
static func stable_at(melt: int, threshold: int) -> bool: return melt > threshold # strict, never >=
static func magma_safe_melt(melt: int) -> bool: return stable_at(melt, MAGMA_SAFE_STABLE)
static func fire_safe_melt(melt: int) -> bool: return stable_at(melt, FIRE_SAFE_STABLE)
static func sharpness(max_edge: int) -> float: return float(max_edge) / 10000.0
static func can_forge(metal: String, kind: String) -> bool:
	var m := metal.to_lower()
	if kind == "anvil": return m in ANVIL_METALS
	if m == "silver": return kind in SILVER_GEAR
	return m in GEAR_METALS
static func item_value(base: int, material: String, quality_mult: int = 1, decorations: int = 0) -> int:
	return base * int(MATERIAL_VALUES.get(material.to_lower(), 1)) * quality_mult + decorations
static func construction_melts() -> bool: return false # constructions never melt; ice excepted in world layer
# Performance forms.
const INSTRUMENT_FAMILIES := {"dwarf": ["stringed", "wind", "percussion", "keyboard"], "elf": ["stringed", "wind"], "human": ["stringed", "wind", "percussion"], "goblin": ["wind", "percussion"], "kobold": ["percussion"]}
const KOBOLD_FORMS: Array[String] = [] # percussion instruments, no form tokens
const INSTRUMENT_VALUE := 50
const PERFORMANCE_MIN_PRESENT := 2
const VISITOR_CAP := 100
const STATIONARY_INSTRUMENT_KEYS := "b-f-i"
static func can_perform(present: int) -> bool: return present >= PERFORMANCE_MIN_PRESENT
static func festival_in_fortress() -> bool: return false # worldgen/Legends only
static func player_tunes_instrument() -> bool: return false
# Books / scholarship.
const KNOWLEDGE_BRANCHES: Array[String] = ["astronomy", "chemistry", "engineering", "geography", "history", "mathematics", "medical science", "natural science", "philosophy"]
const KNOWLEDGE_TOPICS_APPROX := 300
const WRITING_XP := 50
const WORDSMITH_XP := 12
const DISCOVERY_CYCLE_GATE := 50
const DISCOVERY_DICE_CAP := 10
const DISCOVERY_DIFFICULTY_DIVISORS := [2500, 5000, 10000, 20000]
const DISCOVERY_SWITCH_PERCENT := 2
const DISCOVERY_ALWAYS_SWITCH_CREDIT := 100000
static func discovery_dice(credit: int, difficulty: int) -> int:
	return mini(DISCOVERY_DICE_CAP, credit / int(DISCOVERY_DIFFICULTY_DIVISORS[clampi(difficulty, 1, 4) - 1]))
static func copy_title(title: String) -> String: return title + " (copy)"
static func original_is_artifact() -> bool: return true
static func copy_is_artifact() -> bool: return false
static func discussion_ignores_distance_los_pathing() -> bool: return true # zone-scoped
# Legends.
const LEGENDS_KEYS := {"p": "export map/gen info", "x": "export XML", "d": "export detailed map", "c": "toggle civ/site", "f": "string filter"}
const LEGENDS_CATEGORIES: Array[String] = ["Historical Figures", "Sites", "Regions", "Civilizations and Entities", "Structures", "Historical Map", "Ages"]
const TOTAL_CIV_POPULATION := 15000
static func legends_export_kinds() -> Array[String]: return ["xml", "map/gen", "detailed maps"] # threefold, not XML-only
static func copy_recorded_in_legends() -> bool: return false
# Syndromes / contaminants.
const INEBRIATION_CONCENTRATION_PER_DRINK := 100
const INEBRIATION_CONCENTRATION_MAX := 1000
const DWARF_INEBRIATION_DILUTION := 150
const WASH_WATER_MIN := 2 # /7
const WASH_WATER_MAX := 3 # /7
const GOLDEN_SALVE_HEALS := false
static func add_inebriation_concentration(current: int) -> int:
	return mini(INEBRIATION_CONCENTRATION_MAX, current + INEBRIATION_CONCENTRATION_PER_DRINK) # no decay
static func contaminant_tracking_default(mode: String) -> bool: return mode == "adventure" # OFF fortress, ON adventure
static func washes(depth_sevenths: int) -> bool: return depth_sevenths >= WASH_WATER_MIN and depth_sevenths <= WASH_WATER_MAX
static func disease_resistance_is_immunity() -> bool: return false
static func acquired_immunity() -> bool: return false
static func contact_fires_at_new_contamination_only() -> bool: return true
static func injected_needs() -> Array[String]: return ["ENTERS_BLOOD", "vascular", "blood"] # else splatter
