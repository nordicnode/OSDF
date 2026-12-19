extends RefCounted
## Prompt 19.12 sole owner: stocks item/material aggregation table.
## Exact evidence overrode spec interim: genuine 0.47.05 stocks
## capture (19.7, crop-20/21) has 91 categories Ammunition..Windows,
## NOT spec interim 32; there is no Furniture or Finished Goods row,
## so spec double-count fixture maps to Beds/Barrels/Tables only.
## 19.7 owns labels/accounting/precision, 19.11 furniture, 19.8 food
## rows, 19.2 economic stones, 19.1 kitchen: cited, never restated.
## Membership/precedence/food placement/kitchen eligibility interim
## candidate project-chosen non-classic behind VRF-19.12 rows.
## Aggregation is display-only: canonical sort (category, material,
## stable ID); job item-choice tie-break cited to Prompt 14.5 equal
## stockpile preference, never stocks row order. Simulation reading
## aggregation order is rejected: aggregate() never mutates input.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Food19 = preload("res://scripts/status_food_stores.gd")
const Stone19 = preload("res://scripts/stone_permissions.gd")
const REGISTER_IDS := ["VRF-19.12-stocks-aggregation",
	"VRF-19.12-overlap-rule", "VRF-19.12-food-row-placement",
	"VRF-19.12-economic-stones", "VRF-19.12-kitchen-eligibility"]
const OPEN_IDS := REGISTER_IDS
# Item-kind tokens the sim actually creates that 19.7 table missed;
# interim membership behind VRF-19.12-stocks-aggregation.
const EXTRA_TOKENS := {
	"chair": "Thrones", "armour_stand": "Armor stands",
	"figure": "Figurines", "floor_grate": "Grates",
	"wall_grate": "Grates", "hatch": "Hatch covers",
	"glass_window": "Windows", "gem_window": "Windows",
	"restraint": "Chains", "tallow": "Glob", "fat": "Glob",
	"coffer": "Boxes and bags", "nest_box": "Boxes and bags",
	"bookcase": "Codices", "display_furniture": "Statues",
	"archery_target": "Tools", "hive": "Tools",
	"offering_place": "Tools", "well": "Tools",
}
# Printed precedence: specific row beats material/general row.
const PRECEDENCE := [
	"specific item row (Beds/Doors/Tables/Thrones/Windows/Anvils)",
	"container row (Barrels/Bins/Boxes and bags)",
	"combat row (Weapons/Armor/Ammunition/Shields/bucklers)",
	"trap row (Trap components/Mechanisms/Cages/Chains)",
	"material row (Bars/Blocks/Stones/Logs/Cloth/Tanned hides)",
	"no Furniture/Finished Goods general row exists in classic",
]
# Kitchen cook/brew eligibility per stocks category, interim;
# defaults cite 19.1 kitchen owner (drink 0/1, plant 1/1, seed 1/0).
const KITCHEN_ELIGIBLE := {
	"Plants": [1, 1], "Leaves": [1, 1], "Seeds": [1, 0],
	"Drinks": [0, 1], "Meat": [1, 0], "Fish": [1, 0],
	"Raw fish": [1, 0], "Eggs": [1, 0], "Cheese": [1, 0],
	"Prepared meals": [1, 0], "Glob": [1, 0],
}
static func _kind(it: Dictionary) -> String:
	return str(it.get("kind", it.get("type", ""))).to_lower()
static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count", it.get("count", 1))))
static func table() -> Array:
	# 91 rows in 19.7 label order: label, tokens, source-or-VRF.
	var rows := []
	for c in Stocks19.CATEGORIES:
		var toks: Array = (c[1] as Array).duplicate()
		for k in EXTRA_TOKENS:
			if EXTRA_TOKENS[k] == c[0] and k not in toks:
				toks.append(k)
		rows.append({"label": c[0], "tokens": toks,
			"source": "label: genuine capture crop-20/21 (19.7); "
				+ "membership interim VRF-19.12-stocks-aggregation"})
	return rows
