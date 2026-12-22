extends SceneTree
## Prompt 16.25 gate PARTIAL: panel boundary
## forms, assignment/occupancy capacity
## edges, list caps and overflow rendering.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-45.22-16-25-boundary and template
## 70.40; exact capacity is full but valid,
## overflow refuses or queues whole and
## never evicts or wraps, and lists never
## truncate silently. Neighbours 16, 16.1
## to 16.24 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_boundary_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 6 forms =
	# 30 rows (3 capacity cap, 1 list cap, 1
	# saturation cap, 4 floor zero, 1 display
	# floor, 3 refusal, 1 queue overflow, 3
	# truncation, 1 display cliff, 12
	# impossible); 3 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 6 \
			or int(c["rows"]) != 30 \
			or int(c["capacity_cap_rows"]) != 3 \
			or int(c["list_cap_rows"]) != 1 \
			or int(c["saturation_cap_rows"]) != 1 \
			or int(c["floor_zero_rows"]) != 4 \
			or int(c["display_floor_rows"]) != 1 \
			or int(c["refusal_rows"]) != 3 \
			or int(c["queue_overflow_rows"]) != 1 \
			or int(c["truncation_rows"]) != 3 \
			or int(c["display_cliff_rows"]) != 1 \
			or int(c["impossible_rows"]) != 12 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			var r: Dictionary = M.boundary_row(surface, form)
			if str(r["subject_value_class"]).is_empty() \
					or str(r["standing"]) not in ["capacity_cap", "list_cap", "saturation_cap", "floor_zero", "display_floor", "refusal", "queue_overflow", "truncation", "display_cliff", "impossible"] \
					or str(r["boundary_form"]).is_empty() \
					or str(r["threshold_value_unit"]).is_empty() \
					or str(r["below"]).is_empty() \
					or str(r["exactly_at"]).is_empty() \
					or str(r["above"]).is_empty() \
					or str(r["approach_pair"]).is_empty() \
					or str(r["boundary_ownership"]).is_empty() \
					or str(r["overflow_fate"]).is_empty() \
					or str(r["rounding"]).is_empty() \
					or not str(r["no_wrap_hysteresis_latch"]).contains("no wraparound") \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("no evicting on load") \
					or str(r["template_cited"]) != "70.40" \
					or str(r["host_cited"]) != "16.24" \
					or r["verify"] != ["VERIFY-45.22-16-25-boundary"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + surface + form)
	# Spec Check in table form: exact capacity
	# full but valid, overflow whole and
	# stated, queue order kept, truncation
	# indicated, cliff inclusive at threshold.
	if not str(M.boundary_row("assignees", "capacity_cap")["exactly_at"]).contains("full") \
			or not str(M.boundary_row("assignees", "refusal")["overflow_fate"]).contains("refused whole") \
			or not str(M.boundary_row("contents", "capacity_cap")["overflow_fate"]).contains("stays outside"):
		fails += 1; lines.append("cap refusal rows")
	if not str(M.boundary_row("occupants", "eviction_or_queue_overflow")["above"]).contains("cannot be overtaken") \
			or not str(M.boundary_row("occupants", "refusal")["above"]).contains("queue itself is full"):
		fails += 1; lines.append("queue rows")
	if not str(M.boundary_row("panel_list", "truncation")["exactly_at"]).contains("complete") \
			or not str(M.boundary_row("panel_list", "truncation")["above"]).contains("never silent") \
			or not str(M.boundary_row("value_quality_display", "display_cliff_or_gradient")["exactly_at"]).contains("upper display step"):
		fails += 1; lines.append("truncation cliff rows")
	if str(M.boundary_row("assignees", "eviction_or_queue_overflow")["standing"]) != "impossible" \
			or str(M.boundary_row("panel_list", "refusal")["standing"]) != "impossible" \
			or str(M.boundary_row("value_quality_display", "truncation")["standing"]) != "impossible":
		fails += 1; lines.append("impossible rows")
	if str(M.boundary_row("nope", "capacity_cap")["standing"]) != "rejected_unknown_surface" \
			or str(M.boundary_row("assignees", "nope")["standing"]) != "rejected_unknown_form":
		fails += 1; lines.append("rejects")
	for hazard in ["assignments_past_capacity_evicting_or_wrapping_unrowed",
			"exact_capacity_refusing_contrary_to_rows",
			"lists_truncating_silently"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_boundary_forms.gd")
	for tok in ["classic boundary is", "debug_boundary",
			"second_boundary_model", "var capacity_id",
			"evict_oldest_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.40"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.24 down to 16/16.1.
	var neighbours := {
		"16.24": "res://scripts/panel_symmetry_forms.gd",
		"16.23": "res://scripts/panel_absence_forms.gd",
		"16.22": "res://scripts/unit_record_attribution.gd",
		"16.21": "res://scripts/building_lifecycle_transitions.gd",
		"16.20": "res://scripts/view_screen_knowledge_ceilings.gd",
		"16.19": "res://scripts/relationship_edge_identity.gd",
		"16.18": "res://scripts/panel_invalidation_precedence.gd",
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
	# Register: 1 VERIFY row once, owner 16.25
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-45.22-16-25-boundary") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_25_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
