extends SceneTree
## Prompt 20.15 gate PARTIAL: random-outcome commitment
## table, 12 families, 5 rolled at schedule with stored
## results, 7 rolled at fire with ruled save-scum surface,
## full process tuple per row, reload fate both sides of
## the commitment point, boundary tick exactly one outcome,
## pause and transition fates, no private commitment rules.
## Cited owners never re-owned. Interim rows behind the 1
## open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/random_outcome_commitment_census.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 12 \
			or int(c["rolled_at_schedule"]) != 5 \
			or int(c["rolled_at_fire"]) != 7 \
			or int(c["named_families"]) != 5 \
			or int(c["vrf_rows"]) != 1 \
			or not bool(c["boundary_exactly_one"]) \
			or bool(c["private_rules_allowed"]) \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for family in ["migrant_wave_size", "migrant_composition",
			"caravan_composition", "visitor_composition",
			"siege_ambush_composition", "mood_type",
			"mood_dwarf_selection", "artifact_demands",
			"election_result", "noble_mandate_demand",
			"forgotten_beast_arrival",
			"wildlife_spawn_composition"]:
		var r: Dictionary = M.row(family)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != ["VRF-20.15-commitment"] \
				or str(r["stream"]).is_empty() \
				or str(r["unit"]).is_empty() \
				or int(r["draw_count"]) < 1 \
				or str(r["draw_order"]).is_empty() \
				or str(r["distribution_ref"]).is_empty() \
				or str(r["reload_before"]).is_empty() \
				or str(r["reload_after"]).is_empty():
			fails += 1; lines.append("row " + family)
	if not M.row("unlisted_family").is_empty():
		fails += 1; lines.append("unknown row")
	# Cited owners pinned, never re-owned.
	if str(M.row("migrant_wave_size")["cited_owner"]) != "70.7" \
			or str(M.row("caravan_composition")["cited_owner"]) != "17.15" \
			or str(M.row("mood_type")["cited_owner"]) != "393" \
			or str(M.row("artifact_demands")["cited_owner"]) != "12.26" \
			or str(M.row("election_result")["cited_owner"]) != "352" \
			or str(M.row("mood_type")["stream_cited_owner"]) != "14.5" \
			or str(M.row("mood_type")["position_cited_owner"]) != "42.6":
		fails += 1; lines.append("cited owners")
	# Commitment split spot rows: dispatched arrivals stored,
	# live-state outcomes rolled at fire with ruled surface.
	if str(M.row("migrant_wave_size")["commitment"]) \
			!= "rolled_at_schedule" \
			or str(M.row("migrant_wave_size")["stored_field"]) \
				!= "migrant_wave_size_result" \
			or str(M.row("mood_type")["commitment"]) \
				!= "rolled_at_fire" \
			or str(M.row("mood_type")["save_scum"]) != "accepted" \
			or str(M.row("election_result")["save_scum"]) \
				!= "faithful":
		fails += 1; lines.append("commitment rows")
	# Rolled at schedule: save before firing, load, take an
	# intervening draw, fire, stored result identical.
	var o = M.new()
	o.schedule("migrant_wave_size", "wave-1", 1000, "7")
	o.schedule("mood_type", "mood-1", 1000)
	if str(o.schedule("unlisted_family", "x", 1) \
			.get("standing", "")) != "rejected_no_table_row" \
			or str(o.schedule("caravan_composition", "c", 1) \
				.get("standing", "")) \
				!= "rejected_no_stored_result" \
			or str(o.fire("wave-1", 999).get("standing", "")) \
				!= "rejected_early_fire":
		fails += 1; lines.append("schedule refusals")
	var saved: Dictionary = o.save_dict()
	var o2 = M.new()
	var loaded: Dictionary = o2.load_dict(saved)
	o2.intervening_draw(3)
	var fired_wave: Dictionary = o2.fire("wave-1", 1000)
	if int(loaded["draws_consumed_on_load"]) != 0 \
			or str(fired_wave["result"]) != "7" \
			or int(fired_wave["rolls"]) != 1:
		fails += 1; lines.append("stored reload %s" % str(fired_wave))
	# Rolled at fire: same stream position reproduces, an
	# intervening draw after load changes it by ruled row.
	var o3 = M.new()
	o3.load_dict(saved)
	var mood_clean: Dictionary = o3.fire("mood-1", 1000)
	var o4 = M.new()
	o4.load_dict(saved)
	o4.intervening_draw(1)
	var mood_drawn: Dictionary = o4.fire("mood-1", 1000)
	if str(mood_clean["result"]) == str(mood_drawn["result"]):
		fails += 1; lines.append("fire reroll surface hidden")
	# Boundary tick: schedule and fire on tick T, exactly
	# one outcome; save after firing, reload, no re-fire.
	var o5 = M.new()
	o5.schedule("election_result", "elect-1", 2000)
	var first: Dictionary = o5.fire("elect-1", 2000)
	var again: Dictionary = o5.fire("elect-1", 2000)
	var o6 = M.new()
	o6.load_dict(o5.save_dict())
	var after_load: Dictionary = o6.fire("elect-1", 2001)
	if str(first["standing"]) != "fired" \
			or str(again["standing"]) != "already_fired" \
			or str(again["result"]) != str(first["result"]) \
			or str(after_load["standing"]) != "already_fired" \
			or str(after_load["result"]) != str(first["result"]):
		fails += 1; lines.append("boundary exactly one")
	# Pause keeps pending, retirement cancels mood rows and
	# resolves dispatched arrivals offsite, nothing rolls.
	var o7 = M.new()
	o7.schedule("mood_type", "mood-2", 3000)
	o7.schedule("caravan_composition", "caravan-1", 3000,
		"party-a")
	var paused: Dictionary = o7.apply_transition("pause")
	var retired: Dictionary = o7.apply_transition("retirement")
	if int(paused["kept"]) != 2 or int(paused["dropped"]) != 0 \
			or int(retired["kept"]) != 1 \
			or int(retired["dropped"]) != 1 \
			or int(retired["rolls_during_transition"]) != 0:
		fails += 1; lines.append("transition fates")
	if str(o7.apply_transition("sideways").get("standing", "")) \
			!= "rejected_unknown_transition":
		fails += 1; lines.append("unknown transition")
	# No private rules: incomplete or hidden-surface rows and
	# private commitment rules are refused, named.
	var tuple := {
		"cited_owner": "1.1", "commitment": "rolled_at_fire",
		"stream": "fortress_test", "unit": "one outcome",
		"draw_order": "single draw",
		"distribution_ref": "42.11 test row",
		"schedule_rule": "eligible only",
		"fire_rule": "fire tick",
		"reload_before": "position restored",
		"reload_after": "live state",
		"intervening_draw": "may change it",
		"save_scum": "accepted", "pause": "persists_unfired",
		"mode_transition": "cancelled",
		"retirement": "cancelled",
	}
	if str(o.add_family_row("later_family", tuple) \
			.get("standing", "")) != "row_added" \
			or str(o.add_family_row("later_family", tuple) \
				.get("standing", "")) \
				!= "rejected_duplicate_family" \
			or str(o.add_family_row("thin_family", {}) \
				.get("standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.private_commitment_rule("mood_type") \
				.get("standing", "")) \
				!= "rejected_private_commitment_rule":
		fails += 1; lines.append("private rule refusals")
	var hidden: Dictionary = tuple.duplicate(true)
	hidden["save_scum"] = "none_stored_result"
	if str(o.add_family_row("hidden_family", hidden) \
			.get("standing", "")) \
			!= "rejected_hidden_save_scum":
		fails += 1; lines.append("hidden save scum refusal")
	# Neighbour preserved: knowledge census 20.13 validates.
	if not load("res://scripts/knowledge_persistence_census.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.13 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.15-commitment") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count("ID: VRF-20.15-commitment"))
	if reg.count("ID: VRF-20.13-knowledge-persistence") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.13-knowledge-persistence"))
	if fails == 0:
		print("Prompt 20.15 gate PASS PARTIAL fails=0 rows=12 at_schedule=5 at_fire=7 named=5 boundary=exactly_one stored_reload=identical fire_reroll=ruled private_rules=refused")
	else:
		print("Prompt 20.15 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
