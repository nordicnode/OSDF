extends SceneTree
## Prompt 17.22 gate PARTIAL: citizen boundary forms.
## 4 surfaces x 5 boundary forms = 20 rows (10 possible,
## 10 impossible printed), inclusive exact-count edges
## at 20, 50, 80, 100, 110 and 140, migrant caps with
## named deferred overflow, oscillation with no dead
## band for eligibility and latched grants.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_boundary.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["boundary_forms"]) != 5 \
			or int(c["rows"]) != 20 \
			or int(c["possible_rows"]) != 10 \
			or int(c["impossible_rows"]) != 10 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6 \
			or int(c["thresholds"]) != 12:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.BOUNDARY_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-45.23-17-22-boundary"] \
					or str(r["template_cited"]) != "70.40" \
					or str(r["host_cited"]) != "17.21":
				fails += 1; lines.append("row " + surface)
	if bool(M.row("migrant_wave", "latch")["possible"]) \
			or bool(M.row("feature_unlock", "cap")["possible"]) \
			or not M.row("nope", "cap").is_empty():
		fails += 1; lines.append("impossible rows")
	# Exact-count inclusion: 49 no, 50 yes, 51 yes.
	if bool(M.edge_reading("mayor", 49)["qualifies"]) \
			or not bool(M.edge_reading("mayor", 50)["qualifies"]) \
			or str(M.edge_reading("mayor", 50)["position"]) != "exactly_at" \
			or not bool(M.edge_reading("king", 80)["qualifies"]) \
			or bool(M.edge_reading("siege_eligibility", 79)["qualifies"]) \
			or bool(M.edge_reading("strange_mood", 19)["qualifies"]) \
			or not bool(M.edge_reading("current_game_features", 100)["qualifies"]):
		fails += 1; lines.append("exact-count inclusion")
	var o = M.new()
	# Growth to exactly 80 fires siege and king; a dip to
	# 79 resets siege eligibility with no dead band but
	# the king grant latches; recrossing re-fires siege.
	o.set_population(79, "growth_migration")
	if bool(o.trigger_state("siege_eligibility")["fired"]):
		fails += 1; lines.append("fired at count minus 1")
	var up: Dictionary = o.set_population(80, "growth_birth")
	if not (up["newly_fired"] as Array).has("siege_eligibility") \
			or not (up["newly_fired"] as Array).has("king") \
			or not (up["newly_fired"] as Array).has("town_title"):
		fails += 1; lines.append("growth to exact count")
	var down: Dictionary = o.set_population(79, "loss_death")
	if not (down["reset"] as Array).has("siege_eligibility") \
			or not (down["latched_retained"] as Array).has("king") \
			or bool(o.trigger_state("siege_eligibility")["fired"]) \
			or not bool(o.trigger_state("king")["fired"]):
		fails += 1; lines.append("oscillation reset and latch")
	o.set_population(80, "growth_return")
	if int(o.trigger_state("siege_eligibility")["fire_count"]) != 2 \
			or int(o.trigger_state("king")["fire_count"]) != 1:
		fails += 1; lines.append("recrossing refire counts")
	# Cap: 1 short admits a single migrant, excess named
	# deferred, at cap admits none, hardcoded waves too.
	var w = M.new()
	w.population_cap = 50
	w.set_population(49, "initial")
	var wave: Dictionary = w.admit_wave(10)
	if int(wave["admitted"]) != 1 or int(wave["deferred"]) != 9 \
			or int(wave["population"]) != 50:
		fails += 1; lines.append("one short of cap %s" % str(wave))
	var at_cap: Dictionary = w.admit_wave(5)
	if int(at_cap["admitted"]) != 0 or int(at_cap["deferred"]) != 5 \
			or int(at_cap["deferred_total"]) != 14:
		fails += 1; lines.append("at cap stops immigration")
	# Genuine exceptions violate the cap by name only.
	var monarch: Dictionary = w.admit_wave(3, "monarch_arrival")
	if int(monarch["admitted"]) != 3 \
			or str(w.admit_wave(1, "invented")["standing"]) != "refused_unknown_exception":
		fails += 1; lines.append("monarch cap exception")
	# Hardcoded wave maximum 10, minimum 1.
	var h = M.new()
	h.population_cap = 200
	var hw: Dictionary = h.hardcoded_wave(77)
	if int(hw["admitted"]) != 10 or int(hw["clamped_from"]) != 77 \
			or str(h.hardcoded_wave(0)["standing"]) != "refused_below_hardcoded_minimum":
		fails += 1; lines.append("hardcoded wave bounds")
	# Births: population cap never blocks, strict cap at
	# its exact count does.
	var b = M.new()
	b.population_cap = 50
	b.strict_population_cap = 60
	b.set_population(59, "initial")
	if not bool(b.birth_permitted()["permitted"]):
		fails += 1; lines.append("birth below strict cap")
	b.set_population(60, "growth_birth")
	if bool(b.birth_permitted()["permitted"]) \
			or bool(b.birth_permitted()["population_cap_blocks_babies"]):
		fails += 1; lines.append("birth at strict cap")
	# Save/load: fired, latched, reset and deferred state
	# preserved without re-firing on load.
	var restored = M.new()
	restored.load_state(o.save_state())
	if not bool(restored.trigger_state("king")["fired"]) \
			or int(restored.trigger_state("siege_eligibility")["fire_count"]) != 2:
		fails += 1; lines.append("save/load boundary state")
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
		"res://scripts/citizen_boundary.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("at least 80") \
			or not src.contains("maximum size of 10"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.21 owner still validates.
	var neighbour = load(
		"res://scripts/citizen_symmetry.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.21 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-45.23-17-22-boundary") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-45.23-17-22-boundary"))
	if fails == 0:
		print("Prompt 17.22 gate PASS PARTIAL fails=0 rows=20 possible=10 impossible=10 exact_count=inclusive cap=deferred_named oscillation=no_dead_band_grants_latched")
	else:
		print("Prompt 17.22 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
