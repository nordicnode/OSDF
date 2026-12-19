extends SceneTree
## Prompt 19.21 gate PARTIAL naming VERIFY-30.9-meal-provenance.
## Fixture staged in-memory only (6.14): never data/save/,
## gamelog, legends or records; cleanup is dropping dicts.
## Negative: poison must not shed, seed must not survive in a
## meal, unlike meals must not stack, forbidden input/output
## must not enter use.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_transformation_inheritance.gd")
	var K = load("res://scripts/kitchen_permissions.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var plant := {"definition_id": "plant:plump_helmet",
		"name": "plump helmet", "species": "plump_helmet",
		"seed_bearing": true, "quality": 5}
	var meat := {"definition_id": "meat:pig", "name": "pig meat",
		"species": "pig", "quality": 3}
	# Cook: identity/species kept, quality shed (worker's q1),
	# seed destroyed, no byproduct, meal not seed-bearing.
	var r: Dictionary = O.transform([plant, meat], "cook", true, 1)
	if not bool(r["ok"]) or str(r["seed_fate"]) != "destroyed" \
			or not (r["byproducts"] as Array).is_empty() \
			or bool(r["output"]["seed_bearing"]) \
			or int(r["output"]["quality"]) != 1 \
			or (r["tuple"] as Array).size() != 6:
		fails += 1; print("cook ", r)
	var meal: Dictionary = r["output"]
	# Contaminated input: proceeds, contaminates, named at eat.
	var bad := plant.duplicate()
	bad["contaminated"] = true
	r = O.transform([bad], "cook", true, 1)
	if not bool(r["ok"]) or not bool(r["output"]["contaminated"]):
		fails += 1; print("contaminant laundered ", r)
	var v: Dictionary = O.use_verdict(r["output"], "eat")
	if not bool(v["ok"]) or not bool(v["contaminant_named"]):
		fails += 1; print("eat contaminated ", v)
	# Forbidden input and refused permission never transform.
	var forb := plant.duplicate()
	forb["forbidden"] = true
	if bool(O.transform([forb], "cook")["ok"]) \
			or bool(O.transform([plant], "cook", false)["ok"]):
		fails += 1; print("forbidden/permission gate")
	# Brew/mill: seed returned with species, container retained.
	r = O.transform([plant], "brew")
	if str(r["seed_fate"]) != "returned" \
			or str(r["container_fate"]) != "barrel_retained" \
			or (r["byproducts"] as Array).size() != 1 \
			or str(r["byproducts"][0]["species"]) != "plump_helmet" \
			or str(r["output"]["kind"]) != "drink":
		fails += 1; print("brew ", r)
	r = O.transform([plant], "mill")
	if str(r["container_fate"]) != "bag_retained" \
			or (r["byproducts"] as Array).size() != 1:
		fails += 1; print("mill ", r)
	# Press honeycomb: wax cake byproduct, jug retained.
	r = O.transform([{"definition_id": "honeycomb",
		"name": "honeycomb", "species": "bee"}], "press")
	if (r["byproducts"] as Array).size() != 1 \
			or str(r["byproducts"][0]["kind"]) != "wax_cake" \
			or str(r["container_fate"]) != "jug_retained":
		fails += 1; print("press ", r)
	# Render fat: tallow, no seed/container.
	r = O.transform([{"definition_id": "fat:pig", "name": "pig fat",
		"species": "pig"}], "render")
	if str(r["output"]["kind"]) != "tallow" \
			or str(r["seed_fate"]) != "none":
		fails += 1; print("render ", r)
	# Stacking: identical meals stack; unlike ingredient,
	# quality, contaminant or forbidden splits.
	var same: Dictionary = O.transform([meat, plant],
		"cook", true, 1)["output"]
	if not O.can_stack(meal, same):
		fails += 1; print("identical meals must stack")
	var unlike: Dictionary = O.transform([plant],
		"cook", true, 1)["output"]
	var diffq: Dictionary = O.transform([plant, meat],
		"cook", true, 2)["output"]
	var contam: Dictionary = meal.duplicate(true)
	contam["contaminated"] = true
	var forb_out: Dictionary = meal.duplicate(true)
	forb_out["forbidden"] = true
	if O.can_stack(meal, unlike) or O.can_stack(meal, diffq) \
			or O.can_stack(meal, contam) \
			or O.can_stack(meal, forb_out):
		fails += 1; print("unlike meals stacked")
	# Output re-check: forbidden refused every use; cook again
	# re-checks permission, never grandfathered.
	for use in ["eat", "drink", "cook_again", "brew_again",
			"trade"]:
		if bool(O.use_verdict(forb_out, use)["ok"]):
			fails += 1; print("forbidden output used ", use)
	if bool(O.use_verdict(meal, "cook_again", false)["ok"]) \
			or not bool(O.use_verdict(meal, "cook_again",
				true)["ok"]):
		fails += 1; print("cook-again recheck")
	# Wired surface: 19.1 shell delegates to this owner.
	var w: Dictionary = K.transform_output([plant], "brew")
	if not bool(w["ok"]) or str(w["output"]["kind"]) != "drink":
		fails += 1; print("wired transform ", w)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in O.REGISTER_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ",
				reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_21_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
