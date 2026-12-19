extends SceneTree
## Prompt 19.27 gate PARTIAL naming
## VERIFY-32.13-stocks-retirement. Seeded named item, stack and
## designated subset; every exit incl. partial + slot reuse.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_aggregate_retirement.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.rows().size() != 56:
		fails += 1; print("rows ", O.rows().size())
	# Designation verdicts: merge transfers by identity, split
	# product inherits none, transform stops, death dies,
	# scope removal suspends; partial keeps survivor only.
	var want := {
		"forbid|merged|false": "transfers_to_named_successor_by_identity_union",
		"dump|split|false": "stays_on_original_portion_product_inherits_none",
		"melt|transformed|false": "dies_at_transformation_never_reaches_output",
		"trade|consumed|false": "dies_with_aggregate",
		"forbid|scope_removed|false": "suspended_on_item_restored_on_same_identity_reentry",
		"forbid|consumed|true": "stays_on_surviving_portion_only"}
	for k in want:
		var p: PackedStringArray = k.split("|")
		if O.designation_fate(p[0], p[1], p[2] == "true") != want[k]:
			fails += 1; print("desig ", k)
	if O.fate("single_named", "consumed", true) \
			!= "not_applicable_single_item_has_no_partial_exit":
		fails += 1; print("named partial")
	if O.fate("nope", "consumed", false) != "" \
			or O.designation_fate("nope", "consumed", false) != "":
		fails += 1; print("unknown not refused")
	var des := ["forbid", "dump", "melt", "trade"]
	# Named item consumed whole: retired, designations die,
	# selection cleared, zoom refused, one count owner.
	var named: Dictionary = O.apply_exit(
		{"id": 11, "qty": 1, "designations": des}, "consumed", 1)
	if not named["survivor"].is_empty() \
			or named["designations_died"] != des \
			or named["tombstoned_id"] != 11 \
			or named["count_delta"] != -1 \
			or named["selection"] != "cleared" \
			or named["cause_visible"]:
		fails += 1; print("named consumed ", named)
	# Stack partial consumption: reduced in place, designations
	# stay on survivor, count moves exactly by exited qty.
	var stack: Dictionary = O.apply_exit(
		{"id": 12, "qty": 25, "designations": ["forbid"]},
		"consumed", 10)
	if stack["survivor"]["qty"] != 15 \
			or stack["survivor"]["designations"] != ["forbid"] \
			or stack["count_delta"] != -10 or stack["whole"]:
		fails += 1; print("stack partial ", stack)
	# Designated subset transformed whole: designations stop,
	# never reach output.
	var sub: Dictionary = O.apply_exit(
		{"id": 13, "qty": 5, "designations": des}, "transformed", 5)
	if sub["designations_died"] != des \
			or sub.has("successor_designations"):
		fails += 1; print("transform ", sub)
	# Merge whole transfers; split product inherits none;
	# rot/destroy die; scope removal suspends, no tombstone.
	var merged: Dictionary = O.apply_exit(
		{"id": 14, "qty": 5, "designations": ["melt"]}, "merged", 5)
	if merged["successor_designations"] != ["melt"]:
		fails += 1; print("merge ", merged)
	var split: Dictionary = O.apply_exit(
		{"id": 15, "qty": 20, "designations": ["dump"]}, "split", 8)
	if split["survivor"]["qty"] != 12 \
			or split["product_designations"] != [] \
			or split["survivor"]["designations"] != ["dump"]:
		fails += 1; print("split ", split)
	for exit_ in ["destroyed", "rotted_terminal"]:
		var r: Dictionary = O.apply_exit(
			{"id": 16, "qty": 3, "designations": des}, exit_, 3)
		if r["designations_died"] != des or r["tombstoned_id"] != 16:
			fails += 1; print(exit_, " ", r)
	var scoped: Dictionary = O.apply_exit(
		{"id": 17, "qty": 3, "designations": des}, "scope_removed", 3)
	if scoped["suspended_designations"] != des \
			or scoped["tombstoned_id"] != 0:
		fails += 1; print("scope ", scoped)
	# Forced slot reuse: different goods, same slot, new id.
	# Stale zoom/designation citation refused, never retargeted;
	# same-identity re-entry resolves.
	var reused := [{"id": 99, "slot": 4, "qty": 7,
		"designations": []}]
	if O.resolve(11, reused)["ok"]:
		fails += 1; print("slot reuse resolved stale id")
	if not O.resolve(17, [{"id": 17, "slot": 9, "qty": 3}])["ok"]:
		fails += 1; print("same identity reentry refused")
	# Every row: cleanup classes named, single count owner.
	for r in O.rows():
		for c in O.CLEANUP_CLASSES:
			if not r["cleanup"].has(c):
				fails += 1; print("cleanup missing ", c)
		if r["count_owner"] != O.COUNT_OWNER:
			fails += 1; print("count owner drift")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.13-stocks-retirement") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_27_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
