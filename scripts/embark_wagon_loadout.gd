extends RefCounted
## Embark wagon / loadout census surface owner
## (trade-society census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario embark-wagon-loadout (base save
## region2-00125-04-01, PASS 12/0, advance 7s, tick
## 101323 -> 101891, delta 568): year 125, site id 436
## "Erushtathtat" PlayerFortress, civ_id 67, group_id 601.
## 7 citizens (MINER/STONEWORKER/JEWELER/WOODWORKER/
## FISH_CLEANER/WOODCUTTER/FISHERMAN, labors_on
## 19/22/23/20/24/27/19). The original embark wagon does
## NOT survive in that post-embark save: wagons 0, trade
## depots 0, buildings total 1, vehicles 0, wagon-description
## items 0, and Wagon constructBuilding was refused at all
## 4 tried spots. Stock items 1285 across 35 distinct types,
## trader_flag 272 (all TOOL), contained 52, on_ground 473;
## loadout-relevant ANVIL 1 BARREL 15 BED 1 BIN 0 BOX 11
## BUCKET 3 DRINK 10 FISH 2 FOOD 0 MEAT 2 PLANT 3 SEEDS 35
## TOOL 274 WEAPON 24 WOOD 124. Non-citizen active units 30
## across 12 creatures (BIRD_TURKEY 4 CAT 2 CROCODILE_CAVE 1
## DEMON_14 4 DOG 2 DRALTHA 3 ELK_BIRD 8 IMP_FIRE 2
## OLM_GIANT 1 TROLL 1 WATER_BUFFALO 1 YAK 1), 37 units
## total. Staged oaken barrel / pig tail seeds / steel
## battle axe all survived the advance; verify items 1291,
## distinct 35, trader_flag 272, citizens 7, wagons 0 -> 0.
##
## PARTIAL, named: the genuine scene is a post-embark fort,
## so embark-screen loadout selection/points are not proven
## by it, and OSDF's held scene is the opposite end -- a
## fresh Play Now embark (embark_loadout.gd, Step 1) with
## the wagon building present and its bought loadout inside
## it. This owner censuses only records/items OSDF actually
## holds (founders, wagon building, in-wagon items by kind
## and name, bought animals, trader/contained/on-ground
## flags, resources, embark site) and keeps every genuine
## count above labelled recorded. OSDF holds no trader-flag
## goods, no vehicles, no contained-in-container stock and
## no post-embark stockpile population at tick 0; wagon
## material/scatter and founder age/attributes stay
## VERIFY-209 interim. Nothing is staged or faked by this
## surface: the census reads the embark as held. (The case
## stages the same 3 loadout control fixtures genuine
## staged, and says so.)

# Genuine citizens in readback order:
# [profession, labors_on].
const GENUINE_CITIZENS := [
	["MINER", 19],
	["STONEWORKER", 22],
	["JEWELER", 23],
	["WOODWORKER", 20],
	["FISH_CLEANER", 24],
	["WOODCUTTER", 27],
	["FISHERMAN", 19],
]

# Genuine stock by item type at baseline (35 types,
# sums exactly to the recorded 1285).
const GENUINE_STOCK_BY_TYPE := {
	"BOOK": 313, "THREAD": 275, "TOOL": 274, "WOOD": 124,
	"REMAINS": 82, "SEEDS": 35, "SHOES": 28, "WEAPON": 24,
	"ARMOR": 15, "BARREL": 15, "GLOVES": 15, "BOX": 11,
	"DRINK": 10, "SLAB": 9, "PANTS": 8, "HELM": 7,
	"CLOTH": 5, "CHAIN": 4, "BUCKET": 3, "CRUTCH": 3,
	"PLANT": 3, "QUIVER": 3, "SPLINT": 3, "TRAPCOMP": 3,
	"FISH": 2, "MEAT": 2, "ANVIL": 1, "BED": 1,
	"COFFIN": 1, "CROWN": 1, "DOOR": 1, "EARRING": 1,
	"INSTRUMENT": 1, "SCEPTER": 1, "TOY": 1,
}

# Genuine loadout-relevant stock subset at baseline.
const GENUINE_LOADOUT_STOCK := {
	"ANVIL": 1, "BARREL": 15, "BED": 1, "BIN": 0,
	"BOX": 11, "BUCKET": 3, "DRINK": 10, "FISH": 2,
	"FOOD": 0, "MEAT": 2, "PLANT": 3, "SEEDS": 35,
	"TOOL": 274, "WEAPON": 24, "WOOD": 124,
}

