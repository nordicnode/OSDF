extends SceneTree
## Prompt 16.63 gate PARTIAL: panel delegation
## forms, delegated subject, delegator and
## delegate, delegation kind, scope, revocation,
## accountability and display table. Interim
## rulings are project-chosen, non-classic behind
## the 1 open row VERIFY-83-01-F22-16-63-delegation
## and template 70.78; a panel list never displays
## a delegate for a case whose rowed delegation
## was revoked while a second case silently shares
## that delegate, a revoked panel delegation never
## returns as merely direct after save/load where
## no direct state was rowed, a case is never
## delegated by an unrowed delegator or accepted
## beyond an unrowed scope of delegated power, and
## accountability is never invented contrary to
## rows. Host 16.62 cited exactly as spec states.
## Earlier delegation owners kept distinct.
## Neighbours 16, 16.1 to 16.62 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_delegation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["delegator_rows"]) != 15 \
			or int(c["delegate_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["scope_rows"]) != 15 \
			or int(c["revocation_rows"]) != 15 \
			or int(c["accountability_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.delegation_row(surface, form, step)
				if str(r["panel_delegation"]).is_empty() or str(r["delegation_form"]).is_empty() \
						or not str(r["delegated_subject"]).contains("delegated subject") \
						or not str(r["delegator"]).contains("delegator") \
						or not str(r["delegate_or_proxy"]).contains("delegate or proxy") \
						or not str(r["delegation_kind"]).contains("delegation kind") \
						or not str(r["scope_of_delegated_power"]).contains("scope of delegated power") \
						or not str(r["revocation_trigger"]).contains("revocation trigger") \
						or not str(r["accountability_rule"]).contains("accountability rule") \
						or not str(r["delegation_display_rule"]).contains("delegation display rule") \
						or not str(r["delegation_recording"]).contains("recording") \
						or not str(r["unknown_no_delegation"]).contains("never shown as direct") or not str(r["delegation_surface"]).contains("no invented delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording") \
						or str(r["template_cited"]) != "70.78" or str(r["host_cited"]) != "16.62" \
						or str(r["parallel_registers_cited"]) != "140.63 and 444.60 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-83-01-F22-16-63-delegation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.delegation_row("selection_highlight_states", "revocation_trigger", "delegated")["behaviour"]).contains("a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected") \
			or not str(M.delegation_row("status_lines_panel_transition_totals", "revocation_trigger", "revocation")["behaviour"]).contains("a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected"):
		fails += 1; lines.append("delegate revoked direct rows")
	if not str(M.delegation_row("panel_entries", "delegator", "direct")["delegator"]).contains("a case delegated by an unrowed delegator is rejected") \
			or not str(M.delegation_row("page_totals", "scope_of_delegated_power", "delegated")["scope_of_delegated_power"]).contains("a case accepted beyond an unrowed scope of delegated power is rejected") \
			or not str(M.delegation_row("menu_submenu_lists", "accountability_rule", "delegated")["behaviour"]).contains("accountability invented contrary to rows is rejected"):
		fails += 1; lines.append("delegator scope accountability rows")
	if not str(M.delegation_row("menu_submenu_lists", "delegated_subject", "revocation")["behaviour"]).contains("neither delegates a case by an unrowed delegator nor accepts it beyond an unrowed scope of delegated power contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.delegation_row("panel_entries", "delegated_subject", "direct")["behaviour"]).contains("no-delegation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.delegation_row("nope", "delegated_subject", "direct")["standing"]) != "rejected_unknown_surface" \
			or str(M.delegation_row("panel_entries", "nope", "direct")["standing"]) != "rejected_unknown_form" \
			or str(M.delegation_row("panel_entries", "delegated_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["delegate_revoked_second_shares_revoked_direct_no_direct",
			"case_unrowed_delegator_beyond_unrowed_scope",
			"accountability_invented_contrary_rows"]:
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
		"res://scripts/panel_delegation_forms.gd")
	for tok in ["classic delegation is", "debug_delegation",
			"second_delegation_model", "var delegation_id",
			"delegate_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.78"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_delegation_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier delegation owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-83-01-F22-16-63-delegation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_63_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
