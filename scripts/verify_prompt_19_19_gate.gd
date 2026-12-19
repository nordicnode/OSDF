extends SceneTree
## Prompt 19.19 gate PARTIAL: VRF-19.19-stocks-identity open.
## Fixture staged in-memory only (6.14): never written to
## data/save/, gamelog, legends or records; negative assertion:
## the destroyed named item must not appear as a live row and
## zoom must not land on its same-name successor.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_aggregate_identity.gd")
	var Anat = load("res://scripts/status_anatomy_stocks.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Same name, distinct IDs/materials: never merge by label.
	# Named + artifact fold into grouped Weapons, own single rows.
	var items := [
		{"id": 11, "kind": "sword", "material": "iron",
			"name": "iron sword", "x": 3, "y": 4, "z": 1},
		{"id": 12, "kind": "sword", "material": "iron",
			"name": "iron sword", "x": 5, "y": 4, "z": 1},
		{"id": 13, "kind": "sword", "material": "steel",
			"name": "steel sword", "item_name": "Dawnbite",
			"x": 6, "y": 4, "z": 1},
		{"id": 14, "kind": "sword", "material": "adamantine",
			"name": "adamantine sword",
			"artifact_name": "Lonsust Stato", "artifact": true,
			"x": 7, "y": 4, "z": 1},
		{"id": 15, "kind": "bolt", "material": "iron",
			"name": "iron bolts", "stack_count": 25,
			"forbidden": true, "x": 8, "y": 4, "z": 1},
	]
	var comp: Dictionary = O.composition(items)
	if not bool(comp["reconciles"]) \
			or int(comp["grand_total"]) != 29 \
			or int(comp["listed_ids"]) != 5:
		fails += 1; print("composition ", comp)
	var singles: Array = O.single_rows(items, "Weapons")
	var ids := []
	for s in singles:
		ids.append(int(s["id"]))
	if ids != [11, 12, 13, 14]:
		fails += 1; print("single ids ", ids)
	if str(singles[0]["label"]) != "iron sword" \
			or str(singles[1]["label"]) != "iron sword" \
			or str(singles[2]["label"]) != "Dawnbite" \
			or str(singles[3]["label"]) != "Lonsust Stato" \
			or str(singles[3]["id_class"]) != "artifact":
		fails += 1; print("single labels ", singles)
	# Wired surface: anatomy single_rows delegates to this owner.
	var wired: Array = Anat.single_rows(items, "Weapons")
	if wired.size() != 4 or int(wired[3]["id"]) != 14:
		fails += 1; print("wired single ", wired)
	var ammo: Array = O.single_rows(items, "Ammunition")
	if ammo.size() != 1 or int(ammo[0]["qty"]) != 25 \
			or not bool(ammo[0]["forbidden"]):
		fails += 1; print("stack row ", ammo)
	# Rename: label only, key/category/count unchanged. (Class
	# becomes named, so compare category + kind/material parts.)
	var rn: Dictionary = O.rename(items[0], "Oathkeeper")
	if int(rn["id"]) != 11 or str(rn["category"]) != "Weapons" \
			or str(rn["key_before"]) != str(rn["key_after"]) \
			or O.display_label(rn["item"]) != "Oathkeeper":
		fails += 1; print("rename ", rn)
	# Merge then split a stack containing no named member; named
	# and artifact stacks refuse to merge/split away.
	var a := {"id": 21, "kind": "bolt", "material": "iron",
		"name": "iron bolts", "stack_count": 10}
	var b := {"id": 22, "kind": "bolt", "material": "iron",
		"name": "iron bolts", "stack_count": 15}
	var mg: Dictionary = O.merge_stacks(a, b)
	if not bool(mg["ok"]) or int(mg["survivor_id"]) != 21 \
			or int(mg["item"]["stack_count"]) != 25 \
			or int(mg["tombstone"]["id"]) != 22:
		fails += 1; print("merge ", mg)
	var sp: Dictionary = O.split_stack(mg["item"], 10, 23)
	if not bool(sp["ok"]) or int(sp["kept_id"]) != 21 \
			or int(sp["kept"]["stack_count"]) != 15 \
			or int(sp["product_id"]) != 23 \
			or int(sp["product"]["stack_count"]) != 10:
		fails += 1; print("split ", sp)
	var re: Dictionary = O.merge_stacks(sp["kept"], sp["product"])
	if not bool(re["ok"]) or int(re["survivor_id"]) != 21 \
			or int(re["item"]["stack_count"]) != 25:
		fails += 1; print("remerge accounting ", re)
	# Split product inherits no forbid/claim of the whole stack.
	var forb := {"id": 31, "kind": "bolt", "material": "iron",
		"name": "iron bolts", "stack_count": 20,
		"forbidden": true, "claimed_by": 99}
	var sp2: Dictionary = O.split_stack(forb, 5, 32)
	if bool(sp2["product"].get("forbidden", false)) \
			or sp2["product"].has("claimed_by") \
			or not bool(sp2["kept"].get("forbidden", false)):
		fails += 1; print("split inheritance ", sp2)
	if bool(O.merge_stacks(items[2], items[0])["ok"]) \
			or bool(O.split_stack(items[3], 1, 40)["ok"]) \
			or bool(O.merge_stacks(a,
				{"id": 24, "kind": "bolt", "material": "steel",
				"stack_count": 5})["ok"]):
		fails += 1; print("identity/unlike merge not refused")
	# Destroy the named item: row gone, count drops by one,
	# cited zoom dangles refused, never the same-name successor.
	var after := []
	for it in items:
		if int(it["id"]) != 13:
			after.append(it)
	var tomb := [{"id": 13, "fate": "destroyed",
		"last_pos": [6, 4, 1]}]
	var comp2: Dictionary = O.composition(after)
	if int(comp2["grand_total"]) != 28 \
			or not bool(comp2["reconciles"]):
		fails += 1; print("after destroy ", comp2)
	for s in O.single_rows(after, "Weapons"):
		if int(s["id"]) == 13 or str(s["label"]) == "Dawnbite":
			fails += 1; print("destroyed named live row ", s)
	var dang: Dictionary = O.resolve_reference(13, after, tomb)
	if bool(dang["ok"]) or int(dang["zoom_id"]) != 0 \
			or int(dang["successor_id"]) != 0 \
			or dang.has("last_known_pos"):
		fails += 1; print("dangling ", dang)
	var ent: Dictionary = O.resolve_reference(13, after, tomb, true)
	if bool(ent["ok"]) or str(ent["last_known_pos"]) != "[6, 4, 1]":
		fails += 1; print("entitled last-known ", ent)
	var live: Dictionary = O.resolve_reference(11, after, tomb)
	if not bool(live["ok"]) or int(live["zoom_id"]) != 11:
		fails += 1; print("live zoom ", live)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in O.REGISTER_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ",
				reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_19_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