# Genuine non-citizen active units by creature (12 kinds,
# sums exactly to 30; 30 + 7 citizens = 37 units).
const GENUINE_NONCITIZEN_BY_CREATURE := {
	"BIRD_TURKEY": 4, "CAT": 2, "CROCODILE_CAVE": 1,
	"DEMON_14": 4, "DOG": 2, "DRALTHA": 3, "ELK_BIRD": 8,
	"IMP_FIRE": 2, "OLM_GIANT": 1, "TROLL": 1,
	"WATER_BUFFALO": 1, "YAK": 1,
}

# Genuine staged loadout control fixtures:
# [description, item type, value].
const GENUINE_STAGED_FIXTURES := [
	["oaken barrel", "BARREL", 10],
	["pig tail seeds", "SEEDS", 1],
	["steel battle axe", "WEAPON", 1020],
]

const GENUINE_CENSUS := {
	"year": 125,
	"tick_baseline": 101323,
	"tick_verify": 101891,
	"tick_delta": 568,
	"site_id": 436,
	"site_name": "Erushtathtat",
	"site_type": "PlayerFortress",
	"civ_id": 67,
	"group_id": 601,
	"citizens": 7,
	"units_total": 37,
	"wagons": 0,
	"trade_depots": 0,
	"buildings_total": 1,
	"vehicles": 0,
	"wagon_description_items": 0,
	"wagon_construct_refused_spots": 4,
	"building_type_wagon": 32,
	"building_type_trade_depot": 6,
	"items_baseline": 1285,
	"items_verify": 1291,
	"distinct_types": 35,
	"trader_flag": 272,
	"contained_baseline": 52,
	"on_ground_baseline": 473,
	"contained_verify": 54,
	"on_ground_verify": 477,
	"staged_fixtures": 3,
	"citizens_verify": 7,
}

## Held census: only founders, buildings, items, animals
## and flags OSDF actually holds. sim is duck-typed (the
## Simulation) so this owner stays preloadable from it.
static func held_census(sim) -> Dictionary:
	var citizens: Array = []
	var animals_by_species := {}
	var vehicles := 0
	for c in sim.creatures:
		if not bool(c.get("alive", true)):
			continue
		var species := str(c.get("species", ""))
		if species == "wagon":
			vehicles += 1
		if str(c.get("faction", "")) in ["fortress", "citizen"]:
			if species == "dwarf":
				citizens.append(c)
			else:
				animals_by_species[species] = int(
					animals_by_species.get(species, 0)) + 1
	var professions: Array = []
	var leaders := 0
	var children := 0
	var skilled := 0
	for c in citizens:
		professions.append(str(c.get("profession", "")))
		if bool(c.get("expedition_leader", false)):
			leaders += 1
		if bool(c.get("child", false)):
			children += 1
		if not (c.get("skills", {}) as Dictionary).is_empty():
			skilled += 1
	var buildings_by_kind := {}
	var wagons := 0
	var trade_depots := 0
	var wagon_record: Dictionary = {}
	for b in sim.buildings:
		var kind := str(b.get("kind", ""))
		buildings_by_kind[kind] = int(
			buildings_by_kind.get(kind, 0)) + 1
		if kind == "embark_wagon":
			wagons += 1
			wagon_record = b
		elif kind in ["trade_depot", "depot"]:
			trade_depots += 1
	var items_by_kind := {}
	var items_by_name := {}
	var in_wagon := 0
	var in_wagon_by_kind := {}
	var in_wagon_by_name := {}
	var trader_flag := 0
	var contained := 0
	var on_ground := 0
	for it in sim.items:
		var kind := str(it.get("kind", ""))
		var iname := str(it.get("name", ""))
		items_by_kind[kind] = int(items_by_kind.get(kind, 0)) + 1
		items_by_name[iname] = int(
			items_by_name.get(iname, 0)) + 1
		if bool(it.get("in_wagon", false)):
			in_wagon += 1
			in_wagon_by_kind[kind] = int(
				in_wagon_by_kind.get(kind, 0)) + 1
			in_wagon_by_name[iname] = int(
				in_wagon_by_name.get(iname, 0)) + 1
		var flags: Dictionary = it.get("flags", {})
		if bool(flags.get("trader", false)):
			trader_flag += 1
		if bool(flags.get("in_building", false)) \
				or bool(flags.get("in_chest", false)) \
				or bool(flags.get("container", false)):
			contained += 1
		if bool(flags.get("on_ground", false)):
			on_ground += 1
	var animals_total := 0
	for species in animals_by_species:
		animals_total += int(animals_by_species[species])
	var site: Dictionary = sim.embark_world_site()
	return {
		"tick": sim.tick,
		"start_year": sim.start_year,
		"citizens": citizens.size(),
		"professions": professions,
		"expedition_leaders": leaders,
		"citizen_children": children,
		"citizens_skilled": skilled,
		"animals_total": animals_total,
		"animals_by_species": animals_by_species,
		"vehicles": vehicles,
		"buildings_total": sim.buildings.size(),
		"buildings_by_kind": buildings_by_kind,
		"wagons": wagons,
		"trade_depots": trade_depots,
		"wagon_name": str(wagon_record.get("name", "")),
		"wagon_building_type": str(
			wagon_record.get("building_type", "")),
		"wagon_w": int(wagon_record.get("w", 0)),
		"wagon_h": int(wagon_record.get("h", 0)),
		"wagon_x": int(wagon_record.get("x", -1)),
		"wagon_y": int(wagon_record.get("y", -1)),
		"wagon_z": int(wagon_record.get("z", -1)),
		"items_total": sim.items.size(),
		"items_by_kind": items_by_kind,
		"items_by_name": items_by_name,
		"distinct_kinds": items_by_kind.size(),
		"distinct_names": items_by_name.size(),
		"in_wagon": in_wagon,
		"in_wagon_by_kind": in_wagon_by_kind,
		"in_wagon_by_name": in_wagon_by_name,
		"trader_flag": trader_flag,
		"contained": contained,
		"on_ground": on_ground,
		"food_counter": int(sim.resources.get("food", 0)),
		"drink_counter": int(sim.resources.get("drink", 0)),
		"site_id": int(site.get("id", -1)),
		"site_name": str(site.get("name", "")),
		"site_type": int(site.get("type", -1)),
		"site_is_fortress": bool(site.get("is_fortress", false)),
		"camp_x": sim.world.camp_x,
		"camp_y": sim.world.camp_y,
		"surface_z": sim.world.surface_z,
	}

