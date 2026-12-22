extends SceneTree
## Prompt 16.49 gate PARTIAL: panel contention
## forms, contenders and contested claim,
## priority, arbitration, winner/loser,
## fairness and starvation table. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-69-01-F22-16-49-contention and
## template 70.64; a modal dialog never
## preempts input with no rowed release or
## deadlocks the panel beneath it, an
## underlying panel is never starved of
## keyboard and mouse claims forever after a
## rival panel opens, a winner is never
## declared by an unrowed arbitration rule, a
## contender is never counted without its rowed
## claim strength, and preemption is never
## invented contrary to rows. Host 16.48 cited
## exactly as spec states. Neighbours 16, 16.1
## to 16.48 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_contention_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 7 or int(c["forms"]) != 9 or int(c["steps"]) != 5 or int(c["rows"]) != 315 \
			or int(c["subjects_rows"]) != 35 \
			or int(c["resource_rows"]) != 35 \
			or int(c["kind_rows"]) != 35 \
			or int(c["strength_rows"]) != 35 \
			or int(c["arbitration_rows"]) != 35 \
			or int(c["outcome_rows"]) != 35 \
			or int(c["fairness_rows"]) != 35 \
			or int(c["handling_rows"]) != 35 \
			or int(c["recording_rows"]) != 35 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.contention_row(surface, form, step)
				if  \
						str(r["panel_contention"]).is_empty() or str(r["contention_form"]).is_empty() \
					or not str(r["contending_subjects"]).contains("contending") \
					or not str(r["contested_resource_claim"]).contains("contested") \
					or not str(r["contention_kind"]).contains("kind") \
					or not str(r["claim_strength_priority"]).contains("strength") \
					or not str(r["arbitration_rule"]).contains("arbitration") \
					or not str(r["winner_loser_outcome"]).contains("winner") \
					or not str(r["queueing_fairness_rule"]).contains("fairness") \
					or not str(r["starvation_deadlock_handling"]).contains("starvation") \
					or not str(r["contention_recording"]).contains("recording") \
						or not str(r["unknown_no_contention"]).contains("never shown as uncontested") or not str(r["contention_surface"]).contains("no invented contender, contested claim, priority, arbitration rule or preemption") \
						or str(r["template_cited"]) != "70.64" or str(r["host_cited"]) != "16.48" \
						or str(r["parallel_registers_cited"]) != "140.49 and 444.46 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-69-01-F22-16-49-contention"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.contention_row("modal_dialog", "starvation_deadlock_handling", "preempt")["behaviour"]).contains("a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected") \
			or not str(M.contention_row("help_panel", "starvation_deadlock_handling", "release")["behaviour"]).contains("an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected"):
		fails += 1; lines.append("modal starved rows")
	if not str(M.contention_row("main_menu_panel", "arbitration_rule", "arbitrate")["arbitration_rule"]).contains("a winner declared by an unrowed arbitration rule is rejected") \
			or not str(M.contention_row("building_menu", "claim_strength_priority", "claim")["claim_strength_priority"]).contains("a contender counted without its rowed claim strength is rejected") \
			or not str(M.contention_row("designation_menu", "queueing_fairness_rule", "preempt")["queueing_fairness_rule"]).contains("preemption invented contrary to rows is rejected"):
		fails += 1; lines.append("arbitration strength preemption rows")
	if not str(M.contention_row("stockpile_settings_panel", "contending_subjects", "release")["behaviour"]).contains("neither declares a winner by an unrowed arbitration rule nor counts a contender without its rowed claim strength contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.contention_row("main_menu_panel", "contending_subjects", "claim")["behaviour"]).contains("no-contention each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.contention_row("nope", "contending_subjects", "claim")["standing"]) != "rejected_unknown_surface" \
			or str(M.contention_row("main_menu_panel", "nope", "claim")["standing"]) != "rejected_unknown_form" \
			or str(M.contention_row("main_menu_panel", "contending_subjects", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["modal_preempts_no_release_deadlocks_beneath_underlying_starved_forever",
			"winner_unrowed_arbitration_contender_without_claim_strength",
			"preemption_invented_contrary_rows"]:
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
		"res://scripts/panel_contention_forms.gd")
	for tok in ["classic contention is", "debug_contention",
			"second_contention_model", "var contention_id",
			"preempt_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.64"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
			"16.1": "res://scripts/view_mode_actions.gd"
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-69-01-F22-16-49-contention") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_49_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
