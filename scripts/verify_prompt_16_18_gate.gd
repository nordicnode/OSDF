extends SceneTree
## Prompt 16.18 gate PARTIAL: panel invalidation
## exceptions can retarget to the wrong subject
## silently, precedence layer only. Interim
## rulings are candidate, project-chosen,
## non-classic behind the 1 open row
## VERIFY-35.9-precedence and template 70.27;
## close outranks freeze-with-marker, freeze
## outranks retarget, retarget binds the same
## individual only, freezes end at their cap
## event, and simultaneous causes resolve by the
## printed pair table never by code check order.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5,
## 16.6, 16.7, 16.8, 16.9, 16.10, 16.11, 16.12,
## 16.13, 16.14, 16.15, 16.16, 16.17 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_invalidation_precedence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 7 causes, 49 ordered pair
	# rows (13 close, 35 freeze-with-marker, 1
	# retarget same individual only); 3 hazards;
	# 4 fixture legs.
	var c: Dictionary = M.census()
	if int(c["causes"]) != 7 \
			or int(c["rows"]) != 49 \
			or int(c["close_rows"]) != 13 \
			or int(c["freeze_rows"]) != 35 \
			or int(c["retarget_rows"]) != 1 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full 70.27 tuple, citations exact,
	# retarget eligibility, freeze cap and marker
	# printed, pair order never decides.
	for cause_a in M.CAUSES:
		for cause_b in M.CAUSES:
			var r: Dictionary = M.pair_row(
				cause_a, cause_b)
			var rev: Dictionary = M.pair_row(
				cause_b, cause_a)
			if str(r["claimant_classes"]).is_empty() \
					or str(r["rank_composition"]).is_empty() \
					or str(r["exemption_scope_and_duration"]).is_empty() \
					or str(r["freeze_duration_cap"]).is_empty() \
					or str(r["stacking_ceiling"]).is_empty() \
					or str(r["lawful_tie_break"]).is_empty() \
					or str(r["loser_fate"]).is_empty() \
					or str(r["evaluation_order"]).is_empty() \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["retarget_eligibility"]).is_empty() \
					or str(r["player_visible_marker"]).is_empty() \
					or str(r["template_cited"]) != "70.27" \
					or str(r["host_cited"]) != "16.6" \
					or str(r["sub_reference_cleanup_cited"]) != "16.12" \
					or str(r["tie_break_cited"]) != "14.5" \
					or r["verify"] != ["VERIFY-35.9-precedence"] \
					or not bool(r["interim"]) \
					or str(r["winning_cause"]) != str(rev["winning_cause"]) \
					or str(r["outcome"]) != str(rev["outcome"]):
				fails += 1
				lines.append("row " + cause_a + cause_b)
	# The spec Check in table form: cause pairs in
	# 1 tick, freezes reaching their cap, outcome,
	# marker and subject identity per row.
	var death_repl: Dictionary = M.pair_row(
		"death", "replacement_on_tile")
	if str(death_repl["outcome"]) != "freeze_with_marker" \
			or str(death_repl["winning_cause"]) != "death" \
			or not str(death_repl["player_visible_marker"]) \
				.contains("Corpse") \
			or not str(death_repl["subject_identity"]) \
				.contains("original individual"):
		fails += 1; lines.append("death replacement")
	var know_death: Dictionary = M.pair_row(
		"leaving_knowledge", "death")
	if str(know_death["outcome"]) != "close" \
			or str(know_death["winning_cause"]) \
				!= "leaving_knowledge":
		fails += 1; lines.append("knowledge death")
	var repl_only: Dictionary = M.pair_row(
		"replacement_on_tile", "replacement_on_tile")
	if str(repl_only["outcome"]) \
			!= "retarget_same_individual_only" \
			or not str(repl_only["retarget_eligibility"]) \
				.contains("same individual only") \
			or not str(repl_only["player_visible_marker"]) \
				.contains("same subject"):
		fails += 1; lines.append("replacement only")
	var trans_dep: Dictionary = M.pair_row(
		"transformation", "departure_from_map")
	if str(trans_dep["outcome"]) != "freeze_with_marker" \
			or str(trans_dep["winning_cause"]) \
				!= "departure_from_map" \
			or not str(trans_dep["freeze_duration_cap"]) \
				.contains("next dawn"):
		fails += 1; lines.append("transformation departure")
	var dest_caged: Dictionary = M.pair_row(
		"caged_hauled_removed", "destruction")
	if str(dest_caged["winning_cause"]) != "destruction" \
			or not str(dest_caged["player_visible_marker"]) \
				.contains("(destroyed)"):
		fails += 1; lines.append("destruction caged")
	if str(M.pair_row("nope", "death")["outcome"]) \
			!= "rejected_unknown_cause" \
			or str(M.pair_row("death", "nope")["outcome"]) \
				!= "rejected_unknown_cause":
		fails += 1; lines.append("rejects")
	# Hazards: all 3 ruled repaired, interim.
	for hazard in [
			"silent_retarget_to_a_different_individual",
			"freeze_outliving_its_cap",
			"simultaneous_causes_resolved_by_check_order_in_code"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 4 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 4:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic precedence
	# claim, interim labelled, no rival rank
	# vocabulary, no iteration-order default.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_invalidation_precedence.gd")
	for tok in ["classic rank is", "debug_rank",
			"second_precedence_model", "var rank_id",
			"first_checked_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.27"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.17 down to 16/16.1.
	var neighbours := {
		"16.17": "res://scripts/building_contents_scale.gd",
		"16.16": "res://scripts/unit_panel_scale_tier.gd",
		"16.15": "res://scripts/unit_property_panel.gd",
		"16.14": "res://scripts/building_property_partitions.gd",
		"16.13": "res://scripts/building_exit_fates.gd",
		"16.12": "res://scripts/panel_sub_reference_cleanup.gd",
		"16.11": "res://scripts/observable_intent.gd",
		"16.10": "res://scripts/building_material_partitions.gd",
		"16.9": "res://scripts/thought_panel_provenance.gd",
		"16.8": "res://scripts/profile_identity_continuity.gd",
		"16.7": "res://scripts/panel_fact_provenance.gd",
		"16.6": "res://scripts/panel_subject_invalidation.gd",
		"16.5": "res://scripts/view_unit_disclosure.gd",
		"16.4": "res://scripts/view_creature_subviews.gd",
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.18
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-35.9-precedence") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_18_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
