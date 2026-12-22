extends SceneTree
## Prompt 17.13 gate PARTIAL: dead/missing lists mix counted
## populations with named individuals. 4 classes x 6 transitions
## = 24 rows (14 possible, 10 impossible printed), conservation
## named + remainder + removed = starting at every stage,
## promotion only against pre-existing identities and never
## changing totals, culled figures never re-named, observation
## mints nothing, count surfaces show no names. Interim behind
## the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/dead_missing_scale.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["classes"]) != 4 or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 24 \
			or int(c["possible_rows"]) != 14 \
			or int(c["impossible_rows"]) != 10 \
			or int(c["hazards"]) != 4 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for cls in M.CLASSES:
		for transition in M.TRANSITIONS:
			var r: Dictionary = M.row(cls, transition)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-34.10-scale"] \
					or str(r["template_cited"]) != "70.26" \
					or str(r["host_cited"]) != "17.11" \
					or str(r["cadence_tier"]) != "cited_from_70.26":
				fails += 1; lines.append("row " + cls + "|" + transition)
	if not M.row("nope", "named_entry").is_empty():
		fails += 1; lines.append("unknown class row")
	# Matched named and abstract cohorts (Check fixture shape).
	var owner = M.new()
	if str(owner.add_named("on_map", "dwarf-a").get("standing", "")) != "named" \
			or str(owner.add_named("on_map", "dwarf-b").get("standing", "")) != "named" \
			or str(owner.add_named("historical", "histfig-1").get("standing", "")) != "named":
		fails += 1; lines.append("named entry")
	if str(owner.add_counted("off_map_abstract", 40).get("standing", "")) != "counted" \
			or str(owner.add_counted("culled", 7).get("standing", "")) != "counted":
		fails += 1; lines.append("counted entry")
	# Impossible entries refused, never silently converted.
	if str(owner.add_counted("on_map", 3).get("standing", "")) != "rejected_counted_entry_impossible" \
			or str(owner.add_counted("historical", 3).get("standing", "")) != "rejected_counted_entry_impossible" \
			or str(owner.add_named("off_map_abstract", "invented").get("standing", "")) != "rejected_named_entry_impossible" \
			or str(owner.add_named("culled", "invented").get("standing", "")) != "rejected_named_entry_impossible" \
			or str(owner.add_counted("off_map_abstract", 0).get("standing", "")) != "rejected_nonpositive_count" \
			or str(owner.add_named("on_map", "").get("standing", "")) != "rejected_no_identity":
		fails += 1; lines.append("impossible entries")
	# Double-counting refused: same identity twice, any class.
	if str(owner.add_named("historical", "dwarf-a").get("standing", "")) != "rejected_duplicate_identity":
		fails += 1; lines.append("duplicate identity")
	var before: Dictionary = owner.totals()["grand"]
	if int(before["starting"]) != 50 or not bool(before["conserved"]):
		fails += 1; lines.append("starting totals %s" % str(before))
	# Promotion: only pre-existing identities, pool falls exactly,
	# grand total unchanged; invented/duplicate/oversize refused.
	if str(owner.promote("off_map_abstract", []).get("standing", "")) != "rejected_no_identity_source" \
			or str(owner.promote("off_map_abstract", [""]).get("standing", "")) != "rejected_duplicate_identity" \
			or str(owner.promote("off_map_abstract", ["dwarf-a"]).get("standing", "")) != "rejected_duplicate_identity" \
			or str(owner.promote("culled", ["x"]).get("standing", "")) != "rejected_promotion_class":
		fails += 1; lines.append("promotion refusals")
	var many: Array = []
	for i in 41:
		many.append("histfig-x%d" % i)
	if str(owner.promote("off_map_abstract", many).get("standing", "")) != "rejected_exceeds_remainder":
		fails += 1; lines.append("promotion exceeds remainder")
	if str(owner.promote("off_map_abstract",
			["histfig-2", "histfig-3"]).get("standing", "")) != "promoted":
		fails += 1; lines.append("promotion")
	var after: Dictionary = owner.totals()
	if int(after["grand"]["starting"]) != 50 \
			or not bool(after["grand"]["conserved"]) \
			or int(after["off_map_abstract"]["remainder"]) != 38 \
			or int(after["historical"]["named"]) != 3:
		fails += 1; lines.append("promotion totals %s" % str(after))
	for cls in M.CLASSES:
		if not bool(after[cls]["conserved"]):
			fails += 1; lines.append("conservation " + cls)
	# Corpse, ghost and memorial promotion on named rows only.
	for transition in ["corpse_discovery", "ghost_manifestation",
			"memorialisation"]:
		if str(owner.transition_named("dwarf-a",
				transition).get("standing", "")) != "converted":
			fails += 1; lines.append("transition " + transition)
	if str(owner.transition_named("no-such-row",
			"corpse_discovery").get("standing", "")) != "rejected_no_named_row":
		fails += 1; lines.append("counted member transition")
	# Observation mints nothing.
	var seen1: Dictionary = owner.observe()["grand"]
	var seen2: Dictionary = owner.observe()["grand"]
	if seen1 != seen2 or int(seen1["starting"]) != 50:
		fails += 1; lines.append("observation minted")
	# Detail ceiling: count surfaces carry no names.
	if not (owner.surface("off_map_abstract")["named_rows"] as Array).is_empty() \
			or int(owner.surface("off_map_abstract")["count_line"]) != 38 \
			or not (owner.surface("culled")["named_rows"] as Array).is_empty() \
			or not bool(owner.surface("culled")["unknown_creature_only"]) \
			or (owner.surface("on_map")["named_rows"] as Array).size() != 2:
		fails += 1; lines.append("detail ceiling")
	# Final removal keeps the removed count in the equation.
	if str(owner.transition_named("dwarf-b",
			"final_removal").get("standing", "")) != "removed":
		fails += 1; lines.append("final removal")
	var end: Dictionary = owner.totals()
	if int(end["grand"]["starting"]) != 50 \
			or int(end["grand"]["removed"]) != 1 \
			or not bool(end["grand"]["conserved"]):
		fails += 1; lines.append("removal totals %s" % str(end["grand"]))
	# Save/reload preserves pools, rows and conservation.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if restored.totals() != owner.totals():
		fails += 1; lines.append("save/reload")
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
		"res://scripts/dead_missing_scale.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("entered the map and did not leave") \
			or not src.contains("unknown creature"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.12 owner still validates.
	var neighbour = load("res://scripts/listed_unit_custody.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.12 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-34.10-scale") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-34.10-scale"))
	if fails == 0:
		print("Prompt 17.13 gate PASS PARTIAL fails=0 rows=24 possible=14 impossible=10 conservation=exact")
	else:
		print("Prompt 17.13 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
