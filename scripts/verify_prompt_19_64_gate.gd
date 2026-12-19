extends SceneTree
## Prompt 19.64 gate PARTIAL naming
## VERIFY-45.03-19-64-boundary (template 70.40).
## Capacity-1/at/+1, seed minimum and caps,
## stack split/merge remainder, freshness cliff
## both approaches, edge ownership, loss events,
## persistence. Negative controls both sides.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"food_seed_boundary_forms.gd")
	var rows: Array = O.census()
	if rows.size() != 80:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	var forms := {}
	for r in rows:
		for k in ["subject_host", "surface",
				"boundary_form",
				"subject_value_class",
				"stockpile_identity",
				"container_identity",
				"stack_identity", "seed_identity",
				"food_identity", "threshold_value",
				"threshold_unit", "behaviour_below",
				"behaviour_exactly_at",
				"behaviour_above",
				"approach_from_below",
				"approach_from_above",
				"edge_ownership", "overflow_fate",
				"rounding",
				"persistence_save_load_retire_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k, " ",
					r["surface"], " ",
					r["boundary_form"])
		if str(r["impossible"]) != "":
			impossible += 1
		forms[str(r["boundary_form"])] = true
	if impossible != 29:
		fails += 1
		print("FAIL impossible count ", impossible)
	for f in ["inclusive_edge", "exclusive_edge",
			"cliff", "gradient", "cap", "floor",
			"saturation", "overflow_refusal",
			"overflow_spill", "overflow_wraparound"]:
		if not forms.has(f):
			fails += 1
			print("FAIL form missing ", f)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Capacity-1 / at / +1, both surfaces share
	# the admit model; overflow refused, no wrap.
	for cap in [1, 10, 100]:
		var below: Dictionary = O.admit(cap - 1, 1, cap)
		if int(below["accepted"]) != 1 or \
				int(below["count"]) != cap or \
				not below["full"]:
			fails += 1
			print("FAIL admit to cap ", cap, below)
		var at: Dictionary = O.admit(cap, 1, cap)
		if int(at["accepted"]) != 0 or \
				int(at["refused"]) != 1 or \
				int(at["count"]) != cap or \
				int(at["discarded"]) != 0 or \
				at["wrapped"]:
			fails += 1
			print("FAIL admit past cap ", cap, at)
		var over: Dictionary = O.admit(cap - 1, 5, cap)
		if int(over["accepted"]) != 1 or \
				int(over["refused"]) != 4:
			fails += 1
			print("FAIL admit overflow ", cap, over)
	if O.admit(-1, 1, 10)["ok"]:
		fails += 1
		print("FAIL negative accepted")

	# Seed reserve, planting minimum, genuine caps.
	if O.planting(0, "plant")["allowed"]:
		fails += 1
		print("FAIL plant zero")
	if not O.planting(1, "plant")["allowed"]:
		fails += 1
		print("FAIL plant last seed")
	if not O.planting(2, "plant")["allowed"]:
		fails += 1
		print("FAIL plant above minimum")
	if O.planting(10, "eat")["allowed"] or \
			O.planting(10, "brew")["allowed"]:
		fails += 1
		print("FAIL eat/brew at reserve")
	if not O.planting(11, "eat")["allowed"]:
		fails += 1
		print("FAIL eat above reserve")
	if O.planting(5, "bogus")["ok"]:
		fails += 1
		print("FAIL unknown use accepted")
	var ss: Dictionary = O.seed_state(200, 3000)
	if not ss["species_saturated"] or \
			not ss["fortress_saturated"] or \
			not ss["reserve_met"]:
		fails += 1
		print("FAIL seed saturation ", ss)
	var ret: Dictionary = O.seed_retain(199, 2999, 5)
	if int(ret["kept"]) != 1 or \
			int(ret["discarded"]) != 4 or \
			ret["harvest_blocked"]:
		fails += 1
		print("FAIL seed retain cap ", ret)
	var ret2: Dictionary = O.seed_retain(0, 3000, 5)
	if int(ret2["kept"]) != 0 or \
			int(ret2["discarded"]) != 5:
		fails += 1
		print("FAIL fortress cap ", ret2)

	# Stack merge cap, remainder, split edges.
	var mg: Dictionary = O.stack_merge(99, 5)
	if int(mg["destination"]) != 100 or \
			int(mg["remainder"]) != 4 or mg["wrapped"]:
		fails += 1
		print("FAIL merge overflow ", mg)
	var mg2: Dictionary = O.stack_merge(100, 5)
	if int(mg2["moved"]) != 0 or \
			int(mg2["remainder"]) != 5:
		fails += 1
		print("FAIL merge at cap ", mg2)
	var sp: Dictionary = O.stack_split(100, 1)
	if int(sp["stack"]) != 99 or int(sp["split"]) != 1:
		fails += 1
		print("FAIL split one ", sp)
	if O.stack_split(5, 0)["ok"] or \
			O.stack_split(5, 6)["ok"]:
		fails += 1
		print("FAIL invalid split accepted")
	var spall: Dictionary = O.stack_split(5, 5)
	if int(spall["stack"]) != 0:
		fails += 1
		print("FAIL split all ", spall)

	# Freshness gradient and spoilage cliff,
	# approached ageing and by preservation.
	for pair in [[100, "fresh"], [51, "fresh"],
			[50, "stale"], [1, "stale"],
			[0, "spoiled"]]:
		var fr: Dictionary = O.freshness(int(pair[0]))
		if str(fr["band"]) != str(pair[1]):
			fails += 1
			print("FAIL freshness ", pair, fr)
	if O.freshness(0)["edible"] or \
			not O.freshness(1)["edible"]:
		fails += 1
		print("FAIL spoilage cliff")
	# Spoiled latch: preservation cannot unspoil.
	if not O.freshness(80, true)["spoiled"]:
		fails += 1
		print("FAIL spoiled latch")
	# Saturation past bounds, never wrap.
	var sat: Dictionary = O.freshness(140)
	if int(sat["percent"]) != 100 or \
			int(sat["discarded"]) != 40:
		fails += 1
		print("FAIL freshness saturation ", sat)
	if O.percent_floor(1, 3) != 33 or \
			O.percent_floor(2, 3) != 66:
		fails += 1
		print("FAIL percent floor")

	# Edge-tile ownership: first claim only.
	var claim: Dictionary = O.claim_edge_tile([7, 9])
	if int(claim["owner"]) != 7:
		fails += 1
		print("FAIL edge owner ", claim)
	if O.claim_edge_tile([])["owned"]:
		fails += 1
		print("FAIL unowned edge claimed")

	# Loss events and persistence exactness.
	var st := {"count": 10, "stack": 100,
		"freshness": 50, "spoiled": false,
		"saturated": true, "stockpile": 7,
		"container": 3, "edge_tile_owner": 7}
	if int(O.loss_event("consumption",
			st)["count"]) != 9:
		fails += 1
		print("FAIL consumption")
	if int(O.loss_event("rot", st)["count"]) != 9:
		fails += 1
		print("FAIL rot")
	var cd: Dictionary = O.loss_event(
		"container_destruction", st)
	if int(cd["contents_on_ground"]) != 10:
		fails += 1
		print("FAIL container destruction ", cd)
	var sd: Dictionary = O.loss_event(
		"stockpile_deletion", st)
	if int(sd["edge_tile_owner"]) != -1:
		fails += 1
		print("FAIL stockpile deletion ", sd)
	if O.loss_event("bogus", st)["ok"]:
		fails += 1
		print("FAIL unknown loss event")
	var saved: Dictionary = O.save_state(st)
	var loaded: Dictionary = O.load_state(saved)
	if loaded != saved or int(loaded["count"]) != 10 \
			or int(loaded["freshness"]) != 50:
		fails += 1
		print("FAIL persistence ", loaded)

	# Register row exactly once; wiring present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-45.03-19-64-boundary") != 1:
		fails += 1
		print("FAIL register row count")
	var KP = load("res://scripts/kitchen_permissions.gd")
	var cen: Dictionary = \
		KP.food_seed_boundary_census()
	if int(cen["rows"]) != 80 or \
			str(cen["status"]) != "PARTIAL":
		fails += 1
		print("FAIL wiring ", cen)

	print("verify_prompt_19_64_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size(),
		" impossible=", impossible)
	quit(1 if fails > 0 else 0)
