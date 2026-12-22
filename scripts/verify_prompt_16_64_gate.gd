extends SceneTree
## Prompt 16.64 gate PARTIAL: panel attestation
## forms, attested subject and attestor,
## attestation kind, evidence, verification,
## expiry, dispute and display table. Interim
## rulings are project-chosen, non-classic behind
## the 1 open row VERIFY-84-01-F22-16-64-attestation
## and template 70.79; a panel list never displays
## verified for a case whose rowed attestation
## was revoked while a second case silently shares
## that verification, a revoked panel attestation
## never returns as merely no-attestation after
## save/load where no no-attestation state was
## rowed, a case is never attested by an unrowed
## attestor or accepted beyond an unrowed evidence
## basis, and dispute handling is never invented
## contrary to rows. Host 16.63 cited exactly as
## spec states. Earlier attestation owners kept
## distinct. Neighbours 16, 16.1 to 16.63 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_attestation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["attestor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["evidence_rows"]) != 15 \
			or int(c["verification_rows"]) != 15 \
			or int(c["expiry_rows"]) != 15 \
			or int(c["dispute_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.attestation_row(surface, form, step)
				if str(r["panel_attestation"]).is_empty() or str(r["attestation_form"]).is_empty() \
						or not str(r["attested_subject"]).contains("attested subject") \
						or not str(r["attestor"]).contains("attestor") \
						or not str(r["attestation_kind"]).contains("attestation kind") \
						or not str(r["evidence_basis"]).contains("evidence basis") \
						or not str(r["verification_method"]).contains("verification method") \
						or not str(r["attestation_expiry_or_revocation_trigger"]).contains("attestation expiry or revocation trigger") \
						or not str(r["dispute_handling"]).contains("dispute handling") \
						or not str(r["attestation_display_rule"]).contains("attestation display rule") \
						or not str(r["attestation_recording"]).contains("recording") \
						or not str(r["unknown_no_attestation"]).contains("never shown as unattested") or not str(r["attestation_surface"]).contains("no invented attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording") \
						or str(r["template_cited"]) != "70.79" or str(r["host_cited"]) != "16.63" \
						or str(r["parallel_registers_cited"]) != "140.64 and 444.61 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-84-01-F22-16-64-attestation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.attestation_row("selection_highlight_states", "attestation_expiry_or_revocation_trigger", "attested")["behaviour"]).contains("a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected") \
			or not str(M.attestation_row("status_lines_panel_transition_totals", "attestation_expiry_or_revocation_trigger", "revocation")["behaviour"]).contains("a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected"):
		fails += 1; lines.append("verified revoked no-attestation rows")
	if not str(M.attestation_row("panel_entries", "attestor", "unattested")["attestor"]).contains("a case attested by an unrowed attestor is rejected") \
			or not str(M.attestation_row("page_totals", "evidence_basis", "attested")["evidence_basis"]).contains("a case accepted beyond an unrowed evidence basis is rejected") \
			or not str(M.attestation_row("menu_submenu_lists", "dispute_handling", "attested")["behaviour"]).contains("dispute handling invented contrary to rows is rejected"):
		fails += 1; lines.append("attestor evidence dispute rows")
	if not str(M.attestation_row("menu_submenu_lists", "attested_subject", "revocation")["behaviour"]).contains("neither attests a case by an unrowed attestor nor accepts it beyond an unrowed evidence basis contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.attestation_row("panel_entries", "attested_subject", "unattested")["behaviour"]).contains("no-attestation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.attestation_row("nope", "attested_subject", "unattested")["standing"]) != "rejected_unknown_surface" \
			or str(M.attestation_row("panel_entries", "nope", "unattested")["standing"]) != "rejected_unknown_form" \
			or str(M.attestation_row("panel_entries", "attested_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["verified_revoked_second_shares_revoked_noattestation_no_noattestation",
			"case_unrowed_attestor_beyond_unrowed_evidence",
			"dispute_handling_invented_contrary_rows"]:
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
		"res://scripts/panel_attestation_forms.gd")
	for tok in ["classic attestation is", "debug_attestation",
			"second_attestation_model", "var attestation_id",
			"attest_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.79"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_attestation_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier attestation owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-84-01-F22-16-64-attestation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_64_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
