extends SceneTree
## Prompt 16.62 gate PARTIAL: panel substitution
## forms, substituted subject and substitution
## source, substitution kind, eligibility,
## equivalence, loss, reversion and display table.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-82-01-F22-16-62-substitution and
## template 70.77; a panel never displays a
## substitute entry for a row whose rowed
## substitution was reverted while a second row
## silently shares that substitute, a reverted
## panel substitution never returns as merely
## original after save/load where no original
## state was rowed, a case is never substituted
## from an unrowed source or accepted under an
## unrowed eligibility condition, and loss is never
## invented contrary to rows. Host 16.61 cited
## exactly as spec states. Earlier substitution
## owners kept distinct. Neighbours 16, 16.1 to
## 16.61 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_substitution_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["source_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["eligibility_rows"]) != 15 \
			or int(c["equivalence_rows"]) != 15 \
			or int(c["loss_rows"]) != 15 \
			or int(c["reversion_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.substitution_row(surface, form, step)
				if str(r["panel_substitution"]).is_empty() or str(r["substitution_form"]).is_empty() \
						or not str(r["substituted_subject"]).contains("substituted subject") \
						or not str(r["substitution_source"]).contains("substitution source") \
						or not str(r["substitution_kind"]).contains("substitution kind") \
						or not str(r["eligibility_condition"]).contains("eligibility condition") \
						or not str(r["equivalence_basis"]).contains("equivalence basis") \
						or not str(r["loss_or_penalty_rule"]).contains("loss or penalty rule") \
						or not str(r["reversion_trigger"]).contains("reversion trigger") \
						or not str(r["substitution_display_rule"]).contains("substitution display rule") \
						or not str(r["substitution_recording"]).contains("recording") \
						or not str(r["unknown_no_substitution"]).contains("never shown as original") or not str(r["substitution_surface"]).contains("no invented substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording") \
						or str(r["template_cited"]) != "70.77" or str(r["host_cited"]) != "16.61" \
						or str(r["parallel_registers_cited"]) != "140.62 and 444.59 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-82-01-F22-16-62-substitution"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.substitution_row("list_selection_entries", "reversion_trigger", "substitute")["behaviour"]).contains("a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected") \
			or not str(M.substitution_row("help_key_entries", "reversion_trigger", "reversion")["behaviour"]).contains("a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected"):
		fails += 1; lines.append("substitute reverted original rows")
	if not str(M.substitution_row("panel_sidebar_entries", "substitution_source", "original")["substitution_source"]).contains("a case substituted from an unrowed source is rejected") \
			or not str(M.substitution_row("status_summary_entries", "eligibility_condition", "substitute")["eligibility_condition"]).contains("a case accepted under an unrowed eligibility condition is rejected") \
			or not str(M.substitution_row("menu_submenu_entries", "loss_or_penalty_rule", "substitute")["behaviour"]).contains("loss invented contrary to rows is rejected"):
		fails += 1; lines.append("source eligibility loss rows")
	if not str(M.substitution_row("menu_submenu_entries", "substituted_subject", "reversion")["behaviour"]).contains("neither substitutes a case from an unrowed source nor accepts it under an unrowed eligibility condition contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.substitution_row("panel_sidebar_entries", "substituted_subject", "original")["behaviour"]).contains("no-substitution each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.substitution_row("nope", "substituted_subject", "original")["standing"]) != "rejected_unknown_surface" \
			or str(M.substitution_row("panel_sidebar_entries", "nope", "original")["standing"]) != "rejected_unknown_form" \
			or str(M.substitution_row("panel_sidebar_entries", "substituted_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["substitute_reverted_second_shares_reverted_original_no_original",
			"case_unrowed_source_unrowed_eligibility",
			"loss_invented_contrary_rows"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 3:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 9:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 9:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_substitution_forms.gd")
	for tok in ["classic substitution is", "debug_substitution",
			"second_substitution_model", "var substitution_id",
			"substitute_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.77"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.61": "res://scripts/panel_saturation_forms.gd",
			"16.60": "res://scripts/panel_escalation_forms.gd",
			"16.59": "res://scripts/panel_exception_forms.gd",
			"16.58": "res://scripts/panel_retention_forms.gd",
			"16.57": "res://scripts/panel_signalling_forms.gd",
			"16.56": "res://scripts/panel_scope_forms.gd",
			"16.55": "res://scripts/panel_classification_forms.gd",
			"16.54": "res://scripts/panel_naming_forms.gd",
			"16.53": "res://scripts/panel_ordering_forms.gd",
			"16.52": "res://scripts/panel_partitioning_forms.gd",
			"16.51": "res://scripts/panel_aggregation_composition_forms.gd",
			"16.50": "res://scripts/panel_allocation_forms.gd",
			"16.49": "res://scripts/panel_contention_forms.gd",
			"16.48": "res://scripts/panel_synchronisation_forms.gd",
			"16.47": "res://scripts/panel_redundancy_forms.gd",
			"16.46": "res://scripts/panel_propagation_forms.gd",
			"16.45": "res://scripts/panel_feedback_forms.gd",
			"16.44": "res://scripts/panel_interruption_forms.gd",
			"16.43": "res://scripts/panel_granularity_forms.gd",
			"16.42": "res://scripts/panel_correspondence_forms.gd",
			"16.41": "res://scripts/panel_custody_forms.gd",
			"16.40": "res://scripts/panel_dependency_forms.gd",
			"16.39": "res://scripts/panel_representation_forms.gd",
			"16.38": "res://scripts/panel_identity_forms.gd",
			"16.37": "res://scripts/panel_reversibility_forms.gd",
			"16.36": "res://scripts/panel_capacity_forms.gd",
			"16.35": "res://scripts/panel_cost_forms.gd",
			"16.34": "res://scripts/panel_risk_forms.gd",
			"16.33": "res://scripts/panel_obligation_forms.gd",
			"16.32": "res://scripts/panel_authority_forms.gd",
			"16.31": "res://scripts/panel_topology_forms.gd",
			"16.30": "res://scripts/panel_selection_forms.gd",
			"16.29": "res://scripts/panel_equivalence_forms.gd",
			"16.28": "res://scripts/panel_provenance_forms.gd",
			"16.27": "res://scripts/panel_failure_forms.gd",
			"16.26": "res://scripts/panel_aggregation_forms.gd",
			"16.25": "res://scripts/panel_boundary_forms.gd",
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
			"16/16.2": "res://scripts/inspection_modes.gd",
			"16.1": "res://scripts/view_mode_actions.gd",
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	for earlier in ["res://scripts/look_panel_substitution_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier substitution owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-82-01-F22-16-62-substitution") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_62_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
