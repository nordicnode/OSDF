extends SceneTree
## Prompt 19.30 gate PARTIAL naming
## VERIFY-33.14-food-entitlement-rights. Scarce marked food
## every class, citizen/visitor/prisoner/animal competing,
## last-portion contest, refusal and theft surfaces.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/food_entitlement_rights.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.rows().size() != 36:
		fails += 1; print("rows ", O.rows().size())
	var meal := {"kind": "prepared_meal", "faction": "fortress"}
	var drink := {"kind": "drink", "faction": "fortress"}
	var plant := {"kind": "plant", "faction": "fortress"}
	var seed := {"kind": "seed", "seed_reserve": true}
	var personal := {"kind": "prepared_meal", "owner_id": 7}
	var foreign := {"kind": "prepared_meal", "faction": "caravan",
		"owner_id": 21}
	var ration := {"kind": "prepared_meal", "prisoner_ration": true,
		"prisoner_id": 31}
	var citizen := {"id": 7, "actor_class": "citizen"}
	var other := {"id": 8, "actor_class": "citizen"}
	var child := {"id": 9, "actor_class": "child"}
	var visitor := {"id": 21, "actor_class": "visitor"}
	var prisoner := {"id": 31, "actor_class": "prisoner"}
	var pet := {"id": 41, "actor_class": "pet"}
	var cow := {"id": 42, "actor_class": "livestock"}
	# Communal: citizen/child/visitor eat prepared; prisoner
	# and animals refused; ingredient cook/brew citizen only.
	for a in [citizen, child, visitor]:
		if not O.attempt(meal, a, "eat")["ok"] \
				or not O.attempt(drink, a, "drink")["ok"]:
			fails += 1; print("communal refused ", a)
	for a in [prisoner, pet, cow]:
		if O.attempt(meal, a, "eat")["ok"]:
			fails += 1; print("communal granted ", a)
	if not O.attempt(plant, citizen, "cook")["ok"] \
			or not O.attempt(plant, citizen, "brew")["ok"] \
			or O.attempt(plant, child, "cook")["ok"] \
			or O.attempt(plant, visitor, "eat")["ok"]:
		fails += 1; print("ingredient rights")
	# Seed reserve property right: nobody eats/cooks/brews,
	# starving or not; citizen haul/reserve only.
	for a in [citizen, child, visitor, prisoner, pet, cow]:
		for r in ["eat", "cook", "brew", "feed_animal"]:
			if O.attempt(seed, a, r)["ok"]:
				fails += 1; print("seed granted ", a, r)
	if not O.attempt(seed, citizen, "haul")["ok"] \
			or not O.attempt(seed, citizen, "reserve")["ok"]:
		fails += 1; print("seed custody refused")
	# Personal: owner only; another citizen refused, consent
	# is the printed cook route; product stays personal.
	if not O.attempt(personal, citizen, "eat")["ok"] \
			or O.attempt(personal, other, "eat")["ok"] \
			or O.attempt(personal, visitor, "eat")["ok"]:
		fails += 1; print("personal rights")
	var consent := {"id": 8, "actor_class": "citizen",
		"owner_consent": true}
	if not O.attempt(personal, consent, "cook")["ok"]:
		fails += 1; print("consent cook refused")
	var tp: Dictionary = O.transform_title(personal, citizen)
	if not tp["ok"] or tp["product_class"] != "personal_provisions":
		fails += 1; print("personal product ", tp)
	var tc: Dictionary = O.transform_title(plant, citizen)
	if not tc["ok"] or tc["product_class"] != "communal_prepared" \
			or tc["ingredient_owner_retains"] != "none_communal":
		fails += 1; print("communal product ", tc)
	if O.transform_title(seed, citizen)["ok"] \
			or O.transform_title(foreign, citizen)["ok"]:
		fails += 1; print("seed/foreign transform granted")
	# Foreign: holder only, citizen taking is theft surface.
	if not O.attempt(foreign, visitor, "eat")["ok"] \
			or O.attempt(foreign, citizen, "eat")["ok"]:
		fails += 1; print("foreign rights")
	var theft: Dictionary = O.unlawful_taking(foreign, citizen)
	if theft["act"] != "theft" or not str(
			theft["consequence"]).contains("accusation"):
		fails += 1; print("theft surface ", theft)
	# Ration: named prisoner eats, citizen delivers not eats,
	# other prisoner refused.
	if not O.attempt(ration, prisoner, "eat")["ok"] \
			or O.attempt(ration, citizen, "eat")["ok"] \
			or not O.attempt(ration, citizen, "haul")["ok"]:
		fails += 1; print("ration rights")
	var prisoner2 := {"id": 32, "actor_class": "prisoner"}
	if O.attempt(ration, prisoner2, "eat")["ok"]:
		fails += 1; print("other prisoner ration granted")
	# Forbidden: scarcity/starving no override.
	var forb := {"kind": "prepared_meal", "forbidden": true}
	if O.attempt(forb, citizen, "eat")["ok"]:
		fails += 1; print("forbidden granted")
	# Last portion: entitled only, earliest tick then lowest
	# id, exactly one winner, prisoner/pet refused in contest.
	var claims := [
		{"id": 8, "actor_class": "citizen", "claim_tick": 5},
		{"id": 7, "actor_class": "citizen", "claim_tick": 5},
		{"id": 21, "actor_class": "visitor", "claim_tick": 9},
		{"id": 31, "actor_class": "prisoner", "claim_tick": 1},
		{"id": 41, "actor_class": "pet", "claim_tick": 1}]
	var contest: Dictionary = O.contest(meal, claims, 1)
	if contest["winners"] != [7] or contest["consumed"] != 1 \
			or contest["refused"].size() != 2:
		fails += 1; print("contest ", contest)
	var contest2: Dictionary = O.contest(meal, claims, 2)
	if contest2["winners"] != [7, 8]:
		fails += 1; print("contest2 ", contest2)
	# Census completeness, hazards, interim labels.
	for r in O.rows():
		if str(r["owner_before"]) == "" or str(r["label"]) \
				!= "candidate_interim_project_chosen_non_classic" \
				or (r["rights"] as Dictionary).size() != 8 \
				or str(r["observable"]) == "":
			fails += 1; print("row incomplete ", r)
	if O.HAZARDS.size() != 4:
		fails += 1; print("hazards")
	# Wiring: kitchen permissions consult entitlement --
	# seed reserve / personal-other / foreign cook refused.
	var K = load("res://scripts/kitchen_permissions.gd")
	if not K.has_method("entitlement_allowed"):
		fails += 1; print("kitchen wiring missing")
	else:
		if K.entitlement_allowed(seed, citizen, "cook") \
				or K.entitlement_allowed(personal, other, "cook") \
				or K.entitlement_allowed(foreign, citizen, "cook") \
				or not K.entitlement_allowed(plant, citizen, "cook"):
			fails += 1; print("kitchen wiring")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.14-food-entitlement-rights") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_30_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
