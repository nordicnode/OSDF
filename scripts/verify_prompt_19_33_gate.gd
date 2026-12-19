extends SceneTree
## Prompt 19.33 gate PARTIAL naming VERIFY-35.13-precedence.
## One reserved + one unreserved stone against claimant
## pairs, with/without emergency, permuted claim orders.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/economic_stone_precedence.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 190:
		fails += 1; print("census ", O.census().size())
	# Tuple completeness on a sample row.
	var t: Dictionary = O.tuple_for("emergency_walling",
		"listed_reaction", true, false)
	for k in ["claimant_classes", "rank_and_composition",
			"exemption_scope_and_duration",
			"override_stacking_ceiling", "lawful_tie_break",
			"loser_fate", "evaluation_order", "feedback_surface",
			"stances", "preference_order", "pairwise_winner_reserved"]:
		if not t.has(k):
			fails += 1; print("tuple missing ", k)
	if str(t["pairwise_winner_reserved"]) != "emergency_walling":
		fails += 1; print("emergency should outrank listed ", t)
	if str(O.pairwise_winner("emergency_walling",
			"listed_reaction", false, false)) != "listed_reaction":
		fails += 1; print("no emergency: listed wins")
	if str(O.pairwise_winner("crafts", "trade", true, false)) != "":
		fails += 1; print("honouring pair must not take reserved")
	if str(O.pairwise_winner("crafts", "crafts", false, false)) \
			!= "impossible_self_pair":
		fails += 1; print("self pair")
	# Exemption bounds + stacking ceiling.
	var ex: Dictionary = O.exemption_active("emergency_walling", true, 5)
	if not bool(ex["active"]) or int(ex["effective_stack"]) != 1:
		fails += 1; print("stacking ceiling ", ex)
	if bool(O.exemption_active("emergency_walling", false)["active"]):
		fails += 1; print("exemption persisted past emergency")
	var stones := [
		{"id": 1, "definition_id": "marble", "restricted": true},
		{"id": 2, "definition_id": "granite", "restricted": false}]
	# Emergency vs listed, both orders: emergency prefers
	# unreserved granite, listed takes reserved marble.
	for claims in [
			[{"id": 1, "consumer": "emergency_walling", "tick": 0},
			 {"id": 2, "consumer": "listed_reaction", "tick": 0,
			  "stone_definition_id": "marble"}],
			[{"id": 2, "consumer": "listed_reaction", "tick": 0,
			  "stone_definition_id": "marble"},
			 {"id": 1, "consumer": "emergency_walling", "tick": 0}]]:
		var r: Dictionary = O.resolve({}, claims, stones, true)
		var by_claim := {}
		for a in r["allocations"]:
			by_claim[int(a["claim_id"])] = int(a["stone_id"])
		if by_claim != {1: 2, 2: 1} or (r["notices"] as Array).size() != 1:
			fails += 1; print("emergency+listed ", r)
	# No unreserved: emergency outranks listed for reserved.
	var r2: Dictionary = O.resolve({}, [
		{"id": 2, "consumer": "listed_reaction", "tick": 0,
		 "stone_definition_id": "marble"},
		{"id": 1, "consumer": "emergency_walling", "tick": 5}],
		[stones[0]], true)
	if (r2["allocations"] as Array).size() != 1 \
			or int(r2["allocations"][0]["claim_id"]) != 1 \
			or (r2["losers"] as Array).size() != 1 \
			or str(r2["losers"][0]["fate"]) != "deferred_queued":
		fails += 1; print("reserved contest ", r2)
	# Without emergency emergency_walling honours: listed wins,
	# walling deferred (no unreserved in this fixture).
	var r3: Dictionary = O.resolve({}, [
		{"id": 1, "consumer": "emergency_walling", "tick": 0},
		{"id": 2, "consumer": "listed_reaction", "tick": 0,
		 "stone_definition_id": "marble"}], [stones[0]], false)
	if int(r3["allocations"][0]["claim_id"]) != 2:
		fails += 1; print("no-emergency contest ", r3)
	# Honouring consumers take unreserved, never reserved;
	# trade likewise; unknown refused reserved.
	var r4: Dictionary = O.resolve({}, [
		{"id": 1, "consumer": "crafts", "tick": 0},
		{"id": 2, "consumer": "trade", "tick": 0},
		{"id": 3, "consumer": "new_consumer", "tick": 0}],
		stones, true)
	for a in r4["allocations"]:
		if bool(a["restricted"]):
			fails += 1; print("honouring ate reserved ", r4)
	if (r4["losers"] as Array).size() != 2:
		fails += 1; print("losers fate ", r4)
	# Named mood vs chosen construction, permuted: mood rank wins.
	for claims in [
			[{"id": 1, "consumer": "construction", "tick": 0,
			  "stone_definition_id": "marble",
			  "extra": {"chosen_stone": true}},
			 {"id": 2, "consumer": "mood_demand", "tick": 9,
			  "stone_definition_id": "marble",
			  "extra": {"named_material": true}}],
			[{"id": 2, "consumer": "mood_demand", "tick": 9,
			  "stone_definition_id": "marble",
			  "extra": {"named_material": true}},
			 {"id": 1, "consumer": "construction", "tick": 0,
			  "stone_definition_id": "marble",
			  "extra": {"chosen_stone": true}}]]:
		var r5: Dictionary = O.resolve({}, claims, [stones[0]], false)
		if int(r5["allocations"][0]["claim_id"]) != 2:
			fails += 1; print("mood vs construction ", r5)
	# Tie-break: same class, earlier tick then lower id,
	# regardless of input order.
	var r6: Dictionary = O.resolve({}, [
		{"id": 9, "consumer": "crafts", "tick": 3},
		{"id": 4, "consumer": "crafts", "tick": 3},
		{"id": 7, "consumer": "crafts", "tick": 1}],
		[stones[1]], false)
	if int(r6["allocations"][0]["claim_id"]) != 7:
		fails += 1; print("tie tick ", r6)
	var r7: Dictionary = O.resolve({}, [
		{"id": 9, "consumer": "crafts", "tick": 3},
		{"id": 4, "consumer": "crafts", "tick": 3}],
		[stones[1]], false)
	if int(r7["allocations"][0]["claim_id"]) != 4:
		fails += 1; print("tie id ", r7)
	# Sim wiring.
	var sim = Simulation.new()
	var sr: Dictionary = sim.stone_claim_precedence([
		{"id": 1, "consumer": "emergency_walling", "tick": 0},
		{"id": 2, "consumer": "listed_reaction", "tick": 0,
		 "stone_definition_id": "marble"}], stones, true)
	if (sr["allocations"] as Array).size() != 2:
		fails += 1; print("sim wiring ", sr)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-35.13-precedence") != 1:
		fails += 1; print("register count")
	print("PROMPT19_33_GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
