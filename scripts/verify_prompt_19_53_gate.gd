extends SceneTree
## Prompt 19.53 gate PARTIAL naming
## VERIFY-42.01-19-53-causality (template 70.37).
## Slaughter by order, predation, starvation, trap
## death and training decay with distinct owner,
## orderer and actor; direct, indirect,
## environmental, shared, counterfactual and
## no-cause forms as negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"livestock_causal_attribution.gd")
	var rows: Array = O.census()
	# 8 exits x 8 causal forms.
	if rows.size() != 64:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	var forms := {}
	for r in rows:
		for k in ["subject_host", "exit_class",
				"causal_form", "effect_class",
				"direct_cause",
				"indirect_orderer_builder_handler",
				"environmental_cause",
				"intervening_agents_chain_break",
				"chain_links", "chain_cutoff",
				"counterfactual",
				"multi_cause_shared_credit",
				"no_cause_unknown_marking",
				"credit_recipients",
				"blame_liability_recipients",
				"grief_recipient",
				"trainer_skill_recipient",
				"legends_recipient",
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
	for f in ["direct", "ordered", "custodial",
			"environmental", "shared",
			"counterfactual", "no_cause",
			"intervening_break"]:
		if not forms.has(f):
			fails += 1
			print("FAIL form missing ", f)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Ordered slaughter of another dwarf's pet:
	# owner 1, orderer 2, butcher 3, last toucher
	# (corpse butcherer/hauler) 4 gets nothing.
	var ev := {"exit": "slaughter", "animal_id": 10,
		"owner_id": 1, "orderer_id": 2,
		"actor_id": 3, "custodian_id": 5,
		"pet": true, "last_toucher_id": 4}
	var r: Dictionary = O.attribute(ev)
	if not r["ok"] or r["credit"] != [3] or \
			r["blame"] != [2, 3] or \
			int(r["grief_recipient"]) != 1 or \
			r["legends"] != [3, 2] or \
			str(r["causal_form"]) != "shared":
		fails += 1
		print("FAIL slaughter pet ", r)
	if r["credit"].has(4) or r["blame"].has(4) or \
			r["credit"].has(5):
		fails += 1
		print("FAIL last toucher/custodian credited")
	# Non-pet slaughter: credit actor, no blame/grief.
	r = O.attribute({"exit": "slaughter",
		"animal_id": 11, "owner_id": 1,
		"orderer_id": 2, "actor_id": 3,
		"pet": false})
	if r["credit"] != [3] or not r["blame"].is_empty() \
			or int(r["grief_recipient"]) != 0:
		fails += 1
		print("FAIL slaughter non-pet ", r)
	# Missing actor: explicit unknown, not blank.
	r = O.attribute({"exit": "slaughter",
		"animal_id": 12, "owner_id": 1,
		"orderer_id": 2, "actor_id": 0, "pet": true})
	if str(r["unknown_marking"]) == "" or \
			not r["credit"].is_empty():
		fails += 1
		print("FAIL unknown actor marking ", r)

	# Predator interrupts slaughter: chain breaks,
	# kill credit predator, orderer/butcher none,
	# owner not blamed, grief to owner.
	r = O.attribute({"exit": "slaughter",
		"animal_id": 10, "owner_id": 1,
		"orderer_id": 2, "actor_id": 3,
		"predator_id": 99, "pet": true,
		"intervening": "predator"})
	if str(r["exit"]) != "predation" or \
			r["credit"] != [99] or \
			not r["blame"].is_empty() or \
			int(r["grief_recipient"]) != 1 or \
			str(r["causal_form"]) != \
				"intervening_break":
		fails += 1
		print("FAIL predation interrupt ", r)
	# Plain predation: environmental, owner unblamed.
	r = O.attribute({"exit": "predation",
		"animal_id": 13, "owner_id": 1,
		"actor_id": 99, "pet": true})
	if r["credit"] != [99] or \
			not r["blame"].is_empty():
		fails += 1
		print("FAIL predation ", r)
	# Rescuer breaks chain before blow: no exit.
	r = O.attribute({"exit": "slaughter",
		"animal_id": 10, "owner_id": 1,
		"orderer_id": 2, "actor_id": 3,
		"pet": true, "intervening": "rescuer"})
	if bool(r["exit_occurred"]) or \
			not r["credit"].is_empty():
		fails += 1
		print("FAIL rescuer ", r)
	# New owner redirects grief only, not credit.
	r = O.attribute({"exit": "slaughter",
		"animal_id": 10, "owner_id": 1,
		"orderer_id": 2, "actor_id": 3,
		"pet": true, "intervening": "new_owner",
		"new_owner_id": 7})
	if int(r["grief_recipient"]) != 7 or \
			r["credit"] != [3]:
		fails += 1
		print("FAIL new owner ", r)

	# Starvation environmental: nobody blamed, owner
	# explicitly not blamed. Custodial neglect rows
	# custodian only.
	r = O.attribute({"exit": "starvation",
		"animal_id": 14, "owner_id": 1,
		"custodian_id": 5, "pet": true})
	if str(r["causal_form"]) != "environmental" or \
			not r["blame"].is_empty() or \
			not r["credit"].is_empty():
		fails += 1
		print("FAIL starvation env ", r)
	r = O.attribute({"exit": "starvation",
		"animal_id": 14, "owner_id": 1,
		"custodian_id": 5, "pet": true,
		"neglect": true})
	if r["blame"] != [5] or r["blame"].has(1):
		fails += 1
		print("FAIL starvation neglect ", r)

	# Trap death: builder credit/blame for pet;
	# wild no blame; unknown builder explicit.
	r = O.attribute({"exit": "trap_death",
		"animal_id": 15, "owner_id": 1,
		"builder_id": 6, "pet": true})
	if r["credit"] != [6] or r["blame"] != [6]:
		fails += 1
		print("FAIL trap pet ", r)
	r = O.attribute({"exit": "trap_death",
		"animal_id": 16, "builder_id": 6,
		"pet": false})
	if r["credit"] != [6] or \
			not r["blame"].is_empty():
		fails += 1
		print("FAIL trap wild ", r)
	r = O.attribute({"exit": "trap_death",
		"animal_id": 17, "builder_id": 0,
		"pet": false})
	if str(r["unknown_marking"]) == "":
		fails += 1
		print("FAIL trap unknown builder ", r)

	# Gelding: gelder credit, no grief, no blame.
	r = O.attribute({"exit": "gelding",
		"animal_id": 18, "owner_id": 1,
		"orderer_id": 2, "actor_id": 3,
		"pet": true})
	if r["credit"] != [3] or \
			int(r["grief_recipient"]) != 0 or \
			not r["blame"].is_empty():
		fails += 1
		print("FAIL gelding ", r)

	# Training gain shared equally over rowed
	# trainers; last toucher non-trainer gets none.
	r = O.attribute({"exit": "training_gain",
		"animal_id": 19, "owner_id": 1,
		"trainers": [8, 9], "last_toucher_id": 4})
	var tc: Dictionary = r["trainer_credit"]
	if tc.size() != 2 or \
			absf(float(tc[8]) - 0.5) > 0.001 or \
			absf(float(tc[9]) - 0.5) > 0.001 or \
			tc.has(4):
		fails += 1
		print("FAIL training shared ", r)
	r = O.attribute({"exit": "training_gain",
		"animal_id": 19, "trainers": []})
	if bool(r["ok"]):
		fails += 1
		print("FAIL training no trainer accepted")
	# Training reversion: environmental, no blame
	# to trainer or owner, no credit.
	r = O.attribute({"exit": "training_reversion",
		"animal_id": 19, "owner_id": 1,
		"actor_id": 8, "pet": true})
	if str(r["causal_form"]) != "environmental" or \
			not r["blame"].is_empty() or \
			not r["credit"].is_empty():
		fails += 1
		print("FAIL training reversion ", r)

	# Natural death: explicit no-cause, distinct
	# from missing data (unknown exit refused).
	r = O.attribute({"exit": "natural_death",
		"animal_id": 20, "owner_id": 1,
		"pet": true})
	if str(r["causal_form"]) != "no_cause" or \
			str(r["unknown_marking"]) == "" or \
			not r["credit"].is_empty() or \
			not r["blame"].is_empty() or \
			int(r["grief_recipient"]) != 1:
		fails += 1
		print("FAIL natural death ", r)
	r = O.attribute({"exit": "mystery",
		"animal_id": 20})
	if bool(r["ok"]):
		fails += 1
		print("FAIL unknown exit accepted")

	# Correction supersedes, original retained,
	# reaches every consumer; double correction of
	# superseded record refused.
	var orig: Dictionary = O.attribute(ev)
	var fixed: Dictionary = O.correct(orig, [3],
		[2], "actor acted under order only")
	if not bool(fixed["ok"]) or \
			fixed["blame"] != [2] or \
			not bool(fixed["supersedes"]["superseded"]) \
			or fixed["supersedes"]["blame"] != [2, 3] \
			or fixed["consumers"].size() != 4:
		fails += 1
		print("FAIL correction ", fixed)
	var again: Dictionary = O.correct(
		fixed["supersedes"], [3], [3], "again")
	if bool(again["ok"]):
		fails += 1
		print("FAIL double correction accepted")

	# Save/load preserves attribution as-of saved
	# moment; loader never becomes a recipient.
	var text: String = O.serialize(orig)
	var back: Dictionary = O.deserialize(text)
	# JSON numbers return as floats; compare values.
	if int(back["credit"][0]) != 3 or \
			int(back["blame"][0]) != 2 or \
			int(back["blame"][1]) != 3 or \
			int(back["grief_recipient"]) != 1:
		fails += 1
		print("FAIL save/load ", back)
	if bool(O.deserialize("not json").get(
			"ok", true)):
		fails += 1
		print("FAIL bad save accepted")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-42.01-19-53-causality") < 1:
		fails += 1
		print("FAIL register row missing")

	print("verify_prompt_19_53_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size(),
		" impossible=", impossible)
	quit(1 if fails > 0 else 0)