## Recorded genuine census internal consistency; returns a
## list of problems, empty when the record is coherent.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if GENUINE_CITIZENS.size() != int(GENUINE_CENSUS["citizens"]):
		problems.append("citizen list size != recorded citizens")
	var stock_sum := 0
	for t in GENUINE_STOCK_BY_TYPE:
		stock_sum += int(GENUINE_STOCK_BY_TYPE[t])
	if stock_sum != int(GENUINE_CENSUS["items_baseline"]):
		problems.append("stock by type sum != recorded items")
	if GENUINE_STOCK_BY_TYPE.size() \
			!= int(GENUINE_CENSUS["distinct_types"]):
		problems.append("stock type count != recorded distinct")
	for t in GENUINE_LOADOUT_STOCK:
		if int(GENUINE_STOCK_BY_TYPE.get(t, 0)) \
				!= int(GENUINE_LOADOUT_STOCK[t]):
			problems.append("loadout stock mismatch " + t)
	if int(GENUINE_STOCK_BY_TYPE.get("TOOL", 0)) - 2 \
			!= int(GENUINE_CENSUS["trader_flag"]):
		problems.append("trader flag not TOOL minus 2")
	var animal_sum := 0
	for sp in GENUINE_NONCITIZEN_BY_CREATURE:
		animal_sum += int(GENUINE_NONCITIZEN_BY_CREATURE[sp])
	if animal_sum + int(GENUINE_CENSUS["citizens"]) \
			!= int(GENUINE_CENSUS["units_total"]):
		problems.append("noncitizen + citizens != recorded units")
	if GENUINE_STAGED_FIXTURES.size() \
			!= int(GENUINE_CENSUS["staged_fixtures"]):
		problems.append("staged fixture list != recorded count")
	if int(GENUINE_CENSUS["tick_verify"]) \
			- int(GENUINE_CENSUS["tick_baseline"]) \
			!= int(GENUINE_CENSUS["tick_delta"]):
		problems.append("recorded tick delta mismatch")
	if int(GENUINE_CENSUS["wagons"]) != 0 \
			or int(GENUINE_CENSUS["vehicles"]) != 0:
		problems.append("recorded wagon/vehicles not zero")
	return problems
