extends SceneTree
## Prompt 19.2 gate PARTIAL: D19.2-1/D19.2-2 deferred in 19.9,
## VRF-19.2-stone-catalogue/keying. Ref48 tabs/footer/colours,
## defaults, generic vs named gating, starvation, persistence.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stone_permissions.gd")
	if O.CATEGORIES != ["Economic Stone", "Other Stone"]:
		fails += 1; print("categories")
	if not ("Tab: Stone type" in O.FOOTER and "Enter: Set" in O.FOOTER):
		fails += 1; print("footer ", O.FOOTER)
	var perms := {}
	var present := ["chalk", "granite"]
	var econ: Array = O.rows(perms, 0, present)
	var other: Array = O.rows(perms, 1, present)
	# All listed regardless of stock; defaults exact.
	var by := {}
	for r in econ + other:
		by[str(r["definition_id"])] = r
	if not bool(by["marble"]["restricted"]):
		fails += 1; print("marble absent layer must restrict")
	if bool(by["chalk"]["restricted"]):
		fails += 1; print("chalk layer present must allow (ref48 green)")
	if not bool(by["hematite"]["restricted"]) or bool(by["granite"]["restricted"]):
		fails += 1; print("defaults hematite/granite")
	if econ.size() < 15 or other.size() < 8:
		fails += 1; print("catalogue sizes ", econ.size(), other.size())
	# Generic excludes restricted, named reaction still consumes.
	if O.job_allowed(perms, "masonry", {"stone_definition_id": "marble"}, present):
		fails += 1; print("mason ate flux")
	if not O.job_allowed(perms, "make_steel", {"stone_definition_id": "marble"}, present):
		fails += 1; print("steel blocked by restriction")
	if not O.job_allowed(perms, "smelt_ore", {"stone_definition_id": "hematite"}, present):
		fails += 1; print("smelt blocked")
	if not O.job_allowed(perms, "masonry", {"stone_definition_id": "granite"}, present):
		fails += 1; print("granite generic blocked")
	# Manager generic same gate; chosen construction allowed.
	if O.job_allowed(perms, "make_rock_crafts", {"stone_definition_id": "hematite", "manager": true}, present):
		fails += 1; print("manager bypass")
	if not O.job_allowed(perms, "masonry", {"stone_definition_id": "marble", "chosen_stone": true}, present):
		fails += 1; print("chosen stone overridden")
	# Starvation honest: only restricted candidates -> none.
	if O.choose_generic(perms, ["marble", "hematite"], present) != "":
		fails += 1; print("starvation ate reserved")
	if O.choose_generic(perms, ["marble", "granite"], present) != "granite":
		fails += 1; print("choose generic")
	# Toggle + stock-out persistence (perms survive rows rebuild).
	O.toggle(perms, "marble", present)
	if O.is_restricted(perms, "marble", present):
		fails += 1; print("toggle off")
	O.toggle(perms, "marble", present)
	var econ2: Array = O.rows(perms, 0, present)
	for r in econ2:
		if str(r["definition_id"]) == "marble" and not bool(r["restricted"]):
			fails += 1; print("toggle persistence")
	# Reaction browsing Left/Right index clamps, genuine names.
	var def: Dictionary = O.definition("alabaster")
	if O.reaction_at(def, 0) != "Make plaster powder" or O.reaction_at(def, 9) != "Make plaster powder":
		fails += 1; print("reaction browse")
	# Transitions preserved, cited owners.
	for t in ["save_load", "retire", "unretire", "reclaim"]:
		if str(O.transition_delta(t)["delta"]) != "preserved":
			fails += 1; print("transition ", t)
	# Sim wiring: queue gate + serialize round-trip.
	var sim = Simulation.new()
	sim.stone_permissions = perms.duplicate(true)
	var refused: Dictionary = sim.queue_job("masonry", 1, 1, 1, {"stone_definition_id": "marble"})
	if not refused.is_empty():
		fails += 1; print("sim generic gate ", refused)
	var steel: Dictionary = sim.queue_job("make_steel", 2, 2, 1, {"stone_definition_id": "marble"})
	if steel.is_empty():
		fails += 1; print("sim steel gate")
	sim.toggle_stone_restriction("granite")
	var sim2 = Simulation.deserialize(sim.serialize())
	if not bool(sim2.stone_permissions["granite"]["restricted"]) \
			or not bool(sim2.stone_permissions["marble"]["restricted"]):
		fails += 1; print("serialize stone perms")
	var src := FileAccess.get_file_as_string("res://scripts/stone_permissions.gd").to_lower()
	for tok in ["stone_search", "stone_sort", "search_box"]:
		if tok in src:
			fails += 1; print("negative census ", tok)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-19.2-stone-catalogue", "VRF-19.2-stone-keying"]:
		if reg.count(rid) != 1:
			fails += 1; print("register ", rid, reg.count(rid))
	print("PROMPT19_2_GATE ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
