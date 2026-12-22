extends SceneTree
## Prompt 16.67 gate PARTIAL: panel exemption forms,
## exempted subject and grantor, exemption kind,
## eligibility, scope, duration and display table.
## Interim rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-87-01-F22-16-67-exemption and template
## 70.82; a panel display never displays a live
## exemption for a case whose rowed exemption was
## revoked while a second case silently shares that
## grant, a denied panel exemption never returns as
## merely no-exemption after save/load where none was
## rowed, a case is never exempted by an unrowed
## grantor or accepted beyond unrowed eligibility, a
## scope outcome is never invented contrary to rows,
## revoked is never merely expired, denied never
## no-exemption, no-exemption never unexempted, and
## partial-scope rows state exactly which part is
## exempt and which remains bound. Host 16.66 cited
## exactly as spec states, restated none. Earlier
## exemption owners kept distinct. Neighbours 16,
## 16.1 to 16.66 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_exemption_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["grantor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["eligibility_rows"]) != 15 \
			or int(c["scope_rows"]) != 15 \
			or int(c["duration_rows"]) != 15 \
			or int(c["revocation_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.exemption_row(surface, form, step)
				if str(r["panel_exemption"]).is_empty() or str(r["exemption_form"]).is_empty() \
						or not str(r["exempted_subject"]).contains("exempted subject") \
						or not str(r["exemption_grantor"]).contains("exemption grantor") \
						or not str(r["exemption_kind"]).contains("exemption kind") \
						or not str(r["eligibility_condition"]).contains("eligibility condition") \
						or not str(r["exemption_scope"]).contains("exemption scope") \
						or not str(r["duration_or_expiry_rule"]).contains("duration or expiry rule") \
						or not str(r["revocation_trigger"]).contains("revocation trigger") \
						or not str(r["exemption_display_rule"]).contains("exemption display rule") \
						or not str(r["exemption_recording"]).contains("recording") \
						or not str(r["unknown_no_exemption"]).contains("never shown as unexempted") or not str(r["exemption_surface"]).contains("no invented exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording") \
						or str(r["template_cited"]) != "70.82" or str(r["host_cited"]) != "16.66" \
						or str(r["parallel_registers_cited"]) != "140.67 and 444.64 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or str(r["exemption_rules_cited"]) != "challenge, permission, duty by label only" \
						or r["verify"] != ["VERIFY-87-01-F22-16-67-exemption"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.exemption_row("status_displays", "revocation_trigger", "exempted")["behaviour"]).contains("a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected") \
			or not str(M.exemption_row("option_rows", "revocation_trigger", "revocation")["behaviour"]).contains("a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected"):
		fails += 1; lines.append("live revoked denied no-exemption rows")
	if not str(M.exemption_row("side_panel_displays", "exemption_grantor", "unexempted")["exemption_grantor"]).contains("a case exempted by an unrowed grantor is rejected") \
			or not str(M.exemption_row("menu_lists", "eligibility_condition", "exempted")["eligibility_condition"]).contains("a case accepted beyond unrowed eligibility is rejected") \
			or not str(M.exemption_row("panel_navigation_states", "exemption_scope", "exempted")["behaviour"]).contains("a scope outcome invented contrary to rows is rejected") \
			or not str(M.exemption_row("panel_navigation_states", "exemption_scope", "exempted")["exemption_scope"]).contains("partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one"):
		fails += 1; lines.append("grantor eligibility scope rows")
	if not str(M.exemption_row("panel_navigation_states", "exempted_subject", "revocation")["behaviour"]).contains("neither exempts a case by an unrowed grantor nor accepts it beyond unrowed eligibility contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.exemption_row("side_panel_displays", "exempted_subject", "unexempted")["behaviour"]).contains("no-exemption each print as themselves") \
			or not str(M.exemption_row("side_panel_displays", "exempted_subject", "unexempted")["behaviour"]).contains("revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"):
		fails += 1; lines.append("variant rows")
	if str(M.exemption_row("nope", "exempted_subject", "unexempted")["standing"]) != "rejected_unknown_surface" \
			or str(M.exemption_row("side_panel_displays", "nope", "unexempted")["standing"]) != "rejected_unknown_form" \
			or str(M.exemption_row("side_panel_displays", "exempted_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["live_revoked_second_shares_denied_noexemption_none_rowed",
			"case_unrowed_grantor_beyond_unrowed_eligibility",
			"scope_outcome_invented_contrary_rows"]:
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
		"res://scripts/panel_exemption_forms.gd")
	for tok in ["classic exemption is", "debug_exemption",
			"second_exemption_model", "var exemption_id",
			"exemption_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.82"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.66": "res://scripts/panel_appeal_forms.gd",
			"16.65": "res://scripts/panel_inheritance_forms.gd",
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
	for earlier in ["res://scripts/look_panel_exemption_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier exemption owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-87-01-F22-16-67-exemption") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_67_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
