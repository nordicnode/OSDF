extends SceneTree
## Prompt 19.38 gate PARTIAL naming VERIFY-37.1-identity
## (and template owner 70.29). Check scenario: two forbidden
## and one unforbidden ingredient, cook, split servings,
## haul one to trade; each designation's fate matches its
## row, no reference resolves to a different stack, same-name
## stacks as negative controls, never a happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_transformation_identity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 35:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("cook", "forbid")
	for k in ["entity_class", "identity_key_form", "transition",
			"heir_rule", "reference_class", "fate",
			"id_reuse_epoch", "stale_presentation",
			"verify_row", "label", "template_owner", "surface"]:
		if str(t.get(k, "")) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["fate"]) != "block_transformation" \
			or str(t["verify_row"]) != "VERIFY-37.1-identity" \
			or str(t["template_owner"]) != "70.29":
		fails += 1; print("forbid row ", t)
	# Impossible combinations print as impossible: seed-return
	# obligation cannot arise for cook/press/render (19.24).
	for tr in ["cook", "press", "render"]:
		if not bool(O.tuple_for(tr, "seed_return_obligation")["impossible"]):
			fails += 1; print("seed obligation not impossible ", tr)
	for tr in ["brew", "mill"]:
		var s: Dictionary = O.tuple_for(tr, "seed_return_obligation")
		if bool(s["impossible"]) \
				or str(s["fate"]) != "follow_to_seed_heir":
			fails += 1; print("seed heir row ", tr, s)
	if not O.tuple_for("nope", "forbid").is_empty() \
			or not O.tuple_for("cook", "nope").is_empty():
		fails += 1; print("unknown not refused")
	# Check scenario part 1: two forbidden + one unforbidden
	# ingredient, cook. Blocked whole, in either order; no
	# product minted, designations stay on ingredients.
	var inputs := [
		{"id": 11, "name": "plump helmet", "forbidden": true},
		{"id": 12, "name": "plump helmet", "forbidden": true},
		{"id": 13, "name": "plump helmet"}]
	for variant in [inputs, [inputs[2], inputs[0], inputs[1]]]:
		var r: Dictionary = O.transform_identity(
			variant, "cook", "job1", 100)
		if bool(r["ok"]) or not (r["product"] as Dictionary).is_empty() \
				or (r["blocked_by"] as Array).size() != 2:
			fails += 1; print("forbidden cook not blocked ", r)
	# Dump/trade/foreign claim likewise block; own claim does not.
	for extra in [{"dump": true}, {"trade": true},
			{"claim_by": "other"}, {"reserved_by": "other"}]:
		var it := {"id": 21, "name": "pig tail"}
		it.merge(extra)
		if bool(O.transform_identity([it], "cook", "job1", 100)["ok"]):
			fails += 1; print("blocking class allowed ", extra)
	# Part 2: unforbidden brew with stockpile assignment, own
	# reservation and seed obligation. Product fresh ID, no
	# inherited designation, predecessors tombstoned, seed
	# obligation follows to the returned seed heir only.
	var brew_inputs := [
		{"id": 31, "name": "pig tail", "stockpile": "food1",
			"reserved_by": "job1", "seed_bearing": true,
			"species": "pig tail"},
		{"id": 32, "name": "pig tail", "claim_by": "job1"}]
	var b: Dictionary = O.transform_identity(
		brew_inputs, "brew", "job1", 100)
	if not bool(b["ok"]):
		fails += 1; print("brew refused ", b)
	var product: Dictionary = b.get("product", {})
	if int(product.get("id", 0)) != 100 \
			or product.get("parent_ids", []) != [31, 32] \
			or not (product.get("designations", [1]) as Array).is_empty() \
			or str(product.get("stockpile", "x")) != "":
		fails += 1; print("product identity ", product)
	if (b.get("tombstones", []) as Array).size() != 2 \
			or (b.get("retired", []) as Array).size() != 3:
		fails += 1; print("retired/tombstones ", b)
	var seeds: Array = b.get("seed_heirs", [])
	if seeds.size() != 1 or int(seeds[0]["parent_id"]) != 31 \
			or int(seeds[0]["id"]) == 100:
		fails += 1; print("seed heir ", seeds)
	# Split servings: child IDs, batch tombstoned, designate
	# one for trade and haul it; siblings stay undesignated.
	var sp: Dictionary = O.split_servings(product, 3, int(b["next_id"]))
	var servings: Array = sp.get("servings", [])
	if servings.size() != 3 \
			or int(servings[0]["parent_id"]) != 100 \
			or int(servings[0]["id"]) == int(servings[1]["id"]):
		fails += 1; print("servings ", sp)
	var hauled: Dictionary = O.designate(servings[0], "trade")
	if not ("trade" in (hauled["designations"] as Array)) \
			or not (servings[1]["designations"] as Array).is_empty() \
			or not (servings[2]["designations"] as Array).is_empty():
		fails += 1; print("serving designation leaked ", hauled, servings)
	# Stale references: consumed ingredient and split batch
	# resolve to tombstones, never to the same-name live stack
	# (negative control id 99, same name as predecessor 31).
	var registry := {31: {"fate": "tombstone", "heir_id": 100,
			"name": "pig tail"},
		100: {"fate": "tombstone", "heir_id": 0},
		99: {"fate": "live", "name": "pig tail"}}
	var stale: Dictionary = O.resolve_reference(31, registry)
	if bool(stale["ok"]) or str(stale["reason"]) != "tombstoned" \
			or int(stale["heir_id"]) != 100:
		fails += 1; print("stale ingredient ", stale)
	if bool(O.resolve_reference(100, registry)["ok"]) \
			or not bool(O.resolve_reference(99, registry)["ok"]) \
			or bool(O.resolve_reference(12345, registry)["ok"]):
		fails += 1; print("batch/lookalike/unknown resolution")
	# Re-transforming a serving applies its own rows and never
	# resurrects a retired predecessor reference: a serving
	# designated trade blocks; an undesignated serving cooks
	# clean with no stockpile assignment reappearing.
	var again_blocked: Dictionary = O.transform_identity(
		[{"id": int(hauled["id"]), "name": "drink",
			"trade": true}], "cook", "job2", 200)
	if bool(again_blocked["ok"]):
		fails += 1; print("trade serving re-transformed")
	var again: Dictionary = O.transform_identity(
		[{"id": int(servings[1]["id"]), "name": "drink"}],
		"cook", "job2", 200)
	if not bool(again["ok"]) \
			or not (again["retired"] as Array).is_empty():
		fails += 1; print("serving re-transform ", again)
	# Wiring: kitchen shell delegates identity to this owner,
	# 19.21 output path unchanged (forbidden still refused).
	var Shell = load("res://scripts/kitchen_permissions.gd")
	var wired: Dictionary = Shell.transform_identity(
		brew_inputs, "brew", "job1", 100)
	if not bool(wired.get("ok", false)) \
			or int(wired["product"]["id"]) != 100:
		fails += 1; print("shell wiring ", wired)
	if bool(Shell.transform_output(inputs, "cook")["ok"]):
		fails += 1; print("19.21 forbidden output path changed")
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-37.1-identity") != 1:
		fails += 1; print("register count")
	print("PROMPT19_38_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
