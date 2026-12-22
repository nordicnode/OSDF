extends SceneTree
## Prompt 17.23 gate PARTIAL: citizen aggregation forms.
## 4 surfaces x 8 aggregation forms = 32 rows (24 possible,
## 8 impossible printed), counted member set with named
## exclusions, exclusive squads, overlapping burrows,
## remainder in no whole, wealth sum and average with
## denominator, emergent fortress wealth derived from
## goods, decomposition and recomposition fidelity.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_aggregation.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["aggregation_forms"]) != 8 \
			or int(c["rows"]) != 32 \
			or int(c["possible_rows"]) != 24 \
			or int(c["impossible_rows"]) != 8 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6 \
			or int(c["counted_kinds"]) != 3 \
			or int(c["excluded_kinds"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.AGGREGATION_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-46.23-17-23-aggregation"] \
					or str(r["template_cited"]) != "70.41" \
					or str(r["host_cited"]) != "17.22":
				fails += 1; lines.append("row " + surface)
	if bool(M.row("population_total", "average")["possible"]) \
			or bool(M.row("household_composition", "emergent_total")["possible"]) \
			or not M.row("nope", "sum").is_empty():
		fails += 1; lines.append("impossible rows")
	# Fixture: 5 counted, visitor/prisoner/absent excluded.
	var o = M.new()
	o.add_citizen("a", "citizen", 100, "miner")
	o.add_citizen("b", "citizen", 50, "mason")
	o.add_citizen("c", "child", 0)
	o.add_citizen("d", "citizen", 30, "miner")
	o.add_citizen("e", "long_term_resident", 20, "bard")
	o.add_citizen("f", "visitor", 999, "bard")
	o.add_citizen("g", "prisoner", 888)
	o.add_citizen("h", "absent", 777, "miner")
	if o.population_total() != 5:
		fails += 1; lines.append("population %d" % o.population_total())
	var comp: Dictionary = o.composition()
	if int(comp["by_kind"]["citizen"]) != 3 \
			or int(comp["by_kind"]["child"]) != 1 \
			or int(comp["excluded"]["visitor"]) != 1 \
			or int(comp["excluded"]["prisoner"]) != 1:
		fails += 1; lines.append("composition %s" % str(comp))
	# Occupation partition sums to population exactly.
	var occ: Dictionary = o.occupation_counts()
	if int(occ["counts"]["miner"]) != 2 \
			or int(occ["no_occupation"]) != 1 \
			or not bool(occ["sums_to_population"]):
		fails += 1; lines.append("occupation partition %s" % str(occ))
	# Memberships: a shared across 2 burrows, e in no whole.
	o.assign_household("a", "h1"); o.assign_household("b", "h1")
	o.assign_household("c", "h1")
	o.assign_squad("a", "s1"); o.assign_squad("b", "s1")
	o.assign_squad("d", "s2")
	o.assign_burrow("a", "b1"); o.assign_burrow("a", "b2")
	o.assign_burrow("b", "b1"); o.assign_burrow("d", "b2")
	var burrow: Dictionary = o.breakdown("burrow")
	if int(burrow["subtotals"]["b1"]) != 2 \
			or int(burrow["subtotals"]["b2"]) != 2 \
			or int(burrow["subtotal_sum"]) != 4 \
			or int(burrow["deduplicated"]) != 3 \
			or int(burrow["overlap"]) != 1 \
			or int(burrow["remainder_count"]) != 2 \
			or bool(burrow["sums_to_population"]):
		fails += 1; lines.append("burrow overlap %s" % str(burrow))
	var household: Dictionary = o.breakdown("household")
	if int(household["subtotals"]["h1"]) != 3 \
			or int(household["overlap"]) != 0 \
			or int(household["remainder_count"]) != 2 \
			or bool(household["sums_to_population"]):
		fails += 1; lines.append("household remainder %s" % str(household))
	var squad: Dictionary = o.breakdown("squad")
	if int(squad["subtotals"]["s1"]) != 2 \
			or int(squad["subtotals"]["s2"]) != 1 \
			or int(squad["overlap"]) != 0:
		fails += 1; lines.append("squad subtotals %s" % str(squad))
	# Squad exclusivity: reassigning a removes them from s1.
	var moved: Dictionary = o.assign_squad("a", "s2")
	var squad2: Dictionary = o.breakdown("squad")
	if str(moved["removed_from"]) != "s1" \
			or int(squad2["subtotals"]["s1"]) != 1 \
			or int(squad2["subtotals"]["s2"]) != 2:
		fails += 1; lines.append("squad exclusivity")
	# Squad maximum 10 refuses the 11th without evicting.
	var full = M.new()
	for i in 11:
		full.add_citizen("m%d" % i, "citizen", 0)
	for i in 10:
		full.assign_squad("m%d" % i, "big")
	if str(full.assign_squad("m10", "big")["standing"]) \
			!= "refused_squad_full" \
			or int(full.breakdown("squad")["subtotals"]["big"]) != 10:
		fails += 1; lines.append("squad maximum 10")
	# Wealth: sum 200 over denominator 5, average 200/5.
	var wealth: Dictionary = o.wealth_rollup()
	if int(wealth["citizen_wealth_sum"]) != 200 \
			or int(wealth["denominator"]) != 5 \
			or int(wealth["average_numerator"]) != 200 \
			or int(wealth["average_denominator"]) != 5 \
			or int(wealth["maximum_citizen_wealth"]) != 100 \
			or int(wealth["minimum_citizen_wealth"]) != 0:
		fails += 1; lines.append("wealth rollup %s" % str(wealth))
	# Empty population shows no invented average.
	var empty: Dictionary = M.new().wealth_rollup()
	if bool(empty["average_shown"]) or int(empty["denominator"]) != 0:
		fails += 1; lines.append("empty average invented")
	# Emergent fortress wealth derived from goods.
	var fort: Dictionary = o.set_fortress_goods({
		"held_worn_created": 200,
		"unclaimed_created": 300,
		"architecture_created": 500,
		"imports_foreign": 70,
		"exports_traded": 40,
	})
	if int(fort["created_wealth"]) != 1000 \
			or int(fort["divergence_from_citizen_sum"]) != 800 \
			or int(fort["imports_foreign"]) != 70 \
			or int(fort["exports_traded"]) != 40:
		fails += 1; lines.append("fortress wealth %s" % str(fort))
	# Shared property counted once, split recomposes value.
	var shared: Dictionary = o.shared_property(91, ["h1", "h2"])
	if int(shared["counted_in_fortress"]) != 91 \
			or int(shared["attributed"]["h1"]) != 46 \
			or int(shared["attributed"]["h2"]) != 45:
		fails += 1; lines.append("shared property %s" % str(shared))
	# Decompose and recompose restores totals and overlap.
	var parts: Dictionary = o.decompose()
	var again: Dictionary = M.recompose(parts["members"])
	if int(again["population"]) != 5 \
			or int(again["citizen_wealth_sum"]) != 200 \
			or int(again["burrow"]["overlap"]) != 1 \
			or int(again["burrow"]["remainder_count"]) != 2:
		fails += 1; lines.append("recompose %s" % str(again))
	# Exit moves count and wealth exactly; no recount.
	var exit_result: Dictionary = o.remove_citizen("e", "death")
	if int(exit_result["population_after"]) != 4 \
			or int(exit_result["wealth_after"]) != 180 \
			or o.population_total() != 4:
		fails += 1; lines.append("exit %s" % str(exit_result))
	# Save/load preserves membership and rollups as saved.
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.population_total() != 4 \
			or int(restored.breakdown("burrow")["overlap"]) != 1 \
			or int(restored.fortress_wealth()["created_wealth"]) != 1000:
		fails += 1; lines.append("save/load aggregation state")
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
		"res://scripts/citizen_aggregation.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("0, 1, or multiple") \
			or not src.contains("most skilled"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.22 owner still validates.
	var neighbour = load("res://scripts/citizen_boundary.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.22 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-46.23-17-23-aggregation") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-46.23-17-23-aggregation"))
	if fails == 0:
		print("Prompt 17.23 gate PASS PARTIAL fails=0 rows=32 possible=24 impossible=8 population=5_counted burrow_overlap=1 remainder=2 wealth=200_over_5 fortress=1000_divergence_800")
	else:
		print("Prompt 17.23 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
