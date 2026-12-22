extends SceneTree
## Prompt 16.31 gate PARTIAL: panel
## topology forms, room/zone component
## geometry, enclosure validity and
## split/merge of designated areas.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-51.22-16-31-topology and template
## 70.46; rooms and locations must be
## connected components, diagonal contact
## alone joins nothing, enclosure is
## required only where rowed with
## enclosed-no-portal distinct from
## portal-open, sealed parts contribute 0
## and are never usable, and split/merge
## events recount value and function.
## Host 16.29 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.30 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_topology_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 7 forms x 3
	# steps = 105 rows (15 component, 15
	# adjacency, 15 reachability, 15 enclosure,
	# 15 barrier, 15 split/merge, 15
	# disconnected, 0 impossible); 4 hazards;
	# 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 7 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 105 \
			or int(c["component_rows"]) != 15 \
			or int(c["adjacency_rows"]) != 15 \
			or int(c["reachability_rows"]) != 15 \
			or int(c["enclosure_rows"]) != 15 \
			or int(c["barrier_rows"]) != 15 \
			or int(c["split_merge_rows"]) != 15 \
			or int(c["disconnected_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.topology_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["standing"]) not in ["component_rooms", "adjacency_rooms", "reachability_rooms", "enclosure_rooms", "barrier_rooms", "split_merge_rooms", "disconnected_rooms", "component_zones", "adjacency_zones", "reachability_zones", "enclosure_zones", "barrier_zones", "split_merge_zones", "disconnected_zones", "component_stockpiles", "adjacency_stockpiles", "reachability_stockpiles", "enclosure_stockpiles", "barrier_stockpiles", "split_merge_stockpiles", "disconnected_stockpiles", "component_burrows", "adjacency_burrows", "reachability_burrows", "enclosure_burrows", "barrier_burrows", "split_merge_burrows", "disconnected_burrows", "component_location", "adjacency_location", "reachability_location", "enclosure_location", "barrier_location", "split_merge_location", "disconnected_location"] \
						or str(r["topology_form"]).is_empty() \
						or str(r["component_membership"]).is_empty() \
						or not str(r["adjacency_edges"]).contains("diagonal") \
						or not str(r["reachability_predicate"]).contains("per mover, medium and actor") \
						or not str(r["enclosure_test"]).contains("enclosed-no-portal") \
						or not str(r["barrier_portal_states"]).contains("barrier-closed") \
						or not str(r["split_merge_events"]).contains("split event") \
						or not str(r["split_merge_events"]).contains("merge event") \
						or not str(r["disconnected_handling"]).contains("isolated") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as connected") \
						or not str(r["joint_topology"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented component, edge or portal") \
						or str(r["template_cited"]) != "70.46" \
						or str(r["host_cited"]) != "16.29" \
						or str(r["parallel_registers_cited"]) != "140.31 and 444.28 by label only" \
						or r["verify"] != ["VERIFY-51.22-16-31-topology"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: connected,
	# disconnected, enclosed-no-portal,
	# barrier-closed, portal-open, split-event,
	# merge-event and isolated-singleton areas,
	# bisection identity and recount, sealed
	# parts unusable, persistence across save,
	# load, transform and transfer.
	if not str(M.topology_row("rooms", "component_membership", "standing")["component_membership"]).contains("must be 1 connected component") \
			or not str(M.topology_row("rooms", "enclosure_test", "standing")["enclosure_test"]).contains("enclosure is required for a valid room") \
			or not str(M.topology_row("rooms", "adjacency_edges", "standing")["adjacency_edges"]).contains("diagonal contact alone is no edge"):
		fails += 1; lines.append("room rows")
	if not str(M.topology_row("zones", "disconnected_handling", "on_change")["disconnected_handling"]).contains("never presented as usable") \
			or not str(M.topology_row("stockpiles", "disconnected_handling", "standing")["disconnected_handling"]).contains("generates no hauling job") \
			or not str(M.topology_row("burrows", "component_membership", "standing")["component_membership"]).contains("does not require 1 connected component"):
		fails += 1; lines.append("sealed rows")
	if not str(M.topology_row("location_designation", "enclosure_test", "standing")["enclosure_test"]).contains("enclosed-no-portal location is enclosed but disconnected and invalid for use") \
			or not str(M.topology_row("rooms", "split_merge_events", "on_change")["split_merge_events"]).contains("component containing the defining furniture keeps the room identity") \
			or not str(M.topology_row("rooms", "split_merge_events", "on_change")["split_merge_events"]).contains("recount only the identity component"):
		fails += 1; lines.append("location split rows")
	if not str(M.topology_row("zones", "disconnected_handling", "across_boundary")["behaviour"]).contains("never silently reconnect") \
			or not str(M.topology_row("rooms", "component_membership", "standing")["behaviour"]).contains("isolated-singleton each print as themselves"):
		fails += 1; lines.append("boundary singleton rows")
	if str(M.topology_row("nope", "adjacency_edges", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.topology_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.topology_row("rooms", "adjacency_edges", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["room_value_counting_unreachable_tiles",
			"bisected_designation_kept_whole_or_split_contrary_to_row",
			"enclosure_preserved_through_portal_that_should_break_it",
			"sealed_zone_part_presented_as_usable"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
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
		"res://scripts/panel_topology_forms.gd")
	for tok in ["classic topology is", "debug_topology",
			"second_topology_model", "var topology_id",
			"diagonal_joins_component"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.46"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.30 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.31
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-51.22-16-31-topology") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_31_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
