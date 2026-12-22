extends SceneTree
## Prompt 16.41 gate PARTIAL: panel
## custody forms, holder and custody
## kind, acquisition, transfer and
## handover, loss and seizure,
## contested claim and reclaim table.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-61-01-F22-16-41-custody and
## template 70.56; 1 keypress held by
## 2 panels, input held by none after
## a modal closes and a closed panel
## reclaiming a later selection are
## rejected, transfer never drops,
## duplicates or silently reassigns,
## loss and seizure carry rowed
## consequence, contests resolve for
## the rowed claimant, and reclaim
## needs a rowed claim. Host 16.40
## cited exactly as spec states.
## Neighbours 16, 16.1 to 16.40 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_custody_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 7 or int(c["rows"]) != 378 \
			or int(c["subject_rows"]) != 42 or int(c["holder_rows"]) != 42 or int(c["kind_rows"]) != 42 \
			or int(c["acquisition_rows"]) != 42 or int(c["transfer_rows"]) != 42 or int(c["loss_rows"]) != 42 \
			or int(c["contest_rows"]) != 42 or int(c["reclaim_rows"]) != 42 or int(c["recording_rows"]) != 42 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.custody_row(surface, form, step)
				if  \
						str(r["panel_custody"]).is_empty() or str(r["custody_form"]).is_empty() \
						or not str(r["held_subject"]).contains("subject") or not str(r["holder_custodian"]).contains("holder") \
						or not str(r["unknown_unmapped"]).contains("never shown as owned") or not str(r["feedback_surface"]).contains("no invented holder, trigger or reclaim right") \
						or str(r["template_cited"]) != "70.56" or str(r["host_cited"]) != "16.40" \
						or str(r["parallel_registers_cited"]) != "140.41 and 444.38 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-61-01-F22-16-41-custody"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.custody_row("active_panel", "holder_custodian", "hold")["holder_custodian"]).contains("held by 2 holders contrary to rows") \
			or not str(M.custody_row("modal_panel", "loss_seizure_theft", "lose")["loss_seizure_theft"]).contains("input held by none"):
		fails += 1; lines.append("keypress and modal-none rows")
	if not str(M.custody_row("closed_panel", "reclaim_return", "reclaim")["reclaim_return"]).contains("reclaim with no rowed claim, or refused where rowed, is rejected") \
			or not str(M.custody_row("menu_panel", "transfer_handover", "transfer")["transfer_handover"]).contains("transfer dropping, duplicating or silently reassigning subject or contents is rejected") \
			or not str(M.custody_row("selection_panel", "contested_claim_resolution", "contest")["contested_claim_resolution"]).contains("a contest resolved for an unfavoured claimant or never is rejected"):
		fails += 1; lines.append("reclaim transfer contest rows")
	if not str(M.custody_row("active_panel", "held_subject", "reclaim")["behaviour"]).contains("never silently acquire, transfer, lose, seize, contest, reclaim or invent") \
			or not str(M.custody_row("active_panel", "held_subject", "acquire")["behaviour"]).contains("no-custody each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.custody_row("nope", "held_subject", "acquire")["standing"]) != "rejected_unknown_surface" \
			or str(M.custody_row("active_panel", "nope", "acquire")["standing"]) != "rejected_unknown_form" \
			or str(M.custody_row("active_panel", "held_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["keypress_two_panels_none_after_modal_closed_reclaim",
			"transfer_dropping_duplicating_silently_reassigning",
			"loss_theft_seizure_no_or_excess_consequence",
			"contest_unfavoured_claimant_or_never",
			"reclaim_no_rowed_claim_or_refused_where_rowed"]:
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
		"res://scripts/panel_custody_forms.gd")
	for tok in ["classic custody is", "debug_custody",
			"second_custody_model", "var custody_id",
			"reclaim_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.56"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-61-01-F22-16-41-custody") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_41_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
