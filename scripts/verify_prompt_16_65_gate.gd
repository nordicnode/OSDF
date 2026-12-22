extends SceneTree
## Prompt 16.65 gate PARTIAL: panel inheritance
## forms, inherited subject, predecessor and
## successor, inheritance kind, trigger, share,
## contest and display table. Interim rulings are
## project-chosen, non-classic behind the 1 open row
## VERIFY-85-01-F22-16-65-inheritance and template
## 70.80; a panel display never displays a succeeded
## claim for a case whose rowed inheritance was
## revoked while a second case silently shares that
## succession, a revoked panel inheritance never
## returns as merely no-succession after save/load
## where no no-succession state was rowed, a case is
## never inherited by an unrowed successor or
## accepted beyond an unrowed share or division
## rule, and a contest outcome is never invented
## contrary to rows. Host 16.64 cited exactly as
## spec states. Earlier inheritance owners kept
## distinct. Neighbours 16, 16.1 to 16.64 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_inheritance_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["predecessor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["successor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["trigger_rows"]) != 15 \
			or int(c["share_rows"]) != 15 \
			or int(c["contest_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.inheritance_row(surface, form, step)
				if str(r["panel_inheritance"]).is_empty() or str(r["inheritance_form"]).is_empty() \
						or not str(r["inherited_subject"]).contains("inherited subject") \
						or not str(r["predecessor"]).contains("predecessor") \
						or not str(r["successor"]).contains("successor") \
						or not str(r["inheritance_kind"]).contains("inheritance kind") \
						or not str(r["succession_trigger"]).contains("succession trigger") \
						or not str(r["share_or_division_rule"]).contains("share or division rule") \
						or not str(r["contest_handling"]).contains("contest handling") \
						or not str(r["succession_display_rule"]).contains("succession display rule") \
						or not str(r["succession_recording"]).contains("recording") \
						or not str(r["unknown_no_succession"]).contains("never shown as unclaimed") or not str(r["inheritance_surface"]).contains("no invented inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording") \
						or str(r["template_cited"]) != "70.80" or str(r["host_cited"]) != "16.64" \
						or str(r["parallel_registers_cited"]) != "140.65 and 444.62 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-85-01-F22-16-65-inheritance"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.inheritance_row("detail_panels", "succession_trigger", "inherited")["behaviour"]).contains("a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected") \
			or not str(M.inheritance_row("help_panels", "succession_trigger", "revocation")["behaviour"]).contains("a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected"):
		fails += 1; lines.append("succeeded revoked no-succession rows")
	if not str(M.inheritance_row("side_menu_panels", "successor", "unclaimed")["successor"]).contains("a case inherited by an unrowed successor is rejected") \
			or not str(M.inheritance_row("list_panels", "share_or_division_rule", "inherited")["share_or_division_rule"]).contains("a case accepted beyond an unrowed share or division rule is rejected") \
			or not str(M.inheritance_row("status_panels", "contest_handling", "inherited")["behaviour"]).contains("a contest outcome invented contrary to rows is rejected"):
		fails += 1; lines.append("successor share contest rows")
	if not str(M.inheritance_row("status_panels", "inherited_subject", "revocation")["behaviour"]).contains("neither inherits a case by an unrowed successor nor accepts it beyond an unrowed share or division rule contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.inheritance_row("side_menu_panels", "inherited_subject", "unclaimed")["behaviour"]).contains("no-succession each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.inheritance_row("nope", "inherited_subject", "unclaimed")["standing"]) != "rejected_unknown_surface" \
			or str(M.inheritance_row("side_menu_panels", "nope", "unclaimed")["standing"]) != "rejected_unknown_form" \
			or str(M.inheritance_row("side_menu_panels", "inherited_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["succeeded_revoked_second_shares_revoked_nosuccession_no_nosuccession",
			"case_unrowed_successor_beyond_unrowed_share",
			"contest_outcome_invented_contrary_rows"]:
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
		"res://scripts/panel_inheritance_forms.gd")
	for tok in ["classic inheritance is", "debug_inheritance",
			"second_inheritance_model", "var inheritance_id",
			"inherit_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.80"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.64": "res://scripts/panel_attestation_forms.gd",
			"16.63": "res://scripts/panel_delegation_forms.gd",
			"16.62": "res://scripts/panel_substitution_forms.gd",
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
	for earlier in ["res://scripts/look_panel_inheritance_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier inheritance owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-85-01-F22-16-65-inheritance") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_65_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
