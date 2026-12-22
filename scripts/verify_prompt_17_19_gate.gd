extends SceneTree
## Prompt 17.19 gate PARTIAL: dead/missing attribution.
## 4 list states x 8 cause forms = 32 rows (16 possible,
## 16 impossible printed), missing explicit no-cause with
## no killer blame, list Deceased or Missing only, missing
## announcement after 7 days, final-blow kill credit,
## rediscovery supersession both ways. Interim behind the
## 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/dead_missing_attribution.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["list_states"]) != 4 or int(c["cause_forms"]) != 8 \
			or int(c["rows"]) != 32 \
			or int(c["possible_rows"]) != 16 \
			or int(c["impossible_rows"]) != 16 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for state in M.LIST_STATES:
		for cause in M.CAUSE_FORMS:
			var r: Dictionary = M.row(state, cause)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-42.23-17-19-causality"] \
					or str(r["template_cited"]) != "70.37" \
					or str(r["host_cited"]) != "17.18":
				fails += 1; lines.append("row " + state)
	if bool(M.row("missing", "direct_killer")["possible"]) \
			or bool(M.row("rediscovered_alive", "direct_killer")["possible"]) \
			or bool(M.row("dead", "missing_no_cause")["possible"]) \
			or not M.row("nope", "direct_killer").is_empty():
		fails += 1; lines.append("impossible rows")
	var o = M.new()
	# Dead direct killer: final blow credited, list shows
	# Deceased only, no cause column invented.
	if str(o.record_dead("a", "direct_killer", ["goblin"], 10)["list_label"]) != "Deceased" \
			or str(o.surface("a")["cause_shown_on_list"]) != "none_deceased_or_missing_only" \
			or str(o.surface("a")["record_cause_form"]) != "direct_killer":
		fails += 1; lines.append("dead direct")
	# Environmental blames no owner; shared split sums 100;
	# explicit no-cause, unknown and missing data distinct.
	if str(o.record_dead("b", "environmental", ["owner"])["standing"]) != "rejected_no_blame_for_this_cause" \
			or str(o.record_dead("b", "environmental", [])["standing"]) != "recorded_dead" \
			or str(o.record_dead("c", "shared_multi_cause", ["x", "y"], 0, {"x": 60, "y": 30})["standing"]) != "rejected_shared_split_must_sum_100" \
			or str(o.record_dead("c", "shared_multi_cause", ["x", "y"], 0, {"x": 60, "y": 40})["standing"]) != "recorded_dead" \
			or str(o.record_dead("d", "", [])["standing"]) != "refused_missing_data_not_no_cause" \
			or str(o.record_dead("d", "explicit_no_cause", [])["standing"]) != "recorded_dead" \
			or str(o.record_dead("e", "unknown_cause", [])["standing"]) != "recorded_dead" \
			or str(o.record("d")["cause_form"]) == str(o.record("e")["cause_form"]):
		fails += 1; lines.append("cause forms distinct")
	# Chain cutoff and intervening agent modes.
	if str(o.attribute_chain(["1", "2", "3", "4"], -1, "passes")["standing"]) != "rejected_chain_exceeds_cutoff_3" \
			or o.attribute_chain(["orderer", "handler", "killer"], 1, "breaks")["recipients"] != ["handler"] \
			or (o.attribute_chain(["orderer", "handler", "killer"], 1, "shares")["recipients"] as Array).size() != 3 \
			or o.attribute_chain(["orderer", "handler", "killer"], 1, "passes")["recipients"] != ["killer"]:
		fails += 1; lines.append("chain discipline")
	# Missing: labelled at disappearance, no blame from
	# suspicion, announcement only after 7 days.
	var m: Dictionary = o.mark_missing("f", 100, ["vampire_suspect", "nearby_enemy"])
	if str(m["list_label"]) != "Missing" or not (m["blamed"] as Array).is_empty() \
			or int(m["announcement_day"]) != 107 \
			or str(o.advance_missing("f", 106)["announcement"]) != "" \
			or str(o.advance_missing("f", 107)["announcement"]) != "missing_announced" \
			or not (o.surface("f")["blamed"] as Array).is_empty():
		fails += 1; lines.append("missing no-cause")
	# Rediscovered dead supersedes, interim period retained.
	var rd: Dictionary = o.rediscover_dead("f", "direct_killer", ["vampire"], 120)
	if str(rd["list_label"]) != "Deceased" or int(rd["interim_no_cause_days"]) != 20 \
			or not (o.record("f")["history"] as Array).has("interim_missing_no_cause_20_days") \
			or str(o.surface("f")["record_cause_form"]) != "direct_killer" \
			or str(o.rediscover_alive("f", 121)["standing"]) != "rejected_not_missing":
		fails += 1; lines.append("rediscovered dead")
	# Rediscovered alive: suspicion withdrawn, auditable,
	# corrected grudge at strength 0, no blame standing.
	o.mark_missing("g", 200, ["last_seen_company"])
	o.advance_missing("g", 214)
	var ra: Dictionary = o.rediscover_alive("g", 214)
	if str(ra["cause_form"]) != "explicit_no_cause" \
			or ra["interim_suspicion_recipients"] != ["last_seen_company"] \
			or int(ra["interim_days"]) != 14 \
			or int(ra["relationship_blame_strength"]) != 0 \
			or not bool(ra["corrected_grudge"]) \
			or not (o.surface("g")["blamed"] as Array).is_empty() \
			or str(o.surface("g")["list_label"]) != "none_citizen_restored":
		fails += 1; lines.append("rediscovered alive")
	# Save/load preserves no-cause marking and correction.
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.record("g") != o.record("g") \
			or restored.record("f") != o.record("f") \
			or str(restored.surface("g")["record_cause_form"]) != "explicit_no_cause":
		fails += 1; lines.append("save/load attribution")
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
		"res://scripts/dead_missing_attribution.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("reports either Deceased or Missing") \
			or not src.contains("final killing blow"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.18 owner still validates.
	var neighbour = load(
		"res://scripts/citizen_lifecycle_transitions.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.18 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-42.23-17-19-causality") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-42.23-17-19-causality"))
	if fails == 0:
		print("Prompt 17.19 gate PASS PARTIAL fails=0 rows=32 possible=16 impossible=16 missing=no_cause_no_blame rediscovery=supersession")
	else:
		print("Prompt 17.19 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
