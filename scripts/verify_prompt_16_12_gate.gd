extends SceneTree
## Prompt 16.12 gate PARTIAL: panel sub-reference
## cleanup, inventory, relationships, jobs and
## schedules on entity exit, sub-reference table
## only. Interim rulings are candidate,
## project-chosen, non-classic behind the 1 open
## row VERIFY-32.8-panel-subrefs; no row stays
## actionable against a deleted entity, no
## sub-reference retains a released entity, no
## reused slot presents under a dead row, and
## panels never clean up by refresh order.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5,
## 16.6, 16.7, 16.8, 16.9, 16.10, 16.11 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/panel_sub_reference_cleanup.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 10 families, 6 classes, 60
	# cells (18 applicable: 5 tombstone, 12 drop, 1
	# retarget; 42 not applicable with reasons), 3
	# hazards, 3 retarget rules, 10 fixture legs.
	var c: Dictionary = M.census()
	if int(c["families"]) != 10 \
			or int(c["classes"]) != 6 \
			or int(c["cells"]) != 60 \
			or int(c["applicable_cells"]) != 18 \
			or int(c["not_applicable_cells"]) != 42 \
			or int(c["tombstone_cells"]) != 5 \
			or int(c["drop_cells"]) != 12 \
			or int(c["retarget_cells"]) != 1 \
			or int(c["hazards"]) != 3 \
			or int(c["retarget_rules"]) != 3 \
			or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for family in M.FAMILIES:
		for sub_class in M.CLASSES:
			var cell: Array = M.ROWS[family][sub_class]
			if str(cell[0]) not in M.FATES \
					or str(cell[1]).is_empty():
				fails += 1
				lines.append("cell " + family + sub_class)
	# Every class: entity, triggers, cleanup owner
	# named, all 6 obligation domains named or not
	# applicable with a reason; the panel retains
	# nothing and owns no cleanup.
	for sub_class in M.CLASSES:
		var row: Dictionary = M.CLASS_ROWS[sub_class]
		if str(row["entity"]).is_empty() \
				or (row["triggers"] as Array).is_empty() \
				or str(row["cleanup_owner"]) == "panel":
			fails += 1; lines.append("class " + sub_class)
		for domain in ["jobs", "claims", "lists",
				"relationships", "inventories",
				"schedules"]:
			if str(row["obligations"][domain]).is_empty():
				fails += 1
				lines.append("obligation " + sub_class
					+ domain)
	if bool(M.RETENTION["panel_row_retains_target"]) \
			or bool(M.RETENTION["panel_row_blocks_jobs"]) \
			or bool(M.RETENTION[
				"panel_row_keeps_claim_alive"]) \
			or bool(M.RETENTION[
				"cleanup_by_refresh_order"]) \
			or bool(M.RETENTION["panels_may_disagree"]) \
			or M.CLEANUP_ORDER.size() != 4:
		fails += 1; lines.append("retention or order")
	# The spec Check in table form: kill, consume,
	# deconstruct and depart referenced entities.
	var spouse: Dictionary = M.cleanup_row(
		"view_creature_g", "relationship_link",
		{"trigger": "death"})
	if str(spouse["outcome"]) != "tombstone_with_marker" \
			or not bool(spouse["selectable"]) \
			or bool(spouse["zoomable"]) \
			or bool(spouse["actionable"]) \
			or bool(spouse["presented_as_live"]) \
			or str(spouse["cleanup_owner"]) \
				!= "entity_registry" \
			or spouse["verify"] != [
				"VERIFY-32.8-panel-subrefs"] \
			or not bool(spouse["interim"]):
		fails += 1; lines.append("spouse tombstone")
	var weapon: Dictionary = M.cleanup_row(
		"view_creature_i", "inventory_item",
		{"trigger": "consumption"})
	if str(weapon["outcome"]) != "drop" \
			or bool(weapon["selectable"]) \
			or str(weapon["presented_entity"]) != "none":
		fails += 1; lines.append("weapon drop")
	var contents: Dictionary = M.cleanup_row(
		"building_panel", "inventory_item",
		{"trigger": "destruction"})
	if str(contents["outcome"]) != "retarget_to_residue" \
			or not bool(contents["zoomable"]) \
			or bool(contents["actionable"]) \
			or str(contents["presented_entity"]) \
				!= "residue_only":
		fails += 1; lines.append("contents retarget")
	var job: Dictionary = M.cleanup_row(
		"building_panel", "job_assignment",
		{"trigger": "destruction"})
	var squad: Dictionary = M.cleanup_row(
		"view_unit_panel", "squad_assignment",
		{"trigger": "death"})
	var wound: Dictionary = M.cleanup_row(
		"view_creature_w", "wound_treatment_entry",
		{"trigger": "death"})
	var schedule: Dictionary = M.cleanup_row(
		"view_activity", "scheduled_action",
		{"trigger": "departure"})
	if str(job["outcome"]) != "drop" \
			or str(squad["outcome"]) != "drop" \
			or str(wound["outcome"]) \
				!= "tombstone_with_marker" \
			or str(schedule["outcome"]) \
				!= "tombstone_with_marker":
		fails += 1; lines.append("job squad wound schedule")
	# Forced slot reuse never presents the new
	# occupant; transformed spouse never retargets;
	# unreachable triggers and unknowns reject.
	var reused: Dictionary = M.cleanup_row(
		"view_creature_g", "relationship_link",
		{"trigger": "death", "slot_reused": true,
			"epoch_matches": false})
	if str(reused["presented_entity"]) != \
			"none_slot_reuse_blocked" \
			or bool(M.IDENTITY_GUARD[
				"slot_reuse_presented"]):
		fails += 1; lines.append("slot reuse")
	var raised: Dictionary = M.cleanup_row(
		"view_creature_z", "relationship_link",
		{"trigger": "transformation"})
	if str(raised["outcome"]) != "tombstone_with_marker":
		fails += 1; lines.append("raised retarget")
	if str(M.cleanup_row("view_creature_i",
			"inventory_item",
			{"trigger": "death"})["outcome"]) != \
			"rejected_trigger_cannot_reach" \
			or str(M.cleanup_row("nope",
				"inventory_item",
				{"trigger": "consumption"})["outcome"]) \
				!= "rejected_unknown_family":
		fails += 1; lines.append("rejects")
	# Nothing actionable, nothing resurrected, in
	# any family or class.
	for family in M.FAMILIES:
		for sub_class in M.CLASSES:
			if bool(M.attempt_action(family,
					sub_class)["actionable"]) \
					or bool(M.reopen_row(family,
						sub_class)["resurrected"]):
				fails += 1
				lines.append("actionable " + family
					+ sub_class)
	# Hazards: all 3 ruled repaired, interim.
	for hazard in ["row_actionable_against_deleted_entity",
			"subreference_retains_released_entity",
			"panels_disagree_about_spouse_weapon_or_job"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 10 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 10:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg[
					"writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty() \
				or (leg["triggers"] as Array).size() != 5:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic wording claim,
	# interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_sub_reference_cleanup.gd")
	for tok in ["classic wording is", "debug_panel",
			"second_cleanup_model"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.11 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.12
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.8-panel-subrefs") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_12_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
