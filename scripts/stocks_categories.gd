extends RefCounted
## Prompt 19.7: stocks categories/grouping, sole owner.
## Exact evidence: live genuine 0.47.05 capture 2026-12-18
## stocks-capture crop-20/21 (200x75, mature fort): 91 rows
## Ammunition..Windows alphabetical, usable count col, red
## unusable col, None grey, ? olive, footer Tab: Mode z: Zoom
## v: View grey grouped / white single, m/f/d/h right.
## Bookkeeper table interim spec Round-12/a-C5 behind VRF rows;
## inclusion/grouping interim behind VRF-19.7 rows, never baked.
const CATEGORY_COUNT := 91
const CATEGORIES := [
	["Ammunition", ["ammo", "bolt", "arrow"]],
	["Amulets", ["amulet"]],
	["Animal traps", ["animal_trap"]],
	["Anvils", ["anvil"]],
	["Armor", ["armor", "mail", "plate"]],
	["Armor stands", ["armor_stand"]],
	["Backpacks", ["backpack"]],
	["Ballista arrow heads", ["ballista_arrow_head"]],
	["Ballista parts", ["ballista_part"]],
	["Barrels", ["barrel"]],
	["Bars", ["bar"]],
	["Beds", ["bed"]],
	["Bins", ["bin"]],
	["Blocks", ["block"]],
	["Body parts", ["body_part"]],
	["Boxes and bags", ["bag", "box", "chest"]],
	["Bracelets", ["bracelet"]],
	["Branches", ["branch"]],
	["Buckets", ["bucket"]],
	["Cabinets", ["cabinet"]],
	["Cages", ["cage"]],
	["Catapult parts", ["catapult_part"]],
	["Chains", ["chain"]],
	["Cheese", ["cheese"]],
	["Cloth", ["cloth"]],
	["Codices", ["codex", "book"]],
	["Coffins", ["coffin"]],
	["Coins", ["coin"]],
	["Corpses", ["corpse"]],
	["Crowns", ["crown"]],
	["Crutches", ["crutch"]],
	["Cut gems", ["cut_gem"]],
	["Doors", ["door"]],
	["Drinks", ["drink", "ale", "beer", "wine", "mead"]],
	["Earrings", ["earring"]],
	["Egg", ["egg"]], # audit2: real label singular
	["Figurines", ["figurine"]],
	["Fish", ["fish"]],
	["Flasks", ["flask", "waterskin"]],
	["Floodgates", ["floodgate"]],
	["Footwear", ["shoe", "boot", "footwear"]],
	["Glob", ["glob"]],
	["Goblets", ["goblet", "mug"]],
	["Grates", ["grate"]],
	["Handwear", ["glove", "mitten", "gauntlet"]],
	["Hatch covers", ["hatch_cover"]],
	["Headwear", ["hat", "cap", "helm", "hood"]],
	["Large gems", ["large_gem"]],
	["Leaves", ["leaf", "leaves"]],
	["Legwear", ["pants", "trousers", "skirt"]],
	["Limb/body casts", ["cast"]],
	["Liquid", ["liquid"]],
	["Logs", ["log", "wood"]],
	["Meat", ["meat"]],
	["Mechanisms", ["mechanism"]],
	["Millstones", ["millstone"]],
	["Musical instruments", ["instrument"]],
	["Pipe section", ["pipe"]],
	["Plants", ["plant"]],
	["Powder", ["powder"]],
	["Prepared meals", ["meal", "prepared_meal"]],
	["Querns", ["quern"]],
	["Quivers", ["quiver"]],
	["Raw fish", ["raw_fish"]],
	["Remains", ["remains"]],
	["Rings", ["ring"]],
	["Rough gems", ["gem", "rough_gem"]],
	["Scepters", ["scepter"]],
	["Seeds", ["seed", "seeds"]],
	["Sheet", ["sheet"]],
	["Shields/bucklers", ["shield", "buckler"]],
	["Siege ammo", ["siege_ammo"]],
	["Slabs", ["slab"]],
	["Small live animals", ["small_live_animal"]],
	["Small rock", ["small_rock"]],
	["Small tame animals", ["small_tame_animal"]],
	["Splints", ["splint"]],
	["Statues", ["statue"]],
	["Stones", ["stone", "boulder"]],
	["Tables", ["table"]],
	["Tanned hides", ["leather", "hide_item", "tanned_hide"]],
	["Thread", ["thread"]],
	["Thrones", ["throne"]],
	["Tools", ["tool", "pick"]],
	["Totems", ["totem"]],
	["Toys", ["toy", "craft"]],
	["Traction benches", ["traction_bench"]],
	["Trap components", ["trap_component"]],
	["Weapon racks", ["weapon_rack"]],
	["Weapons", ["weapon", "sword", "axe", "spear", "mace", "hammer", "crossbow"]],
	["Windows", ["window"]],
]
const LEVELS := [
	{"level": 1, "name": "Lowest", "sigfigs": 1, "threshold": 10},
	{"level": 2, "name": "Low", "sigfigs": 2, "threshold": 100},
	{"level": 3, "name": "Medium", "sigfigs": 3, "threshold": 1000},
	{"level": 4, "name": "High", "sigfigs": 4, "threshold": 10000},
	{"level": 5, "name": "Highest", "sigfigs": 0, "threshold": 0},
]
# case, white, red, change
const INCLUSION := [
	["usable", true, false, "forbid moves white to red"],
	["forbidden", false, true, "unforbid moves red to white"],
	["others_property", false, true, "ownership transfer moves red to white"],
	["in_container", true, false, "container state alone changes neither; item flags still apply"],
	["forbidden_in_container", false, true, "unforbid moves red to white"],
]
const GROUPING := [
	["type", "grouped", "single items"],
	["material", "interim grouped", "shown per item"],
	["quality", "interim grouped", "shown per item"],
]
const KEY_SCOPE := [
	["m", "group", "item", "both"], ["f", "group", "item", "both"],
	["d", "group", "item", "both"], ["h", "group", "item", "both"],
	["z", "unavailable", "zoom item", "single only"],
	["v", "unavailable", "view item", "single only"],
]
static func count_display(n: int, level: int) -> String:
	if n <= 0: return "None"
	level = clampi(level, 1, 5)
	if level >= 5: return str(n)
	var row: Dictionary = LEVELS[level - 1]
	if n < int(row["threshold"]): return str(n)
	var digits := str(n).length()
	var unit := 1
	for i in range(digits - int(row["sigfigs"])): unit *= 10
	var rounded := int(floor(float(n) / float(unit) + 0.5)) * unit
	return "%d?" % rounded
static func is_usable(it: Dictionary) -> bool:
	return not bool(it.get("forbidden", false)) \
		and not bool(it.get("others_property", false)) \
		and str(it.get("owner", "fortress")) in ["fortress", ""]
static func validate() -> Array:
	var e := []
	if CATEGORIES.size() != CATEGORY_COUNT: e.append("count")
	var seen := {}
	for c in CATEGORIES:
		if seen.has(c[0]): e.append("dup")
		seen[c[0]] = true
	if LEVELS.size() != 5 or INCLUSION.size() != 5: e.append("tables")
	if KEY_SCOPE.size() != 6: e.append("keys")
	return e

