extends SceneTree
## Prompt 16.19 gate PARTIAL: relationship edge
## identity and reciprocity through death,
## ghosthood, remarriage and culling, the
## identity/continuity layer only. Interim
## rulings are candidate, project-chosen,
## non-classic behind the 1 open row
## VERIFY-37.23-identity and template 70.29;
## edges bind identity keys never names,
## remarriage forks to exactly 1 live spouse
## edge, a culled endpoint's edges never resolve
## to a namesake, and pet-adopts-owner is rowed
## only as the pet/owner edge while person
## adoption stays unevidenced/interim.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5,
## 16.6, 16.7, 16.8, 16.9, 16.10, 16.11, 16.12,
## 16.13, 16.14, 16.15, 16.16, 16.17, 16.18 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/relationship_edge_identity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 edge classes x 5 endpoint
	# transitions = 30 rows (14 follow, 1 fork, 1
	# re-point, 10 tombstone, 4 drop with notice;
	# 10 shared record, 15 directional copies with
	# repair, 5 derived); 3 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["edge_classes"]) != 6 \
			or int(c["transitions"]) != 5 \
			or int(c["rows"]) != 30 \
			or int(c["follow_rows"]) != 14 \
			or int(c["fork_rows"]) != 1 \
			or int(c["re_point_rows"]) != 1 \
			or int(c["tombstone_rows"]) != 10 \
			or int(c["drop_with_notice_rows"]) != 4 \
			or int(c["shared_record_rows"]) != 10 \
			or int(c["directional_repair_rows"]) != 15 \
			or int(c["derived_rows"]) != 5 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full 70.29 tuple, citations exact,
	# storage, reciprocity, disagreement, bearer
	# and historical retention printed, direction
	# explicit on asymmetric classes.
	for edge_class in M.EDGE_CLASSES:
		for transition in M.TRANSITIONS:
			var r: Dictionary = M.edge_row(
				edge_class, transition)
			if str(r["entity_class"]).is_empty() \
					or str(r["identity_key_form"]).is_empty() \
					or str(r["endpoint_undergoing_transition"]).is_empty() \
					or str(r["direction"]).is_empty() \
					or str(r["storage_form"]).is_empty() \
					or str(r["heir_or_successor_rule"]).is_empty() \
					or str(r["reference_class"]).is_empty() \
					or str(r["fate"]) not in ["follow", "fork", "re_point", "tombstone", "drop_with_notice"] \
					or str(r["id_reuse_and_epoch_rule"]).is_empty() \
					or str(r["reciprocity_guarantee"]).is_empty() \
					or str(r["repair_rule"]).is_empty() \
					or str(r["disagreement_presentation"]).is_empty() \
					or str(r["historical_edge_retention"]).is_empty() \
					or str(r["stale_reference_presentation"]).is_empty() \
					or str(r["both_endpoint_panels"]).is_empty() \
					or not str(r["pet_adopts_owner"]).contains("PET_ADOPTS_OWNER") \
					or not str(r["person_adoption"]).contains("unevidenced/interim") \
					or str(r["template_cited"]) != "70.29" \
					or str(r["host_cited"]) != "16.4" \
					or str(r["sub_reference_cleanup_cited"]) != "16.12" \
					or str(r["culling_cited"]) != "62.7" \
					or str(r["memorial_cited"]) != "12.58" \
					or r["verify"] != ["VERIFY-37.23-identity"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + edge_class + transition)
	for edge_class in ["grudge", "worship", "membership"]:
		if not str(M.edge_row(edge_class, "death")["direction"]).contains("one_way"):
			fails += 1; lines.append("direction " + edge_class)
	# The spec Check in table form: married, kin,
	# friend, grudge and worship pairs killed,
	# ghosted, remarried, culled and alias-revealed,
	# both panels, bearers and historical forms.
	var remarry: Dictionary = M.edge_row(
		"spouse", "remarriage")
	if str(remarry["fate"]) != "fork" \
			or not str(remarry["successor_bearer"]).contains("exactly 1 live spouse edge") \
			or not str(remarry["historical_edge_retention"]).contains("former-spouse"):
		fails += 1; lines.append("spouse remarriage")
	var spouse_ghost: Dictionary = M.edge_row(
		"spouse", "ghosthood")
	if str(spouse_ghost["fate"]) != "follow" \
			or not str(spouse_ghost["successor_bearer"]).contains("ghost spouse") \
			or not str(spouse_ghost["successor_bearer"]).contains("never present identically"):
		fails += 1; lines.append("spouse ghosthood")
	var grudge_death: Dictionary = M.edge_row(
		"grudge", "death")
	if str(grudge_death["fate"]) != "re_point" \
			or not str(grudge_death["successor_bearer"]).contains("slab memorial"):
		fails += 1; lines.append("grudge death")
	var grudge_ghost: Dictionary = M.edge_row(
		"grudge", "ghosthood")
	if str(grudge_ghost["fate"]) != "follow" \
			or not str(grudge_ghost["successor_bearer"]).contains("ghost itself"):
		fails += 1; lines.append("grudge ghosthood")
	var kin_cull: Dictionary = M.edge_row(
		"kin", "culling")
	if str(kin_cull["fate"]) != "tombstone" \
			or not str(kin_cull["successor_bearer"]).contains("namesake") \
			or not str(kin_cull["id_reuse_and_epoch_rule"]).contains("never reused"):
		fails += 1; lines.append("kin culling")
	var friend_alias: Dictionary = M.edge_row(
		"friend", "alias_revelation")
	if str(friend_alias["fate"]) != "follow" \
			or not str(friend_alias["successor_bearer"]).contains("same identity key"):
		fails += 1; lines.append("friend alias")
	if str(M.edge_row("nope", "death")["fate"]) \
			!= "rejected_unknown_edge_class" \
			or str(M.edge_row("spouse", "nope")["fate"]) \
			!= "rejected_unknown_transition":
		fails += 1; lines.append("rejects")
	# Hazards: all 3 ruled repaired, interim.
	for hazard in [
			"reciprocal_panels_disagreeing_about_one_edge",
			"remarriage_duplicating_a_live_spouse_edge",
			"culled_endpoints_edges_resolving_to_a_namesake"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 5 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine, pet-adopts-owner
	# only as pet/owner, no person adoption staged.
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 7 \
				or not str(leg["seeded"]).contains("no person-adoption pair is seeded"):
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic identity claim,
	# interim labelled, no rival fate vocabulary,
	# no name-only rebinding.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/relationship_edge_identity.gd")
	for tok in ["classic identity is", "debug_edge",
			"second_identity_model", "var fate_id",
			"bind_by_name"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.29"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.18 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.19
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-37.23-identity") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_19_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
