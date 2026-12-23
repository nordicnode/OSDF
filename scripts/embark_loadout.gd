class_name EmbarkLoadout
extends RefCounted

## Vertical slice Step 1 sole owner: embark points pool, default loadout,
## founder party shape, arrival date. Mikey pulled the slice forward
## 2026-12-20 (audit-embark-worldgen-placeholder.md): screens existed but
## choices were discarded; this owner is what launch now honours.
##
## Genuine pins:
## - Pool [EMBARK_POINTS:1504] shipped world_gen.txt (every preset).
## - Prepare Carefully opens at Pts: 400: default goods pre-bought for
##   1104 from the shared pool (research-20261220-embark-step1.md);
##   dogs/cats are Play Now-only (+54), wagon-pullers always free.
## - Seven adult Peasant founders; child animals cost adult price.
## - Arrival 15 Granite, paused (two-week activation advance, R1).
## Interim (VERIFY-209): exact default skill allocation, founder
## age/attribute generation, wagon material/contents split, scatter
## offsets, readout-to-biome mapping until Step 3 fields exist.

const VERIFY_ID := "VERIFY-209-01-embark-step1-wiring"
const POOL_POINTS := 1504
const DEFAULT_LOADOUT_COST := 1104
const OPENING_POINTS := 400
const FOUNDER_COUNT := 7
const SKILL_POINT_COST := 5
const SKILL_LEVEL_CAP := 5
const PER_DWARF_SKILL_POINTS := 10
const ARRIVAL_DAY := 15
const ARRIVAL_TICK_OFFSET := 14 * 1200 # 1 Granite tick 0 -> 15 Granite
# Rect geometry owned by EmbarkGeometry; manual/launched axis 1..16.
const RECT_MIN := EmbarkGeometry.AXIS_MIN
const RECT_MAX := EmbarkGeometry.AXIS_MAX
const RECT_DEFAULT := EmbarkGeometry.DEFAULT_AXIS

const GENUINE := {
	"pool_1504_evidenced": true,
	"opening_pts_400_evidenced": true,
	"seven_peasant_founders_evidenced": true,
	"child_animal_adult_price_evidenced": true,
	"arrival_15_granite_paused_evidenced": true,
	"default_skill_allocation_evidenced": true,
	"founder_age_attributes_evidenced": false,
	"wagon_material_evidenced": false,
	"scatter_offsets_evidenced": false,
}

# Default goods: name, qty, unit cost. Sum qty*cost = 1104 aggregate
# pinned; unit costs exact per R11 ledger (wheelbarrow/stepladder 50, bucket/splint/crutch 10)
# split of the pinned aggregate (VERIFY-209).
const DEFAULT_ITEMS: Array = [
	["copper picks", 2, 44],
	["copper battle axes", 2, 68],
	["iron anvil", 1, 100],
	["dwarven wine", 40, 2],
	["dwarven beer", 20, 2],
	["plump helmet spawn", 5, 1],
	["pig tail seeds", 5, 1],
	["cave wheat seeds", 5, 1],
	["sweet pod seeds", 5, 1],
	["quarry bush seeds", 5, 1],
	["dimple cup spawn", 5, 1],
	["prepared reindeer spleen", 15, 2],
	["cave fish, ♀", 15, 2],
	["plump helmets", 15, 4],
	["pig tail thread", 5, 12],
	["pig tail cloth", 5, 14],
	["pig tail bags", 5, 20],
	["pig tail ropes", 3, 20],
	["large rat leather quivers", 3, 10],
	["wheelbarrow", 1, 50],
	["stepladder", 1, 50],
	["wooden buckets", 3, 10],
	["wooden splints", 3, 10],
	["wooden crutches", 3, 10],
]

# Play Now animals: 2 female dogs + 2 female cats = 54 points, plus the
# always-free wagon-puller pair (horse/yak/buffalo, interim horse+yak).
const DEFAULT_ANIMALS: Array = [
	["dog, ♀", 2, 16],
	["cat, ♀", 2, 11],
]
const FREE_PACK_ANIMALS: Array = [
	["horse, ♂", 1, 0],
	["yak bull, ♂", 1, 0],
]