static func primary_category(it: Dictionary) -> String:
	# Single primary category; "" = unassigned, reported never dropped.
	var k := _kind(it)
	if EXTRA_TOKENS.has(k):
		return str(EXTRA_TOKENS[k])
	for c in Stocks19.CATEGORIES:
		if k in c[1]:
			return str(c[0])
	return ""
static func aggregate(items: Array) -> Dictionary:
	var rows := []
	var by_label := {}
	for t in table():
		var r := {"label": t["label"], "white": 0, "red": 0,
			"total": 0, "item_ids": []}
		rows.append(r)
		by_label[t["label"]] = r
	var unassigned := []
	var grand := 0
	for it in items:
		var cat := primary_category(it)
		if cat == "" or not by_label.has(cat):
			unassigned.append(int(it.get("id", 0)))
			continue
		var r: Dictionary = by_label[cat]
		r["item_ids"].append(int(it.get("id", 0)))
		if Stocks19.is_usable(it):
			r["white"] = int(r["white"]) + _qty(it)
		else:
			r["red"] = int(r["red"]) + _qty(it)
		r["total"] = int(r["white"]) + int(r["red"])
		grand += _qty(it)
	return {"rows": rows, "grand_total": grand,
		"unassigned_ids": unassigned,
		"display_only": true,
		"job_choice_citation": "Prompt 14.5 equal stockpile preference"}
static func canonical_order(items: Array) -> Array:
	# Display-only sort (category index, material, stable ID).
	# Returns a new array; input order untouched for simulation.
	var idx := {}
	var labels: Array = []
	for c in Stocks19.CATEGORIES:
		labels.append(c[0])
	for i in range(labels.size()):
		idx[labels[i]] = i
	var out := items.duplicate()
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ca := int(idx.get(primary_category(a), 999))
		var cb := int(idx.get(primary_category(b), 999))
		if ca != cb:
			return ca < cb
		var ma := str(a.get("material", "")).to_lower()
		var mb := str(b.get("material", "")).to_lower()
		if ma != mb:
			return ma < mb
		return int(a.get("id", 0)) < int(b.get("id", 0)))
	return out
static func food_placement() -> Array:
	# Cites 19.8 classify: one row per instance, meal not a row.
	return [
		["drink", "Drink", "Drink-category instances only"],
		["egg", "Other", "interim VRF-19.12-food-row-placement"],
		["cheese", "Other", "interim VRF-19.12-food-row-placement"],
		["tallow/fat", "Other", "interim VRF-19.12-food-row-placement"],
		["prepared meal", "Other", "19.8 ref45: no Meals row"],
		["meat/fish/plant/seeds", "own rows", "19.8 ref45 rows"],
	]
static func economic_stones() -> Dictionary:
	# Cites 19.2 catalogue category 0; flag candidate interim.
	var ids := []
	for r in Stone19.CATALOGUE:
		if int(r[2]) == 0:
			ids.append(str(r[0]))
	return {"flag_candidate": "economic (19.2 catalogue category 0)",
		"materials": ids, "count": ids.size(),
		"shortfall": "catalogue denominator incomplete beyond ref48 "
			+ "scroll; VRF-19.12-economic-stones"}
static func kitchen_table() -> Array:
	var rows := []
	for c in Stocks19.CATEGORIES:
		var e: Array = KITCHEN_ELIGIBLE.get(c[0], [0, 0])
		rows.append({"label": c[0], "cook": int(e[0]),
			"brew": int(e[1])})
	return rows
static func validate() -> Array:
	var e := []
	var t := table()
	if t.size() != 91:
		e.append("rows91")
	var seen := {}
	for r in t:
		for tok in r["tokens"]:
			if seen.has(tok):
				e.append("token in two rows: " + str(tok))
			seen[tok] = r["label"]
	if kitchen_table().size() != 91:
		e.append("kitchen91")
	if PRECEDENCE.size() != 6:
		e.append("precedence")
	return e
