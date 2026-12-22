extends SceneTree
## Prompt 16.21 gate PARTIAL: building
## lifecycle transitions, planning,
## part-build, damage, destruction,
## deconstruction and residue. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-41.22-16-21-lifecycle and template
## 70.36; destruction never refunds as
## deconstruction, part-built residue is
## never claimable as finished, and room or
## zone claims never survive rowed
## destruction. Forbid is item level
## D_BITEM_FORBID plus door-only
## BUILDJOB_DOOR_LOCK, never generic.
## Neighbours 16, 16.1 to 16.20 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/building_lifecycle_transitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 8 building classes x 7
	# states = 56 rows (8 planned, 8 materials
	# claimed, 8 part-built, 8 built, 6 damaged,
	# 8 destroyed, 8 deconstructed, 2
	# impossible); 3 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["building_classes"]) != 8 \
			or int(c["states"]) != 7 \
			or int(c["rows"]) != 56 \
			or int(c["planned_rows"]) != 8 \
			or int(c["materials_claimed_rows"]) != 8 \
			or int(c["part_built_rows"]) != 8 \
			or int(c["built_rows"]) != 8 \
			or int(c["damaged_rows"]) != 6 \
			or int(c["destroyed_rows"]) != 8 \
			or int(c["deconstructed_rows"]) != 8 \
			or int(c["impossible_rows"]) != 2 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for building_class in M.BUILDING_CLASSES:
		for state in M.STATES:
			var r: Dictionary = M.lifecycle_row(
				building_class, state)
			if str(r["entity_state_census"]).is_empty() \
					or str(r["standing"]) not in ["planned", "materials_claimed", "part_built", "built", "damaged", "destroyed", "deconstructed", "impossible"] \
					or str(r["materials"]).is_empty() \
					or str(r["entry_guards"]).is_empty() \
					or str(r["exit_guards"]).is_empty() \
					or str(r["reversible_or_absorbing"]).is_empty() \
					or str(r["usable_claimable_listed"]).is_empty() \
					or str(r["residue_ledger"]).is_empty() \
					or str(r["refund_scope"]).is_empty() \
					or str(r["room_zone_claim_residue"]).is_empty() \
					or str(r["interrupted_transition_fate"]).is_empty() \
					or str(r["interrupted_construction_fate"]).is_empty() \
					or not str(r["forbid_rowing"]).contains("D_BITEM_FORBID") \
					or not str(r["forbid_rowing"]).contains("BUILDJOB_DOOR_LOCK") \
					or not str(r["forbid_rowing"]).contains("no generic forbidden state") \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["save_load_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.36" \
					or str(r["host_cited"]) != "16" \
					or r["verify"] != ["VERIFY-41.22-16-21-lifecycle"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + building_class + state)
	# Destruction and deconstruction are separate
	# absorbing successors with separate residue
	# ledgers in every class; neither borrows
	# the other's refund.
	for building_class in M.BUILDING_CLASSES:
		var destroyed: Dictionary = M.lifecycle_row(building_class, "destroyed")
		var decon: Dictionary = M.lifecycle_row(building_class, "deconstructed")
		if not str(destroyed["refund_scope"]).contains("no whole refund") \
				or not str(destroyed["reversible_or_absorbing"]).contains("absorbing") \
				or not str(decon["reversible_or_absorbing"]).contains("absorbing") \
				or str(destroyed["residue_ledger"]) == str(decon["residue_ledger"]):
			fails += 1; lines.append("absorbing " + building_class)
		var part: Dictionary = M.lifecycle_row(building_class, "part_built")
		if not str(part["usable_claimable_listed"]).contains("never as the finished building"):
			fails += 1; lines.append("part-built " + building_class)
	# Spec Check in table form.
	if not str(M.lifecycle_row("trade_depot", "deconstructed")["refund_scope"]).contains("all 3") \
			or not str(M.lifecycle_row("farm_plot", "deconstructed")["refund_scope"]).begins_with("none") \
			or not str(M.lifecycle_row("workshop", "destroyed")["residue_ledger"]).contains("rubble"):
		fails += 1; lines.append("refunds")
	if str(M.lifecycle_row("construction", "damaged")["standing"]) != "impossible" \
			or str(M.lifecycle_row("farm_plot", "damaged")["standing"]) != "impossible" \
			or str(M.lifecycle_row("trap", "damaged")["standing"]) != "damaged":
		fails += 1; lines.append("impossible damaged")
	var door: Dictionary = M.lifecycle_row("door", "built")
	if not str(door["forbid_rowing"]).contains("interim/unevidenced") \
			or not str(door["room_zone_claim_residue"]).contains("BUILDJOB_DOOR_LOCK"):
		fails += 1; lines.append("door forbid")
	if not str(M.lifecycle_row("workshop", "planned")["exit_guards"]).contains("exactly once") \
			or not str(M.lifecycle_row("workshop", "damaged")["exit_guards"]).contains("repair guard"):
		fails += 1; lines.append("guards")
	if str(M.lifecycle_row("nope", "built")["standing"]) != "rejected_unknown_building_class" \
			or str(M.lifecycle_row("door", "nope")["standing"]) != "rejected_unknown_state":
		fails += 1; lines.append("rejects")
	for hazard in ["destruction_refunding_as_deconstruction",
			"part_built_residue_claimable_as_finished",
			"room_or_zone_claims_surviving_rowed_destruction"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/building_lifecycle_transitions.gd")
	for tok in ["classic lifecycle is", "debug_lifecycle",
			"second_lifecycle_model", "var state_id",
			"generic_building_forbid"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.36"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.20 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.21
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-41.22-16-21-lifecycle") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_21_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
