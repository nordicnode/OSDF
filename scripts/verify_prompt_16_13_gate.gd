extends SceneTree
## Prompt 16.13 gate PARTIAL: building exit fates,
## deconstruction, destruction and abandonment per
## material partition, exit-fate table only.
## Interim rulings are candidate, project-chosen,
## non-classic behind the 1 open row
## VERIFY-32.9-building-exits; no staged input or
## content vanishes or duplicates unprinted, no
## job targets an exited building, no rebuilt
## building inherits claims or assignments, and
## deconstruction never refunds to stock, let
## alone destruction. Neighbours 16, 16.1, 16.2,
## 16.3, 16.4, 16.5, 16.6, 16.7, 16.8, 16.9,
## 16.10, 16.11, 16.12 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/building_exit_fates.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 causes, 6 partitions cited
	# from 16.10, 30 cells (16 dropped, 0 refunded,
	# 4 destroyed, 4 residue, 6 remains), 6 cleanup
	# classes, 8 assignment anchors, 3 hazards,
	# 7 fixture legs.
	var c: Dictionary = M.census()
	if int(c["causes"]) != 5 \
			or int(c["partitions"]) != 6 \
			or int(c["cells"]) != 30 \
			or int(c["dropped_cells"]) != 16 \
			or int(c["refunded_cells"]) != 0 \
			or int(c["destroyed_cells"]) != 4 \
			or int(c["residue_cells"]) != 4 \
			or int(c["remains_cells"]) != 6 \
			or int(c["cleanup_classes"]) != 6 \
			or int(c["assignment_anchors"]) != 8 \
			or int(c["hazards"]) != 3 \
			or int(c["fixture_legs"]) != 7:
		fails += 1; lines.append("census %s" % str(c))
	for cause in M.CAUSES:
		for partition in M.PARTITIONS:
			var cell: Array = M.ROWS[cause]["fates"][partition]
			if str(cell[0]) not in M.FATES \
					or str(cell[1]).is_empty() \
					or str(cell[0]) == "refunded_to_stock":
				fails += 1
				lines.append("cell " + cause + partition)
			# Conservation: every cell reconciles,
			# destroyed is the only printed loss.
			var r: Dictionary = M.exit_fate(cause, partition, 5)
			if int(r["count_after"]) + int(r["printed_loss"]) != 5 \
					or bool(r["refunded_to_stock"]) \
					or bool(r["accepts_jobs"]) \
					or bool(r["listed_as_live"]):
				fails += 1
				lines.append("conservation " + cause + partition)
	# Cleanup classes, obligations, order, anchors.
	for klass in M.CLEANUP_CLASSES:
		if str(M.CLEANUP_CLASSES[klass]["owner"]).is_empty() \
				or str(M.CLEANUP_CLASSES[klass]["action"]).is_empty():
			fails += 1; lines.append("cleanup " + klass)
	for domain in ["jobs", "claims", "lists",
			"relationships", "inventories", "schedules"]:
		if str(M.OBLIGATIONS[domain]).is_empty():
			fails += 1; lines.append("obligation " + domain)
	if M.CLEANUP_ORDER.size() != 5 \
			or M.ASSIGNMENT_ANCHORS != ["bed", "chair",
				"table", "cage", "chain", "coffin",
				"statue", "rack_stand"]:
		fails += 1; lines.append("order or anchors")
	# The spec Check in table form: seeded workshop
	# exited by each cause, assignment building and
	# Pen/Pasture zone legs as descriptors.
	var decon: Dictionary = M.exit_fate(
		"deconstruction", "staged_ingredients", 7)
	if str(decon["outcome"]) != "dropped_to_ground" \
			or int(decon["count_after"]) != 7 \
			or decon["verify"] != ["VERIFY-32.9-building-exits"] \
			or not bool(decon["interim"]):
		fails += 1; lines.append("deconstruction staged")
	var fire: Dictionary = M.exit_fate(
		"destruction_fire", "stored_contents", 4)
	if str(fire["outcome"]) != "destroyed" \
			or int(fire["printed_loss"]) != 4 \
			or str(fire["performer"]) \
				!= "cascade_owner_citing_12.50":
		fails += 1; lines.append("fire contents")
	var siege: Dictionary = M.exit_fate(
		"destruction_siege", "construction_fabric", 1)
	var abandoned: Dictionary = M.exit_fate(
		"abandonment", "products_awaiting_hauling", 2)
	if str(siege["outcome"]) != "converted_to_residue" \
			or str(abandoned["outcome"]) \
				!= "remains_in_place_abandoned" \
			or int(abandoned["count_after"]) != 2:
		fails += 1; lines.append("siege or abandonment")
	if str(M.exit_fate("nope", "stored_contents", 1)["outcome"]) \
			!= "rejected_unknown_cause" \
			or str(M.exit_fate("deconstruction", "nope", 1)["outcome"]) \
			!= "rejected_unknown_partition":
		fails += 1; lines.append("rejects")
	for cause in M.CAUSES:
		if bool(M.attempt_job_on_exited(cause)["accepts_jobs"]) \
				or bool(M.rebuild_on_tile(cause)["inherits_claims"]) \
				or bool(M.rebuild_on_tile(cause)["inherits_assignments"]) \
				or bool(M.rebuild_on_tile(cause)["inherits_queued_jobs"]):
			fails += 1; lines.append("exited or rebuild " + cause)
	# Hazards: all 3 ruled repaired, interim.
	for hazard in ["staged_inputs_refunded_on_destruction",
			"contents_deleted_with_workshop",
			"room_assignment_survives_onto_rebuilt_building"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 7 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 7:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic refund claim,
	# interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/building_exit_fates.gd")
	for tok in ["classic refund is", "debug_building",
			"second_exit_model"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.12 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.13
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.9-building-exits") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_13_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
