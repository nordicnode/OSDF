extends SceneTree
## Prompt 19.29 gate PARTIAL naming
## VERIFY-33.13-animal-title-custody. One marked animal per
## class plus newborn offspring of pet/livestock/foreign
## mothers; slaughter/training/assignment/sale/release
## attempted on each; pet-owner-death and capture variants.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/animal_title_custody.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.rows().size() != 13:
		fails += 1; print("rows ", O.rows().size())
	# Marked fixture, one per base class.
	var pet := {"id": 1, "species": "cat", "tame": true,
		"owner_id": 7, "faction": "fortress"}
	var cow := {"id": 2, "species": "cow", "tame": true,
		"faction": "fortress"}
	var wolf := {"id": 3, "species": "wolf", "tame": false,
		"faction": "fortress"}
	var caged := {"id": 4, "species": "wolf", "tame": false,
		"caged": true, "faction": "fortress"}
	var caravan := {"id": 5, "species": "horse", "tame": true,
		"faction": "caravan"}
	var mount := {"id": 6, "species": "horse", "tame": true,
		"captured_mount": true, "faction": "fortress"}
	var expect := [[pet, "pet"], [cow, "livestock"],
		[wolf, "wild_liberty"], [caged, "caged_wild"],
		[caravan, "foreign"], [mount, "captured_mount"]]
	for e in expect:
		if O.classify(e[0]) != e[1]:
			fails += 1; print("classify ", e, O.classify(e[0]))
	# Rights attempts: only livestock slaughter/geld/sale;
	# pet/foreign/caged/captured refused, never converted.
	for right in ["slaughter", "gelding", "sale_trade",
			"butchery_carcass"]:
		if not O.attempt(cow, right)["ok"]:
			fails += 1; print("livestock refused ", right)
		for a in [pet, wolf, caged, caravan, mount]:
			var r: Dictionary = O.attempt(a, right)
			if r["ok"] or not str(r["reason"]).begins_with(
					"refused_title_"):
				fails += 1; print("nonowned granted ", right, r)
	# Training/assignment/release per bundle.
	if not O.attempt(caged, "training")["ok"] \
			or not O.attempt(caged, "release")["ok"] \
			or not O.attempt(cow, "war_hunting_assignment")["ok"]:
		fails += 1; print("training/release refused")
	for a in [pet, caravan, mount]:
		if O.attempt(a, "release")["ok"]:
			fails += 1; print("release granted ", O.classify(a))
	if O.attempt(pet, "war_hunting_assignment")["ok"] \
			or O.attempt(caravan, "pasture_cage_assignment")["ok"]:
		fails += 1; print("assignment granted")
	if not O.attempt(pet, "slaughter", "owner")["ok"]:
		fails += 1; print("owner consent route refused")
	if O.attempt(mount, "slaughter", "claimant")["ok"] \
			or O.attempt(cow, "nope")["ok"]:
		fails += 1; print("claimant/unknown granted")
	# Custody alone never moves title, any class.
	for ev in O.CUSTODY_EVENTS:
		for a in [pet, cow, caged, caravan, mount]:
			var r2: Dictionary = O.apply_event(a, ev)
			if not r2["ok"] or r2["title_moved"] \
					or r2["title_class"] != O.classify(a):
				fails += 1; print("custody moved ", ev, r2)
	# Newborn offspring: holder printed at birth, mother
	# custodian distinct, cage/pasture of birth irrelevant.
	var births := [[pet, "offspring_pet"],
		[cow, "offspring_livestock"],
		[caravan, "offspring_foreign"],
		[caged, "offspring_caged"],
		[wolf, "offspring_wild"],
		[mount, "offspring_captured"]]
	for b in births:
		var r3: Dictionary = O.apply_event(b[0], "birth")
		if not r3["ok"] or r3["title_class"] != b[1]:
			fails += 1; print("birth ", b[1], r3)
		var baby := {"newborn": true,
			"mother_title_class": O.classify(b[0]),
			"caged": true, "pastured": true}
		if O.classify(baby) != b[1]:
			fails += 1; print("baby classify ", b[1])
	# Pet-owner death: orphaned dispute row, slaughter still
	# refused, successor only via printed resolution.
	var dead: Dictionary = O.apply_event(pet, "pet_owner_death")
	if not dead["ok"] or dead["title_class"] != "pet_orphaned":
		fails += 1; print("owner death ", dead)
	var orphan := {"title_class": "pet_orphaned", "tame": true}
	if O.attempt(orphan, "slaughter")["ok"] \
			or O.attempt(orphan, "sale_trade")["ok"]:
		fails += 1; print("orphan livestock rights")
	for ev_to in [["heir_adopts", "pet"],
			["orphan_to_livestock", "livestock"]]:
		var r4: Dictionary = O.apply_event(orphan, ev_to[0])
		if not r4["ok"] or r4["title_class"] != ev_to[1]:
			fails += 1; print("successor ", ev_to, r4)
	# Capture variants: wild caged stays unowned; invader
	# mount contested; taming is the title trigger.
	var cap: Dictionary = O.apply_event(wolf, "capture_wild")
	if not cap["ok"] or cap["title_class"] != "caged_wild":
		fails += 1; print("capture wild ", cap)
	var cap2: Dictionary = O.apply_event(caravan,
		"capture_invader_mount")
	if not cap2["ok"] or cap2["title_class"] != "captured_mount":
		fails += 1; print("capture mount ", cap2)
	var tame: Dictionary = O.apply_event(caged, "taming_caged")
	if not tame["ok"] or tame["title_class"] != "livestock":
		fails += 1; print("taming ", tame)
	if O.apply_event(cow, "capture_wild")["ok"] \
			or O.apply_event(cow, "nope")["ok"]:
		fails += 1; print("bad transfer accepted")
	# Trade/adoption/escape/release transfers.
	var seq := [[cow, "sold_or_gifted", "foreign"],
		[caravan, "bought_or_received", "livestock"],
		[cow, "adoption", "pet"],
		[caged, "escape_caged", "wild_liberty"],
		[caged, "release_caged", "wild_liberty"],
		[mount, "dispute_resolved_fortress", "livestock"],
		[mount, "dispute_resolved_foreign", "foreign"]]
	for s in seq:
		var r5: Dictionary = O.apply_event(s[0], s[1])
		if not r5["ok"] or r5["title_class"] != s[2] \
				or not r5["title_moved"]:
			fails += 1; print("transfer ", s[1], r5)
	# Census completeness, hazards, interim labels, markers.
	for r in O.rows():
		if str(r["owner_before"]) == "" \
				or str(r["label"]) \
					!= "candidate_interim_project_chosen_non_classic" \
				or str(r["observable"]["animals_screen_marker"]) == "":
			fails += 1; print("row incomplete ", r)
	if O.HAZARDS.size() != 6:
		fails += 1; print("hazards")
	# Wiring: animals screen eligibility consults title --
	# pet war training refused, livestock slaughter allowed.
	var A = load("res://scripts/animals_screen.gd")
	var pet_dog := {"id": 10, "species": "dog", "tame": true,
		"owner_id": 7, "faction": "fortress", "sex": "M"}
	var stray_dog := {"id": 11, "species": "dog", "tame": true,
		"faction": "fortress", "sex": "M"}
	if A.eligible(pet_dog, "war") \
			or not A.eligible(stray_dog, "war") \
			or A.eligible(pet_dog, "slaughter") \
			or not A.eligible(stray_dog, "slaughter"):
		fails += 1; print("animals wiring")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.13-animal-title-custody") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_29_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
