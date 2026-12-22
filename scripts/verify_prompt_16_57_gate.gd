extends SceneTree
## Prompt 16.57 gate PARTIAL: panel signalling
## forms, signalled subject and sender,
## channel, encoding, receiver, reception,
## distortion/loss, acknowledgement and
## display table. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-77-01-F22-16-57-signalling
## and template 70.72; a stocks panel never
## displays an acknowledgement for a
## selection whose rowed signal was lost
## while a second panel silently receives
## that same selection, a delayed panel
## signal arriving after its rowed tab has
## closed is never received as a current
## selection after save/load, a signal is
## never sent over an unrowed channel or
## received by an unrowed receiver, and
## acknowledgement is never invented
## contrary to rows. Host 16.56 cited exactly
## as spec states. Earlier signalling owners
## kept distinct. Neighbours 16, 16.1 to
## 16.56 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_signalling_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 4 or int(c["rows"]) != 200 \
			or int(c["subject_rows"]) != 20 \
			or int(c["sender_rows"]) != 20 \
			or int(c["channel_rows"]) != 20 \
			or int(c["encoding_rows"]) != 20 \
			or int(c["receiver_rows"]) != 20 \
			or int(c["reception_rows"]) != 20 \
			or int(c["distortion_rows"]) != 20 \
			or int(c["acknowledgement_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.signal_row(surface, form, step)
				if  \
						str(r["panel_signal"]).is_empty() or str(r["signal_form"]).is_empty() \
					or not str(r["signalled_subject"]).contains("signalled") \
					or not str(r["sender"]).contains("sender") \
					or not str(r["channel_medium"]).contains("channel/medium") \
					or not str(r["signal_encoding"]).contains("signal encoding") \
					or not str(r["intended_receiver"]).contains("intended receiver") \
					or not str(r["reception_rule"]).contains("reception rule") \
					or not str(r["distortion_loss_handling"]).contains("distortion/loss handling") \
					or not str(r["acknowledgement_rule"]).contains("acknowledgement rule") \
					or not str(r["signal_display_rule"]).contains("signal display rule") \
					or not str(r["signal_recording"]).contains("recording") \
						or not str(r["unknown_no_signal"]).contains("never shown as unsignalled") or not str(r["signal_surface"]).contains("no invented signalled subject, sender, channel/medium, intended receiver, reception rule or acknowledgement rule") \
						or str(r["template_cited"]) != "70.72" or str(r["host_cited"]) != "16.56" \
						or str(r["parallel_registers_cited"]) != "140.57 and 444.54 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-77-01-F22-16-57-signalling"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.signal_row("unit_job_lists", "distortion_loss_handling", "receive")["behaviour"]).contains("a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected") \
			or not str(M.signal_row("panel_tabs_scrolling", "acknowledgement_rule", "lose")["behaviour"]).contains("a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected"):
		fails += 1; lines.append("stocks ack lost delayed rows")
	if not str(M.signal_row("status_stocks_panels", "channel_medium", "send")["channel_medium"]).contains("a signal sent over an unrowed channel is rejected") \
			or not str(M.signal_row("building_zone_menus", "intended_receiver", "receive")["intended_receiver"]).contains("a signal received by an unrowed receiver is rejected") \
			or not str(M.signal_row("alert_announcement_panels", "acknowledgement_rule", "send")["behaviour"]).contains("acknowledgement invented contrary to rows is rejected"):
		fails += 1; lines.append("channel receiver acknowledgement rows")
	if not str(M.signal_row("alert_announcement_panels", "signalled_subject", "acknowledge")["behaviour"]).contains("neither sends a signal over an unrowed channel nor receives it by an unrowed receiver contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.signal_row("status_stocks_panels", "signalled_subject", "send")["behaviour"]).contains("no-signal each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.signal_row("nope", "signalled_subject", "send")["standing"]) != "rejected_unknown_surface" \
			or str(M.signal_row("status_stocks_panels", "nope", "send")["standing"]) != "rejected_unknown_form" \
			or str(M.signal_row("status_stocks_panels", "signalled_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["stocks_ack_lost_second_receives_delayed_closed_tab_current",
			"signal_unrowed_channel_unrowed_receiver",
			"acknowledgement_invented_contrary_rows"]:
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
		"res://scripts/panel_signalling_forms.gd")
	for tok in ["classic signalling is", "debug_signal",
			"second_signal_model", "var signal_id",
			"signal_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.72"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_signalling_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier signalling owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-77-01-F22-16-57-signalling") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_57_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
