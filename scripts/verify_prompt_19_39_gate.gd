extends SceneTree
## Prompt 19.39 gate PARTIAL naming VERIFY-37.2-identity
## (and template owner 70.29). Check scenario: issue bulk
## slaughter and pasture orders, then mature, rename, adopt
## out and birth animals into the category; membership of
## each order matches its binding row exactly, namesakes
## and renamed animals as negative controls, never a
## single undisturbed happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/bulk_livestock_identity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 49:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("slaughter", "adoption")
	for k in ["entity_class", "identity_key_form",
			"transition", "heir_rule", "reference_class",
			"fate", "binding_form", "capture_moment",
			"membership", "cancellation_identity",
			"id_reuse_epoch", "stale_presentation",
			"verify_row", "label", "template_owner",
			"surface"]:
		if str(t.get(k, "")) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["fate"]) != "drop with notice" \
			or str(t["verify_row"]) != "VERIFY-37.2-identity" \
			or str(t["template_owner"]) != "70.29":
		fails += 1; print("adoption row ", t)
	# Impossible combinations print as impossible.
	for o in O.ORDERS:
		if not bool(O.tuple_for(o, "reclass_livestock")["impossible"]):
			fails += 1; print("reclass_livestock not impossible ", o)
	# Adoption availability fulfils on adoption; others drop.
	if str(O.tuple_for("adoption_availability",
			"adoption")["fate"]) != "tombstone":
		fails += 1; print("availability fulfilment row")
	if not O.tuple_for("nope", "rename").is_empty() \
			or not O.tuple_for("slaughter", "nope").is_empty():
		fails += 1; print("unknown not refused")
	# Herd at issuance: calf 1 (juvenile), cow 2, cow 3
	# namesake "Bessie" x2, pet dog 4, wild 5.
	var herd := [
		{"id": 1, "name": "Bessie", "species": "cow",
			"class": "livestock", "sex": "F", "juvenile": true},
		{"id": 2, "name": "Bessie", "species": "cow",
			"class": "livestock", "sex": "F"},
		{"id": 3, "name": "Daisy", "species": "cow",
			"class": "livestock", "sex": "F"},
		{"id": 4, "name": "Rex", "species": "dog",
			"class": "pet", "sex": "M"},
		{"id": 5, "name": "", "species": "wolf",
			"class": "wild", "sex": "M"}]
	var slaughter: Dictionary = O.issue("slaughter", 100, herd, 10)
	if not bool(slaughter["ok"]) \
			or slaughter["member_ids"] != [1, 2, 3] \
			or (slaughter["refused_at_issue"] as Array).size() != 2:
		fails += 1; print("issue slaughter ", slaughter)
	var pasture: Dictionary = O.issue("pasture_assign", 101,
		[herd[0], herd[1]], 10)
	if pasture["member_ids"] != [1, 2]:
		fails += 1; print("issue pasture ", pasture)
	# Maturation + rename: member stays, counted once,
	# namesake never double-enters.
	var r: Dictionary = O.apply_event(slaughter,
		{"id": 1, "name": "Bessie", "class": "livestock"},
		"maturation")
	slaughter = r["record"]
	if not bool(r["member"]) or slaughter["member_ids"] != [1, 2, 3]:
		fails += 1; print("maturation ", r)
	r = O.apply_event(slaughter,
		{"id": 2, "name": "Bessie II", "class": "livestock"},
		"rename")
	slaughter = r["record"]
	if not bool(r["member"]) or slaughter["member_ids"] != [1, 2, 3]:
		fails += 1; print("rename ", r)
	# Namesake negative control: a second "Bessie" born
	# after issuance is not captured by either order.
	var newborn := {"id": 6, "name": "Bessie",
		"species": "cow", "class": "livestock", "sex": "F",
		"juvenile": true}
	r = O.apply_event(slaughter, newborn, "birth_into_category")
	slaughter = r["record"]
	if bool(r["captured"]) or 6 in slaughter["member_ids"]:
		fails += 1; print("newborn captured ", r)
	r = O.apply_event(pasture, newborn, "birth_into_category")
	pasture = r["record"]
	if bool(r["captured"]) or 6 in pasture["member_ids"]:
		fails += 1; print("newborn captured pasture ", r)
	# Adoption out: cow 3 leaves slaughter with notice,
	# exactly once; repeating the event changes nothing.
	r = O.apply_event(slaughter,
		{"id": 3, "name": "Daisy", "class": "pet"}, "adoption")
	slaughter = r["record"]
	if bool(r["member"]) or slaughter["member_ids"] != [1, 2] \
			or (slaughter["dropped"] as Array).size() != 1 \
			or str(slaughter["dropped"][0]["presentation"]) \
				!= "dropped_with_notice":
		fails += 1; print("adoption drop ", r)
	r = O.apply_event(slaughter,
		{"id": 3, "name": "Daisy", "class": "pet"}, "adoption")
	slaughter = r["record"]
	if (slaughter["dropped"] as Array).size() != 1:
		fails += 1; print("adoption double drop ", r)
	# Dropped member cannot be resurrected by addition;
	# newborn can enter only by explicit addition.
	r = O.add_member(slaughter,
		{"id": 3, "class": "livestock"}, 20)
	if bool(r["ok"]):
		fails += 1; print("dropped resurrected ", r)
	r = O.add_member(slaughter, newborn, 20)
	slaughter = r["record"]
	if not bool(r["ok"]) or slaughter["member_ids"] != [1, 2, 6]:
		fails += 1; print("explicit addition ", r)
	# Partial execution: remainder binding unchanged.
	r = O.execute_member(slaughter, 1)
	slaughter = r["record"]
	if slaughter["member_ids"] != [2, 6] \
			or slaughter["executed_ids"] != [1]:
		fails += 1; print("partial execution ", r)
	r = O.apply_event(slaughter, newborn, "rename")
	slaughter = r["record"]
	if slaughter["member_ids"] != [2, 6]:
		fails += 1; print("remainder rename ", r)
	# Reclass wild drops pasture member; impossible and
	# unknown events refused without mutation.
	r = O.apply_event(pasture,
		{"id": 2, "class": "wild"}, "reclass_wild")
	pasture = r["record"]
	if pasture["member_ids"] != [1]:
		fails += 1; print("reclass wild ", r)
	r = O.apply_event(pasture,
		{"id": 1, "class": "livestock"}, "reclass_livestock")
	if bool(r["ok"]) or r["record"]["member_ids"] != [1]:
		fails += 1; print("impossible not refused ", r)
	r = O.apply_event(pasture, {"id": 1}, "explode")
	if bool(r["ok"]):
		fails += 1; print("unknown event allowed ", r)
	# Merged row: constituents listed, cancel kills only
	# the named constituent order.
	var merged: Dictionary = O.merge_rows([slaughter, pasture])
	if merged["constituent_order_ids"] != [100, 101] \
			or merged["member_ids"] != [1, 2, 6]:
		fails += 1; print("merged row ", merged)
	var cancelled: Dictionary = O.cancel_constituent(
		[slaughter, pasture], 101)
	if not bool(cancelled["ok"]) \
			or int(cancelled["killed_order_id"]) != 101 \
			or cancelled["records"][0]["member_ids"] != [2, 6] \
			or not bool(cancelled["records"][1]["cancelled"]) \
			or cancelled["records"][1]["member_ids"] != []:
		fails += 1; print("cancel constituent ", cancelled)
	cancelled = O.cancel_constituent([slaughter, pasture], 999)
	if bool(cancelled["ok"]):
		fails += 1; print("cancel unknown allowed ", cancelled)
	# Membership query: newcomers reported not captured,
	# members counted once, dropped named with reason.
	var now := [
		{"id": 2, "name": "Bessie II", "class": "livestock"},
		{"id": 6, "name": "Bessie", "class": "livestock"},
		{"id": 7, "name": "Bessie", "class": "livestock"},
		{"id": 3, "name": "Daisy", "class": "pet"}]
	var m: Dictionary = O.membership(slaughter, now)
	if m["members"] != [2, 6] or m["not_captured"] != [7] \
			or (m["dropped"] as Array).size() != 1:
		fails += 1; print("membership ", m)
	# Geld binds males only; adoption availability
	# tombstones on adoption.
	var geld: Dictionary = O.issue("geld", 102, [
		{"id": 8, "class": "livestock", "sex": "M"},
		{"id": 9, "class": "livestock", "sex": "F"},
		{"id": 10, "class": "livestock", "sex": "M",
			"gelded": true}], 10)
	if geld["member_ids"] != [8]:
		fails += 1; print("geld binding ", geld)
	var avail: Dictionary = O.issue("adoption_availability",
		103, [{"id": 11, "class": "livestock", "sex": "F"}], 10)
	r = O.apply_event(avail, {"id": 11, "class": "pet"},
		"adoption")
	if str(r["fate"]) != "tombstone" \
			or r["record"]["member_ids"] != []:
		fails += 1; print("availability tombstone ", r)
	# Wiring: animals_screen delegates bulk orders here.
	var A = load("res://scripts/animals_screen.gd")
	var wired: Dictionary = A.bulk_order(herd, "slaughter",
		200, 10)
	if not bool(wired["ok"]) or wired["member_ids"] != [1, 2, 3]:
		fails += 1; print("animals_screen wiring ", wired)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-37.2-identity") != 1:
		fails += 1; print("register row count ",
			reg.count("ID: VERIFY-37.2-identity"))
	if fails == 0:
		print("verify_prompt_19_39_gate PASS PARTIAL fails=0")
	else:
		print("verify_prompt_19_39_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
