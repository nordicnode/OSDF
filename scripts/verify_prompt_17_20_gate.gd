extends SceneTree
## Prompt 17.20 gate PARTIAL: citizen-list absence forms.
## 4 categories x 5 absence forms = 20 rows (12 possible,
## 8 impossible printed), zero population distinct from
## empty and filtered-empty categories, explicit zero
## counts, unknown fate never dead, known-dead-no-corpse
## inventing no corpse, zoom refusing with no default.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_list_absence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["categories"]) != 4 or int(c["absence_forms"]) != 5 \
			or int(c["rows"]) != 20 \
			or int(c["possible_rows"]) != 12 \
			or int(c["impossible_rows"]) != 8 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for category in M.CATEGORIES:
		for form in M.ABSENCE_FORMS:
			var r: Dictionary = M.row(category, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-43.23-17-20-absence"] \
					or str(r["template_cited"]) != "70.38" \
					or str(r["host_cited"]) != "17.19":
				fails += 1; lines.append("row " + category)
	if bool(M.row("dead", "unknown_fate")["possible"]) \
			or bool(M.row("missing", "known_dead_no_corpse")["possible"]) \
			or bool(M.row("citizens", "empty_category")["possible"]) \
			or not M.row("nope", "unknown_fate").is_empty():
		fails += 1; lines.append("impossible rows")
	var o = M.new()
	# Zero population: explicit zero, distinct text, zoom
	# and view refuse, no placeholder or default target.
	var z: Dictionary = o.category_view("citizens")
	if str(z["absence_form"]) != "zero_population" \
			or int(z["count"]) != 0 \
			or str(z["count_text"]) != "0" \
			or str(z["count_form"]) != "zero_explicit" \
			or str(z["empty_state_text"]) != "No citizens. Population 0." \
			or str(o.action("citizens", "zoom")["standing"]) != "refused_no_target" \
			or str(o.request_default("citizens")["standing"]) != "refused_no_default_substitution":
		fails += 1; lines.append("zero population")
	# Empty dead and missing beside living citizens are
	# empty categories, not zero population.
	o.add_member("a", "alive_citizen", "miner")
	o.add_member("b", "alive_citizen", "farmer")
	if str(o.category_view("dead")["absence_form"]) != "empty_category" \
			or str(o.category_view("missing")["absence_form"]) != "empty_category" \
			or str(o.category_view("dead")["count_text"]) != "0" \
			or str(o.category_view("citizens")["absence_form"]) != "present" \
			or int(o.population()) != 2:
		fails += 1; lines.append("empty categories")
	# Filtered to none is distinct from empty: members
	# exist unfiltered, text and form say so.
	var f: Dictionary = o.category_view("citizens", "smith")
	if str(f["absence_form"]) != "filtered_empty" \
			or int(f["count"]) != 0 \
			or int(f["unfiltered_count"]) != 2 \
			or str(f["empty_state_text"]) == str(o.category_view("dead")["empty_state_text"]) \
			or int(o.category_view("citizens", "miner")["count"]) != 1:
		fails += 1; lines.append("filtered empty")
	# Unknown fate: Missing, never Deceased, fate not
	# known, zoom refuses with no invented location.
	o.add_member("c", "missing_unknown_fate", "miner")
	if str(o.list_label("c")) != "Missing" \
			or str(o.category_view("missing")["absence_form"]) != "unknown_fate" \
			or str(o.negation("c")["wording"]) != "fate_not_known" \
			or str(o.action("missing", "zoom", "c")["standing"]) != "refused_fate_not_known" \
			or str(o.action("missing", "view", "c")["standing"]) != "permitted":
		fails += 1; lines.append("unknown fate")
	# Known-dead-no-corpse: Deceased, never merely
	# Missing, no corpse or grave zoom target invented.
	o.add_member("d", "known_dead_no_corpse", "farmer")
	if str(o.list_label("d")) != "Deceased" \
			or str(o.category_view("dead")["absence_form"]) != "known_dead_no_corpse" \
			or str(o.negation("d")["wording"]) != "dead_no_corpse_not_missing" \
			or str(o.action("dead", "zoom", "d")["standing"]) != "refused_no_corpse":
		fails += 1; lines.append("known dead no corpse")
	# Negations and null reference stay distinct.
	o.add_member("e", "not_a_citizen")
	if str(o.negation("a")["wording"]) != "not_dead_and_not_missing" \
			or str(o.negation("e")["wording"]) != "not_a_citizen" \
			or str(o.negation("ghost_id")["form"]) != "null_reference" \
			or str(o.negation("ghost_id")["wording"]) != "none_recorded" \
			or str(o.list_label("ghost_id")) != "none_recorded":
		fails += 1; lines.append("negations distinct")
	# Correction supersedes: unknown fate found alive
	# stops listing as Missing, history retained.
	var s: Dictionary = o.resolve_fate("c", "alive_citizen")
	if str(s["standing"]) != "superseded" \
			or str(o.list_label("c")) != "Citizen" \
			or not (o.record("c")["history"] as Array).has(
				"superseded:missing_unknown_fate->alive_citizen") \
			or str(o.category_view("missing")["absence_form"]) != "empty_category":
		fails += 1; lines.append("resolve fate")
	# Save/load: unknown fate never hardens into death,
	# empty categories acquire no members on reload.
	o.add_member("g", "missing_unknown_fate")
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.record("g") != o.record("g") \
			or str(restored.list_label("g")) != "Missing" \
			or int(restored.category_view("dead")["count"]) != 1 \
			or int(restored.population()) != 3:
		fails += 1; lines.append("save/load absence")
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
		"res://scripts/citizen_list_absence.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("individual counts are visible") \
			or not src.contains("reports either Deceased"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.19 owner still validates.
	var neighbour = load(
		"res://scripts/dead_missing_attribution.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.19 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-43.23-17-20-absence") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-43.23-17-20-absence"))
	if fails == 0:
		print("Prompt 17.20 gate PASS PARTIAL fails=0 rows=20 possible=12 impossible=8 zero=explicit unknown_fate=never_dead zoom_empty=refuses")
	else:
		print("Prompt 17.20 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
