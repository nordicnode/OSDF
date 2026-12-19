extends SceneTree
## Prompt 19.52 gate PARTIAL naming
## VERIFY-41.03-19-52-lifecycle (template 70.36).
## Food and seed stacks aged through every state,
## part-consumed and disposed; terminal reversal,
## residue survival and part-done negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"food_seed_decay_lifecycle.gd")
	var rows: Array = O.census()
	# 4 classes x 8 states x 10 transitions
	# + 3 actions x 3 interrupt points.
	if rows.size() != 329:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "item_class",
				"stack_state", "transition",
				"predecessor", "successor",
				"entry_guard", "exit_guard",
				"reversibility", "interrupted_fate",
				"residue_ledger",
				"counts_permissions",
				"stack_quantity", "save_load_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Meal: fresh -> ageing -> rotten indoors
	# (miasma, permissions and edible count clear),
	# reversal attempts refused unchanged, dispose
	# clears miasma leaving refuse, destroy clears it.
	var s: Dictionary = O.new_stack(1, "meal", 10)
	s["contaminant"] = "blood"
	var r: Dictionary = O.apply(s, "age",
		{"ticks": 100})
	if not r["ok"]:
		fails += 1
		print("FAIL age ", r)
	s = r["stack"]
	# Part-consume ageing stack: remainder keeps
	# state, age and contaminant, never fresh/whole.
	r = O.part_consume(s, 3)
	if not r["ok"]:
		fails += 1
		print("FAIL part_consume ", r)
	s = r["stack"]
	if int(s["qty"]) != 7 or \
			str(s["state"]) != "ageing" or \
			int(s["age_ticks"]) != 100 or \
			str(s["contaminant"]) != "blood":
		fails += 1
		print("FAIL remainder reset ", s)
	if O.edible_count(s) != 7:
		fails += 1
		print("FAIL edible count ", s)
	# Interrupted eating mid-action: part-done stack.
	r = O.interrupt(s, "eating", "mid_action", 2,
		"abandon")
	if not r["ok"]:
		fails += 1
		print("FAIL interrupt ", r)
	s = r["stack"]
	if int(s["qty"]) != 5 or \
			str(s["state"]) != "ageing" or \
			not ("part_done_eating" in s["residue"]):
		fails += 1
		print("FAIL part-done ", s)
	r = O.apply(s, "rot", {"indoors": true})
	if not r["ok"]:
		fails += 1
		print("FAIL rot ", r)
	s = r["stack"]
	if not bool(s["miasma"]) or \
			O.edible_count(s) != 0 or \
			bool(s["permissions"]["cook"]):
		fails += 1
		print("FAIL rotten surface ", s)
	# Rotten never returns: haul/storage/cook/eat
	# reversal attempts refused, stack unchanged.
	var before: String = JSON.stringify(s)
	for t in ["age", "eat", "cook_use"]:
		r = O.apply(s, t)
		if r["ok"]:
			fails += 1
			print("FAIL rotten reversal ", t)
	r = O.reverse_attempt(s, "fresh")
	if r["ok"] or JSON.stringify(s) != before:
		fails += 1
		print("FAIL reverse_attempt mutated ", s)
	r = O.apply(s, "dispose")
	if not r["ok"]:
		fails += 1
		print("FAIL dispose ", r)
	s = r["stack"]
	if bool(s["miasma"]) or \
			not ("refuse" in s["residue"]) or \
			O.edible_count(s) != 0:
		fails += 1
		print("FAIL disposal residue ", s)
	r = O.apply(s, "destroy")
	if not r["ok"]:
		fails += 1
		print("FAIL destroy ", r)
	s = r["stack"]
	if "refuse" in s["residue"] or \
			int(s["qty"]) != 0:
		fails += 1
		print("FAIL destroy residue ", s)
	r = O.apply(s, "eat")
	if r["ok"]:
		fails += 1
		print("FAIL disposed eaten")

	# Ingredient eaten whole returns seed residue.
	s = O.new_stack(2, "ingredient", 4)
	r = O.apply(s, "eat")
	if not r["ok"] or \
			not ("returned_seed" in \
				r["stack"]["residue"]):
		fails += 1
		print("FAIL ingredient eat ", r)
	# Drink does not age or rot (interim impossible).
	s = O.new_stack(3, "drink", 5)
	for t in ["age", "rot"]:
		r = O.apply(s, t)
		if r["ok"]:
			fails += 1
			print("FAIL drink decay ", t)
	if O.edible_count(s) != 5:
		fails += 1
		print("FAIL drink count ", s)

	# Seed: viable -> dormant in store, germinate
	# only in ground, dormant -> dead absorbing,
	# dead never germinates, counts clear at death.
	s = O.new_stack(4, "seed", 20)
	if str(s["state"]) != "viable" or \
			O.seed_count(s) != 20:
		fails += 1
		print("FAIL seed start ", s)
	r = O.apply(s, "seed_age_store", {"ticks": 50})
	if not r["ok"]:
		fails += 1
		print("FAIL seed_age_store ", r)
	s = r["stack"]
	if str(s["state"]) != "dormant" or \
			O.seed_count(s) != 20:
		fails += 1
		print("FAIL dormant ", s)
	r = O.apply(s, "germinate")
	if r["ok"]:
		fails += 1
		print("FAIL germinate not in ground")
	r = O.apply(s, "germinate", {"in_ground": true})
	if not r["ok"] or \
			str(r["stack"]["state"]) != "viable":
		fails += 1
		print("FAIL germinate ", r)
	s = r["stack"]
	r = O.apply(s, "seed_age_ground", {"ticks": 50})
	s = r["stack"]
	r = O.apply(s, "seed_die")
	if not r["ok"]:
		fails += 1
		print("FAIL seed_die ", r)
	s = r["stack"]
	if O.seed_count(s) != 0 or \
			bool(s["permissions"]["cook"]):
		fails += 1
		print("FAIL dead seed counts ", s)
	before = JSON.stringify(s)
	r = O.apply(s, "germinate", {"in_ground": true})
	if r["ok"]:
		fails += 1
		print("FAIL dead seed germinated")
	r = O.reverse_attempt(s, "viable")
	if r["ok"] or JSON.stringify(s) != before:
		fails += 1
		print("FAIL dead reversal mutated ", s)
	# Seed eaten directly impossible; cook destroys.
	s = O.new_stack(5, "seed", 3)
	r = O.apply(s, "eat")
	if r["ok"]:
		fails += 1
		print("FAIL seed eaten")
	r = O.apply(s, "cook_use")
	if not r["ok"] or int(r["stack"]["qty"]) != 0:
		fails += 1
		print("FAIL seed cook_use ", r)
	# Part-consume to zero is consumed, absorbing.
	s = O.new_stack(6, "meal", 2)
	r = O.part_consume(s, 2)
	if not r["ok"] or \
			str(r["stack"]["state"]) != "consumed":
		fails += 1
		print("FAIL consume to zero ", r)
	r = O.part_consume(s, 3)
	if r["ok"]:
		fails += 1
		print("FAIL over-consume")
	# Unknown transition refused unchanged.
	s = O.new_stack(7, "meal", 1)
	before = JSON.stringify(s)
	r = O.apply(s, "refresh")
	if r["ok"] or JSON.stringify(s) != before:
		fails += 1
		print("FAIL unknown transition ", r)
	# Save/load preserves state, age, residue exactly.
	s = O.new_stack(8, "meal", 6)
	s = O.apply(s, "age", {"ticks": 7})["stack"]
	s = O.apply(s, "rot", {"indoors": true})["stack"]
	var loaded: Dictionary = O.load_state(
		O.save_state(s))
	if JSON.stringify(loaded) != JSON.stringify(s):
		fails += 1
		print("FAIL save/load ", loaded)
	# Wiring: kitchen_permissions delegates census.
	var K = load("res://scripts/" + \
		"kitchen_permissions.gd")
	var wc: Dictionary = K.decay_lifecycle_census()
	if int(wc.get("rows", 0)) != 329 or \
			str(wc.get("verify_row", "")) != \
				O.VERIFY_ID:
		fails += 1
		print("FAIL wiring ", wc)
	print("verify_prompt_19_52_gate ",
		"PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" census=", rows.size(),
		" impossible=", impossible)
	quit(0 if fails == 0 else 1)
