extends SceneTree
## Prompt 16.35 gate PARTIAL: panel cost
## forms, designation and furnishing cost,
## space opportunity cost, room appraisal
## and upkeep charge. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-55.22-16-35-cost and
## template 70.50; furniture value counted
## twice in appraisal is rejected, stockpile
## space is never costless by omission, rent
## is never charged where a no-charge ruling
## rows no charge, and undesignated
## furnishings are never credited as
## installed. Host 16.34 cited exactly as
## spec states. Neighbours 16, 16.1 to
## 16.34 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_cost_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 165 \
			or int(c["designation_rows"]) != 15 \
			or int(c["furnishing_rows"]) != 15 \
			or int(c["space_rows"]) != 15 \
			or int(c["appraisal_rows"]) != 15 \
			or int(c["upkeep_rows"]) != 15 \
			or int(c["price_rows"]) != 15 \
			or int(c["payer_rows"]) != 15 \
			or int(c["payment_rows"]) != 15 \
			or int(c["valuation_rows"]) != 15 \
			or int(c["credit_rows"]) != 15 \
			or int(c["nocost_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.cost_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["cost_form"]).is_empty() \
						or not str(r["furnishing_cost"]).contains("undesignated furnishings") \
						or not str(r["room_appraisal"]).contains("exactly once") \
						or not str(r["price_basis"]).contains("no invented classic price numbers") \
						or not str(r["unknown_unmapped"]).contains("never shown as no-cost") \
						or not str(r["feedback_surface"]).contains("no invented price, payer or charge") \
						or str(r["template_cited"]) != "70.50" \
						or str(r["host_cited"]) != "16.34" \
						or str(r["parallel_registers_cited"]) != "140.35 and 444.32 by label only" \
						or r["verify"] != ["VERIFY-55.22-16-35-cost"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.cost_row("rooms", "room_appraisal", "standing")["room_appraisal"]).contains("furniture value counted twice in appraisal is rejected") \
			or not str(M.cost_row("rooms", "furnishing_cost", "standing")["furnishing_cost"]).contains("never credited as installed") \
			or not str(M.cost_row("rooms", "upkeep_charge", "standing")["upkeep_charge"]).contains("no rent is charged"):
		fails += 1; lines.append("room rows")
	if not str(M.cost_row("stockpiles", "space_opportunity_cost", "standing")["space_opportunity_cost"]).contains("never treated as costless") \
			or not str(M.cost_row("stockpiles", "no_cost_ruling", "standing")["no_cost_ruling"]).contains("never costless space"):
		fails += 1; lines.append("stockpile rows")
	if not str(M.cost_row("rooms", "upkeep_charge", "across_boundary")["behaviour"]).contains("never silently create, end, pay, credit, debit, depreciate, appreciate or waive") \
			or not str(M.cost_row("rooms", "designation_cost", "standing")["behaviour"]).contains("no-cost each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.cost_row("nope", "designation_cost", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.cost_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.cost_row("rooms", "designation_cost", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["furniture_value_counted_twice_in_appraisal",
			"stockpile_space_treated_costless",
			"rent_charged_where_no_charge_ruling",
			"undesignated_furnishings_credited_installed"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 4:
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
		"res://scripts/panel_cost_forms.gd")
	for tok in ["classic cost is", "debug_cost",
			"second_cost_model", "var cost_id",
			"counted_twice_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.50"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-55.22-16-35-cost") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_35_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