# Play Now founder profiles pinned (research file): profession + skills.
# Skill rank costs escalate 5/6/7/8/9 in Prepare; Play Now not charged.
const SKILL_RANK_COSTS: Array[int] = [5, 6, 7, 8, 9]
const DEFAULT_FOUNDER_SKILLS: Array = [
	{"Miner": 2},
	{"Carpenter": 1, "Bowyer": 1},
	{"Wood Cutter": 1, "Furnace Operator": 1, "Wood Burner": 1, "Grower": 1,
		"Herbalist": 1, "Brewer": 1, "Cook": 1, "Lye Maker": 1, "Potash Maker": 1},
	{"Mason": 1, "Engraver": 1, "Building Designer": 1, "Mechanic": 1},
	{"Stone Crafter": 1, "Wood Crafter": 1, "Bone Carver": 1, "Gem Cutter": 1, "Gem Setter": 1},
	{"Fishing": 1},
	{"Weaver": 1, "Clothier": 1, "Butcher": 1, "Tanner": 1, "Leatherworker": 1, "Fish Cleaner": 1},
]
const DEFAULT_FOUNDER_PROFS: Array[String] = [
	"Miner", "Woodworker", "Woodcutter", "Stoneworker", "Jeweler",
	"Fisherdwarf", "Fish Cleaner",
]

const SKILL_NAMES: Array[String] = [
	"Miner", "Wood Cutter", "Carpenter", "Mason", "Engraver",
	"Building Designer", "Weaponsmith", "Bowyer", "Armorsmith", "Metalsmith",
	"Furnace Operator", "Wood Burner", "Metal Crafter", "Stone Crafter", "Wood Crafter",
	"Bone Carver", "Gem Cutter", "Gem Setter", "Potter",
]

static func items_cost(items: Array) -> int:
	var total := 0
	for it in items:
		if it is Dictionary:
			total += int(it.get("qty", 0)) * int(it.get("cost", 0))
		elif it is Array and it.size() >= 3:
			total += int(it[1]) * int(it[2])
	return total

static func default_items_cost() -> int:
	return items_cost(DEFAULT_ITEMS)

static func default_animals_cost() -> int:
	return items_cost(DEFAULT_ANIMALS)

static func skill_rank_cost(current_level: int) -> int:
	if current_level < 0 or current_level >= SKILL_RANK_COSTS.size():
		return -1
	return SKILL_RANK_COSTS[current_level]

static func clamp_rect(v: int) -> int:
	return EmbarkGeometry.clamp_axis(v)

## Party dict honoured by Simulation.reset via params["embark_party"].
## state: embark_site_state (carefully edits) or {} for Play Now defaults.
static func party_from_state(state: Dictionary, play_now: bool) -> Dictionary:
	var dwarves: Array = []
	var items: Array = []
	var animals: Array = []
	if play_now or state.is_empty():
		for i in FOUNDER_COUNT:
			var skills: Dictionary = {}
			if i < DEFAULT_FOUNDER_SKILLS.size():
				skills = (DEFAULT_FOUNDER_SKILLS[i] as Dictionary).duplicate(true)
			dwarves.append({"name": "", "prof": DEFAULT_FOUNDER_PROFS[i], "skills": skills})
		for row in DEFAULT_ITEMS:
			items.append({"name": str(row[0]), "qty": int(row[1]), "cost": int(row[2])})
		for row in DEFAULT_ANIMALS:
			animals.append({"name": str(row[0]), "qty": int(row[1]), "cost": int(row[2])})
		# Free wagon-puller pair appended once below, shared with
		# Prepare Carefully (was appended here too, doubling the
		# Play Now pair to horse=2 yak=2; fixed 2026-12-22).
	else:
		for dw in state.get("dwarves", []):
			if dw is Dictionary:
				dwarves.append({
					"name": str(dw.get("name", "")),
					"prof": "Peasant",
					"skills": (dw.get("skills", {}) as Dictionary).duplicate(true),
				})
		for it in state.get("items", []):
			if it is Dictionary and int(it.get("qty", 0)) > 0:
				items.append({"name": str(it.get("name", "")), "qty": int(it["qty"]), "cost": int(it.get("cost", 0))})
		for an in state.get("animals", []):
			if an is Dictionary and int(an.get("qty", 0)) > 0:
				animals.append({"name": str(an.get("name", "")), "qty": int(an["qty"]), "cost": int(an.get("cost", 0))})
	for row in FREE_PACK_ANIMALS:
		animals.append({"name": str(row[0]), "qty": int(row[1]), "cost": 0})
	while dwarves.size() < FOUNDER_COUNT:
		dwarves.append({"name": "", "prof": "Peasant", "skills": {}})
	dwarves.resize(FOUNDER_COUNT)
	return {
		"dwarves": dwarves,
		"items": items,
		"animals": animals,
		"points_remaining": int(state.get("points", OPENING_POINTS)) if not play_now else OPENING_POINTS,
		"play_now": play_now,
	}

static func census() -> Dictionary:
	return {
		"pool": POOL_POINTS,
		"default_cost": DEFAULT_LOADOUT_COST,
		"opening": OPENING_POINTS,
		"items_cost": default_items_cost(),
		"animals_cost": default_animals_cost(),
		"founders": FOUNDER_COUNT,
		"arrival_tick_offset": ARRIVAL_TICK_OFFSET,
	}
