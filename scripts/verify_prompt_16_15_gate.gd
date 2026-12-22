extends SceneTree
## Prompt 16.15 gate PARTIAL: unit property panel,
## owned, worn, carried, assigned and
## held-for-another, ownership table only. Interim
## rulings are candidate, project-chosen,
## non-classic behind the 1 open row
## VERIFY-33.8-unit-inventory-relations; custody or
## claim alone never changes title, job-carried,
## assigned or custodied property is never the
## unit's own, held-for-another goods are never
## stripped by a personal-property rule, and no
## fortress unit-panel drop order exists.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5,
## 16.6, 16.7, 16.8, 16.9, 16.10, 16.11, 16.12,
## 16.13, 16.14 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_property_panel.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 relations, 6 events, 7 prior
	# owners, 252 rows (182 applicable, 70
	# impossible printed), 6 estate transfers, 20
	# assignment releases, 35 forbid markers, 14
	# equipping, 35 capture custody, 6 retained by
	# departing unit, 29 custody surrendered, 7
	# uniform swaps, 30 death custody released;
	# 1050 rights verdicts across 5 actors and 5
	# rights; 2 hazards; 6 fixture legs.
	var c: Dictionary = M.census()
	if int(c["classes"]) != 6 \
			or int(c["events"]) != 6 \
			or int(c["prior_owners"]) != 7 \
			or int(c["actors"]) != 5 \
			or int(c["rights"]) != 5 \
			or int(c["rows"]) != 252 \
			or int(c["applicable_rows"]) != 182 \
			or int(c["impossible_rows"]) != 70 \
			or int(c["estate_rows"]) != 6 \
			or int(c["assignment_rows"]) != 20 \
			or int(c["forbid_rows"]) != 35 \
			or int(c["equip_rows"]) != 14 \
			or int(c["capture_rows"]) != 35 \
			or int(c["retained_rows"]) != 6 \
			or int(c["surrendered_rows"]) != 29 \
			or int(c["uniform_rows"]) != 7 \
			or int(c["death_released_rows"]) != 30 \
			or int(c["rights_verdicts"]) != 1050 \
			or int(c["rights_granted"]) != 217 \
			or int(c["rights_refused"]) != 833 \
			or int(c["hazards"]) != 2 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full tuple, successor owner named,
	# title moves only on the printed estate rows,
	# citations exact.
	for klass in M.CLASSES:
		for event in M.EVENTS:
			for prior in M.PRIOR_OWNERS:
				var r: Dictionary = M.title_event(
					klass, event, prior)
				if str(r["owner_after"]).is_empty() \
						or str(r["template_cited"]) != "20.22" \
						or str(r["commit_order_cited"]) != "14.36" \
						or str(r["host_cited"]) != "16.4" \
						or str(r["identity_cited"]) != "16.8" \
						or r["verify"] != ["VERIFY-33.8-unit-inventory-relations"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + klass + event + prior)
				if str(r["outcome"]) \
						!= "personal_title_to_estate" \
						and str(r["owner_after"]) != prior:
					fails += 1
					lines.append("custody title " + klass + event + prior)
	# The spec Check in table form: marked items per
	# relation, prior owner differing from
	# possessor, forbid then kill/capture/dismiss.
	var clothing: Dictionary = M.title_event(
		"owned_items", "death", "personal_unit")
	if str(clothing["owner_after"]) != "estate" \
			or not bool(M.rights_bundle("owned_items",
				"personal_unit",
				"unit_possessor")["retain"]):
		fails += 1; lines.append("owned personal")
	var issued: Dictionary = M.title_event(
		"worn_fortress_issued_equipment",
		"uniform_change", "communal_fortress")
	if str(issued["owner_after"]) != "communal_fortress" \
			or bool(M.rights_bundle(
				"worn_fortress_issued_equipment",
				"communal_fortress",
				"unit_possessor")["retain"]) \
			or not bool(M.rights_bundle(
				"worn_fortress_issued_equipment",
				"communal_fortress",
				"fortress_player")["strip"]):
		fails += 1; lines.append("worn issued")
	var job: Dictionary = M.title_event(
		"job_carried_items", "dismissal",
		"communal_fortress")
	if str(job["outcome"]) \
			!= "custody_surrendered_title_unchanged" \
			or bool(M.rights_bundle("job_carried_items",
				"communal_fortress",
				"unit_possessor")["retain"]):
		fails += 1; lines.append("job carried")
	var assigned: Dictionary = M.title_event(
		"assigned_animals_and_rooms", "death",
		"communal_fortress")
	if str(assigned["outcome"]) \
			!= "assignment_released_title_unchanged" \
			or str(assigned["owner_after"]) \
				!= "communal_fortress":
		fails += 1; lines.append("assigned")
	var custodied: Dictionary = M.title_event(
		"custodied_items", "capture", "foreign_owner")
	if str(custodied["owner_after"]) != "foreign_owner" \
			or bool(M.rights_bundle("custodied_items",
				"foreign_owner",
				"fortress_player")["strip"]) \
			or not bool(M.rights_bundle("custodied_items",
				"foreign_owner", "custodian")["retain"]):
		fails += 1; lines.append("custodied")
	var prisoner: Dictionary = M.title_event(
		"prisoner_held_items", "ordering_forbid",
		"foreign_owner")
	if str(prisoner["owner_after"]) != "foreign_owner" \
			or bool(M.rights_bundle("prisoner_held_items",
				"foreign_owner",
				"fortress_player")["strip"]) \
			or not bool(M.rights_bundle(
				"prisoner_held_items", "foreign_owner",
				"fortress_player")["forbid"]):
		fails += 1; lines.append("prisoner held")
	var contested: Dictionary = M.title_event(
		"custodied_items", "capture", "contested")
	if str(contested["dispute_state"]) != "contested" \
			or bool(M.rights_bundle("custodied_items",
				"contested", "owner")["sell"]) \
			or bool(M.rights_bundle("custodied_items",
				"contested", "fortress_player")["strip"]):
		fails += 1; lines.append("contested")
	if str(M.title_event("nope", "death",
			"personal_unit")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(M.title_event("owned_items", "nope",
				"personal_unit")["outcome"]) \
			!= "rejected_unknown_event" \
			or str(M.title_event("owned_items", "death",
				"nope")["outcome"]) \
			!= "rejected_unknown_prior_owner":
		fails += 1; lines.append("rejects")
	# Hazards: both ruled repaired, interim.
	for hazard in [
			"job_carried_assigned_or_custodied_treated_as_units_own",
			"personal_property_stripping_applied_to_held_for_another_goods"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 6 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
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
	# Negative controls: no classic ownership claim,
	# interim labelled, no rival owner field, no
	# fortress drop right minted.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/unit_property_panel.gd")
	for tok in ["classic owner is", "debug_owner",
			"second_ownership_model", "var owner_id",
			"\"drop\""]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("A_INV_DROP"):
		fails += 1; lines.append("drop bind uncited")
	# Neighbours preserved: 16.14 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.15
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.8-unit-inventory-relations") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_15_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
