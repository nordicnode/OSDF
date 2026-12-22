extends SceneTree
## Prompt 16.58 gate PARTIAL: panel retention
## forms, retained subject and retention
## source, retention kind, duration, refresh,
## forgetting, stale handling and display
## table. Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-78-01-F22-16-58-retention and
## template 70.73; a panel never displays a
## current entry for a listing whose rowed
## record was decaying while a second listing
## silently shares that refreshed record, a
## stale panel record never arrives as
## archived after save/load where no archive
## was rowed, a record is never retained from
## an unrowed source or refreshed by an
## unrowed trigger, and expiry is never
## invented contrary to rows. Host 16.57
## cited exactly as spec states. Earlier
## retention owners kept distinct. Neighbours
## 16, 16.1 to 16.57 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_retention_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 180 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["duration_rows"]) != 20 \
			or int(c["refresh_rows"]) != 20 \
			or int(c["forgetting_rows"]) != 20 \
			or int(c["stale_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.retention_row(surface, form, step)
				if str(r["panel_retention"]).is_empty() or str(r["retention_form"]).is_empty() \
					or not str(r["retained_subject"]).contains("retained subject") \
					or not str(r["retention_source"]).contains("retention source") \
					or not str(r["retention_kind"]).contains("retention kind") \
					or not str(r["retention_duration_rule"]).contains("retention duration rule") \
					or not str(r["refresh_trigger"]).contains("refresh trigger") \
					or not str(r["forgetting_trigger"]).contains("forgetting trigger") \
					or not str(r["stale_handling"]).contains("stale handling") \
					or not str(r["retention_display_rule"]).contains("retention display rule") \
					or not str(r["retention_recording"]).contains("recording") \
					or not str(r["unknown_no_retention"]).contains("never shown as unretained") or not str(r["retention_surface"]).contains("no invented retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling rule or retention display rule") \
					or str(r["template_cited"]) != "70.73" or str(r["host_cited"]) != "16.57" \
					or str(r["parallel_registers_cited"]) != "140.58 and 444.55 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
					or r["verify"] != ["VERIFY-78-01-F22-16-58-retention"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.retention_row("unit_job_panels", "stale_handling", "refresh")["behaviour"]).contains("a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected") \
			or not str(M.retention_row("panel_tab_scroll_memory", "forgetting_trigger", "forget")["behaviour"]).contains("a stale panel record arriving as archived after save/load where no archive was rowed is rejected"):
		fails += 1; lines.append("current decaying stale archived rows")
	if not str(M.retention_row("status_stocks_panels", "retention_source", "retain")["retention_source"]).contains("a record retained from an unrowed source is rejected") \
			or not str(M.retention_row("nobles_justice_panels", "refresh_trigger", "refresh")["refresh_trigger"]).contains("a record refreshed by an unrowed trigger is rejected") \
			or not str(M.retention_row("military_squad_panels", "retention_duration_rule", "retain")["behaviour"]).contains("expiry invented contrary to rows is rejected"):
		fails += 1; lines.append("source refresh expiry rows")
	if not str(M.retention_row("military_squad_panels", "retained_subject", "expire")["behaviour"]).contains("neither retains a record from an unrowed source nor refreshes it by an unrowed trigger contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.retention_row("status_stocks_panels", "retained_subject", "retain")["behaviour"]).contains("no-retention each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.retention_row("nope", "retained_subject", "retain")["standing"]) != "rejected_unknown_surface" \
			or str(M.retention_row("status_stocks_panels", "nope", "retain")["standing"]) != "rejected_unknown_form" \
			or str(M.retention_row("status_stocks_panels", "retained_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["current_decaying_second_shares_refreshed_stale_archived_no_archive",
			"record_unrowed_source_unrowed_refresh_trigger",
			"expiry_invented_contrary_rows"]:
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
		"res://scripts/panel_retention_forms.gd")
	for tok in ["classic retention is", "debug_retention",
			"second_retention_model", "var retention_id",
			"retention_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.73"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_retention_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier retention owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-78-01-F22-16-58-retention") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_58_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
