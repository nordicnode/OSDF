extends SceneTree
## Prompt 16.69 gate PARTIAL: panel exemption forms
## reward forms, rewarded subject and authority,
## trigger, reward kind, amount, timing and display
## table. Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-89-01-F22-16-69-reward and template
## 70.84; a panel list never displays a live reward
## for a case whose rowed reward was forfeited while
## a second case silently shares that payment, a
## declined panel reward never returns as merely
## no-reward after save/load where none was rowed, a
## case is never rewarded by an unrowed authority or
## accepted beyond unrowed trigger, an amount outcome
## is never invented contrary to rows, forfeited is
## never merely deferred, declined never no-reward
## and no-reward never unrewarded. Host 16.68 cited
## exactly as spec states, restated none. Earlier
## reward owners kept distinct. Neighbours 16,
## 16.1 to 16.68 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_reward_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 108 \
			or int(c["subject_rows"]) != 12 \
			or int(c["authority_rows"]) != 12 \
			or int(c["trigger_rows"]) != 12 \
			or int(c["kind_rows"]) != 12 \
			or int(c["amount_rows"]) != 12 \
			or int(c["timing_rows"]) != 12 \
			or int(c["forfeiture_rows"]) != 12 \
			or int(c["display_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.reward_row(surface, form, step)
				if str(r["panel_reward"]).is_empty() or str(r["reward_form"]).is_empty() \
						or not str(r["rewarded_subject"]).contains("rewarded subject") \
						or not str(r["rewarding_authority"]).contains("rewarding authority") \
						or not str(r["reward_trigger"]).contains("reward trigger") \
						or not str(r["reward_kind"]).contains("reward kind") \
						or not str(r["amount_or_value"]).contains("amount or value") \
						or not str(r["reward_timing"]).contains("reward timing") \
						or not str(r["forfeiture_rule"]).contains("forfeiture rule") \
						or not str(r["reward_display_rule"]).contains("reward display rule") \
						or not str(r["reward_recording"]).contains("reward recording") \
						or not str(r["unknown_no_reward"]).contains("never shown as unrewarded") or not str(r["reward_surface"]).contains("no invented rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule") \
						or str(r["template_cited"]) != "70.84" or str(r["host_cited"]) != "16.68" \
						or str(r["parallel_registers_cited"]) != "140.69 and 444.66 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or str(r["reward_rules_cited"]) != "penalty, excuse, permission by label only" \
						or r["verify"] != ["VERIFY-89-01-F22-16-69-reward"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.reward_row("panel_navigation_and_selection_lists", "forfeiture_rule", "forfeiture")["behaviour"]).contains("a panel list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment, and a declined panel reward returning as merely no-reward after save/load where none was rowed, is rejected"):
		fails += 1; lines.append("live forfeited declined no-reward rows")
	if not str(M.reward_row("menu_and_panel_entries", "rewarding_authority", "unrewarded")["rewarding_authority"]).contains("a case rewarded by an unrowed authority is rejected") \
			or not str(M.reward_row("sidebar_and_status_panels", "reward_trigger", "rewarded")["reward_trigger"]).contains("a case accepted beyond unrowed trigger is rejected") \
			or not str(M.reward_row("panel_detail_and_confirmation_entries", "amount_or_value", "rewarded")["behaviour"]).contains("an amount outcome invented contrary to rows is rejected"):
		fails += 1; lines.append("authority trigger amount rows")
	if not str(M.reward_row("panel_detail_and_confirmation_entries", "rewarded_subject", "forfeiture")["behaviour"]).contains("neither rewards a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.reward_row("menu_and_panel_entries", "rewarded_subject", "unrewarded")["behaviour"]).contains("no-reward each print as themselves") \
			or not str(M.reward_row("menu_and_panel_entries", "rewarded_subject", "unrewarded")["behaviour"]).contains("forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded"):
		fails += 1; lines.append("variant rows")
	if str(M.reward_row("nope", "rewarded_subject", "unrewarded")["standing"]) != "rejected_unknown_surface" \
			or str(M.reward_row("menu_and_panel_entries", "nope", "unrewarded")["standing"]) != "rejected_unknown_form" \
			or str(M.reward_row("menu_and_panel_entries", "rewarded_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["live_forfeited_second_shares_declined_noreward_none_rowed",
			"case_unrowed_authority_beyond_unrowed_trigger",
			"amount_outcome_invented_contrary_rows"]:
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
		"res://scripts/panel_reward_forms.gd")
	for tok in ["classic reward is", "debug_reward",
			"second_reward_model", "var reward_id",
			"reward_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.84"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_reward_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier reward owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-89-01-F22-16-69-reward") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_69_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
