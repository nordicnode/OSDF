extends SceneTree
## Prompt 16.22 gate PARTIAL: unit-record
## attribution, kill, work, discovery,
## crime and grudge inclusion and decay.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-42.22-16-22-causality and template
## 70.37; indirect and shared deeds count
## only as rowed and never double-counted,
## panel and legends read 1 record, and a
## decayed grudge never erases the
## underlying record. Environmental
## outcomes are never a unit deed for
## presence, ownership or last touch.
## Neighbours 16, 16.1 to 16.21 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_record_attribution.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 record classes x 6
	# causal forms x 3 decay boundaries = 90
	# rows (24 included, 33 included-indirect,
	# 15 split, 12 excluded, 6 impossible);
	# 3 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["record_classes"]) != 5 \
			or int(c["causal_forms"]) != 6 \
			or int(c["decay_boundaries"]) != 3 \
			or int(c["rows"]) != 90 \
			or int(c["included_rows"]) != 24 \
			or int(c["included_indirect_rows"]) != 33 \
			or int(c["split_rows"]) != 15 \
			or int(c["excluded_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for record_class in M.RECORD_CLASSES:
		for causal_form in M.CAUSAL_FORMS:
			for decay_boundary in M.DECAY_BOUNDARIES:
				var r: Dictionary = M.attribution_row(
					record_class, causal_form, decay_boundary)
				if str(r["effect_class"]).is_empty() \
						or str(r["standing"]) not in ["included", "included_indirect", "split", "excluded", "impossible"] \
						or str(r["direct_cause"]).is_empty() \
						or str(r["indirect_orderer_builder_handler_causes"]).is_empty() \
						or str(r["environmental_cause"]).is_empty() \
						or str(r["intervening_agents_chain_break"]).is_empty() \
						or not str(r["chain_length_and_cutoff"]).contains("cutoff 3") \
						or str(r["counterfactual_multi_cause_shared_credit"]).is_empty() \
						or not str(r["no_cause_unknown_marking"]).contains("never displays as explicit no-cause") \
						or str(r["inclusion"]).is_empty() \
						or str(r["shared_credit_split"]).is_empty() \
						or str(r["credit_recipients"]).is_empty() \
						or str(r["blame_recipients"]).is_empty() \
						or str(r["liability_recipients"]).is_empty() \
						or str(r["relationship_blame_decay"]).is_empty() \
						or not str(r["attribution_persistence_correction"]).contains("supersession") \
						or not str(r["panel_legends_consistency"]).contains("cannot disagree") \
						or str(r["feedback_surface"]).is_empty() \
						or str(r["save_load_retire_mode_fate"]).is_empty() \
						or str(r["template_cited"]) != "70.37" \
						or str(r["host_cited"]) != "16.21" \
						or r["verify"] != ["VERIFY-42.22-16-22-causality"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + record_class
						+ causal_form + decay_boundary)
	# Decay moves blame only: inclusion
	# standing is identical at all 3 decay
	# boundaries for every class and form, and
	# after-decay rows keep the record.
	for record_class in M.RECORD_CLASSES:
		for causal_form in M.CAUSAL_FORMS:
			var fresh: Dictionary = M.attribution_row(
				record_class, causal_form, "fresh")
			var after: Dictionary = M.attribution_row(
				record_class, causal_form, "after_decay")
			if str(fresh["standing"]) != str(after["standing"]) \
					or not str(after["attribution_persistence_correction"]).contains("persists"):
				fails += 1
				lines.append("decay " + record_class + causal_form)
	# Spec Check in table form.
	if not str(M.attribution_row("kill", "trap_or_animal", "fresh")["shared_credit_split"]).contains("never a whole direct deed") \
			or not str(M.attribution_row("crime", "shared", "fresh")["shared_credit_split"]).contains("never double-counted") \
			or not str(M.attribution_row("kill", "environmental", "fresh")["inclusion"]).contains("touched the victim last"):
		fails += 1; lines.append("trap shared environmental")
	if not str(M.attribution_row("discovery", "ordered", "fresh")["credit_recipients"]).contains("never to the orderer") \
			or not str(M.attribution_row("crime", "ordered", "fresh")["liability_recipients"]).contains("neither hidden nor upgraded") \
			or not str(M.attribution_row("notable_work", "ordered", "fresh")["credit_recipients"]).contains("no credit in words"):
		fails += 1; lines.append("ordered recipients")
	if not str(M.attribution_row("grudge", "direct", "at_boundary")["relationship_blame_decay"]).contains("half") \
			or not str(M.attribution_row("grudge", "direct", "after_decay")["relationship_blame_decay"]).contains("does not erase the kill count"):
		fails += 1; lines.append("grudge decay")
	if str(M.attribution_row("discovery", "trap_or_animal", "fresh")["standing"]) != "impossible" \
			or str(M.attribution_row("grudge", "environmental", "fresh")["standing"]) != "impossible" \
			or str(M.attribution_row("kill", "environmental", "fresh")["standing"]) != "excluded":
		fails += 1; lines.append("impossible excluded")
	if str(M.attribution_row("nope", "direct", "fresh")["standing"]) != "rejected_unknown_record_class" \
			or str(M.attribution_row("kill", "nope", "fresh")["standing"]) != "rejected_unknown_causal_form" \
			or str(M.attribution_row("kill", "direct", "nope")["standing"]) != "rejected_unknown_decay_boundary":
		fails += 1; lines.append("rejects")
	for hazard in ["indirect_or_shared_deeds_counted_contrary_to_rows",
			"panel_and_legends_disagreeing_on_the_same_deed",
			"decayed_grudges_erasing_the_underlying_record"]:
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
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/unit_record_attribution.gd")
	for tok in ["classic attribution is", "debug_attribution",
			"second_causality_model", "var cause_id",
			"last_toucher_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.37"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.21 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.22
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-42.22-16-22-causality") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_22_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
