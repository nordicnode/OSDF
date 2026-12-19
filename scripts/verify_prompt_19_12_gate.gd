extends SceneTree
## Prompt 19.12 gate PARTIAL: 91 exact categories over spec 32,
## single primary, no double count, canonical display sort,
## mini tables, register five once each.
const Owner = preload("res://scripts/stocks_aggregation.gd")
const Shell = preload("res://scripts/status_stocks_shell.gd")
func _row(agg: Dictionary, label: String) -> Dictionary:
	for r in agg["rows"]:
		if r["label"] == label:
			return r
	return {}
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty():
		fails += 1; print("validate ", Owner.validate())
	# Spec fixture adapted to classic: bed+barrel+table = 3 total,
	# no Furniture/Finished Goods rows exist to double-count into.
	var items := [
		{"id": 1, "kind": "bed"}, {"id": 2, "kind": "barrel"},
		{"id": 3, "kind": "table"},
		{"id": 4, "kind": "sword", "material": "steel"},
		{"id": 5, "kind": "chair"},
		{"id": 6, "kind": "bar", "forbidden": true, "stack_count": 7},
		{"id": 7, "kind": "mystery_widget"},
	]
	var agg: Dictionary = Owner.aggregate(items)
	if agg["rows"].size() != 91 or int(agg["grand_total"]) != 12:
		fails += 1; print("agg ", agg["rows"].size(), " ", agg["grand_total"])
	for pair in [["Beds", 1], ["Barrels", 1], ["Tables", 1],
			["Weapons", 1], ["Thrones", 1]]:
		if int(_row(agg, pair[0])["white"]) != int(pair[1]):
			fails += 1; print("row ", pair, " ", _row(agg, pair[0]))
	if not _row(agg, "Furniture").is_empty() \
			or not _row(agg, "Finished Goods").is_empty():
		fails += 1; print("general row invented")
	var bars := _row(agg, "Bars")
	if int(bars["white"]) != 0 or int(bars["red"]) != 7 \
			or int(bars["total"]) != 7:
		fails += 1; print("bars white/red ", bars)
	# White+red = total per row; rows sum to grand; unassigned named.
	var sum := 0
	for r in agg["rows"]:
		if int(r["white"]) + int(r["red"]) != int(r["total"]):
			fails += 1; print("white+red ", r)
		sum += int(r["total"])
	if sum != int(agg["grand_total"]) or agg["unassigned_ids"] != [7]:
		fails += 1; print("sum/unassigned ", sum, " ", agg["unassigned_ids"])
	# Canonical display sort: permuted insertion, identical order,
	# input untouched (aggregation never feeds simulation choice).
	var perm := [items[3], items[0], items[5], items[1], items[4], items[2]]
	var before: Array = []
	for it in perm:
		before.append(int(it["id"]))
	var o1: Array = []
	for it in Owner.canonical_order(items.slice(0, 6)):
		o1.append(int(it["id"]))
	var o2: Array = []
	for it in Owner.canonical_order(perm):
		o2.append(int(it["id"]))
	var after: Array = []
	for it in perm:
		after.append(int(it["id"]))
	if o1 != o2 or before != after or not bool(agg["display_only"]):
		fails += 1; print("canonical ", o1, " ", o2, " ", before, " ", after)
	# Shell wired to owner: chair counts under Thrones via stocks_rows.
	var srows: Array = Shell.stocks_rows(items, 4)
	var thrones := {}
	for r in srows:
		if r["label"] == "Thrones":
			thrones = r
	if srows.size() != 91 or int(thrones.get("count", -1)) != 1:
		fails += 1; print("shell thrones ", thrones)
	# Mini tables.
	if Owner.food_placement().size() != 6:
		fails += 1; print("food placement")
	var econ: Dictionary = Owner.economic_stones()
	if int(econ["count"]) < 10 or "calcite" not in econ["materials"]:
		fails += 1; print("econ ", econ)
	var kt: Array = Owner.kitchen_table()
	if kt.size() != 91:
		fails += 1; print("kitchen rows ", kt.size())
	var kmap := {}
	for r in kt:
		kmap[r["label"]] = [int(r["cook"]), int(r["brew"])]
	if kmap["Drinks"] != [0, 1] or kmap["Plants"] != [1, 1] \
			or kmap["Seeds"] != [1, 0] or kmap["Beds"] != [0, 0]:
		fails += 1; print("kitchen map ", kmap["Drinks"], " ", kmap["Seeds"])
	# Register five once each, all VERIFY PARTIAL.
	var vreg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in Owner.REGISTER_IDS:
		if vreg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", vreg.count("ID: " + id))
		var at: int = vreg.find("ID: " + id)
		if at < 0 or "STATUS: VERIFY" not in vreg.substr(at, 500):
			fails += 1; print("open ", id)
	print("verify_prompt_19_12_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " open=", Owner.OPEN_IDS)
	quit(1 if fails else 0)
