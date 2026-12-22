extends SceneTree
## Prompt 17.21 gate PARTIAL: citizen symmetry forms.
## 3 surfaces x 5 direction forms = 15 rows (6 possible,
## 9 impossible printed), kin labels flipping by side
## with spouse and cousin only symmetric, arrival and
## departure distinct with a one-way exile bar, and
## fortress versus world status perspectives independent.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_symmetry.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 3 or int(c["direction_forms"]) != 5 \
			or int(c["rows"]) != 15 \
			or int(c["possible_rows"]) != 6 \
			or int(c["impossible_rows"]) != 9 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.DIRECTION_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-44.23-17-21-symmetry"] \
					or str(r["template_cited"]) != "70.39" \
					or str(r["host_cited"]) != "17.20":
				fails += 1; lines.append("row " + surface)
	if bool(M.row("kin_role_pair", "arrival_form")["possible"]) \
			or bool(M.row("migrant_arrival_departure",
				"perspective_flipped_status")["possible"]) \
			or not M.row("nope", "one_way").is_empty():
		fails += 1; lines.append("impossible rows")
	var o = M.new()
	# Kin direction: parent sees eldest son, child sees
	# parent; older sibling flips to younger from the
	# other side, half- prefix kept on both labels.
	o.link_kin("dad", "kid", "parent_of", "eldest_son")
	o.link_kin("sis", "bro", "older_sibling_of", "", true)
	o.link_kin("aunt", "niece", "aunt_uncle_of")
	if o.kin_label("dad", "kid") != "eldest_son" \
			or o.kin_label("kid", "dad") != "parent" \
			or o.kin_label("sis", "bro") != "half_younger_sibling" \
			or o.kin_label("bro", "sis") != "half_older_sibling" \
			or o.kin_label("aunt", "niece") != "niece_nephew" \
			or o.kin_label("niece", "aunt") != "aunt_uncle" \
			or str(o.claim_symmetric_rendering("dad", "kid")["standing"]) != "refused_asymmetric_pair" \
			or o.kin_label("dad", "ghost") != "no_kin_link_recorded":
		fails += 1; lines.append("kin direction")
	# Spouse and cousin only render symmetrically.
	o.link_kin("wife", "husband", "spouse_of")
	o.link_kin("cousin_a", "cousin_b", "cousin_of")
	if o.kin_label("wife", "husband") != "spouse" \
			or o.kin_label("husband", "wife") != "spouse" \
			or o.kin_label("cousin_b", "cousin_a") != "cousin" \
			or str(o.claim_symmetric_rendering("wife", "husband")["standing"]) != "permitted_symmetric":
		fails += 1; lines.append("symmetric kin exceptions")
	# Arrival: group notice, edge entry, citizen transition.
	var a: Dictionary = o.arrive("wife", "home_civilization_site")
	o.arrive("husband", "home_civilization_site")
	o.arrive("kid", "home_civilization_site")
	if str(a["standing"]) != "arrived" \
			or str(a["announcement"]) != "Some migrants have arrived." \
			or str(a["entry"]) != "edge_of_map_to_nearest_meeting_hall" \
			or str(o.arrive("wife", "elsewhere")["standing"]) != "refused_already_citizen":
		fails += 1; lines.append("arrival form")
	# Departure is not arrival backwards: exile to a
	# holding, family follows, no arrival notice in
	# reverse, migrant-wave return barred one-way.
	var d: Dictionary = o.depart("wife", "holding", ["husband", "kid"])
	if str(d["standing"]) != "departed" \
			or str(d["announcement"]) != "none_no_arrival_notice_in_reverse" \
			or (d["family_followed"] as Array).size() != 2 \
			or str(d["migrant_wave_return"]) != "never_barred_one_way" \
			or str(o.migrant_wave_return("wife")["standing"]) != "refused_exile_bar_one_way" \
			or str(o.status_view("husband")["fortress_status"]) != "departed":
		fails += 1; lines.append("departure asymmetry")
	# Return only by holding worker request, interval
	# change named, identity and history retained.
	if str(o.arrive("wife", "holding", true)["standing"]) != "refused_interval_change_unnamed":
		fails += 1; lines.append("return interval unnamed")
	var ret: Dictionary = o.arrive("wife", "holding", true,
		"lived_at_holding_2_years")
	if str(ret["standing"]) != "returned" \
			or not bool(ret["identity_retained"]) \
			or not (ret["history"] as Array).has("exiled_to:holding") \
			or str(o.status_view("wife")["fortress_status"]) != "citizen":
		fails += 1; lines.append("return retains identity")
	# Nobles can never be expelled.
	o.arrive("mayor", "home_civilization_site")
	o.set_noble("mayor", true)
	if str(o.depart("mayor", "wilderness")["standing"]) != "refused_noble_never_expelled" \
			or str(o.status_view("mayor")["fortress_status"]) != "citizen":
		fails += 1; lines.append("noble exile refusal")
	# Perspective flip: world-dead still lists Missing in
	# the fortress until evidence syncs it; syncing the
	# fortress never rewrites the world record, and death
	# never flips back in either perspective.
	o.arrive("miner", "home_civilization_site")
	o.set_status("miner", "world", "dead")
	o.set_status("miner", "fortress", "missing")
	var v: Dictionary = o.status_view("miner")
	if str(v["fortress_label"]) != "Missing" \
			or str(v["world_label"]) != "birth_death_year_recorded" \
			or bool(o.set_status("miner", "fortress", "deceased")["other_perspective_rewritten"]) \
			or str(o.status_view("miner")["world_status"]) != "dead" \
			or str(o.set_status("miner", "fortress", "citizen")["standing"]) != "refused_death_one_way" \
			or str(o.set_status("miner", "world", "alive_elsewhere")["standing"]) != "refused_death_one_way":
		fails += 1; lines.append("perspective independence")
	# Save/load: direction, exile residue and perspectives
	# preserved without symmetrising.
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.kin_label("kid", "dad") != "parent" \
			or restored.kin_label("bro", "sis") != "half_older_sibling" \
			or str(restored.migrant_wave_return("husband")["standing"]) != "refused_exile_bar_one_way" \
			or str(restored.status_view("miner")["fortress_label"]) != "Deceased":
		fails += 1; lines.append("save/load symmetry")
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
		"res://scripts/citizen_symmetry.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("spouses of one another") \
			or not src.contains("nobles can never be expelled"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.20 owner still validates.
	var neighbour = load(
		"res://scripts/citizen_list_absence.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.20 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-44.23-17-21-symmetry") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-44.23-17-21-symmetry"))
	if fails == 0:
		print("Prompt 17.21 gate PASS PARTIAL fails=0 rows=15 possible=6 impossible=9 kin=asymmetric arrival_departure=distinct perspectives=independent")
	else:
		print("Prompt 17.21 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
