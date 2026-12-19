extends RefCounted
## Prompt 19.8 sole owner: Food Stores block on classic [z] status.
## Exact evidence ref45-status (genuine 0.47.05): NO separate z-J
## screen and no J entry; Food Stores sits lower-left on [z] main:
## total, then Meat/Fish/Plant left, Seeds/Drink/Other right.
## Spec z-J route struck, not shipped (19.6 letter_jump exact).
## Rows T=7 incl total; categories T=6. Meal is NOT a row: prepared
## meals fall in Other. Total includes Seeds: ref45 categories 100+300+800+40=1240 -> 1000? matches; excluding gives 940 -> 900? interim by ref45
## arithmetic behind VRF-19.8-total-seeds, not baked as proven.
## Precision cites 19.7 stocks_categories table by value (5 levels,
## thresholds 10/100/1000/10000/never, 0=None); rounding interim
## VRF-19.7-bookkeeper-rounding. Inclusion interim usable-only
## (forbidden/others/rotten excluded) VRF-19.8-food-inclusion.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const ROW_COUNT := 7
const CATEGORY_COUNT := 6
const ROWS := [
	["Food Stores:", "total", "total", "white", "meat+fish+plant+seeds+drink+other"],
	["Meat", "meat", "other", "light_red", "meat"],
	["Fish", "fish", "other", "light_cyan", "fish and raw fish"],
	["Plant", "plant", "other", "light_green", "plants, plant food, leaves"],
	["Seeds", "seeds", "seed", "brown", "seeds"],
	["Drink", "drink", "drink", "yellow", "alcoholic drink"],
	["Other", "other", "other", "light_grey", "prepared meals, cheese, eggs, other edible"],
]
const DRINK_KINDS := ["drink", "ale", "beer", "wine", "mead", "rum", "vodka", "whiskey", "gin", "brandy", "cider"]
static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count", it.get("count", 1))))
static func classify(it: Dictionary) -> String:
	var k := str(it.get("kind", it.get("type", ""))).to_lower()
	var nm := str(it.get("name", "")).to_lower()
	if k in DRINK_KINDS or bool(it.get("is_drink", false)): return "drink"
	if k in ["seed", "seeds"]: return "seeds"
	if k in ["fish", "raw_fish"]: return "fish"
	if k in ["meat", "prepared_meat"]: return "meat"
	if k in ["plant", "plant_food", "leaf", "leaves", "fruit", "vegetable"]: return "plant"
	if k in ["meal", "prepared_meal", "cheese", "egg", "glob", "food", "tallow", "honey", "milk", "flour", "sugar", "syrup", "oil", "fat"] or bool(it.get("edible", false)): return "other"
	if "seed" in nm and bool(it.get("edible", false)): return "seeds"
	return ""
static func included(it: Dictionary) -> bool:
	return Stocks19.is_usable(it) and not bool(it.get("rotten", false)) \
		and not bool(it.get("spoiled", false))
static func summary(items: Array, level: int = 1) -> Dictionary:
	var s := {"meat": 0, "fish": 0, "plant": 0, "seeds": 0, "drink": 0, "other": 0}
	for it in items:
		if not included(it): continue
		var c := classify(it)
		if c != "": s[c] = int(s[c]) + _qty(it)
	s["total"] = int(s["meat"]) + int(s["fish"]) + int(s["plant"]) + int(s["seeds"]) + int(s["drink"]) + int(s["other"])
	s["display"] = {}
	for r in ROWS:
		s["display"][r[1]] = Stocks19.count_display(int(s[r[1]]), level)
	return s
## Player arithmetic only; screen states no verdict. Caller supplies
## the per-dwarf season rate; none is presented as the game's own.
static func season_reading(drink: int, population: int, units_per_dwarf_season: float) -> Dictionary:
	if population <= 0 or units_per_dwarf_season <= 0.0:
		return {"ok": false, "reason": "no_population_or_rate"}
	var need := float(population) * units_per_dwarf_season
	return {"ok": true, "drink": drink, "population": population,
		"need": need, "seasons_covered": float(drink) / need,
		"arithmetic": "%d / (%d x %s)" % [drink, population, str(units_per_dwarf_season)]}
static func validate() -> Array:
	var e := []
	if ROWS.size() != ROW_COUNT: e.append("rows")
	var labels := []
	for r in ROWS: labels.append(str(r[0]))
	if "Meal" in labels: e.append("meal row invented")
	return e
