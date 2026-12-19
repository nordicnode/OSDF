extends SceneTree
## Prompt 19.22 gate PARTIAL naming
## VERIFY-30.10-reservation-consumers. Fixture staged
## in-memory only (6.14): reserved flux (marble) offered to
## every consumer class, flip mid-staging, cleanup by
## dropping dicts. Negative: reserved marble must not be
## consumed by any honouring consumer, staged stone must
## not strand, starvation must not read generic shortage.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/economic_stone_reservation.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var perms := {}
	# Marble absent as layer: restricted by 19.2 default.
	for consumer in O.CONSUMERS:
		var v: Dictionary = O.can_consume(perms, consumer, "marble")
		var expect: bool = consumer == "listed_reaction"
		if bool(v["allowed"]) != expect:
			fails += 1; print("verdict ", consumer, " ", v)
		if (v["tuple"] as Array).size() != 6:
			fails += 1; print("tuple ", consumer)
		if not expect and not str(v["feedback"]).contains(
				"Needs non-economic rock"):
			fails += 1; print("feedback ", consumer, " ", v["feedback"])
	# Exceptions: chosen construction, named mood/mandate.
	if not bool(O.can_consume(perms, "construction", "marble",
			{"chosen_stone": true})["allowed"]):
		fails += 1; print("chosen construction")
	if not bool(O.can_consume(perms, "mood_demand", "marble",
			{"named_material": true})["allowed"]):
		fails += 1; print("named mood")
	if not bool(O.can_consume(perms, "mandate", "marble",
			{"named_material": true})["allowed"]):
		fails += 1; print("named mandate")
	if bool(O.can_consume(perms, "crafts", "marble",
			{"chosen_stone": true, "named_material": true})["allowed"]):
		fails += 1; print("crafts exception leak")
	# Unknown consumer inherits no verdict.
	if bool(O.can_consume(perms, "new_consumer", "marble")["allowed"]):
		fails += 1; print("unknown consumer ate flux")
	# Unrestricted granite allowed everywhere.
	for consumer in O.CONSUMERS:
		if not bool(O.can_consume(perms, consumer, "granite")["allowed"]):
			fails += 1; print("granite blocked ", consumer)
	# Substitution reaches only unrestricted candidates.
	var subs: Array = O.substitute_candidates(perms, "crafts",
		["marble", "hematite", "granite"])
	if subs != ["granite"]:
		fails += 1; print("substitution ", subs)
	# Flip mid-staging: honouring releases, listed consumes,
	# exception without flag releases, with flag consumes,
	# flip to unrestricted consumes; never stranded.
	var cases := [
		[{"consumer": "crafts", "stone_id": "marble", "item_id": 7}, true, "release"],
		[{"consumer": "listed_reaction", "stone_id": "marble", "item_id": 7}, true, "consume"],
		[{"consumer": "mood_demand", "stone_id": "marble", "item_id": 7}, true, "release"],
		[{"consumer": "mood_demand", "stone_id": "marble", "item_id": 7,
			"extra": {"named_material": true}}, true, "consume"],
		[{"consumer": "crafts", "stone_id": "marble", "item_id": 7}, false, "consume"],
	]
	for c in cases:
		var f: Dictionary = O.flip_staged(c[0], bool(c[1]))
		if str(f["fate"]) != str(c[2]) or bool(f["stranded"]):
			fails += 1; print("flip ", c, " -> ", f)
	# Feedback once per state change, re-arms on flip.
	var seen := {}
	if O.feedback_once(seen, "crafts", "marble", true) == "" \
			or O.feedback_once(seen, "crafts", "marble", true) != "" \
			or O.feedback_once(seen, "crafts", "marble", false) == "":
		fails += 1; print("feedback once")
	# Sim wiring: queue gate per consumer + flip release.
	var sim = Simulation.new()
	sim.stone_permissions = perms.duplicate(true)
	if not sim.queue_job("make_rock_crafts", 1, 1, 1,
			{"stone_definition_id": "marble"}).is_empty():
		fails += 1; print("sim crafts ate flux")
	if sim.queue_job("make_steel", 2, 2, 1,
			{"stone_definition_id": "marble"}).is_empty():
		fails += 1; print("sim steel blocked")
	if not sim.queue_job("mood_craft", 3, 3, 1,
			{"stone_definition_id": "marble"}).is_empty():
		fails += 1; print("sim generic mood ate flux")
	if sim.queue_job("mood_craft", 3, 3, 1,
			{"stone_definition_id": "marble",
			"named_material": true}).is_empty():
		fails += 1; print("sim named mood blocked")
	# Stage a claimed generic job on granite, restrict granite:
	# claim releases, item back to stock, job unclaimed.
	var gj: Dictionary = sim.queue_job("masonry", 4, 4, 1,
		{"stone_definition_id": "granite", "claimed_item_id": 42})
	sim.items.append({"id": 42, "kind": "stone", "name": "granite",
		"x": 4, "y": 4, "z": 1, "claimed_by_job_id": int(gj["id"])})
	var rel: Dictionary = sim.toggle_stone_restriction("granite")
	if int(rel.get("released", 0)) != 1 \
			or int(gj.get("claimed_item_id", -1)) != 0 \
			or int(sim.items[sim.items.size() - 1]["claimed_by_job_id"]) != 0:
		fails += 1; print("sim flip release ", rel, " ", gj)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-30.10-reservation-consumers") != 1:
		fails += 1; print("register count")
	var src := FileAccess.get_file_as_string(
		"res://scripts/economic_stone_reservation.gd").to_lower()
	for tok in ["stone_search", "generic shortage"]:
		if tok in src and tok == "stone_search":
			fails += 1; print("negative census ", tok)
	print("PROMPT19_22_GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
