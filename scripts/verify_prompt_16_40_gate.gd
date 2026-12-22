extends SceneTree
## Prompt 16.40 gate PARTIAL: panel
## dependency forms, prerequisite and
## satisfaction, blocking and
## unblocking, cascade, cycle and
## waiver table. Interim rulings are
## project-chosen, non-classic behind
## the 1 open row
## VERIFY-60-01-F22-16-40-dependency
## and template 70.55; no dependent
## proceeds before enclosure, furniture
## or owner prerequisites, a blocked
## value dependent unblocks on its
## trigger, owner death and furniture
## removal cascade, two assignments
## each requiring the other print
## cyclic not silent deadlock, and
## eligibility waiver by an ungranted
## actor is rejected. Host 16.39 cited
## exactly as spec states. Neighbours
## 16, 16.1 to 16.39 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_dependency_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 3 or int(c["rows"]) != 150 \
			or int(c["subject_rows"]) != 15 or int(c["prerequisite_rows"]) != 15 or int(c["kind_rows"]) != 15 \
			or int(c["satisfaction_rows"]) != 15 or int(c["blocking_rows"]) != 15 or int(c["trigger_rows"]) != 15 \
			or int(c["cascade_rows"]) != 15 or int(c["cycle_rows"]) != 15 or int(c["waiver_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.dependency_row(surface, form, step)
				if  \
						str(r["designated_area_dependency"]).is_empty() or str(r["dependency_form"]).is_empty() \
						or not str(r["dependent_subject"]).contains("subject") or not str(r["prerequisite_requirement"]).contains("prerequisite") \
						or not str(r["unknown_unmapped"]).contains("never shown as satisfied") or not str(r["feedback_surface"]).contains("no invented prerequisite, trigger or cascade") \
						or str(r["template_cited"]) != "70.55" or str(r["host_cited"]) != "16.39" \
						or str(r["parallel_registers_cited"]) != "140.40 and 444.37 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-60-01-F22-16-40-dependency"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.dependency_row("room_zone_panel_formation", "prerequisite_requirement", "start")["prerequisite_requirement"]).contains("proceeding before enclosure, furniture or owner prerequisites were satisfied is rejected") \
			or not str(M.dependency_row("value_quality_dependent_use", "unblocking_trigger", "continue")["unblocking_trigger"]).contains("a dependent blocked on room value that is reached but never unblocks is rejected"):
		fails += 1; lines.append("early and never-unblocks rows")
	if not str(M.dependency_row("assignment_owner_panels", "cascade_prerequisite_loss", "continue")["cascade_prerequisite_loss"]).contains("owner death or furniture removal leaving assignment and value dependents stale with no cascade is rejected") \
			or not str(M.dependency_row("panel_persistence_transfer", "dependency_cycle", "complete")["dependency_cycle"]).contains("two assignments each requiring the other into deadlock is rejected") \
			or not str(M.dependency_row("assignment_owner_panels", "waiver_substitution", "start")["waiver_substitution"]).contains("an eligibility waiver by an actor the row does not grant is rejected"):
		fails += 1; lines.append("cascade cycle waiver rows")
	if not str(M.dependency_row("room_zone_panel_formation", "dependent_subject", "complete")["behaviour"]).contains("never silently satisfy, waive, substitute, block, unblock, cascade, cycle, break or invent") \
			or not str(M.dependency_row("room_zone_panel_formation", "dependent_subject", "start")["behaviour"]).contains("no-dependency each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.dependency_row("nope", "dependent_subject", "start")["standing"]) != "rejected_unknown_surface" \
			or str(M.dependency_row("room_zone_panel_formation", "nope", "start")["standing"]) != "rejected_unknown_form" \
			or str(M.dependency_row("room_zone_panel_formation", "dependent_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["dependent_proceeding_before_prerequisites",
			"blocked_value_reached_never_unblocks",
			"owner_death_furniture_removal_stale_no_cascade",
			"two_assignments_each_requiring_other_deadlock",
			"eligibility_waiver_ungranted_actor"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 5:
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
				or (leg["negative_assertions"] as Array).size() != 10:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_dependency_forms.gd")
	for tok in ["classic dependency is", "debug_dependency",
			"second_dependency_model", "var dependency_id",
			"proceed_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.55"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-60-01-F22-16-40-dependency") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_40_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
