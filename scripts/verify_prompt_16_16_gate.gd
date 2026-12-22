extends SceneTree
## Prompt 16.16 gate PARTIAL: unit panels present
## abstract-tier fields as if fully simulated,
## scale layer only. Interim rulings are candidate,
## project-chosen, non-classic behind the 1 open
## row VERIFY-34.8-scale; panel opening never
## samples, materialises or fixes a value, abstract
## subjects show bands or counts only, and counts,
## pools and individuals convert only on printed
## conservation rows. Neighbours 16, 16.1, 16.2,
## 16.3, 16.4, 16.5, 16.6, 16.7, 16.8, 16.9,
## 16.10, 16.11, 16.12, 16.13, 16.14, 16.15 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_panel_scale_tier.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 classes, 6 transitions, 24
	# rows (18 applicable, 6 impossible printed), 2
	# full-fields-shown, 2 abstract bands, 2 counts
	# and bands only, 2 explicit absence, 4 save, 4
	# load, 2 later materialisation; 3 hazards; 4
	# fixture legs.
	var c: Dictionary = M.census()
	if int(c["classes"]) != 4 \
			or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 24 \
			or int(c["applicable_rows"]) != 18 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["full_shown_rows"]) != 2 \
			or int(c["band_rows"]) != 2 \
			or int(c["count_band_rows"]) != 2 \
			or int(c["absence_rows"]) != 2 \
			or int(c["save_rows"]) != 4 \
			or int(c["load_rows"]) != 4 \
			or int(c["materialisation_rows"]) != 2 \
			or int(c["hazards"]) != 3 \
			or int(c["fixture_legs"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full 70.26 tuple, citations exact,
	# viewing fixes nothing, sampling only at the 2
	# materialisation commits.
	for klass in M.CLASSES:
		for transition in M.TRANSITIONS:
			var r: Dictionary = M.scale_row(
				klass, transition)
			if str(r["grain"]).is_empty() \
					or str(r["loss_ledger"]).is_empty() \
					or str(r["conservation_equation"]).is_empty() \
					or str(r["remainder_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.26" \
					or str(r["host_cited"]) != "16.5" \
					or str(r["provenance_cited"]) != "16.7" \
					or r["verify"] != ["VERIFY-34.8-scale"] \
					or not bool(r["interim"]) \
					or bool(r["viewing_fixes_value_permanently"]):
				fails += 1
				lines.append("row " + klass + transition)
			if transition == "field_sampling" \
					and str(r["outcome"]) \
						!= "impossible_printed":
				fails += 1
				lines.append("panel sampling " + klass)
	# The spec Check in table form: panels opened
	# repeatedly across save and load for each tier,
	# marked abstract subjects, counted remainders.
	var full: Dictionary = M.scale_row("full_units",
		"repeated_opening")
	if str(full["outcome"]) != "full_fields_shown_no_mint" \
			or str(full["representation_after"]) \
				!= "full_individuals":
		fails += 1; lines.append("full repeated")
	var hist: Dictionary = M.scale_row(
		"historical_figures", "panel_opening")
	if str(hist["outcome"]) \
			!= "abstract_bands_shown_no_mint" \
			or not str(hist["field_fidelity_shown"]) \
				.contains("bands"):
		fails += 1; lines.append("historical opening")
	var pool: Dictionary = M.scale_row(
		"abstract_pool_members", "repeated_opening")
	if str(pool["outcome"]) \
			!= "counts_bands_only_no_individual" \
			or str(pool["representation_after"]) \
				!= "pooled_quantity":
		fails += 1; lines.append("pool repeated")
	var pool_mat: Dictionary = M.scale_row(
		"abstract_pool_members",
		"later_materialisation")
	if str(pool_mat["outcome"]) \
			!= "count_to_individuals_remainder_retained" \
			or not str(pool_mat["remainder_fate"]) \
				.contains("retained as a pooled count") \
			or not str(pool_mat["sampling_moment"]) \
				.contains("materialisation commit only"):
		fails += 1; lines.append("pool materialisation")
	var hist_mat: Dictionary = M.scale_row(
		"historical_figures", "later_materialisation")
	if str(hist_mat["outcome"]) \
			!= "named_to_full_at_materialisation":
		fails += 1; lines.append("historical materialisation")
	var culled: Dictionary = M.scale_row(
		"culled_or_unknown_subjects", "load")
	if str(culled["outcome"]) \
			!= "representation_loaded_unchanged" \
			or str(culled["representation_after"]) \
				!= "explicitly_absent":
		fails += 1; lines.append("culled load")
	if str(M.scale_row("nope", "save")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(M.scale_row("full_units", "nope")["outcome"]) \
				!= "rejected_unknown_transition":
		fails += 1; lines.append("rejects")
	# Hazards: all 3 ruled repaired, interim.
	for hazard in [
			"panel_values_changing_between_opens",
			"viewing_creating_permanent_facts_with_no_row",
			"abstract_subjects_shown_with_full_simulation_precision"]:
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
	# Negative controls: no classic scale claim,
	# interim labelled, no rival tier vocabulary, no
	# cadence rate claimed here.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/unit_panel_scale_tier.gd")
	for tok in ["classic grain is", "debug_tier",
			"second_scale_model", "var tier_id",
			"ticks_per_update"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.26"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.15 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.16
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-34.8-scale") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_16_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
