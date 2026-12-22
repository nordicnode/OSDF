extends SceneTree
## Prompt 16.71 gate PARTIAL: panel exemption forms
## reciprocity forms consent forms, consented subject
## and consenting party, trigger, scope, duration,
## revocation and display table. Interim rulings are
## project-chosen, non-classic behind the 1 open row
## VERIFY-91-01-F22-16-71-consent and template 70.86;
## a panel list never displays granted consent for a
## case whose rowed consent was refused while a second
## case silently shares that consent, a revoked panel
## consent never returns as merely no-consent after
## save/load where none was rowed, a case is never
## consented by an unrowed party or accepted beyond
## unrowed scope, a consent outcome is never invented
## contrary to rows, refused is never merely
## conditional, revoked never no-consent and no-consent
## never unasked. Host 16.70 cited exactly as spec
## states, restated none. Earlier consent owners kept
## distinct. Neighbours 16, 16.1 to 16.70 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_consent_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 108 \
			or int(c["subject_rows"]) != 12 \
			or int(c["party_rows"]) != 12 \
			or int(c["trigger_rows"]) != 12 \
			or int(c["scope_rows"]) != 12 \
			or int(c["duration_rows"]) != 12 \
			or int(c["revocation_rows"]) != 12 \
			or int(c["refusal_rows"]) != 12 \
			or int(c["display_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.consent_row(surface, form, step)
				if str(r["panel_consent"]).is_empty() or str(r["consent_form"]).is_empty() \
						or not str(r["consented_subject"]).contains("consented subject") \
						or not str(r["consenting_party"]).contains("consenting party") \
						or not str(r["consent_trigger"]).contains("consent trigger") \
						or not str(r["consent_scope"]).contains("consent scope") \
						or not str(r["consent_duration"]).contains("consent duration") \
						or not str(r["revocation_rule"]).contains("revocation rule") \
						or not str(r["refusal_consequence"]).contains("refusal consequence") \
						or not str(r["consent_display_rule"]).contains("consent display rule") \
						or not str(r["consent_recording"]).contains("consent recording") \
						or not str(r["unknown_no_consent"]).contains("never shown as unasked") or not str(r["consent_surface"]).contains("no invented consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule") \
						or str(r["template_cited"]) != "70.86" or str(r["host_cited"]) != "16.70" \
						or str(r["parallel_registers_cited"]) != "140.71 and 444.68 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or str(r["consent_rules_cited"]) != "return, reward, permission by label only" \
						or r["verify"] != ["VERIFY-91-01-F22-16-71-consent"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.consent_row("panel_selection_and_detail_entries", "revocation_rule", "refusal")["behaviour"]).contains("a panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent, and a revoked panel consent returning as merely no-consent after save/load where none was rowed, is rejected"):
		fails += 1; lines.append("granted refused revoked no-consent rows")
	if not str(M.consent_row("side_panel_and_menu_entries", "consenting_party", "unasked")["consenting_party"]).contains("a case consented by an unrowed party is rejected") \
			or not str(M.consent_row("status_and_stocks_panels", "consent_scope", "consented")["consent_scope"]).contains("a case accepted beyond unrowed scope is rejected") \
			or not str(M.consent_row("unit_and_job_panels", "consent_duration", "consented")["behaviour"]).contains("a consent outcome invented contrary to rows is rejected"):
		fails += 1; lines.append("party scope outcome rows")
	if not str(M.consent_row("panel_selection_and_detail_entries", "consented_subject", "refusal")["behaviour"]).contains("neither consents a case by an unrowed party nor accepts it beyond unrowed scope contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.consent_row("side_panel_and_menu_entries", "consented_subject", "unasked")["behaviour"]).contains("no-consent each print as themselves") \
			or not str(M.consent_row("side_panel_and_menu_entries", "consented_subject", "unasked")["behaviour"]).contains("refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked"):
		fails += 1; lines.append("variant rows")
	if str(M.consent_row("nope", "consented_subject", "unasked")["standing"]) != "rejected_unknown_surface" \
			or str(M.consent_row("side_panel_and_menu_entries", "nope", "unasked")["standing"]) != "rejected_unknown_form" \
			or str(M.consent_row("side_panel_and_menu_entries", "consented_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["granted_refused_second_shares_revoked_noconsent_none_rowed",
			"case_unrowed_party_beyond_unrowed_scope",
			"consent_outcome_invented_contrary_rows"]:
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
		"res://scripts/panel_consent_forms.gd")
	for tok in ["classic consent is", "debug_consent",
			"second_consent_model", "var consent_id",
			"consent_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.86"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.70": "res://scripts/panel_reciprocity_forms.gd",
			"16.69": "res://scripts/panel_reward_forms.gd",
			"16.68": "res://scripts/panel_sanction_forms.gd",
			"16.67": "res://scripts/panel_exemption_forms.gd",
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
	for earlier in ["res://scripts/look_panel_consent_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier consent owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-91-01-F22-16-71-consent") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_71_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
