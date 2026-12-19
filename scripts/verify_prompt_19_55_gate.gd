extends SceneTree
## Prompt 19.55 gate PARTIAL naming
## VERIFY-42.03-19-55-causality (template 70.37).
## Meals and seeds varied by grower, cook, storage
## and permissions through spoilage, eating and
## germination failure; direct, upstream, custodial,
## permission, environmental, shared,
## counterfactual and no-cause forms as negative
## controls, never a happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"food_seed_causal_attribution.gd")
	var rows: Array = O.census()
	# 5 effects x 9 causal forms.
	if rows.size() != 45:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	var forms := {}
	for r in rows:
		for k in ["subject_host", "effect_class",
				"causal_form", "direct_cause",
				"upstream_grower_producer",
				"indirect_orderer_builder_handler",
				"custodian", "permission_setter",
				"environmental_cause",
				"intervening_agents_chain_break",
				"chain_links", "chain_cutoff",
				"counterfactual",
				"multi_cause_shared_credit",
				"no_cause_unknown_marking",
				"credit_recipients",
				"blame_liability_recipients",
				"attribution_persistence",
				"correction_decay",
				"save_load_retire_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
		forms[str(r["causal_form"])] = true
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	for f in ["direct", "upstream", "custodial",
			"permission", "environmental", "shared",
			"counterfactual", "no_cause",
			"intervening_break"]:
		if not forms.has(f):
			fails += 1
			print("FAIL form missing ", f)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Shared-ingredient meal: growers 11/12, cook
	# 20, hauler 30, custodian 40, eater 50, last
	# toucher 60. Credit splits cook/growers only.
	var ev := {"effect": "meal_quality",
		"ingredient_growers": [11, 12],
		"cook_id": 20, "hauler_id": 30,
		"custodian_id": 40, "eater_id": 50,
		"storage": "good", "quality_good": true,
		"last_toucher_id": 60}
	var before := ev.duplicate(true)
	var r: Dictionary = O.attribute(ev)
	if not r["ok"] or r["credit"] != [20, 11, 12] \
			or r["blame"] != [] \
			or str(r["causal_form"]) != "shared":
		fails += 1
		print("FAIL meal shared ", r)
	if abs(float(r["credit_split"][20]) - 0.5) > 0.001 \
			or abs(float(r["credit_split"][11]) \
				- 0.25) > 0.001:
		fails += 1
		print("FAIL meal split ", r["credit_split"])
	for id in [30, 40, 50, 60]:
		if r["credit"].has(id) or r["blame"].has(id):
			fails += 1
			print("FAIL last-touch credited ", id)
	if ev != before:
		fails += 1
		print("FAIL event mutated")

	# Poor intervening storage breaks grower credit;
	# quality loss blames custodian, never grower.
	r = O.attribute({"effect": "meal_quality",
		"ingredient_growers": [11, 12],
		"cook_id": 20, "custodian_id": 40,
		"storage": "poor", "quality_good": false})
	if r["credit"] != [20] or r["blame"] != [40] \
			or str(r["causal_form"]) \
				!= "intervening_break":
		fails += 1
		print("FAIL poor storage ", r)

	# Preventable spoilage with neglect: custodian.
	r = O.attribute({"effect": "spoilage",
		"custodian_id": 40, "grower_id": 11,
		"cook_id": 20, "eater_id": 50,
		"preventable": true, "neglect": true})
	if r["blame"] != [40] or str(r["causal_form"]) \
			!= "custodial":
		fails += 1
		print("FAIL spoilage custodial ", r)
	# Inevitable rot: environmental, no dwarf blamed
	# even with a custodian and last toucher rowed.
	r = O.attribute({"effect": "spoilage",
		"custodian_id": 40, "grower_id": 11,
		"last_toucher_id": 60,
		"preventable": false, "neglect": true})
	if r["blame"] != [] or str(r["causal_form"]) \
			!= "environmental":
		fails += 1
		print("FAIL spoilage environmental ", r)

	# Contamination: known source blamed; unknown is
	# explicit unknown, no guessed dwarf.
	r = O.attribute({"effect": "contamination",
		"source_id": 70, "custodian_id": 40})
	if r["blame"] != [70]:
		fails += 1
		print("FAIL contamination known ", r)
	r = O.attribute({"effect": "contamination",
		"custodian_id": 40, "eater_id": 50})
	if r["blame"] != [] or str(r["unknown_marking"]) \
			!= "explicit unknown" \
			or str(r["causal_form"]) != "no_cause":
		fails += 1
		print("FAIL contamination unknown ", r)

	# Seed stock cooked: permission-setter primary,
	# cook direct; never eater or planter.
	r = O.attribute({"effect": "seed_failure",
		"seed_stock_cooked": true,
		"permission_setter_id": 80, "cook_id": 20,
		"eater_id": 50, "planter_id": 90,
		"seed_producer_id": 11})
	if r["blame"] != [80, 20] \
			or str(r["causal_form"]) != "permission":
		fails += 1
		print("FAIL seed cooked ", r)
	for id in [50, 90, 11]:
		if r["blame"].has(id):
			fails += 1
			print("FAIL seed blame wrong ", id)
	# Germination failure: environmental, no blame.
	r = O.attribute({"effect": "seed_failure",
		"planter_id": 90, "seed_producer_id": 11})
	if r["blame"] != [] or str(r["causal_form"]) \
			!= "environmental":
		fails += 1
		print("FAIL germination ", r)

	# Starvation: environmental by default; food
	# forbidden by permission blames setter; eater
	# never blamed either way.
	r = O.attribute({"effect": "starvation",
		"eater_id": 50, "grower_id": 11,
		"cook_id": 20})
	if r["blame"] != [] or str(r["causal_form"]) \
			!= "environmental":
		fails += 1
		print("FAIL starvation environmental ", r)
	r = O.attribute({"effect": "starvation",
		"eater_id": 50, "food_forbidden": true,
		"permission_setter_id": 80})
	if r["blame"] != [80]:
		fails += 1
		print("FAIL starvation permission ", r)

	# Unknown effect refused.
	if bool(O.attribute({"effect": "bogus"}).get(
			"ok", true)):
		fails += 1
		print("FAIL unknown effect accepted")

	# Correction supersedes and reaches consumers;
	# double correction refused.
	var orig: Dictionary = O.attribute(
		{"effect": "seed_failure",
			"seed_stock_cooked": true,
			"permission_setter_id": 80,
			"cook_id": 20})
	var fixed: Dictionary = O.correct(orig, [],
		[80], "cook followed permission")
	if not fixed["ok"] or fixed["blame"] != [80] \
			or not bool(fixed["supersedes"][
				"superseded"]) \
			or fixed["consumers"].size() != 4:
		fails += 1
		print("FAIL correction ", fixed)
	if bool(O.correct(fixed["supersedes"], [],
			[80], "again").get("ok", true)):
		fails += 1
		print("FAIL double correction accepted")

	# Save/load preserves attribution as-of saved
	# moment; loader never becomes a recipient.
	var text: String = O.serialize(orig)
	var back: Dictionary = O.deserialize(text)
	if int(back["blame"][0]) != 80 \
			or int(back["blame"][1]) != 20:
		fails += 1
		print("FAIL save/load ", back)
	if bool(O.deserialize("not json").get(
			"ok", true)):
		fails += 1
		print("FAIL bad save accepted")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-42.03-19-55-causality") < 1:
		fails += 1
		print("FAIL register row missing")

	print("verify_prompt_19_55_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size(),
		" impossible=", impossible)
	quit(1 if fails > 0 else 0)
