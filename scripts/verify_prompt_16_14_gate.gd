extends SceneTree
## Prompt 16.14 gate PARTIAL: building property
## partitions, title and rights per contents
## class, ownership table only. Interim rulings
## are candidate, project-chosen, non-classic
## behind the 1 open row
## VERIFY-33.7-building-contents-title; custody
## or claim alone never changes title, personal
## or foreign contents never convert to communal
## stock on deconstruction or workshop use, and
## products are never owned by whoever hauls
## first. Neighbours 16, 16.1, 16.2, 16.3, 16.4,
## 16.5, 16.6, 16.7, 16.8, 16.9, 16.10, 16.11,
## 16.12, 16.13 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/building_property_partitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 classes, 6 events, 7 prior
	# owners, 252 rows (140 applicable, 112
	# impossible printed), 77 custody-only, 4
	# consumed, 10 refused, 7 produced, 42 retained
	# to survivor or residue; 1260 rights verdicts
	# across 5 actors and 6 rights; 3 hazards;
	# 6 fixture legs.
	var c: Dictionary = M.census()
	if int(c["classes"]) != 6 \
			or int(c["events"]) != 6 \
			or int(c["prior_owners"]) != 7 \
			or int(c["actors"]) != 5 \
			or int(c["rights"]) != 6 \
			or int(c["rows"]) != 252 \
			or int(c["applicable_rows"]) != 140 \
			or int(c["impossible_rows"]) != 112 \
			or int(c["unchanged_rows"]) != 77 \
			or int(c["consumed_rows"]) != 4 \
			or int(c["refused_rows"]) != 10 \
			or int(c["produced_rows"]) != 7 \
			or int(c["retained_rows"]) != 42 \
			or int(c["rights_verdicts"]) != 1260 \
			or int(c["rights_granted"]) \
				+ int(c["rights_refused"]) != 1260 \
			or int(c["hazards"]) != 3 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full tuple, successor owner named,
	# custody never read as title on custody-only
	# rows, citations exact.
	for klass in M.CLASSES:
		for event in M.EVENTS:
			for prior in M.PRIOR_OWNERS:
				var r: Dictionary = M.title_event(
					klass, event, prior)
				if str(r["owner_after"]).is_empty() \
						or str(r["template_cited"]) != "20.22" \
						or str(r["commit_order_cited"]) != "14.36" \
						or str(r["partitions_cited"]) != "16.10" \
						or str(r["exit_fates_cited"]) != "16.13" \
						or r["verify"] != ["VERIFY-33.7-building-contents-title"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + klass + event + prior)
				if str(r["outcome"]) \
						== "title_unchanged_custody_only" \
						and str(r["owner_after"]) != prior:
					fails += 1
					lines.append("custody title " + klass + event + prior)
	# The spec Check in table form: marked personal,
	# foreign, communal, fuel and product items,
	# prior owner differing from possessor.
	var furniture: Dictionary = M.title_event(
		"installed_furniture", "deconstruction",
		"personal_citizen")
	if str(furniture["owner_after"]) != "personal_citizen" \
			or str(furniture["possessor"]) \
				!= "ground_after_16.13_exit":
		fails += 1; lines.append("personal furniture")
	var foreign: Dictionary = M.title_event(
		"staged_inputs", "consumption", "foreign_owner")
	if str(foreign["outcome"]) \
			!= "refused_noncommunal_without_consent_transfer" \
			or bool(M.rights_bundle("staged_inputs",
				"foreign_owner",
				"workshop_operator")["consume"]) \
			or bool(M.rights_bundle("staged_inputs",
				"foreign_owner",
				"fortress_player")["sell"]):
		fails += 1; lines.append("foreign staged input")
	var fuel: Dictionary = M.title_event("fuel",
		"consumption", "communal_fortress")
	if str(fuel["outcome"]) != "consumed_title_extinguished" \
			or not bool(M.rights_bundle("fuel",
				"communal_fortress",
				"workshop_operator")["consume"]):
		fails += 1; lines.append("communal fuel")
	var product: Dictionary = M.title_event(
		"products_not_yet_hauled", "production",
		"communal_fortress")
	if str(product["owner_after"]) != "communal_fortress" \
			or bool(M.rights_bundle(
				"products_not_yet_hauled",
				"communal_fortress",
				"worker_or_hauler")["sell"]) \
			or not bool(M.rights_bundle(
				"products_not_yet_hauled",
				"communal_fortress",
				"worker_or_hauler")["haul"]):
		fails += 1; lines.append("product title")
	var visitor: Dictionary = M.title_event(
		"visitor_goods_in_assigned_space",
		"destruction", "visitor_owner")
	if str(visitor["owner_after"]) != "visitor_owner" \
			or bool(M.rights_bundle(
				"visitor_goods_in_assigned_space",
				"visitor_owner",
				"fortress_player")["destroy"]):
		fails += 1; lines.append("visitor goods")
	var contested: Dictionary = M.title_event(
		"staged_inputs", "consumption", "contested")
	if str(contested["dispute_state"]) != "contested" \
			or bool(M.rights_bundle("staged_inputs",
				"contested", "owner")["sell"]) \
			or not bool(M.rights_bundle("staged_inputs",
				"contested", "fortress_player")["forbid"]):
		fails += 1; lines.append("contested")
	if str(M.title_event("nope", "staging",
			"communal_fortress")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(M.title_event("fuel", "nope",
				"communal_fortress")["outcome"]) \
			!= "rejected_unknown_event" \
			or str(M.title_event("fuel", "staging",
				"nope")["outcome"]) \
			!= "rejected_unknown_prior_owner":
		fails += 1; lines.append("rejects")
	# Hazards: all 3 ruled repaired, interim.
	for hazard in [
			"deconstruction_converts_personal_or_foreign_to_communal",
			"workshop_consumption_converts_personal_or_foreign_to_communal",
			"products_owned_by_whoever_hauls_first"]:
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
	# interim labelled, no rival owner field.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/building_property_partitions.gd")
	for tok in ["classic owner is", "debug_owner",
			"second_ownership_model", "var owner_id"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.13 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.14
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.7-building-contents-title") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_14_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
