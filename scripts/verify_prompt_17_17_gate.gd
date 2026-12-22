extends SceneTree
## Prompt 17.17 gate PARTIAL: unit-list mechanics ceiling.
## 5 mechanics x 5 hidden changes = 25 rows (22 possible,
## 3 impossible printed), mechanics computed from the
## entitled set only, hidden arrival/death/profession change
## move nothing until discovery, stale labels corrected on
## discovery, Missing at disappearance is the bounded
## faithful leak, search neither confirms nor denies a
## hidden unit, zoom is never a back door. Interim behind
## the 1 open verification row; PARTIAL.
func _seed(M) -> RefCounted:
	var o = M.new()
	o.add_unit("miner_a", "mining", 1, true)
	o.add_unit("farmer_b", "farmers", 2, true)
	o.add_unit("miner_c", "mining", 3, true)
	return o

func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_mechanics_ceiling.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["mechanics"]) != 5 \
			or int(c["hidden_changes"]) != 5 \
			or int(c["rows"]) != 25 \
			or int(c["possible_rows"]) != 22 \
			or int(c["impossible_rows"]) != 3 \
			or int(c["hazards"]) != 4 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for mechanic in M.MECHANICS:
		for change in M.HIDDEN_CHANGES:
			var r: Dictionary = M.row(mechanic, change)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-40.27-17-17-knowledge"] \
					or str(r["template_cited"]) != "70.34" \
					or str(r["host_cited"]) != "17.5":
				fails += 1; lines.append("row " + mechanic)
	if bool(M.row("total_count", "profession_change")["possible"]) \
			or bool(M.row("zoom", "profession_change")["possible"]) \
			or bool(M.row("profession_label",
				"hidden_presence")["possible"]) \
			or not M.row("nope", "death").is_empty():
		fails += 1; lines.append("impossible rows")
	# Baseline mechanics: category order, then arrival order.
	var owner = _seed(M)
	var base: Dictionary = owner.mechanics()
	if base["citizens_sorted"] != ["miner_a", "miner_c", "farmer_b"] \
			or int(base["citizens_count"]) != 3 \
			or int(base["dead_missing_count"]) != 0 \
			or int((base["group_subtotals"] as Dictionary)
				.get("mining", 0)) != 2:
		fails += 1; lines.append("baseline %s" % str(base))
	# Hidden arrival: no count, sort, subtotal or label moves
	# until learned; then all move together.
	owner.add_unit("new_d", "carpentry", 4, false)
	owner.hidden_change("arrival", "new_d")
	if owner.mechanics() != base:
		fails += 1; lines.append("hidden arrival leaked")
	owner.learn("new_d")
	var after_arrival: Dictionary = owner.mechanics()
	if int(after_arrival["citizens_count"]) != 4 \
			or after_arrival["citizens_sorted"] != \
				["miner_a", "miner_c", "new_d", "farmer_b"]:
		fails += 1; lines.append("learned arrival %s"
			% str(after_arrival))
	# Undiscovered death: believed present, stale-as-of set,
	# mechanics frozen; discovery resolves to Deceased, a
	# distinct form from Missing.
	owner.hidden_change("death", "farmer_b")
	if owner.mechanics() != after_arrival \
			or str(owner.belief("farmer_b")["believed_status"]) \
				!= "present" \
			or int(owner.belief("farmer_b")["stale_as_of"]) < 0:
		fails += 1; lines.append("undiscovered death leaked")
	owner.learn("farmer_b")
	var after_death: Dictionary = owner.mechanics()
	if int(after_death["citizens_count"]) != 3 \
			or int(after_death["dead_missing_count"]) != 1 \
			or str((after_death["labels"] as Dictionary)
				.get("farmer_b", "")) != "Deceased" \
			or int(owner.belief("farmer_b")["stale_as_of"]) != -1:
		fails += 1; lines.append("learned death %s" % str(after_death))
	# Profession change unobserved: label and subtotal stay
	# stale; correction channel moves both on discovery.
	owner.hidden_change("profession_change", "miner_a", "farmers")
	if owner.mechanics() != after_death:
		fails += 1; lines.append("profession change leaked")
	owner.learn("miner_a")
	var after_prof: Dictionary = owner.mechanics()
	if str((after_prof["labels"] as Dictionary)
			.get("miner_a", "")) != "farmers" \
			or int((after_prof["group_subtotals"] as Dictionary)
				.get("mining", 0)) != 1 \
			or after_prof["citizens_sorted"] != \
				["miner_c", "new_d", "miner_a"]:
		fails += 1; lines.append("learned profession %s"
			% str(after_prof))
	# Hidden presence: search answers identically for a hidden
	# unit and a nonexistent one; zoom refused generically.
	owner.add_unit("spy_e", "rangers", 5, false)
	owner.hidden_change("hidden_presence", "spy_e")
	if owner.mechanics() != after_prof \
			or owner.search("spy_e") != owner.search("ghost_z") \
			or not owner.search("spy_e").is_empty() \
			or str(owner.zoom("spy_e")["standing"]) \
				!= str(owner.zoom("ghost_z")["standing"]):
		fails += 1; lines.append("hidden presence confirmed")
	# Disappearance: the bounded faithful leak. Missing label
	# and counts move at once, identity and moment only; no
	# Deceased collapse, no zoom, no cause or location.
	owner.hidden_change("disappearance", "miner_c")
	var after_missing: Dictionary = owner.mechanics()
	if str((after_missing["labels"] as Dictionary)
			.get("miner_c", "")) != "Missing" \
			or int(after_missing["citizens_count"]) != 2 \
			or int(after_missing["dead_missing_count"]) != 2 \
			or str(owner.zoom("miner_c")["standing"]) \
				!= "zoom_refused_no_entitlement" \
			or str(owner.belief("miner_c")["believed_status"]) \
				!= "missing":
		fails += 1; lines.append("missing leak %s"
			% str(after_missing))
	# Rediscovery alive corrects Missing back to present;
	# rediscovery dead resolves Missing into Deceased only
	# on evidence.
	owner.units["miner_c"]["true_status"] = "present"
	owner.learn("miner_c")
	if str(owner.belief("miner_c")["believed_status"]) != "present":
		fails += 1; lines.append("rediscovery alive")
	# Permuted hidden changes: identical mechanics regardless
	# of the order hidden changes occurred in.
	var snaps: Array = []
	for order in [["death", "profession_change"],
			["profession_change", "death"]]:
		var o = _seed(M)
		for change in order:
			if change == "death":
				o.hidden_change("death", "farmer_b")
			else:
				o.hidden_change("profession_change",
					"miner_a", "peasants")
		snaps.append(o.mechanics())
	if snaps[0] != snaps[1]:
		fails += 1; lines.append("permutation mechanics differ")
	# Save and load preserve truth, belief and stale-as-of;
	# reload never refreshes belief to truth.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if restored.mechanics() != owner.mechanics() \
			or restored.belief("spy_e") != owner.belief("spy_e"):
		fails += 1; lines.append("save/load mechanics")
	# Refusals: duplicate, unknown profession, unknown change.
	if str(owner.add_unit("miner_a", "mining", 9, true)
			["standing"]) != "refused_duplicate_or_empty" \
			or str(owner.add_unit("x", "wizard", 9, true)
				["standing"]) != "refused_unknown_profession" \
			or str(owner.hidden_change("nope", "miner_a")
				["standing"]) != "rejected_unknown_change":
		fails += 1; lines.append("refusals")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/unit_list_mechanics_ceiling.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("moment a dwarf goes") \
			or not src.contains("faithful leak"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.16 owner still validates.
	var neighbour = load("res://scripts/list_selection_stability.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.16 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-40.27-17-17-knowledge") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-40.27-17-17-knowledge"))
	if fails == 0:
		print("Prompt 17.17 gate PASS PARTIAL fails=0 rows=25 possible=22 impossible=3 ceiling=entitled_set missing=faithful_leak_bounded")
	else:
		print("Prompt 17.17 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
