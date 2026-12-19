extends SceneTree
## Prompt 19.23 gate PARTIAL naming
## VERIFY-30.11-stocks-equivalence. Fixture staged in-memory
## only (6.14): alloy/decorated/worn/dyed/partial-stack/named
## variants, cleanup by dropping dicts. Negative: split rows
## must not merge, ineligible must not inflate eligible.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_material_equivalence.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Every fact merge/split + tuple; every category unit.
	if O.FACTS.size() != 13 or O.count_units().size() != 91:
		fails += 1; print("tables")
	for f in O.FACTS:
		if O.tuple_for(f).size() != 6:
			fails += 1; print("tuple ", f)
	if O.count_unit("Drinks") != "quantity_units" \
			or O.count_unit("Bars") != "individual_items" \
			or O.count_unit("Nope") != "":
		fails += 1; print("units")
	# Staged variants: 3 bronze bars (1 decorated), 2 copper,
	# 1 tin, 4 forbidden bronze, named bronze bar, worn sword,
	# dyed cloth stack 7, drink stack 25.
	var items := [
		{"id": 1, "kind": "bar", "material": "bronze"},
		{"id": 2, "kind": "bar", "material": "bronze"},
		{"id": 3, "kind": "bar", "material": "bronze",
			"decoration": "bone"},
		{"id": 4, "kind": "bar", "material": "copper",
			"stack_count": 2},
		{"id": 5, "kind": "bar", "material": "tin"},
		{"id": 6, "kind": "bar", "material": "bronze",
			"stack_count": 4, "forbidden": true},
		{"id": 7, "kind": "bar", "material": "bronze",
			"item_name": "Old Bronze", "named": true},
		{"id": 8, "kind": "sword", "material": "iron",
			"wear": "xx"},
		{"id": 9, "kind": "cloth", "material": "pig tail",
			"dye": "red", "stack_count": 7},
		{"id": 10, "kind": "drink", "material": "dwarven ale",
			"stack_count": 25},
		{"id": 11, "kind": "bar", "material": "bronze",
			"claimed_by_job_id": 99},
		{"id": 12, "kind": "bar", "material": "bronze",
			"owner": "visitor"},
	]
	# Equivalence rows split alloy/decoration/named/claim is
	# not a key fact but forbidden/owner are.
	var rows: Array = O.equivalence_rows(items)
	var keys := {}
	for r in rows:
		keys[str(r["key"])] = r
	if O.equivalence_key(items[0]) == O.equivalence_key(items[3]):
		fails += 1; print("alloy merged")
	if O.equivalence_key(items[0]) == O.equivalence_key(items[2]):
		fails += 1; print("decorated merged")
	if O.equivalence_key(items[6]) != "own|7":
		fails += 1; print("named not own row")
	# Reconcile Bars for a bronze consumer: displayed
	# white 3+2+1+1(named)+1(claimed)=8? count: bronze2+dec1
	# +copper2+tin1+named1+claimed1 = 8 white, red 4+1=5,
	# total 13. Eligible bronze plain+decorated = 3.
	var rec: Dictionary = O.reconcile(items, "Bars",
		{"material": "bronze"})
	if int(rec["displayed_white"]) != 8 \
			or int(rec["displayed_red"]) != 5 \
			or int(rec["displayed_total"]) != 13:
		fails += 1; print("displayed ", rec)
	if int(rec["eligible"]) != 3 or not bool(rec["reconciles"]):
		fails += 1; print("eligible ", rec)
	var br: Dictionary = rec["by_reason"]
	if int(br["forbidden"]) != 4 \
			or int(br["others_property"]) != 1 \
			or int(br["named_artifact"]) != 1 \
			or int(br["claimed_reserved"]) != 1 \
			or int(br["equivalence_split"]) != 3:
		fails += 1; print("reasons ", br)
	# Worn sword ineligible by wear; drink units exact 25.
	var recw: Dictionary = O.reconcile(items, "Weapons")
	if int(recw["eligible"]) != 0 \
			or int((recw["by_reason"] as Dictionary)["wear"]) != 1:
		fails += 1; print("wear ", recw)
	var recd: Dictionary = O.reconcile(items, "Drinks")
	if int(recd["displayed_total"]) != 25 \
			or str(recd["unit"]) != "quantity_units":
		fails += 1; print("drink units ", recd)
	# Decoration/dye alone never block.
	if O.ineligible_reason(items[2],
			{"material": "bronze"}) != "eligible" \
			or O.ineligible_reason(items[8], {}) != "eligible":
		fails += 1; print("decoration/dye blocked")
	# Artifact own row, never eligible generic.
	var art := {"id": 20, "kind": "sword", "material": "iron",
		"artifact_name": "Doomblade"}
	if O.equivalence_key(art) != "own|20" \
			or O.ineligible_reason(art, {}) != "named_artifact":
		fails += 1; print("artifact")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-30.11-stocks-equivalence") != 1:
		fails += 1; print("register count")
	print("PROMPT19_23_GATE ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
