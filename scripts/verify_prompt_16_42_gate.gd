extends SceneTree
## Prompt 16.42 gate PARTIAL: panel
## correspondence forms, mapped pair
## and mapping kind, key, totality,
## collision, inverse lookup, drift and
## reconciliation table. Interim
## rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-62-01-F22-16-42-correspondence
## and template 70.57; activating a
## highlighted entry never acts on a
## different object after a refresh, a
## tab never advertises contents it no
## longer shows, a hotkey label never
## fires another command, a source is
## never mapped to 2 targets or none
## where rowed, inverse lookup agrees
## with forward mapping, and drift is
## detected and repaired only within
## rowed sides by a granted actor. Host
## 16.41 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.41 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_correspondence_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["pair_rows"]) != 24 or int(c["kind_rows"]) != 24 or int(c["key_rows"]) != 24 \
			or int(c["totality_rows"]) != 24 or int(c["collision_rows"]) != 24 or int(c["inverse_rows"]) != 24 \
			or int(c["drift_rows"]) != 24 or int(c["reconciliation_rows"]) != 24 or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.correspondence_row(surface, form, step)
				if  \
						str(r["panel_correspondence"]).is_empty() or str(r["correspondence_form"]).is_empty() \
						or not str(r["mapped_pair"]).contains("pair") or not str(r["mapping_kind"]).contains("kind") \
						or not str(r["unknown_unmapped"]).contains("never shown as mapped") or not str(r["feedback_surface"]).contains("no invented source, target, key or repairer") \
						or str(r["template_cited"]) != "70.57" or str(r["host_cited"]) != "16.41" \
						or str(r["parallel_registers_cited"]) != "140.42 and 444.39 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-62-01-F22-16-42-correspondence"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.correspondence_row("panel_refresh", "mapped_pair", "remap")["mapped_pair"]).contains("acting on a different object than the highlighted line named is rejected") \
			or not str(M.correspondence_row("tab_switching", "collision_ambiguity", "map")["collision_ambiguity"]).contains("a tab advertising contents it no longer shows"):
		fails += 1; lines.append("highlight and tab rows")
	if not str(M.correspondence_row("entry_activation", "collision_ambiguity", "map")["collision_ambiguity"]).contains("hotkey label firing a command other than the entry beside it") \
			or not str(M.correspondence_row("panel_opening", "inverse_lookup", "reconcile")["inverse_lookup"]).contains("inverse lookup disagreeing with the forward mapping is rejected") \
			or not str(M.correspondence_row("closing_reopening", "drift_desync", "reconcile")["drift_desync"]).contains("drift undetected is rejected"):
		fails += 1; lines.append("hotkey inverse drift rows")
	if not str(M.correspondence_row("panel_opening", "mapped_pair", "reconcile")["behaviour"]).contains("never silently map, remap, unmap, reconcile or invent") \
			or not str(M.correspondence_row("panel_opening", "mapped_pair", "map")["behaviour"]).contains("no-mapping each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.correspondence_row("nope", "mapped_pair", "map")["standing"]) != "rejected_unknown_surface" \
			or str(M.correspondence_row("panel_opening", "nope", "map")["standing"]) != "rejected_unknown_form" \
			or str(M.correspondence_row("panel_opening", "mapped_pair", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["highlighted_entry_acts_on_different_object_after_refresh",
			"tab_advertises_missing_contents_hotkey_fires_other_command",
			"source_two_targets_or_none_where_rowed",
			"inverse_lookup_disagrees_with_forward",
			"drift_undetected_repair_beyond_rowed_or_ungranted"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 5:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 10:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 10:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_correspondence_forms.gd")
	for tok in ["classic correspondence is", "debug_correspondence",
			"second_correspondence_model", "var correspondence_id",
			"remap_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.57"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
			"16.1": "res://scripts/view_mode_actions.gd"
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-62-01-F22-16-42-correspondence") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_42_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
