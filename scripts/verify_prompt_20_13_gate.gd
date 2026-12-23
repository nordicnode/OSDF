extends SceneTree
## Prompt 20.13 gate PARTIAL: knowledge-state persistence
## census, 20 rows, 4 fate columns, pattern state round-trip
## (undiscovered vampire, unbreached cavern, stale rumour,
## penetrated alias, stale bookkeeper count), no re-firing, no
## recomputation from truth, migration defaults never
## omniscient, export naming forms unchanged across load.
## Cited owners never re-owned. Interim rows behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/knowledge_persistence_census.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 20 or int(c["stored"]) != 19 \
			or int(c["reset"]) != 1 \
			or int(c["recomputed_from_truth"]) != 0 \
			or int(c["transitions"]) != 4 \
			or int(c["fate_cells"]) != 80 \
			or int(c["pattern_states"]) != 5 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["boundary_advances_clock"]) \
			or bool(c["boundary_delivers_news"]) \
			or bool(c["boundary_changes_grade"]) \
			or bool(c["omniscient_backfill"]) \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for state in ["revealed_mask", "underground_discovery",
			"known_sites", "rumoured_sites", "known_figures",
			"rumour_grades", "per_entity_known_history",
			"witness_sets", "justice_case_state",
			"false_identity_links", "alias_penetration",
			"bookkeeper_staleness", "diagnosis_last_examined",
			"already_fired_announcements", "already_fired_boxes",
			"report_flags", "notes", "hotkeys", "follow_state",
			"trigger_metal_knowledge"]:
		var r: Dictionary = M.row(state)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != ["VRF-20.13-knowledge-persistence"] \
				or str(r["knower"]) == "world" \
				or (r["fate_by_transition"] as Dictionary).size() != 4:
			fails += 1; lines.append("row " + state)
	if not M.row("world_truth").is_empty():
		fails += 1; lines.append("unknown row")
	# Cited owners pinned, never re-owned.
	if str(M.row("revealed_mask")["cited_owner"]) != "2.3" \
			or str(M.row("underground_discovery")["cited_owner"]) != "48.5" \
			or str(M.row("known_sites")["cited_owner"]) != "60.30" \
			or str(M.row("rumour_grades")["cited_owner"]) != "70.6" \
			or str(M.row("bookkeeper_staleness")["cited_owner"]) != "19.16" \
			or str(M.row("false_identity_links")["cited_owner"]) != "68.11" \
			or str(M.row("notes")["cited_owner"]) != "7.6":
		fails += 1; lines.append("cited owners")
	# Fate spot rows: save never resets stored knowledge,
	# bookkeeper resets on reclaim, follow is session only.
	if str(M.row("revealed_mask")["fate_by_transition"]["save_load"]) \
			!= "preserved" \
			or str(M.row("bookkeeper_staleness")["fate_by_transition"]["reclaim_unretire"]) != "reset" \
			or str(M.row("rumoured_sites")["fate_by_transition"]["abandon_retire"]) != "preserved_aged_labelled" \
			or str(M.row("follow_state")["fate_by_transition"]["save_load"]) != "cleared_session_only":
		fails += 1; lines.append("fate rows")
	# Pattern state, recorded as the knower knows it.
	var o = M.new()
	o.clock_tick = 5000
	o.record("known_figures", "fortress", "vampire-1",
		"undiscovered", 4900, "alias name only")
	o.record("underground_discovery", "fortress", "cavern-1",
		"undiscovered", 4900, "")
	o.record("rumoured_sites", "fortress", "site-9",
		"rumoured", 4000, "rumoured site name", "stale")
	o.record("alias_penetration", "fortress", "alias-2",
		"known", 4800, "true name penetrated")
	o.record("bookkeeper_staleness", "fortress", "stocks",
		"stale", 4500, "counts as last counted", "stale")
	o.record("follow_state", "fortress", "dwarf-3",
		"known", 4999, "followed dwarf")
	if str(o.record("nope", "fortress", "x", "known", 1, "x") \
			.get("standing", "")) != "rejected_unknown_state" \
			or str(o.record("notes", "", "x", "known", 1, "x") \
			.get("standing", "")) != "rejected_no_knower_or_entity":
		fails += 1; lines.append("record refusals")
	if not o.fire_once("feature_discovery:cavern-0", 4600) \
			or o.fire_once("feature_discovery:cavern-0", 4601):
		fails += 1; lines.append("fire once")
	var before: Array = o.visible_naming_forms("fortress")
	if before.has("alias name only") or before.size() != 4:
		fails += 1; lines.append("export before %s" % str(before))
	# Save and load: byte-identical knowledge, no clock, no
	# news, no grade change, no re-firing, follow cleared by
	# its printed session-only row.
	var saved: Dictionary = o.save_dict()
	var o2 = M.new()
	var loaded: Dictionary = o2.load_dict(saved)
	if str(loaded["standing"]) != "loaded" \
			or int(loaded["clock_tick"]) != 5000 \
			or o2.fire_once("feature_discovery:cavern-0", 5000):
		fails += 1; lines.append("load boundary")
	var applied: Dictionary = o2.apply_transition("save_load")
	if int(applied["dropped"]) != 1 or int(applied["kept"]) != 5 \
			or int(applied["grades_changed"]) != 0 \
			or int(applied["news_delivered"]) != 0 \
			or int(applied["clock_tick"]) != 5000:
		fails += 1; lines.append("save_load fate %s" % str(applied))
	var expected_after: Array = before.duplicate()
	expected_after.erase("followed dwarf")
	if o2.visible_naming_forms("fortress") != expected_after:
		fails += 1; lines.append("export after load")
	var rumour: Dictionary = o2.entry_for(
		"rumoured_sites", "fortress", "site-9")
	if str(rumour["grade"]) != "rumoured" \
			or int(rumour["as_of_tick"]) != 4000:
		fails += 1; lines.append("rumour upgraded by load")
	# Autosave recovery keeps the same knowledge.
	var o3 = M.new()
	o3.load_dict(saved)
	var auto: Dictionary = o3.apply_transition("autosave_crash")
	if int(auto["kept"]) != 5 or int(auto["dropped"]) != 1:
		fails += 1; lines.append("autosave fate")
	# Abandon and reclaim: rumours age labelled stale, grades
	# unchanged; bookkeeper and justice reset on reclaim.
	var o4 = M.new()
	o4.load_dict(saved)
	o4.record("justice_case_state", "fortress", "case-1",
		"known", 4950, "open case")
	var ab: Dictionary = o4.apply_transition("abandon_retire", 100000)
	if int(ab["clock_tick"]) != 105000 \
			or int(ab["grades_changed"]) != 0 \
			or not o4.entry_for("justice_case_state",
				"fortress", "case-1").is_empty():
		fails += 1; lines.append("abandon fate %s" % str(ab))
	var aged: Dictionary = o4.entry_for(
		"rumoured_sites", "fortress", "site-9")
	if not bool(aged["stale_labelled"]) \
			or str(aged["grade"]) != "rumoured" \
			or int(aged["as_of_tick"]) != 4000:
		fails += 1; lines.append("aged rumour refreshed")
	var rec: Dictionary = o4.apply_transition("reclaim_unretire")
	if not o4.entry_for("bookkeeper_staleness",
			"fortress", "stocks").is_empty() \
			or o4.entry_for("alias_penetration",
				"fortress", "alias-2").is_empty():
		fails += 1; lines.append("reclaim fate %s" % str(rec))
	if str(o4.apply_transition("sideways").get("standing", "")) \
			!= "rejected_unknown_transition":
		fails += 1; lines.append("unknown transition")
	# Recomputation from truth is refused, named.
	if str(o.recompute_from_truth("revealed_mask") \
			.get("standing", "")) \
			!= "rejected_recompute_from_truth":
		fails += 1; lines.append("recompute refusal")
	# Migration: stripped save loads printed defaults, never
	# omniscient back-fill.
	var o5 = M.new()
	var mig: Dictionary = o5.load_dict({"clock_tick": 10})
	var defaults: Dictionary = mig["defaults"]
	if str(mig["standing"]) != "loaded_migration_defaults" \
			or bool(mig["omniscient_backfill"]) \
			or defaults.size() != 20 \
			or str(defaults["revealed_mask"]) != "unrevealed" \
			or str(defaults["underground_discovery"]) != "undiscovered" \
			or str(defaults["alias_penetration"]) != "unpenetrated" \
			or str(defaults["bookkeeper_staleness"]) \
				!= "stale_unknown_counts" \
			or str(defaults["already_fired_boxes"]) \
				!= "suppress_refire" \
			or not o5.entries.is_empty():
		fails += 1; lines.append("migration defaults")
	# Neighbours preserved: revealed mask owner 2.3 and
	# corrupt-save neighbour 20.12 validate.
	if not bool(load("res://scripts/revealed_flag_census.gd") \
			.validate_census()["ok"]):
		fails += 1; lines.append("neighbour 2.3 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.13-knowledge-persistence") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count("ID: VRF-20.13-knowledge-persistence"))
	if reg.count("ID: VRF-20.12-corrupt-recovery") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.12-corrupt-recovery"))
	if fails == 0:
		print("Prompt 20.13 gate PASS PARTIAL fails=0 rows=20 stored=19 reset=1 transitions=4 fate_cells=80 pattern=5 refire=none recompute=refused migration=defaults")
	else:
		print("Prompt 20.13 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
